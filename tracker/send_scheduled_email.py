#!/usr/bin/env python3
"""
Local Scheduled Email Sender for Job Application Tracker.
- Zero external dependencies (Python 3 standard library only).
- Default mode is --dry-run (safe preview, sends nothing).
- Use --send to dispatch due scheduled emails (status == 'Siap Kirim' and scheduled_at <= now).
- Automatically backs up tracker/applications.json before updating status to 'Terkirim'.
"""

import argparse
import datetime
import json
import os
import shutil
import smtplib
import sys
from email.message import EmailMessage
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
JSON_PATH = BASE_DIR / "applications.json"
BACKUP_PATH = BASE_DIR / "applications.backup.json"


def load_env_file(env_path: Path) -> dict:
    env = {}
    if not env_path.exists():
        return env
    for raw_line in env_path.read_text(encoding="utf-8").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
    return env


def parse_scheduled_at(val: str):
    if not val:
        return None
    s = str(val).strip()
    for fmt in ("%Y-%m-%dT%H:%M", "%Y-%m-%d %H:%M", "%Y-%m-%dT%H:%M:%S"):
        try:
            return datetime.datetime.strptime(s, fmt)
        except ValueError:
            continue
    return None


def resolve_pdf_attachment(app: dict):
    rel = str(app.get("merged_pdf") or "").strip()
    if not rel or not rel.lower().endswith(".pdf"):
        return None
    candidate = (BASE_DIR / rel).resolve()
    if candidate.exists() and candidate.is_file():
        return candidate
    return None


def find_due_applications(apps: list, now: datetime.datetime) -> list:
    due = []
    for app in apps:
        if app.get("status") != "Siap Kirim":
            continue
        sched_dt = parse_scheduled_at(app.get("scheduled_at", ""))
        if not sched_dt or sched_dt > now:
            continue
        to_email = str(app.get("target_email") or "").strip()
        if not to_email:
            continue
        email_msg = (app.get("messages") or {}).get("email") or {}
        subject = str(email_msg.get("subject") or "").strip()
        body = str(email_msg.get("body") or "").strip()
        if not subject or not body:
            continue
        due.append((app, sched_dt, to_email, subject, body, resolve_pdf_attachment(app)))
    return due


def main():
    parser = argparse.ArgumentParser(description="Scheduled Email Sender for Job Application Tracker")
    parser.add_argument("--send", action="store_true", help="Actually send due emails via SMTP TLS")
    parser.add_argument("--dry-run", action="store_true", help="Preview due emails without sending (default)")
    args = parser.parse_args()
    do_send = bool(args.send) and not bool(args.dry_run)

    if not JSON_PATH.exists():
        print(f"[ERROR] File tidak ditemukan: {JSON_PATH}")
        sys.exit(1)

    data = json.loads(JSON_PATH.read_text(encoding="utf-8"))
    apps = data.get("applications", [])
    now = datetime.datetime.now()
    due = find_due_applications(apps, now)

    print(f"[INFO] Waktu sekarang: {now.strftime('%Y-%m-%d %H:%M')} | Total lamaran: {len(apps)} | Jatuh tempo email: {len(due)}")
    if not due:
        print("[OK] Tidak ada email terjadwal yang jatuh tempo saat ini.")
        return

    for app, sched_dt, to_email, subject, _, pdf_path in due:
        att_info = pdf_path.name if pdf_path else "(tanpa lampiran PDF — cetak HTML ke PDF terlebih dahulu jika perlu)"
        print(f"  - {app.get('id')} | {app.get('company')} ({app.get('position')}) -> {to_email} | Jadwal: {sched_dt.strftime('%Y-%m-%d %H:%M')} | Subjek: {subject} | Lampiran: {att_info}")

    if not do_send:
        print("\n[DRY-RUN] Mode simulasi aktif. Jalankan dengan --send untuk mengirim email via SMTP.")
        return

    env = {}
    env.update(load_env_file(BASE_DIR.parent / ".env"))
    env.update(load_env_file(BASE_DIR / ".env"))
    smtp_host = os.environ.get("SMTP_HOST") or env.get("SMTP_HOST", "")
    smtp_port = int(os.environ.get("SMTP_PORT") or env.get("SMTP_PORT", "587"))
    smtp_user = os.environ.get("SMTP_USER") or env.get("SMTP_USER", "")
    smtp_pass = os.environ.get("SMTP_PASS") or env.get("SMTP_PASS", "")
    from_name = os.environ.get("SMTP_FROM_NAME") or env.get("SMTP_FROM_NAME", "Misbahudin, S.Tr.Kom.")

    if not smtp_host or not smtp_user or not smtp_pass:
        print("[ERROR] Kredensial SMTP belum lengkap. Salin tracker/smtp.env.example ke tracker/.env lalu isi SMTP_HOST, SMTP_USER, dan SMTP_PASS.")
        sys.exit(1)

    sent_count = 0
    with smtplib.SMTP(smtp_host, smtp_port, timeout=30) as server:
        server.ehlo()
        server.starttls()
        server.login(smtp_user, smtp_pass)

        for app, _, to_email, subject, body, pdf_path in due:
            msg = EmailMessage()
            msg["From"] = f"{from_name} <{smtp_user}>"
            msg["To"] = to_email
            msg["Subject"] = subject
            msg.set_content(body)

            if pdf_path:
                msg.add_attachment(
                    pdf_path.read_bytes(),
                    maintype="application",
                    subtype="pdf",
                    filename=pdf_path.name,
                )

            server.send_message(msg)
            app["status"] = "Terkirim"
            app["applied_at"] = now.strftime("%Y-%m-%d")
            sent_count += 1
            print(f"[SENT] {app.get('id')} berhasil dikirim ke {to_email}")

    if sent_count > 0:
        shutil.copy2(JSON_PATH, BACKUP_PATH)
        data["updated_at"] = datetime.datetime.now(datetime.timezone.utc).isoformat()
        JSON_PATH.write_text(json.dumps(data, indent=4, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"[OK] {sent_count} email terkirim dan tracker/applications.json diperbarui (backup: applications.backup.json).")


if __name__ == "__main__":
    main()
