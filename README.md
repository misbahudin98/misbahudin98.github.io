# Misbahudin - Developer Portfolio & Agent Architecture

> Portofolio rekayasa perangkat lunak profesional berstandar internasional yang dirancang dengan prinsip **ATS Machine-Readable**, **Cognitive 6-Second Scan HRD**, dan performa animasi **GSAP 60fps**, terintegrasi dengan sistem **Agentic AI Skills & Governance**.

[![Standard](https://img.shields.io/badge/Standard-Anthropic%20%7C%20OpenAI%20%7C%20MECE-blue)](.agents/rules/skill_governance.md)
[![llms.txt](https://img.shields.io/badge/llms.txt-standard-orange)](llms.txt)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 📑 Daftar Isi
- [Ringkasan Proyek](#-ringkasan-proyek)
- [Persiapan Awal Sebelum Menggunakan Repo Ini](#-persiapan-awal-sebelum-menggunakan-repo-ini)
- [Arsitektur Keahlian Agen (Agent Skills System)](#-arsitektur-keahlian-agen-agent-skills-system)
  - [1. Matriks Keahlian Terdaftar (Registered Skills)](#1-matriks-keahlian-terdaftar-registered-skills)
  - [2. Rincian Kemampuan Setiap Skill](#2-rincian-kemampuan-setiap-skill)
  - [3. Tata Kelola & Protokol Anti-Kolisi (Skill Governance)](#3-tata-kelola--protokol-anti-kolisi-skill-governance)
  - [4. Panduan Praktis untuk Pengguna Awam (Cara Pakai Skill & Proses Melamar Kerja)](#4-panduan-praktis-untuk-pengguna-awam-cara-pakai-skill--proses-melamar-kerja)
  - [5. Panduan Menambahkan Skill Baru (MECE Checklist)](#5-panduan-menambahkan-skill-baru-mece-checklist)
- [Struktur Repositori](#-struktur-repositori)
- [Verifikasi & Pengujian Otomatis](#-verifikasi--pengujian-otomatis)
- [Panduan Deployment](#-panduan-deployment)

---

## 🚀 Ringkasan Proyek

Repositori ini bukan sekadar halaman web portofolio biasa, melainkan **pusat kendali karier lengkap** untuk [https://misbahudin98.github.io/](https://misbahudin98.github.io/). Di dalamnya sudah terpasang web portofolio modern, memori riwayat karier utama (SSoT), **dasbor pencatatan & pengiriman lamaran kerja (`tracker/index.html`)**, serta **3 keahlian AI (*Agent Skills*)** yang bisa langsung dipakai saat berinteraksi dengan asisten AI.

Dengan sistem ini, saat Anda mendapat info lowongan kerja baru, Anda tidak perlu lagi menulis CV, surat lamaran, dan pesan chat HRD satu per satu dari nol — semuanya dapat dibuat dalam format **HTML siap cetak A4** (hemat token, tanpa generate PDF otomatis), dirapikan dengan standar redaksi seragam, disimpan ke JSON, lalu dikirim langsung dari satu tempat.

### 🔗 Akses Cepat Recruiter (Live Preview GitHub Pages)

| Halaman / Berkas Publik | Tautan Live (Siap Buka di Browser) | Keterangan |
| :--- | :--- | :--- |
| **Web Portofolio Utama** | [https://misbahudin98.github.io/](https://misbahudin98.github.io/) | Portofolio 6 babak interaktif, profil HRD, dan studi kasus Excel |
| **Live Demo Tracker Lamaran** | [https://misbahudin98.github.io/tracker/](https://misbahudin98.github.io/tracker/) | Dasbor pencatatan lamaran mode demo publik |
| **Portofolio Proyek Siap Cetak A4** | [Portofolio_Misbahudin_Terbaru.html](https://misbahudin98.github.io/assets/cv/src/Portofolio_Misbahudin_Terbaru.html) | Ringkasan visual 6 proyek (3 halaman A4, siap cetak PDF) |
| **Demo Lamaran Corporate + CV (Data & BI)** | [Demo_Lamaran_Corporate_Data_BI_Misbahudin.html](https://misbahudin98.github.io/assets/cv/src/Demo_Lamaran_Corporate_Data_BI_Misbahudin.html) | Paket 2 halaman A4 (`DEMO-001`, tanpa TTD pribadi) |
| **Demo Lamaran Modern + CV (Full Stack)** | [Demo_Lamaran_Modern_FullStack_Misbahudin.html](https://misbahudin98.github.io/assets/cv/src/Demo_Lamaran_Modern_FullStack_Misbahudin.html) | Paket 2 halaman A4 (`DEMO-002`, tanpa TTD pribadi) |

* **Arsitektur Visual (SSoT):** **Warm Swiss Architectural Blueprint** (6 Babak Editorial: Profil, Karier, Pipeline Excel Interaktif, Galeri Proyek, Kompetensi & Pendidikan, Kontak Cepat HRD) pada [`design.md`](design.md).
* **Dasbor Tracker Lamaran:** [`tracker/index.html`](tracker/index.html) + [`tracker/api.php`](tracker/api.php) + [`tracker/applications.json`](tracker/applications.json) untuk mencatat riwayat lamaran, menyimpan pesan berbeda tiap platform (Email, WhatsApp, Glints, LinkedIn), serta tombol kirim 1-klik ke **WhatsApp**, **Outlook Web**, **Aplikasi Outlook Laptop**, dan **Gmail**.
* **Tech Stack Web:** Semantic HTML5, Tailwind CSS, GSAP 3.12.5 (ScrollTrigger), Chart.js 4.4.3, Schema.org JSON-LD, PHP 8 / JSON Storage.
* **Standar Aksesibilitas & Format:** WCAG 2.2 AA/AAA (Skip-to-Content, `:focus-visible`, Modal Focus Restoration, `tabular-nums`, `prefers-reduced-motion`), Dedicated `@media print` CSS (PDF Export).

---

## ⚙️ Persiapan Awal Sebelum Menggunakan Repo Ini

Sebelum mulai memakai repositori ini (terutama jika Anda baru menyalin / *clone* ke komputer lain atau ingin mengganti data pemiliknya), ada **6 komponen penting** yang perlu disiapkan lebih dulu. File yang bersifat rahasia/pribadi sudah otomatis dilindungi [`.gitignore`](.gitignore) agar tidak ikut terunggah ke GitHub publik:

| No | Yang Perlu Disiapkan | Lokasi File / Pengaturan | Penjelasan Singkat (Bahasa Sederhana) | Status Privasi Git |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Memori CV & Riwayat Karier Utama** | [`docs/cv_memory_ssot.md`](docs/cv_memory_ssot.md) | Isi biodata ringkas, riwayat kerja, daftar proyek, pendidikan, dan daftar keahlian Anda di sini. **Jangan masukkan NIK/Nomor KTP/data sensitif.** File ini menjadi "otak" rujukan AI setiap kali membuat CV, surat lamaran, dan pesan ke HRD. | Aman di-push (tanpa data sensitif) |
| 2 | **Halaman Portofolio, Foto/Aset & Link Resmi** | [`index.html`](index.html), [`assets/`](assets/), & [`.agents/rules/lamaran_trigger.md`](.agents/rules/lamaran_trigger.md) | Ganti nama, foto profil, screenshot proyek, email, serta nomor WhatsApp di `index.html`. Pastikan **tautan portofolio resmi** Anda (`https://...`) ditulis konsisten di `index.html`, `docs/cv_memory_ssot.md`, dan `.agents/rules/lamaran_trigger.md`. | Aman di-push |
| 3 | **File Gambar Tanda Tangan (TTD)** | `assets/ttd.png` & `assets/ttd_cropped.png` *(lokal)* | Siapkan gambar tanda tangan berlatar transparan (format PNG). `ttd_cropped.png` (versi yang sudah dipotong pas garis tanda tangan) dipakai otomatis oleh AI **hanya jika lowongan meminta Surat Lamaran resmi**. | **Dilindungi `.gitignore`** (tetap di laptop) |
| 4 | **Berkas Lampiran Pendukung & Template HTML** | [`assets/cv/berkas - tanpa sensitif.pdf`](./assets/cv/berkas%20-%20tanpa%20sensitif.pdf), [`assets/cv/src/`](./assets/cv/src/) | Simpan ijazah/transkrip statis Anda di `berkas - tanpa sensitif.pdf`. Saat AI membuat CV atau Surat Lamaran baru, AI hanya menghasilkan file **`.html` siap cetak A4** di `assets/cv/src/` (hemat token; Anda cetak ke PDF sendiri via `Ctrl+P` di browser bila perlu). | Template & PDF umum di-push; `Lamaran_*.pdf` **dilindungi `.gitignore`** |
| 5 | **Database Catatan Lamaran (JSON)** | `tracker/applications.json` *(lokal)* | Berisi riwayat lamaran, kisaran gaji, fasilitas, email HRD, dan nomor WhatsApp tujuan. Jika baru mulai di perangkat baru, buat file kosong berisi `{"applications": []}` atau langsung isi lewat [`tracker/index.html`](tracker/index.html) / perintah `@lamaran`. | **Dilindungi `.gitignore`** (data pribadi & HRD aman) |
| 6 | **Aplikasi Pendukung di Laptop** | **Laragon (PHP 8+)** & **PowerShell** | **Laragon/PHP** disarankan agar setiap edit di web tracker langsung tersimpan otomatis ke `applications.json` via [`tracker/api.php`](tracker/api.php) (tanpa Laragon pun web tracker tetap jalan lewat mode offline + Export/Import JSON). **PowerShell** digunakan untuk skrip audit `audit-redaksi.ps1`. | Berjalan lokal di komputer Anda |

> **Catatan Keamanan Publikasi:** File `assets/ttd.png`, `assets/ttd_cropped.png`, file PDF hasil rakitan (`assets/cv/Lamaran_*.pdf`, `assets/cv/Surat_Lamaran_*.pdf`), serta `tracker/applications.json` sengaja diblokir oleh `.gitignore` supaya tanda tangan dan data kontak rekruter tidak pernah bocor ke internet saat Anda melakukan `git push`.

---

## 🧠 Arsitektur Keahlian Agen (Agent Skills System)

Direktori [`.agents/`](.agents/) mengimplementasikan sistem kustomisasi agen otonom berdasarkan metodologi **Progressive Disclosure** dari Google DeepMind dan **Tool/Skill Routing** dari Anthropic (*Building Effective Agents*, Des 2024).

Dengan pemisahan ini, AI bekerja seperti tim spesialis yang masing-masing fokus pada tugasnya tanpa saling bertabrakan.

### 1. Matriks Keahlian Terdaftar (Registered Skills)

| Nama Skill | Direktori | Tag Pemicu | Kegunaan Sederhana (Untuk Pengguna) | Berkas Invarian Terkait |
| :--- | :--- | :--- | :--- | :--- |
| **`portfolio-architect`** | [`.agents/skills/portfolio-architect/`](.agents/skills/portfolio-architect/SKILL.md) | `@portfolio`, `@portfolio-architect`, `@portofolio` | Merapikan web portofolio, menulis profil/studi kasus dengan bahasa lugas ramah HRD, dan mengecek skor lolos sistem ATS. | [`.agents/rules/portfolio_invariants.md`](.agents/rules/portfolio_invariants.md) |
| **`prompt-architect`** | [`.agents/skills/prompt-architect/`](.agents/skills/prompt-architect/SKILL.md) | `@prompt`, `@pa`, `@prompt-architect` | Memperbaiki instruksi/perintah Anda ke AI agar jawabannya lebih akurat, tidak kaku seperti robot, dan menjaga aturan antar-skill tetap rapi. | [`.agents/rules/skill_governance.md`](.agents/rules/skill_governance.md) |
| **`job-application-tracker`** | [`.agents/skills/job-application-tracker/`](.agents/skills/job-application-tracker/SKILL.md) | `@lamaran`, `@apply` | Mengolah info lowongan kerja baru: mencatat detail (termasuk fasilitas, email & WA), membuat pesan humanis seragam per platform, membuat berkas **HTML CV & Surat Lamaran siap cetak** (plus TTD otomatis jika butuh surat lamaran), dan menyimpannya ke JSON tracker. | [`.agents/rules/lamaran_trigger.md`](.agents/rules/lamaran_trigger.md) & [`.agents/rules/deterministic_redaksi_invariants.md`](.agents/rules/deterministic_redaksi_invariants.md) |

---

### 2. Rincian Kemampuan Setiap Skill

#### A. `portfolio-architect` ([Baca Dokumentasi Lengkap](.agents/skills/portfolio-architect/SKILL.md))
Keahlian khusus untuk menjaga integritas teknis dan dampak rekrutmen dari situs portofolio.
* **Audit 5 Dimensi Kualitas (Skor 0-100):**
  1. *ATS & Schema.org Grounding:* Pengujian parsing bot ATS, JSON-LD `@type: "Person"`, dan stylesheet `@media print`.
  2. *HRD 6-Second Cognitive Scan:* Audit lipatan layar pertama (*Above-the-Fold Quad*), Executive Summary 4 pilar, dan kartu proyek berbasis dampak.
  3. *GSAP 60fps Compositor-Only:* Proteksi performa animasi (`transform`/`opacity`) dan pematuhan `prefers-reduced-motion`.
  4. *Visual Hierarchy & Accessibility:* Tipografi scannable, rasio kontras warna WCAG AA, dan navigasi ramah pembaca layar.
  5. *Code Health & SSoT:* Ketiadaan layout thrashing dan sinkronisasi metadata SEO.
* **Standar Web3, Motion & Responsive Defensive:**
  - Panduan penanganan *"The Fatal Trinity"* berbasis heuristik Ethereum, Consensys, dan Google Core Web Vitals (LCP < 2.5s, INP < 200ms, CLS < 0.1) pada [`web3_motion_responsive_guide.md`](.agents/skills/portfolio-architect/references/web3_motion_responsive_guide.md).
* **Helper Tool:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File ".agents/skills/portfolio-architect/scripts/audit-portfolio.ps1"
  ```

#### B. `prompt-architect` ([Baca Dokumentasi Lengkap](.agents/skills/prompt-architect/SKILL.md))
Keahlian khusus rekayasa prompt tingkat *enterprise* dan tata kelola sistem kecerdasan buatan.
* **Audit 6 Dimensi Kualitas Prompt (Skor 0-100):**
  1. *Role & Identity Calibration:* Batasan persona berstandar internasional.
  2. *Context Grounding & SSoT:* Dokumen sumber kebenaran tunggal dan batasan arsitektur.
  3. *Scope Granularity & Anti-Bulk:* Pencegahan *bulk sprawl* dan aturan *Single Feature Turn*.
  4. *Constraint Hardening & Anti-Slop:* Pembatasan larangan kode pemalas (`// TODO`), `NO_PLACEHOLDER`, dan 4 Visual State (Loading, Empty, Error, Success).
  5. *Output Schema & Determinism:* Isolasi blok XML terkunci dan kontrak RFC 7807.
  6. *Verification Gate:* Kriteria lolos uji terukur dan titik persetujuan manusia (*Human-in-the-Loop*).
* **Helper Tools:**
  ```powershell
  # Audit kualitas draf prompt
  powershell -ExecutionPolicy Bypass -File ".agents/skills/prompt-architect/scripts/audit-prompt.ps1" -PromptText "<DRAF_PROMPT>"

  # Kompilasi prompt terisolasi XML
  powershell -ExecutionPolicy Bypass -File ".agents/skills/prompt-architect/scripts/compile-prompt.ps1" -Role "Senior Engineer" -Task "Migrasi DB"
  ```

#### C. `job-application-tracker` ([Baca Dokumentasi Lengkap](.agents/skills/job-application-tracker/SKILL.md))
Keahlian khusus untuk mengolah lowongan kerja dari awal sampai berkas **HTML siap cetak A4** dan pesan HRD seragam berstandar internasional (*Harvard FAS*, *TheLadders 7.4s*, *Google XYZ*, *Cultivated Culture Value-First*, *EYD V*, & *Zero AI Fingerprints*) tercatat rapi di website tracker.
* **Ekstraksi Lengkap Info Lowongan (Poster & Teks):** Membaca teks poster termasuk zona footer via `inspect-poster.ps1` (`WA-AGGREGATOR-GUARD`), mencatat posisi, perusahaan, lokasi & penempatan (dipisahkan otomatis dari mode kerja WFO/Remote oleh `compile-lamaran.ps1`), jadwal kerja, kisaran gaji, **fasilitas/benefit**, **alamat email tujuan**, dan **nomor WhatsApp** (`WA-MODE-1` khusus WA tanpa Email; **`WA-MODE-2` otomatis jika Email & WA keduanya ada** atau WA berupa Info/CS; `WA-MODE-3` tanpa WA, plus `target_whatsapp_name`).
* **Pesan Humanis Berbeda Saluran (Anti Copy-Paste, `TRACK-A`..`TRACK-D`):** Menyusun draf terpisah yang alami, bebas jejak AI, dan berbeda struktur antar saluran: **Email** (*executive cover note* 110–160 kata, sapaan lintas waktu `Yth.`), **WhatsApp** (50–80 kata *mobile-first* dengan `{{SAPAAN_WAKTU}}` otomatis), **Glints** (55–85 kata lintas waktu), **LinkedIn** (45–75 kata *peer-to-peer*), **Sumber Lain** (35–55 kata *elevator pitch*), dan **Follow-Up H+5/H+7**.
* **Pembuatan Dokumen HTML Siap Cetak (HTML-Only, Zero PDF):**
  - Menggunakan **Executive Letterhead** modern (`Segoe UI` / `Calibri`, aksen Navy `#1E3A8A`, `tabular-nums`) pada **Kerangka #1 (CV)**, **Kerangka #2 (Surat Lamaran Value-First + 2–3 Proof Bullets, dengan mode otomatis `corporate` ber-Identitas Sejajar `.id-grid` & Bullet Lampiran Dinamis `.attach-list` untuk PT/RS/BUMN/Yayasan, atau `modern` untuk startup)**, atau **Kerangka #3 (Gabungan 2 Halaman A4 dengan `.page-break`)** di [`redaksi_blueprints_and_html_templates.md`](.agents/skills/job-application-tracker/references/redaksi_blueprints_and_html_templates.md).
  - Menyematkan tanda tangan otomatis [`assets/ttd_cropped.png`](assets/ttd_cropped.png) **hanya** di halaman Surat Lamaran (bukan CV).
  - Tidak meng-generate file PDF/DOCX otomatis agar hemat token; pengguna cukup membuka `.html` di browser lalu menekan `Ctrl+P` (Save as PDF) bila perlu.
* **Pencatatan JSON & Dasbor Web Interaktif ([`tracker/index.html`](tracker/index.html)):**
  - Semua lamaran tersimpan dengan nomor ID berurutan (`APP-001`, `APP-002`, dst.) di [`tracker/applications.json`](tracker/applications.json), sedangkan mode demo publik di GitHub Pages terhubung langsung ke template HTML/PDF siap cetak yang sudah dioptimasi.
  - Dilengkapi **API PHP lokal** ([`tracker/api.php`](tracker/api.php)), fitur **Tambah / Edit / Hapus Manual**, penjadwalan (`scheduled_at` + `.ics`), **Export / Import JSON**, serta tombol kirim 1-klik ke **WhatsApp (`Kirim WA`)**, **Outlook Web**, **Aplikasi Outlook Laptop (`App Outlook`)**, dan **Gmail**.
* **Helper Tools:**
  ```powershell
  # 1. Baca teks poster & deteksi nomor admin loker di footer
  powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/inspect-poster.ps1" -ImagePath "<PATH_GAMBAR>"

  # 2. Kompilasi deterministik HTML A4 + 5 pesan JSON + auto-audit
  powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/compile-lamaran.ps1" -SpecPath "<PATH_SPEC_JSON>" -DocType combined

  # 3. Audit redaksi HTML & JSON secara terpisah
  powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "assets/cv/src/CV_Template_Admin_Misbahudin.html" -JsonPath "tracker/applications.json"
  ```

---

### 3. Tata Kelola & Protokol Anti-Kolisi (Skill Governance)

Untuk mencegah benturan fungsi antar-skill, repositori ini menerapkan aturan ketat pada [`.agents/rules/skill_governance.md`](.agents/rules/skill_governance.md) berbasis prinsip **MECE** (*Mutually Exclusive, Collectively Exhaustive*):

```mermaid
flowchart TD
    UserReq["Instruksi Pengguna"] --> Classifier{"Deteksi Tag / Intent"}
    
    Classifier -->|"@portfolio"| PA["portfolio-architect"]
    Classifier -->|"@prompt"| PRA["prompt-architect"]
    Classifier -->|"@lamaran / @apply"| JAT["job-application-tracker"]
    Classifier -->|"Tanpa Tag / Ambigu"| GovRule["Aturan: skill_governance.md"]
    
    GovRule --> Disambiguate["Disambiguasi & Validasi MECE"]
    
    subgraph "Arsitektur Hibrida Dua Lapisan"
        subgraph "Tier 1: Rules (.agents/rules/)"
            R1["skill_governance.md (Konstitusi)"]
            R2["portfolio_invariants.md (Invarian Web)"]
            R3["lamaran_trigger.md (Aturan Lamaran & JSON)"]
            R4["*_trigger.md (Protokol Tag)"]
        end
        
        subgraph "Tier 2: Skills (.agents/skills/)"
            S1["SKILL.md (Prosedural Runbook)"]
            S2["references/ (Dokumentasi Dalam)"]
            S3["scripts/ (Otomasi Verifikasi & Audit Redaksi)"]
        end
    end
```

#### Prinsip Inti Tata Kelola:
1. **Aturan (Rules) vs. Keahlian (Skills):**
   * **Rules (`.agents/rules/`):** Menyimpan batasan mutlak (*Invariants*), larangan (*Negative Constraints*), dan protokol pemicu. Bersifat *Always-On* dan dibatasi kuota 24 KB / 20.000 token.
   * **Skills (`.agents/skills/`):** Menyimpan prosedur eksekusi, rubrik, dan skrip helper. Bersifat *Lazy-Loaded* (hanya dimuat saat dibutuhkan).
2. **Ortogonalitas Mutlak:** Setiap skill punya tugas sendiri — Skill Portofolio mengurus web & profil HRD, Skill Prompt mengurus instruksi AI, dan Skill Lamaran mengurus tracker JSON, pesan lamaran seragam, serta file HTML CV & Surat Lamaran siap cetak.
3. **Progressive Disclosure:** Deskripsi pada metadata frontmatter wajib ringkas (< 50 kata) agar tidak memboroskan token saat pengindeksan awal agen.

---

### 4. Panduan Praktis untuk Pengguna Awam (Cara Pakai Skill & Proses Melamar Kerja)

Anda **tidak perlu paham coding** untuk memaksimalkan seluruh fitur repositori ini. Cukup panggil AI menggunakan **kata kunci berawalan `@`** di awal pesan Anda. Bahkan, Anda boleh menggabungkan dua atau tiga tag sekaligus (misal: `@prompt @portfolio @lamaran`).

#### A. Ringkasan Cepat Kapan Harus Memakai Tag Apa

| Kondisi / Kebutuhan Anda | Tag yang Dipakai | Contoh Kalimat Sederhana ke AI |
| :--- | :--- | :--- |
| Mau merapikan tampilan web portofolio, bahasa profil HRD, atau menambah proyek baru | `@portfolio` | `@portfolio cek tampilan web saya apakah ramah HRD dan ubah bahasanya biar tidak kaku seperti AI` |
| Mau merapikan perintah ke AI supaya jawabannya tepat & tidak bertele-tele | `@prompt` | `@prompt rapikan instruksi ini supaya hasilnya lebih terstruktur: "..."` |
| **Baru dapat info lowongan kerja** & mau dibuatkan CV HTML, pesan kirim, lalu disimpan ke daftar lamaran | `@lamaran` | `@lamaran ini ada lowongan Staff IT di PT Maju Jaya, tolong buatkan berkas HTML, pesan WA/Email, dan simpan ke JSON` |
| Mau menggabungkan semuanya sekaligus (bahasa natural + sesuai profil + tracker JSON) | `@prompt @portfolio @lamaran` | `@prompt @portfolio @lamaran saya dapat info loker ini [tempel info/poster loker], tolong siapkan semua kebutuhannya` |

---

#### B. Alur Lengkap Saat Mendapatkan Lowongan Kerja (4 Langkah Praktis)

Berikut urutan paling mudah dari saat Anda menemukan info lowongan hingga lamaran terkirim dan tercatat rapi:

##### Langkah 1 — Kirim Info Lowongan ke AI
Tempel (*copy-paste*) teks lowongan, tangkapan layar poster loker, atau tautan informasinya ke chat AI, lalu awali dengan `@lamaran` (bisa ditambah `@prompt @portfolio`).

AI otomatis akan membaca dan merangkum:
- Nama perusahaan, posisi yang dilamar, lokasi, dan jenis kerja (WFO/Hybrid/Remote).
- **Kisaran gaji** dan **fasilitas/benefit** (BPJS, THR, makan, bonus, jenjang karier, dll.).
- **Alamat Email tujuan** dan **Nomor WhatsApp tujuan** (beserta keterangan apakah itu email HRD resmi atau nomor bagian informasi).
- Syarat berkas yang diminta (apakah perlu CV saja, atau wajib **Surat Lamaran** dan **Portofolio**) serta aturan penamaan file PDF.

##### Langkah 2 — AI Membuatkan Pesan Humanis Tiap Platform & Menyimpan ke JSON
AI otomatis menulis pesan yang bahasanya luwes dan manusiawi (berbeda antara satu platform dengan platform lain agar tidak terlihat *copy-paste* robot):
- **Email:** Lengkap dengan *Subject* dan *Body* yang sopan dan profesional.
- **WhatsApp:** Bahasa ringkas dan sopan. Ketika **Email dan WhatsApp keduanya tersedia** (atau WA merupakan kontak bagian informasi/CS), pesan WA otomatis memakai mode konfirmasi pengiriman email (`WA-MODE-2`) tanpa mengirim ulang atau mengklaim lampiran file PDF di WA.
- **Glints / LinkedIn / Sumber Lain:** Draf catatan lamaran singkat yang relevan dengan platform masing-masing.

Semua data tadi langsung dicatat oleh AI ke file [`tracker/applications.json`](tracker/applications.json) dengan ID unik otomatis (misalnya **`APP-001`**, **`APP-002`**, dst.).
> **Tips Praktis:** Kapan saja Anda lupa isi pesan untuk lamaran tertentu, cukup tulis ke AI:  
> `@lamaran tampilkan format pesan dan detail untuk APP-001`

##### Langkah 3 — AI Membuat CV & Surat Lamaran HTML Siap Cetak (Hemat Token)
Sesuai data resmi Anda di [`docs/cv_memory_ssot.md`](docs/cv_memory_ssot.md) dan aturan [`deterministic_redaksi_invariants.md`](.agents/rules/deterministic_redaksi_invariants.md):
1. AI menyusun **CV HTML** (`assets/cv/src/CV_...html`) yang menonjolkan pengalaman Anda sesuai Track (`TRACK-A`..`TRACK-D`).
2. **Khusus jika lowongan meminta Surat Lamaran**, AI membuatkan **Surat Lamaran HTML** (`assets/cv/src/Surat_Lamaran_...html`) dan otomatis menempelkan gambar tanda tangan Anda ([`assets/ttd_cropped.png`](assets/ttd_cropped.png)) di kolom tanda tangan.
3. AI **tidak** meng-generate file PDF secara otomatis agar hemat token; jika butuh PDF, cukup buka file `.html` di browser lalu tekan `Ctrl+P` → Save as PDF.

##### Langkah 4 — Kelola Riwayat & Kirim 1-Klik via Website Tracker (`tracker/index.html`)
Semua hasil rekapan di atas bisa langsung Anda lihat, ubah, dan kirim melalui halaman dasbor tracker:

1. **Cara Membuka Tracker (Pilih Salah Satu):**
   - **Mode Laragon / Server Lokal (Disarankan):** Jalankan Laragon, lalu buka `http://localhost/misbahudin-portfolio/tracker/` di browser. Pada mode ini, setiap Anda **Tambah**, **Edit**, **Hapus**, atau **Ubah Status** lamaran di website, datanya otomatis tersimpan permanen ke file [`tracker/applications.json`](tracker/applications.json) lewat [`tracker/api.php`](tracker/api.php).
   - **Mode Buka File Langsung (Offline):** Klik dua kali file [`tracker/index.html`](tracker/index.html). Perubahan tersimpan di browser (`localStorage`), dan Anda tetap bisa memindahkan data memakai tombol **Export JSON** / **Import JSON**.
2. **Fitur di Dalam Website Tracker:**
   - **Kartu Ringkasan (KPI):** Melihat total lamaran, berapa yang masih disiapkan, sudah dikirim, tahap interview, hingga diterima.
   - **Cari, Filter & Input Manual:** Tambah lowongan secara manual tanpa AI, edit gaji/fasilitas/kontak, ubah status langsung dari tabel, atau hapus data lama.
   - **Lihat & Salin Pesan Tiap Platform:** Klik tombol **"Pesan"** pada baris lamaran untuk membaca sekaligus menyalin draf Email, WhatsApp, Glints, LinkedIn, atau lainnya.
   - **Tombol Kirim Langsung 1-Klik (Tidak Perlu Ketik Ulang):**
     - **`Kirim WA`:** Otomatis membuka WhatsApp menuju nomor tujuan dengan teks pesan sudah terisi siap tekan Kirim.
     - **`Outlook Web`:** Membuka Microsoft Outlook versi web dengan email tujuan, subjek, dan isi pesan sudah terisi otomatis.
     - **`App Outlook`:** Membuka aplikasi email bawaan / Microsoft Outlook di laptop Anda (`mailto:`) dengan draf siap kirim (tinggal lampirkan file PDF gabungan).
     - **`Gmail`:** Membuka Gmail Web dengan tujuan, subjek, dan isi pesan sudah terisi otomatis.

---

#### C. Contoh Perintah Siap Pakai (Tinggal Copy-Paste ke AI)

* **Saat baru dapat lowongan kerja (paling sering dipakai):**
  ```text
  @prompt @portfolio @lamaran saya dapat info lowongan ini:
  [Tempel teks / kirim gambar lowongan kerja di sini]
  Tolong rekap detail, gaji, fasilitas, email, dan nomor WA ke JSON, buatkan pesan humanis per platform, serta racik CV HTML siap cetak.
  ```
* **Saat ingin mengirim ulang atau melihat catatan lamaran berdasarkan ID:**
  ```text
  @lamaran tampilkan detail dan format pesan WhatsApp & Email untuk ID APP-001
  ```
* **Saat ingin mengupdate status lamaran (misal dapat panggilan interview):**
  ```text
  @lamaran ubah status APP-001 menjadi Interview dan catat jadwal interview hari Kamis jam 10.00
  ```
* **Saat ingin memperbaiki halaman web portofolio atau menambah proyek baru:**
  ```text
  @portfolio tambahkan proyek baru [nama proyek] ke halaman web dengan bahasa yang mudah dipahami HRD dan pastikan skor audit tetap 100/100
  ```
* **Saat ingin merapikan atau mengecek kualitas prompt AI:**
  ```text
  @prompt audit dan perbaiki prompt ini supaya hasilnya tidak terkesan seperti AI:
  "Buatkan surat lamaran kerja untuk posisi Admin"
  ```

#### D. Katalog Template Siap Pakai (CV, Surat Lamaran, Gabungan & Chat Offline)

Seluruh template mengikuti standar **Harvard FAS**, **TheLadders 7.4s**, **Google XYZ**, **Cultivated Culture Value-First**, **EYD V**, dan **Zero AI Fingerprints** (HTML-only siap cetak A4 + TTD otomatis di Surat Lamaran):

| Jalur / Posisi | CV HTML (1 Halaman A4) | Surat Lamaran HTML (+TTD) | Gabungan 2 Halaman A4 | Template Chat Offline (`tracker/index.html`) |
| :--- | :--- | :--- | :--- | :--- |
| **Data & Business Intelligence (`TRACK-B`)** | [`CV_Template_Data_BI_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/CV_Template_Data_BI_Misbahudin.html) ([kode](assets/cv/src/CV_Template_Data_BI_Misbahudin.html)) | `Surat_Lamaran_Template_Data_BI_Misbahudin.html` *(lokal, dilindungi `.gitignore` karena memuat TTD)* | [`Lamaran_Gabungan_Template_Data_BI_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/Lamaran_Gabungan_Template_Data_BI_Misbahudin.html) ([kode](assets/cv/src/Lamaran_Gabungan_Template_Data_BI_Misbahudin.html)) | Tab **`Data / BI`** (7 saluran: Email, WA, Glints, LinkedIn, Portal, Follow-Up H+5, Surat) |
| **Admin & Operasional (`TRACK-A`)** | [`CV_Template_Admin_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/CV_Template_Admin_Misbahudin.html) ([kode](assets/cv/src/CV_Template_Admin_Misbahudin.html)) | `Surat_Lamaran_Template_Admin_Misbahudin.html` *(lokal, dilindungi `.gitignore` karena memuat TTD)* | Dibuat via Kerangka #3 | Tab **`Admin (Anti-Overqualified)`** (7 saluran + tombol Buka CV HTML) |
| **Programmer / Full Stack (`TRACK-D`)** | [`CV_Template_Programmer_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/CV_Template_Programmer_Misbahudin.html) ([kode](assets/cv/src/CV_Template_Programmer_Misbahudin.html)) | `Surat_Lamaran_Template_Programmer_Misbahudin.html` *(lokal, dilindungi `.gitignore` karena memuat TTD)* | Dibuat via Kerangka #3 | Tab **`Programmer`** (7 saluran + cetak Surat Lamaran Executive Letterhead) |
| **Display Publik GitHub (Tanpa TTD)** | [`Demo_Lamaran_Corporate_Data_BI_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/Demo_Lamaran_Corporate_Data_BI_Misbahudin.html) ([kode](assets/cv/src/Demo_Lamaran_Corporate_Data_BI_Misbahudin.html), `DEMO-001`) | [`Demo_Lamaran_Modern_FullStack_Misbahudin.html`](https://misbahudin98.github.io/assets/cv/src/Demo_Lamaran_Modern_FullStack_Misbahudin.html) ([kode](assets/cv/src/Demo_Lamaran_Modern_FullStack_Misbahudin.html), `DEMO-002`) | Paket 2 halaman A4 (Surat Lamaran tanpa TTD + CV) | Dapat diklik langsung di kolom **Berkas PDF** pada mode demo GitHub Pages [`tracker/`](https://misbahudin98.github.io/tracker/) |

#### E. Master Prompt `@lamaran` v3.1 Aman Model Ringan (Cross-Model Deterministic Pipeline: Pro / Hydrogen Low / Gemini Flash 3.8 Safe)

Gunakan template terstruktur ini saat mengeksekusi lamaran kerja pada model ringan (*low-reasoning* seperti **Hydrogen Low** dan **Gemini Flash 3.8**) maupun model besar agar hasilnya **100% identik, bebas luput membaca teks footer poster, bebas kebocoran lokasi, aman dual-channel Email+WA, mendukung format Surat Lamaran `corporate` (PT/RS/BUMN/Yayasan) vs `modern` secara otomatis, bebas jejak AI, dan otomatis lolos `audit-redaksi.ps1`**:

```xml
@lamaran
<role>
Career Application Slot Extractor & Deterministic Compiler Runner.
</role>

<ssot_tools>
- Poster OCR Inspector: .agents/skills/job-application-tracker/scripts/inspect-poster.ps1
- Deterministic Compiler: .agents/skills/job-application-tracker/scripts/compile-lamaran.ps1
- Track Facts SSoT: .agents/skills/job-application-tracker/references/track_banks.json
- Auditor: .agents/skills/job-application-tracker/scripts/audit-redaksi.ps1
</ssot_tools>

<job_input>
[Tempel URL lowongan / path gambar poster / teks lowongan di sini]
</job_input>

<step_1_inspect_input>
Jika input berupa gambar poster, WAJIB jalankan dahulu di PowerShell:
powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/inspect-poster.ps1" -ImagePath "<PATH_GAMBAR>"
Gunakan hasil JSON (`full_text`, `footer_text`, `detected_emails`, `detected_phones_body`, `wa_aggregator_warning`, `recommended_wa_mode`).
Jika `wa_aggregator_warning == true`, nomor di footer adalah admin portal loker (BUKAN HRD) -> WAJIB `wa_mode: "WA-MODE-3"` dan `target_whatsapp: ""`.
</step_1_inspect_input>

<step_2_extract_atomic_json>
Ekstrak HANYA JSON slot atomik (dilarang menulis HTML atau pesan panjang secara manual):
- `company`, `position`, `location` (hanya kota/area wilayah, JANGAN isi `"Kerja di lokasi"` atau `"WFO"`), `placement` (area kerja/mode kerja seperti `WFO Malang`), `source`, `target_email`, `target_whatsapp`, `target_whatsapp_name`, `primary_channel`
- `track` (IF-THEN: Data/BI/SQL/ETL/Monitoring -> TRACK-B | Programmer/Developer/Laravel -> TRACK-D | IT Support/MikroTik -> TRACK-C | Admin/Keuangan/Kasir/Produksi -> TRACK-A)
- `wa_mode` (IF `target_email != ""` AND `target_whatsapp != ""` -> WAJIB `WA-MODE-2` | ELSE IF `target_whatsapp == ""` -> `WA-MODE-3` | ELSE `WA-MODE-1` / `WA-MODE-2`)
- `jd_keywords` (array 3 hard-skill/kualifikasi utama dari lowongan)
- `jd_core_need` (1 frasa 4-8 kata kebutuhan inti lowongan)
- `company_context_hook` (opsional, 1 frasa 8-16 kata konteks industri/operasional perusahaan; kosongkan jika tidak spesifik)
- `letter_style` (`"auto"` default — otomatis `"corporate"` untuk PT/CV/RS/Yayasan/BUMN/Sekolah atau jika syarat memuat Ijazah/Transkrip; `"modern"` untuk startup/tech)
- `salary_range`, `work_days`, `work_hours`, `benefits` (array), `required_docs` (array), `filename_rule`, `qualifications_note`
</step_2_extract_atomic_json>

<step_3_compile_and_verify>
1. Simpan JSON slot sementara atau kirim langsung via `-SpecPath` ke `compile-lamaran.ps1`:
   powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/compile-lamaran.ps1" -SpecPath "<TEMP_SPEC_JSON>" -DocType combined
   (Skrip otomatis menyaring lokasi/penempatan, mengunci `Dual-Channel WA Guard`, membangun HTML A4 dari `track_banks.json`, menyusun 5 pesan unik tanpa copy-paste, memperbarui `tracker/applications.json` tanpa duplikasi, dan menjalankan `audit-redaksi.ps1` hingga STATUS: PASS).
2. Hapus file spec sementara jika dibuat di scratch/temp.
3. Tampilkan ringkasan ID (`APP-XXX`), `track`, `wa_mode`, 3 `jd_keywords`, path HTML, serta redaksi Email, WA, dan Glints dari `tracker/applications.json`.
</step_3_compile_and_verify>
```

#### F. Scheduler Pengiriman Lamaran (Email Otomatis & WA Semi-Otomatis Aman)

- **Di Dasbor Web ([`tracker/index.html`](tracker/index.html)):** Anda dapat mengisi kolom **`Jadwal Kirim`** (tersedia tombol cepat **`Besok 08.30`**). Dasbor akan menampilkan *badge* jadwal, *banner* pengingat saat jatuh tempo, serta tombol **`.ics` (Kalender)** untuk pengingat di Google Calendar / Outlook. Khusus **WhatsApp**, pengiriman tetap 1-klik semi-otomatis agar nomor WA pribadi 100% aman dari risiko blokir/ToS WhatsApp.
- **Auto-Send Email SMTP Lokal ([`tracker/send_scheduled_email.py`](tracker/send_scheduled_email.py)):**
  1. Salin `tracker/smtp.env.example` menjadi `tracker/.env` (sudah dilindungi `.gitignore`), lalu isi *App Password* Gmail/SMTP Anda.
  2. Uji tanpa mengirim (*dry-run* aman):
     ```powershell
     python tracker/send_scheduled_email.py --dry-run
     ```
  3. Kirim email yang sudah jatuh tempo (`status: "Siap Kirim"` dan `scheduled_at <= sekarang`), sekaligus update status otomatis ke `Terkirim`:
     ```powershell
     python tracker/send_scheduled_email.py --send
     ```
  *(Dapat dijalankan otomatis tiap 15 menit via Windows Task Scheduler.)*

---

### 5. Panduan Menambahkan Skill Baru (MECE Checklist)

Jika Anda ingin menambahkan keahlian baru (misalnya: `seo-architect` atau `security-architect`), ikuti protokol berikut:
1. Buat folder baru di `.agents/skills/<nama-skill>/`.
2. Sediakan berkas wajib `SKILL.md` dengan YAML frontmatter ringkas (< 50 kata).
3. Daftarkan tag pemicu unik berawalan `@` yang belum pernah dipakai.
4. Buat subfolder `references/`, `examples/`, dan `scripts/`.
5. Daftarkan invarian di matriks [`.agents/rules/skill_governance.md`](.agents/rules/skill_governance.md).
6. Jalankan skrip verifikasi otomatis untuk memastikan skor kelayakan minimal 90/100:
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".agents/skills/prompt-architect/scripts/audit-skills.ps1"
   ```

---

## 📁 Struktur Repositori

```text
misbahudin-portfolio/
├── .agents/
│   ├── rules/                               # Invarian & Konstitusi Agen (Always-On)
│   │   ├── deterministic_redaksi_invariants.md # Standar HTML-Only & Keseragaman Redaksi Lintas Model
│   │   ├── lamaran_trigger.md               # Protokol reaktif @lamaran/@apply, TTD & JSON
│   │   ├── portfolio_invariants.md          # Invarian ATS, GSAP 60fps, Bahasa Lugas & WCAG 2.2 AA
│   │   ├── portfolio_trigger.md             # Protokol reaktif @portfolio
│   │   ├── professional_language_invariants.md # Standar Bahasa Baku EYD V & Anti-Kasual
│   │   ├── prompt_architect_trigger.md      # Protokol reaktif @prompt
│   │   └── skill_governance.md              # Konstitusi MECE & Anti-Overlap Skill
│   └── skills/                              # Runbook & Prosedur Keahlian (On-Demand)
│       ├── job-application-tracker/         # Keahlian Olah Lowongan, Pesan Humanis & HTML Siap Cetak
│       │   ├── SKILL.md
│       │   ├── references/application_schema_and_tones.md
│       │   ├── references/redaksi_blueprints_and_html_templates.md
│       │   ├── references/track_banks.json
│       │   ├── scripts/inspect-poster.ps1
│       │   ├── scripts/compile-lamaran.ps1
│       │   └── scripts/audit-redaksi.ps1
│       ├── portfolio-architect/             # Keahlian Desain & Kualitas Portofolio
│       │   ├── SKILL.md
│       │   ├── examples/
│       │   ├── references/
│       │   └── scripts/audit-portfolio.ps1
│       └── prompt-architect/                # Keahlian Rekayasa Prompt & Tata Kelola
│           ├── SKILL.md
│           ├── examples/
│           ├── references/skill_governance_rubric.md
│           ├── scripts/audit-skills.ps1
│           └── scripts/audit-prompt.ps1
├── assets/                                  # Aset Gambar, Foto, TTD & Dokumen CV
│   ├── ttd_cropped.png                      # Tanda tangan transparan otomatis untuk Surat Lamaran
│   └── cv/                                  # Hasil CV, Surat Lamaran, & berkas - tanpa sensitif.pdf
│       └── src/                             # Template & dokumen HTML siap cetak A4
│           ├── CV_Template_Data_BI_Misbahudin.html
│           ├── Surat_Lamaran_Template_Data_BI_Misbahudin.html
│           ├── Lamaran_Gabungan_Template_Data_BI_Misbahudin.html
│           ├── CV_Template_Admin_Misbahudin.html
│           ├── Surat_Lamaran_Template_Admin_Misbahudin.html
│           ├── CV_Template_Programmer_Misbahudin.html
│           ├── Surat_Lamaran_Template_Programmer_Misbahudin.html
│           ├── Demo_Lamaran_Corporate_Data_BI_Misbahudin.html
│           ├── Demo_Lamaran_Modern_FullStack_Misbahudin.html
│           └── Portofolio_Misbahudin_Terbaru.html
├── tracker/                                 # Website Dasbor Pencatatan & Pengiriman Lamaran Kerja
│   ├── index.html                           # Halaman Interaktif CRUD, Filter, Jadwal & 1-Klik Kirim WA/Email
│   ├── api.php                              # Backend PHP penyimpan otomatis ke applications.json
│   ├── applications.json                    # Database JSON seluruh riwayat lamaran (APP-001, dst.)
│   ├── send_scheduled_email.py              # Auto-send email terjadwal via SMTP lokal
│   └── smtp.env.example                     # Template konfigurasi SMTP lokal (.env dilindungi .gitignore)
├── learn/                                   # Modul Latihan Data & SQL Workbook Interaktif
├── design.md                                # SSoT Sistem Desain Warm Swiss Editorial & Motion
├── docs/                                    # Arsitektur ETL & Memori Master CV Lokal (SSoT)
│   ├── cv_memory_ssot.md                    # Memori CV Terkontrol Versi (Tanpa Data Sensitif)
│   └── etl_data_engineering_vs_data_analysis.md
├── index.html                               # Berkas Utama Web Portofolio 6 Babak & GSAP Engine
├── llms.txt                                 # AI & LLM Context Specification (llmstxt.org)
├── netlify.toml                             # Konfigurasi Build & Header Keamanan Netlify
├── deploy_netlify.py                        # Skrip Otomasi Deployment Netlify
└── README.md                                # Dokumentasi Proyek & Panduan Pengguna Awam
```

---

## 🧪 Verifikasi & Pengujian Otomatis

Jalankan pengujian kesehatan repositori langsung dari terminal:

```powershell
# 1. Audit Tata Kelola Seluruh Skill (MECE & Anti-Collision Check)
powershell -ExecutionPolicy Bypass -File ".agents/skills/prompt-architect/scripts/audit-skills.ps1"

# 2. Audit Kualitas Halaman Portofolio (ATS, GSAP, & DOM Check)
powershell -ExecutionPolicy Bypass -File ".agents/skills/portfolio-architect/scripts/audit-portfolio.ps1"

# 3. Audit Redaksi Lamaran, Anti-AI & HTML-Only (Template Data/BI, Admin & Tracker JSON)
powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "assets/cv/src/Lamaran_Gabungan_Template_Data_BI_Misbahudin.html" -DocType combined -AllowTemplatePlaceholders
powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "assets/cv/src/CV_Template_Admin_Misbahudin.html" -JsonPath "tracker/applications.json" -AllowTemplatePlaceholders
```

---

## 🌐 Panduan Deployment

Situs ini dikonfigurasi untuk rilis instan di platform **Netlify**:

```bash
# Menggunakan Netlify CLI
netlify deploy --prod --dir=.

# Atau menjalankan skrip otomasi Python lokal
python deploy_netlify.py
```

Header keamanan seperti `Content-Security-Policy`, `X-Frame-Options`, dan `X-Content-Type-Options` dikonfigurasi secara deklaratif di [`netlify.toml`](netlify.toml) dan [`_headers`](_headers).

---

**Misbahudin**  
*Full Stack Developer & Data Systems Engineer*  
GitHub: [@misbahudin98](https://github.com/misbahudin98) • LinkedIn: [misbahudin98](https://www.linkedin.com/in/misbahudin98/)
