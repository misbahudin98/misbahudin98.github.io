---
name: job-application-tracker
description: >-
  Records job applications to tracker JSON, drafts uniform humanist messages per platform
  (Email, WhatsApp, Glints, LinkedIn), and generates print-ready HTML CVs and cover letters.
  Triggered by '@lamaran' or '@apply'. Excludes web portfolio UI design and general AI prompt auditing.
---

# Job Application Tracker & HTML Document Generator

Keahlian (*skill*) ini mengelola siklus lamaran kerja end-to-end berbasis sumber tunggal [`tracker/applications.json`](../../../tracker/applications.json) serta dasbor interaktif [`tracker/index.html`](../../../tracker/index.html).

---

## 1. REFERENSI & SKRIP MODULAR

* **Skema JSON & Gaya Bahasa Per Platform:** [`references/application_schema_and_tones.md`](./references/application_schema_and_tones.md)
* **Blueprint Redaksi & Kerangka HTML Terkunci (High/Medium/Low Safe):** [`references/redaksi_blueprints_and_html_templates.md`](./references/redaksi_blueprints_and_html_templates.md)
* **Skrip Linter Redaksi & HTML-Only (PowerShell):** [`scripts/audit-redaksi.ps1`](./scripts/audit-redaksi.ps1)
* **Memori Fakta Kandidat (SSoT):** [`docs/cv_memory_ssot.md`](../../../docs/cv_memory_ssot.md)
* **Aturan Reaktif Tag:** [`.agents/rules/lamaran_trigger.md`](../../rules/lamaran_trigger.md)
* **Aturan Bahasa Profesional & Anti-Kasual (Wajib Patuh):** [`.agents/rules/professional_language_invariants.md`](../../rules/professional_language_invariants.md)
* **Aturan Keseragaman Redaksi & HTML-Only (Wajib Patuh):** [`.agents/rules/deterministic_redaksi_invariants.md`](../../rules/deterministic_redaksi_invariants.md)

---

## 2. WORKFLOW 1: REKAP LOWONGAN BARU & PESAN MULTI-PLATFORM

1. **Ekstrak Detail Lowongan:** Catat perusahaan, posisi, bidang, lokasi, **hari kerja (`work_days`)**, **jam kerja (`work_hours`)**, **penempatan (`placement`)**, kisaran gaji, **fasilitas/benefit (`benefits`)**, **alamat email tujuan (`target_email`)**, **nomor WhatsApp tujuan (`target_whatsapp`)**, syarat utama, daftar berkas wajib, format penamaan file (jika ada), serta tautan portal tujuan.
2. **Pilih 1 Track & Ekstrak 4 Slot Kata Kunci JD:** Pilih **tepat 1 Track (`TRACK-A`..`TRACK-D`)** dan ekstrak `POSISI_EXACT_JD`, `JD_KW_1..3`, serta `KEBUTUHAN_UTAMA_JD` sesuai `deterministic_redaksi_invariants.md`. Gunakan fakta dari `docs/cv_memory_ssot.md` dengan nada baku-hangat (EYD V), bebas bahasa kasual, bebas klise pasif/AI, dan bebas *negative framing*.
3. **Susun Pesan Seragam Per Platform (Value-Hook First & Anti-Duplikasi):** Gunakan template slot di `references/redaksi_blueprints_and_html_templates.md` untuk:
   - **Email:** 110–160 kata, *executive cover note* (berbeda redaksi dari Surat Lamaran), subjek presisi, Value-First, 2 bullet ringkas, dan 3 tautan vertikal (`{{LINK_PORTOFOLIO_TRACK}}`, LinkedIn, WA).
   - **WhatsApp:** 50–80 kata, 3 paragraf pendek *mobile-first*, awali `{{SAPAAN_WAKTU}}`, patuhi `WA-MODE-1/2/3` (`target_whatsapp_name` bila ada), dan cantumkan `{{LINK_PORTOFOLIO_TRACK}}`.
   - **Glints:** 55–85 kata, 3 paragraf pendek, sapaan lintas waktu (`Yth. Bapak/Ibu Tim Rekrutmen {{Perusahaan}},` — dilarang *"Halo Kak"* & *"Selamat pagi/siang"*), Value-Hook + kesiapan wawancara.
   - **LinkedIn:** 45–75 kata, 2–3 paragraf *peer-to-peer* berbasis dampak + `{{LINK_PORTOFOLIO_TRACK}}`.
   - **Other (JobStreet/Portal/Form):** 35–55 kata, 1 paragraf *elevator pitch* siap tempel.
4. **Simpan ke `tracker/applications.json`:** Berikan ID berurutan berikutnya (`APP-002`, `APP-003`, dst.), isi `target_whatsapp_name`, `scheduled_at` (opsional), dan `merged_pdf` dengan path relatif file HTML (`../assets/cv/src/Lamaran_Gabungan_<Posisi>_<Perusahaan>.html` atau `CV_...html`), lalu simpan status awal.

---

## 3. WORKFLOW 2: MENAMPILKAN FORMAT PESAN BERDASARKAN ID

Ketika pengguna menyebut ID (`APP-001`, dll.) atau nama perusahaan:
1. Baca entri terkait di `tracker/applications.json`.
2. Tampilkan ringkasan status, target pengiriman, aturan penamaan berkas, serta sajikan pesan terpisah untuk **Email**, **WhatsApp**, **Glints**, **LinkedIn**, dan **Lainnya** agar siap salin.

---

## 4. WORKFLOW 3: GENERATE DOKUMEN HTML SIAP CETAK (HTML-ONLY, ZERO PDF)

1. **Output Wajib `.html` Mandiri (Hemat Token, Executive Letterhead & Standar Google XYZ):**
   - Generate **CV HTML** di `assets/cv/src/CV_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html` memakai **Kerangka HTML Terkunci #1** dan tepat **8 bullet Google XYZ** (15–26 kata/bullet, pola `2-3-3` untuk Track A/B/C atau `3-2-3` untuk Track D) pada `references/redaksi_blueprints_and_html_templates.md`.
   - Generate **Surat Lamaran HTML** di `assets/cv/src/Surat_Lamaran_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html` memakai **Kerangka HTML Terkunci #2** (Matching Letterhead + Value-First + 2–3 Scannable Proof Bullets + Flight-Risk Shield + Low-Friction CTA) **hanya** jika diminta pengguna atau disyaratkan pada lowongan.
   - Generate **HTML Gabungan 2 Halaman A4** di `assets/cv/src/Lamaran_Gabungan_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html` memakai **Kerangka HTML Terkunci #3** (Halaman 1: Surat Lamaran + `../../ttd_cropped.png`, dipisah `.page-break`, Halaman 2: CV ATS tanpa tanda tangan) bila diminta dokumen gabungan.
   - **Tanda Tangan Khusus Surat Lamaran:** Wajib menyematkan `../../ttd_cropped.png` di atas `Misbahudin, S.Tr.Kom.` pada Surat Lamaran. Dilarang memasang tanda tangan pada CV.
2. **Larangan Generate PDF/DOCX Otomatis:**
   - **DILARANG** mengonversi atau meng-generate file `.pdf`/`.docx`, menjalankan headless browser cetak PDF, atau menggabung PDF secara otomatis (kecuali pengguna secara eksplisit meminta `"cetakkan/buatkan PDF sekarang"`). Pengguna mencetak HTML ke PDF sendiri lewat browser (`Ctrl+P`).
3. **Verifikasi Deterministik Wajib:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "assets/cv/src/Lamaran_Gabungan_<Posisi>_<Perusahaan>.html" -DocType combined -JsonPath "tracker/applications.json" -AppId "APP-XXX"
   ```

---

## 5. WORKFLOW 4: PEMBARUAN STATUS LAMARAN

Perbarui field `status` (`Draft`, `Siap Kirim`, `Terkirim`, `Proses / Tes`, `Wawancara`, `Diterima`, `Ditolak`, `Arsip`), `applied_at`, atau `notes` pada `tracker/applications.json` (atau arahkan pengguna mengedit langsung dari `tracker/index.html`).
