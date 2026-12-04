# Trigger Tag Protocol: @lamaran & @apply (lamaran_trigger.md)
> **Standard:** Antigravity Skill Tag Trigger Protocol & MECE Partitioning

---

## ATURAN REAKTIF & INVARIANT LAMARAN KERJA

Ketika pengguna menyertakan tag `@lamaran` atau `@apply` (atau meminta pencatatan, pesan lamaran multi-platform, maupun pembuatan berkas HTML CV/Surat Lamaran untuk ID/lowongan tertentu):

1. **Wajib Mengaktifkan Skill `job-application-tracker`**:
   - Ikuti prosedur di `.agents/skills/job-application-tracker/SKILL.md`, skema di `references/application_schema_and_tones.md`, serta template slot di `references/redaksi_blueprints_and_html_templates.md`.
   - Wajib mematuhi aturan bahasa baku profesional pada `.agents/rules/professional_language_invariants.md` dan standar keseragaman redaksi & HTML-only pada `.agents/rules/deterministic_redaksi_invariants.md`.
   - Rujuk profil fakta kandidat dari `docs/cv_memory_ssot.md` (urutan kronologis mundur `1 -> 2 -> 3`, tautan resmi `https://misbahudin98.github.io/`, keterangan `Setara S1`, fakta Virtual Account non-API, bebas NIK/SK).

2. **Perekaman Otomatis ke JSON (`tracker/applications.json`)**:
   - Setiap permintaan lamaran baru wajib direkam ke `tracker/applications.json` dengan ID berurutan (`APP-001`, `APP-002`, ...), termasuk aspek gaji (`salary_range`), **hari kerja (`work_days`)**, **jam kerja (`work_hours`)**, **penempatan (`placement`)**, **fasilitas/benefit yang didapatkan (`benefits`)**, serta **alamat email (`target_email`) dan nomor WhatsApp (`target_whatsapp`)** tujuan rekrutmen bila tercantum pada lowongan.
   - Simpan data lowongan terpisah per platform komunikasi dengan gaya bahasa humanis yang seragam sesuai Track (`TRACK-A`..`TRACK-D`): `email` (`subject` + `body`), `whatsapp`, `glints`, `linkedin`, dan `other`.

3. **Pemanggilan Ulang by ID, Kalibrasi Anti-AI & Anti-Bahasa Kasual**:
   - Jika pengguna menyebut ID (mis. `APP-001`) atau nama instansi, tampilkan format pesan siap kirim per platform sesuai catatan pada `tracker/applications.json`.
   - Hilangkan pola/klise AI dan pilih **1 Track** yang tepat agar tidak terkesan *overqualified* ketika targetnya posisi operasional/administrasi/pendidikan.
   - Seluruh saluran (termasuk **Glints** dan **WhatsApp**) wajib menggunakan bahasa profesional baku-hangat sesuai `.agents/rules/professional_language_invariants.md`, bebas sapaan *"Halo Kak"*, bebas kosakata lisan/kasual (*pakai, lewat, kalau, HP, ya Bu/Pak*), dan bebas *negative framing*.

4. **Pembuatan Berkas HTML Siap Cetak (HTML-Only, Hemat Token)**:
   - Buat **CV HTML** khusus lowongan di `assets/cv/src/CV_<Posisi>_<Perusahaan>.html` memakai kerangka HTML terkunci dari `references/redaksi_blueprints_and_html_templates.md`; tambahkan **Surat Lamaran HTML** (`assets/cv/src/Surat_Lamaran_<Posisi>_<Perusahaan>.html`) **hanya** jika diminta secara eksplisit oleh pengguna atau disyaratkan oleh lowongan.
   - **Tanda Tangan Surat Lamaran (`ttd_cropped.png`):** Khusus jika membuat **Surat Lamaran**, wajib mencantumkan `assets/ttd_cropped.png` tepat di atas nama `Misbahudin, S.Tr.Kom.`. Jangan cantumkan tanda tangan pada CV.
   - **Larangan Generate PDF/DOCX Otomatis:** Dilarang meng-generate `.pdf`/`.docx`, menjalankan headless browser cetak PDF, atau menggabung PDF secara otomatis. Pengguna mencetak `.html` ke PDF sendiri melalui browser (`Ctrl+P`).
   - Wajib jalankan verifikasi `powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "..."` sebelum selesai.

5. **Klasifikasi Peran Nomor WhatsApp & Sanitasi Lokasi (Deterministik / Hydrogen-Low Safe):**
   - Sebelum menyusun `messages.whatsapp`, wajib klasifikasikan nomor WA pada poster/tautan ke tepat 1 mode:
     - **`WA-MODE-1` (WA = Jalur Melamar Resmi Tanpa Email):** Nomor WA tertera di bagian *"Cara Melamar / Kirim CV / HRD"* dan **tidak ada `target_email`**. Gunakan template **Kirim Berkas (1 PDF gabungan)**.
     - **`WA-MODE-2` (Dual-Channel Email + WA, atau WA Info/CS/Admin):** Wajib digunakan apabila **`target_email` dan `target_whatsapp` keduanya tersedia** (termasuk bila keduanya tercantum di kotak cara melamar), atau bila WA bertanda *"Info / More Info / CS / Hubungi"*. **DILARANG** menulis *"bersama pesan ini saya kirimkan berkas"*; gunakan template **Konfirmasi Pengiriman Email** tanpa lampiran PDF.
     - **`WA-MODE-3` (Tidak Ada Nomor WA di Poster):** Kosongkan `target_whatsapp: ""` (dilarang mengarang nomor) dan isi `messages.whatsapp` dengan draf cadangan konfirmasi singkat.
     - **`WA-AGGREGATOR-GUARD` (Wajib untuk Poster Media Sosial):** Nomor WA yang terletak di footer akun repost/portal loker (mis. `@lokermalang_`, `(admin)`, `info loker`) BUKAN kontak HRD perusahaan. Wajib klasifikasikan sebagai `WA-MODE-3` (`target_whatsapp: ""`).
   - Jika poster mencantumkan nama narahubung WA (mis. `Ibu Siti` / `Bapak Andi`), simpan di `target_whatsapp_name` dan sapa langsung namanya pada baris pertama WA.
   - **Sanitasi `location` & `placement`:** Pisahkan mode kerja (`WFO`, `Hybrid`, `Remote`, `Kerja di lokasi`) dari nama kota/area. Jika kota tidak dicantumkan di lowongan, biarkan `location` kosong/isi kota yang jelas saja (jangan memasukkan `"Kerja di lokasi"` ke `location`), dan `compile-lamaran.ps1` akan memformat alamat Surat Lamaran (`di Tempat` jika kosong) serta frasa penempatan P3 secara aman.

6. **Pipeline Deterministik Lintas Model (Pro / Hydrogen Low / Gemini Flash 3.8 Safe):**
   - Jika input berupa **gambar poster lowongan**, wajib jalankan terlebih dahulu:
     `powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/inspect-poster.ps1" -ImagePath "<PATH_GAMBAR>"`
     untuk membaca teks kecil di zona footer bawah dan mendeteksi `wa_aggregator_warning`.
   - Ekstrak slot atomik JSON lalu kompilasi dokumen HTML & entri `tracker/applications.json` secara deterministik via:
     `powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/compile-lamaran.ps1" -SpecPath "<PATH_SPEC_JSON>"`
     (jangan menulis HTML manual agar hasil 100% identik di semua model).
