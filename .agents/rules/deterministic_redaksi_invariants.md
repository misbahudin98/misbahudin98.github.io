# Deterministic Redaksi & HTML-Only Invariants (deterministic_redaksi_invariants.md)
> **Standar Kredibel Internasional:** Google XYZ Formula (Laszlo Bock), Harvard FAS Career Services, TheLadders 7.4-Second Eye-Tracking, Barbara Minto (*Pyramid Principle*), Jobscan/ResumeGo ATS Tailoring, ISO 24495-1 (*Plain Language*), dan EYD Edisi V.
> **Tujuan:** Menjamin keluaran CV, Surat Lamaran, dan Chat HRD (Email, WhatsApp, Glints, LinkedIn, Lainnya) berkonversi tinggi, seragam, hemat token, dan identik kualitasnya baik dijalankan oleh model High, Medium, maupun Low.
> **Acuan Fakta & Bahasa:** `docs/cv_memory_ssot.md` dan `.agents/rules/professional_language_invariants.md`.

---

## 1. INVARIANT 1 — HTML-ONLY OUTPUT (LARANGAN GENERATE PDF/DOCX)

1. **Output Wajib `.html` Mandiri Siap Cetak A4:**
   - Seluruh dokumen CV dan Surat Lamaran wajib dibuat hanya dalam format `.html` di folder `assets/cv/src/`.
2. **Larangan Mutlak Pembuatan PDF/DOCX Otomatis:**
   - **DILARANG** meng-generate file `.pdf` atau `.docx`.
   - **DILARANG** menjalankan Chrome/Edge headless (`--print-to-pdf`), Playwright, Puppeteer, WeasyPrint, ReportLab, FPDF, `pypdf`, atau skrip penggabung PDF (kecuali pengguna secara eksplisit mengetik `"cetakkan/buatkan PDF sekarang"`).
   - Pengguna mencetak ke PDF sendiri lewat browser (`Ctrl+P` -> Save as PDF, Margins: None).
3. **Penamaan File Deterministik:**
   - **CV:** `assets/cv/src/CV_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html`
   - **Surat Lamaran** *(HANYA dibuat jika diminta pengguna atau disyaratkan lowongan)*: `assets/cv/src/Surat_Lamaran_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html`
   - **Gabungan 2 Halaman A4 (Surat Lamaran + CV):** `assets/cv/src/Lamaran_Gabungan_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html` (memakai **Kerangka #3** dengan `.page-break`).

---

## 2. INVARIANT 2 — TRACK CLASSIFIER & 4-SLOT JD KEYWORD MIRRORING

### A. Pilih Tepat 1 Track (Anti-Overqualified)
Sebelum menulis satu kata pun, pilih **tepat 1 jalur (`TRACK`)** sesuai jabatan target:

| Track | Target Jabatan / Bidang | Fokus Wajib & Kata Kunci Inti | Larangan Penonjolan |
| :--- | :--- | :--- | :--- |
| **`TRACK-A`** | Admin, Operasional, Keuangan, Staff Produksi, Kasir, Gudang | Microsoft Excel, Pembukuan Kas, Pengarsipan Fisik/Digital, SOP, Ketelitian Data & Tenggat | **Dilarang** menonjolkan Laravel, Svelte, OAuth 2.0, PHPUnit, atau Little's Law |
| **`TRACK-B`** | Data Analyst, Business Intelligence (BI), Reporting Analyst, Data Entry, Database, Admin Monitoring, Rekonsiliasi | Dashboard KPI Excel (Star Schema 5-Tab, Rp 742.600.000, 91,7% valid), ETL 12.117 Data (0% data loss), MySQL (3NF), SQL, Validasi 100%, Business Intelligence & Statistika Terapan | Jangan menonjolkan CSS/GSAP atau perbaikan hardware PC |
| **`TRACK-C`** | IT Support, Staf IT, Operator Sekolah, Jaringan | MikroTik QoS (300–400 Mbps, 60+ user), Perawatan PC Celeron 4GB, LAN Printer Sharing, Dapodik/e-Ijazah/ANBK 100% | Jangan menonjolkan detail akuntansi escrow pajak atau UI/GSAP |
| **`TRACK-D`** | Full Stack, Backend, Programmer, Web, Systems Engineer | Laravel 13 Sanctum/Passport, Svelte 5 Runes, MySQL 3NF, 250+ PHPUnit Tests (121 tests / 1.148 assertions), Optimasi Error 1040 (`L <= 0.16`), SIM Notaris & PPAT, SIM-PQTM | Jangan menonjolkan tugas kasir/produksi non-teknis |

### B. Ekstraksi Wajib 4 Slot Kata Kunci Lowongan (Jobscan/ATS Mirroring)
Ekstrak tepat 4 slot atomik dari iklan/JD lowongan sebelum mengisi template:
1. `{{POSISI_EXACT_JD}}`: Nama jabatan persis seperti tertulis di lowongan (wajib masuk ke `.hl` CV, Perihal Surat, Subjek Email, dan kalimat pembuka Chat).
2. `{{JD_KW_1}}`, `{{JD_KW_2}}`, `{{JD_KW_3}}`: 3 kata kunci hard-skill/tugas utama dari lowongan (sisipkan di posisi **paling kiri** `Keahlian Utama` dan secara organik di `Ringkasan Profesional`).
3. `{{KEBUTUHAN_UTAMA_JD}}`: 1 frasa singkat (4–8 kata) tentang masalah/tugas harian inti yang dicari perusahaan (sisipkan ke Paragraf 2 Surat Lamaran & Email).
4. **Filter Hard-Skill Otomatis:** Pada kategori keahlian teknis (`TRACK-B/C/D`), `compile-lamaran.ps1` otomatis menyaring kata sifat murni (`teliti`, `disiplin`, `kerja tim`) dari slot `{{JD_KW_1_3}}` agar tidak terlihat seperti *keyword stuffing*.
5. **Kolokasi Alami & Konteks Perusahaan:** Pembuka Email memakai `email_hook` per track (menghindari kolokasi janggal seperti `"menjaga migrasi"`), dan mendukung slot opsional `company_context_hook` (10–18 kata konteks industri perusahaan).

---

## 3. INVARIANT 3 — CONTRACT LOCK: CV HTML (1 HALAMAN A4)

1. **Kunci CSS & Struktur HTML:**
   - Salin persis kerangka HTML/CSS dari `.agents/skills/job-application-tracker/references/redaksi_blueprints_and_html_templates.md` tanpa mengubah `padding:1.1cm 1.5cm`, `font-family:"Segoe UI",Calibri,Arial,"Liberation Sans",Helvetica,sans-serif`, `font-size:9.3pt`, `line-height:1.27`, `font-variant-numeric:tabular-nums`, `print-color-adjust:exact`, palet warna (`#0F172A`, `#1E3A8A`, `#1F2937`, `#CBD5E1`), `li{text-align:left;margin-bottom:1.5px}` (mencegah celah spasi melebar pada cetakan bullet), maupun `.c span{display:inline-block;white-space:nowrap}`.
2. **Urutan Tepat 6 Seksi (Wajib & Tetap):**
   1. **Header:** `Misbahudin, S.Tr.Kom.`, `.hl` (`{{POSISI_EXACT_JD}} | {{2–3 Kata Kunci Track}}`), 2 baris kontak utuh (`https://misbahudin98.github.io/` dan LinkedIn; tambah baris/item GitHub khusus `TRACK-D`).
   2. **`Ringkasan Profesional`:** **tepat 1 paragraf (2–3 kalimat, 45–65 kata)**; wajib menyebut `D4 / Sarjana Terapan (Setara S1) Teknik Informatika Politeknik Negeri Malang`, `pengalaman 4+ tahun`, `{{JD_KW_1..2}}`, dan minimal 2 bukti angka SSoT; **tanpa kata ganti `"saya"`**.
   3. **`Keahlian Utama`:** **tepat 3 bullet** (`<li><b>Kategori:</b> daftar keahlian</li>`, maks 22 kata/bullet; taruh kata kunci JD paling relevan di posisi paling kiri).
   4. **`Pengalaman Kerja` (Anggaran Tepat 8 Bullet Total, Kronologis Mundur `1 -> 2 -> 3`):**
      - `TRACK-A`, `TRACK-B`, `TRACK-C`: **2 bullet** (#1 Freelance `Sep 2026–Sekarang`) + **3 bullet** (#2 SMKS Taruna Bhakti `Jul 2025–Jul 2026`) + **3 bullet** (#3 Ar-Rohmah Putri IBS `Jun 2021–Jan 2025`) = **8 bullet**.
      - `TRACK-D`: **3 bullet** (#1 Freelance) + **2 bullet** (#2 SMKS Taruna Bhakti) + **3 bullet** (#3 Ar-Rohmah Putri IBS) = **8 bullet**.
      - **Formula Wajib Google XYZ:** `<li><b>Sub-Label (2-3 kata):</b> [Kata Kerja Aksi Kuat] + [Hasil/Metrik Terukur X] + [Alat/Metode Y] + [Dampak Z].</li>` (**15–26 kata** per bullet, batas keras maks **32 kata**).
   5. **`Proyek Pendukung`:** **tepat 1 paragraf (35–50 kata)** dari Track Bank + URL utuh tanpa titik di akhir.
   6. **`Pendidikan`:** 2 entri tetap (`Politeknik Negeri Malang – D4 / Sarjana Terapan (Setara S1) – Teknik Informatika (S.Tr.Kom.)` `2016 – 2020`, `IPK 3.32 / 4.00 | PKL di PT. DELIV TEHNOLOGI INDORAYA (Nilai A)` & `SMKN 2 Singosari – Teknik Komputer dan Jaringan` `2013 – 2016`).
3. **Quantified Proof Floor, Batas Kata & Larangan TTD:**
   - Wajib memuat minimal **4 metrik angka terukur** (`4+`, `100%`, `12.117`, `0%`, `60+`, `250+`, `Rp 742.600.000`, dll.).
   - Total kata isi CV: **400–560 kata** (batas keras **320–580 kata**) agar pas **1 halaman A4**.
   - **DILARANG** memasang gambar tanda tangan di halaman CV.

---

## 4. INVARIANT 4 — CONTRACT LOCK: SURAT LAMARAN HTML (1 HALAMAN A4 + TTD, EXECUTIVE LETTERHEAD)

1. **Kapan Dibuat:** HANYA dibuat jika diminta pengguna atau disyaratkan pada lowongan.
2. **Mode Gaya Surat (`-LetterStyle auto|corporate|modern`):**
   - **`corporate`** (otomatis jika nama instansi mengandung `PT/CV/RS/Yayasan/BUMN/Bank/Sekolah/Dinas/Universitas` atau `required_docs` memuat `Ijazah/Transkrip/KTP/SKCK`): memakai padding ringkas `1.2cm 1.85cm`, `9.6pt`, **Blok Identitas Diri sejajar titik dua (`.id-grid`: Nama, TTL, Pendidikan Setara S1, Domisili, Kontak — bebas NIK/SK)** + **2–3 Proof Bullets** + **Bullet Daftar Lampiran Dinamis (`.attach-list`)** dari `required_docs` (CV, Scan Ijazah Setara S1, Scan Transkrip IPK 3,32, Portofolio).
   - **`modern`** (Startup/Tech/Agensi tanpa syarat berkas fisik): memakai **Modern Executive Letterhead** (`padding:1.5cm 2cm`, `10.2pt`) tanpa blok biodata berulang.
3. **Kunci CSS & Slot Terstruktur (Value-First / Problem-Proof-Fit, 130–380 Kata):**
   - Gunakan **Kerangka #2** (atau **Kerangka #3** bila digabung dengan CV) dengan **Modern Executive Letterhead** (`border-left: 3px solid #1E3A8A`, `padding:1.5cm 2cm`, `10.2pt`, `line-height:1.38`, `font-variant-numeric:tabular-nums`).
   - **Alamat Tujuan & Sanitasi Lokasi/Penempatan:** Gunakan `Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}}` (dilarang `Kepada Yth.`). Field `location` hanya boleh berisi kota/alamat wilayah (dilarang mengisi mode kerja seperti `"Kerja di lokasi"`, `"WFO"`, `"Hybrid"`, atau `"Tidak dicantumkan"`). Jika kota tidak diketahui, gunakan `"di Tempat"` di Surat Lamaran dan kosongkan baris kota di Email. Frasa penempatan pada P3 (`di {{KOTA_PENEMPATAN}}`) disanitasi otomatis oleh `compile-lamaran.ps1` (mis. menjadi `"di lokasi kerja yang ditetapkan"` atau `"secara remote"` bila `placement` hanya berisi mode kerja).
   - **P1 — Value-First Hook (25–40 kata):** Langsung sebut posisi target (`{{POSISI_EXACT_JD}}`), perusahaan (`{{PERUSAHAAN}}`), pengalaman 4+ tahun, dan 1 bukti metrik paling relevan (`{{SATU_BUKTI_METRIK_TRACK}}`), tanpa boilerplate pembuka *"Melalui surat ini..."* atau daftar gelar kampus panjang.
   - **Blok Bukti Relevan (2–3 JD-Mapped Proof Bullets, 12–22 kata/bullet):** Poin terukur dari Track Bank dengan bold lead-in yang selaras dengan `{{JD_KW_1..3}}` dan langsung menjawab `{{KEBUTUHAN_UTAMA_JD}}`.
   - **P3 — Operational Fit & Flight-Risk Shield (30–45 kata):** Kepatuhan SOP, ketelitian kerja, kesiapan jadwal/penempatan di `{{KOTA_PENEMPATAN}}`, dan kalimat lampiran ringkas (`CV dan berkas pendukung`).
   - **P4 — Low-Friction Close (15–22 kata):** Penutup baku + kesiapan tes/wawancara (tanpa `"Besar harapan saya"`).
3. **Tanda Tangan:**
   - Wajib memuat `<img src="../../ttd_cropped.png" alt="Tanda tangan Misbahudin">` di atas `<b>Misbahudin, S.Tr.Kom.</b>` hanya pada halaman Surat Lamaran (tidak ada footer kontak duplikat karena sudah tercantum pada kop atas).

---

## 5. INVARIANT 5 — CONTRACT LOCK: CHAT / PESAN KE HRD (5 PLATFORM + FOLLOW-UP)

Seluruh pesan singkat **WAJIB dibuka dengan Value-Hook** (Jabatan + pengalaman 4+ tahun + 1 bukti metrik) agar langsung terlihat di pratinjau notifikasi ponsel, serta berbeda gaya dari Surat Lamaran (anti copy-paste):

| Saluran | Batas Kata | Struktur Wajib | Salam & Penutup Baku |
| :--- | :--- | :--- | :--- |
| **`email`** | **110–160 kata** | Subjek presisi + *Executive Cover Note* (Value-First, 2 bullet bukti ringkas, kesiapan + 3 tautan vertikal) | Buka: `Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}}` · `Dengan hormat,` · Tutup: `Hormat saya,\nMisbahudin, S.Tr.Kom.` |
| **`whatsapp`** | **50–80 kata** | **Tepat 3 paragraf pendek** (*mobile-first*, Value-Hook di P2 tanpa boilerplate gelar, `WA-MODE-1/2/3`; bila Email + WA keduanya ada -> wajib `WA-MODE-2` konfirmasi email) + `{{LINK_PORTOFOLIO_TRACK}}` | Buka: `{{SAPAAN_WAKTU}} Bapak/Ibu {{NAMA_ATAU_TIM_REKRUTMEN}}, mohon maaf mengganggu waktunya.` · Tutup: `Terima kasih atas waktu dan perhatian Bapak/Ibu.` |
| **`glints`** | **55–85 kata** | **Tepat 3 paragraf pendek** (sapaan lintas waktu, *recruiter pitch*, `{{LINK_PORTOFOLIO_TRACK}}`) | Buka: `Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}},` *(HARAM "Halo Kak" & "Selamat pagi/siang")* · Tutup kesiapan wawancara |
| **`linkedin`** | **45–75 kata** | **2–3 paragraf padat** (nada *peer-to-peer executive*, dampak + `{{LINK_PORTOFOLIO_TRACK}}`) | Buka: `Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}},` · Tutup ringkas sopan |
| **`other`** | **35–55 kata** | **Tepat 1 paragraf padat** (*elevator pitch* siap tempel) + `{{LINK_PORTOFOLIO_TRACK}}` | Ringkas langsung inti relevansi & tautan portofolio |
| **`follow_up`** | **40–60 kata** | **2 paragraf sopan (H+5/H+7)** tanpa nada memaksa + 1 pengingat nilai relevan | Buka: `Yth. Bapak/Ibu {{NAMA_ATAU_TIM_REKRUTMEN}},` · Tutup: kesiapan diskusi sesuai jadwal HRD |

---

## 6. INVARIANT 6 — 13 BINARY PRE-FLIGHT GATES (WAJIB PASS)

Sebelum menyerahkan hasil pada model High, Medium, maupun Low, seluruh 13 gerbang ini wajib **PASS** (khusus model ringan/Hydrogen-Low, ekstrak dulu 8 variabel atomik lalu salin verbatim dari Bank Fakta Track tanpa memparafrase):
1. `[ ]` Output dokumen hanya `.html` di `assets/cv/src/` (0 perintah/file `.pdf` atau `.docx`).
2. `[ ]` Urutan pengalaman kerja CV tepat `September 2026 -> Juli 2025 -> Juni 2021` dengan 8 bullet total (`2-3-3` untuk Track A/B/C; `3-2-3` untuk Track D).
3. `[ ]` Nol sapaan kasual & kata lisan (`Halo Kak, Kak, Min, pakai, lewat, kalau, HP, ya Bu/Pak, beres, ketemu, cek ulang, yg, dgn, utk, tdk`).
4. `[ ]` Nol klise AI (`passionate, synergy, semangat membara, individu dinamis, visioner, fast learner`) dan nol emoji.
5. `[ ]` Nol *negative framing* (`belum pernah, hal baru bagi saya, meskipun saya belum`).
6. `[ ]` Fakta Virtual Account ditulis sebagai otomatisasi format penomoran selaras nomor VA manual bank (**bukan** API/Payment Gateway).
7. `[ ]` Pendidikan memuat `Setara S1` dan tautan `https://misbahudin98.github.io/` tampil utuh tanpa terpotong dan tanpa titik di akhir URL kontak.
8. `[ ]` Nol data `NIK` maupun nomor/rincian `SK`.
9. `[ ]` Gambar `ttd_cropped.png` hanya ada di Surat Lamaran, tidak pernah di CV.
10. `[ ]` Lulus pemeriksaan skrip `.agents/skills/job-application-tracker/scripts/audit-redaksi.ps1`.
11. `[ ]` Nol placeholder tertinggal (`{{...}}` / `[...]`), minimal **4 angka metrik** di CV, dan setiap bullet CV <= **32 kata** (ideal 15–26 kata).
12. `[ ]` Nol klise pasif HRD (`bertanggung jawab atas/untuk`, `pekerja keras`, `berdedikasi tinggi`, `mampu bekerja di bawah tekanan`) serta nol pembuka *"Perkenalkan, nama saya..."* pada WA/Glints/LinkedIn.
13. `[ ]` **Zero AI Fingerprints:** Nol em-dash (`—`), nol frasa bocoran prompt/jargon AI/birokratis usang (`tanpa placeholder`, `Enterprise Vault`, `Little's Law`, `CWE-1236`, `berproteksi BOLA`, `guna`, `terbukti mengeksekusi`, `rekam jejak`, `menyelaraskan`, `komprehensif`, `holistik`, `berkontribusi maksimal`, `antusias`, `sinergi`, `Besar harapan saya`, `Kepada Yth.`, `Melalui surat ini, saya mengajukan/bermaksud`, `secara efektif dan efisien`, `dalam rangka`), maksimal 1 pasang kurung per kalimat, Email bukan salinan Surat Lamaran, dan batas kata `"serta"` (`<= 4` di CV, `<= 2` di Surat, `<= 1` di Chat).
14. `[ ]` **`WA-AGGREGATOR-GUARD` & `DUAL-CHANNEL-WA-GUARD`:** Nomor WA yang tertera di footer akun repost/portal loker (seperti `@lokermalang_`, `(admin)`) BUKAN kontak HRD perusahaan -> wajib `WA-MODE-3` dengan `target_whatsapp: ""`. Jika `target_email` dan `target_whatsapp` keduanya tersedia, wajib `WA-MODE-2` (konfirmasi pengiriman email tanpa klaim lampiran PDF di WA).
15. `[ ]` **Cross-Model Deterministic Pipeline:** Input poster gambar wajib diperiksa lewat `inspect-poster.ps1` (OCR footer 2x upscale) dan hasil HTML + 5 pesan JSON wajib dikompilasi melalui `compile-lamaran.ps1` (yang otomatis menjalankan sanitasi lokasi/penempatan dan `Dual-Channel Guard`) agar output identik di semua model (termasuk Hydrogen Low dan Gemini Flash 3.8).
