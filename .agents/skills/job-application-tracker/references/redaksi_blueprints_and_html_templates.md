# Blueprint Redaksi Seragam & Kerangka HTML Terkunci (Human-Natural + High/Medium/Low Safe)

> **Prinsip:** Model tidak perlu mengarang struktur, bullet pengalaman, atau gaya bahasa dari nol. Pilih **1 Track (`TRACK-A` s/d `TRACK-D`)**, ekstrak **4 slot kata kunci JD** (`POSISI_EXACT_JD`, `JD_KW_1..3`, `KEBUTUHAN_UTAMA_JD`), salin kerangka HTML & bullet Google XYZ dari Bank Fakta di bawah ini, lalu uji dengan `audit-redaksi.ps1`.

---

## 0. PRINSIP KONVERSI HRD INTERNASIONAL (YANG DIKUNCI KE DALAM SLOT)

1. **TheLadders 7.4-Second Eye-Tracking:** HRD memindai nama, `.hl` headline, 2–3 kata kunci teratas, dan judul jabatan terbaru dalam 7,4 detik pertama. `{{POSISI_EXACT_JD}}` wajib berada di `.hl` dan `{{JD_KW_1..3}}` di posisi paling kiri `Keahlian Utama`.
2. **Google XYZ Formula (Laszlo Bock):** Setiap bullet pengalaman wajib berpola **Hasil Terukur (X) + Alat/Metode (Y) + Dampak Operasional (Z)** sepanjang **15–26 kata** dengan perataan rata kiri (`text-align:left`) agar bebas celah spasi melebar.
3. **Barbara Minto Pyramid Principle (Human-Balanced):** Paragraf pertama Surat Lamaran, Email, WhatsApp, Glints, dan LinkedIn langsung menyampaikan identitas ringkas + pengalaman 4 tahun + 1 fakta konkret secara wajar (bukan gaya iklan AI).
4. **Jobscan / ResumeGo ATS Mirroring:** Memasukkan nama jabatan persis dari iklan (`{{POSISI_EXACT_JD}}`) + 3 kata kunci hard-skill verbatim (`{{JD_KW_1..3}}`) meningkatkan kecocokan parser ATS tanpa *keyword stuffing*.
5. **Anti-Flight-Risk Shield (Khusus `TRACK-A` & Operasional):** Paragraf 3 Surat Lamaran & `Ringkasan Profesional` menegaskan **komitmen bekerja penuh waktu jangka panjang** dan kepatuhan SOP.
6. **Zero AI Fingerprints & Low-Friction CTA:** Nol em-dash (`—`), nol jargon bocoran prompt/AI/birokratis usang (`tanpa placeholder`, `Enterprise Vault`, `Little's Law`, `CWE-1236`, `berproteksi BOLA`, `guna`, `terbukti mengeksekusi`, `rekam jejak`, `menyelaraskan`, `ekosistem`, `komprehensif`, `Kepada Yth.`, `Melalui surat ini, saya mengajukan/bermaksud`, `secara efektif dan efisien`, `dalam rangka`), batas kata `"serta"` (`<= 4` CV / `<= 2` Surat / `<= 1` Chat), maksimal 1 pasang tanda kurung per kalimat, dan penutup kesiapan mengikuti jadwal tes/wawancara HRD.
7. **Cultivated Culture Value-First Opening & Channel Differentiation (Anti Copy-Paste):** Kalimat pertama Surat Lamaran langsung menyebut posisi target, pengalaman 4+ tahun, dan 1 bukti terukur tanpa boilerplate *"Melalui surat ini..."* atau daftar kampus panjang. Isi **Email** wajib berupa *executive cover note* ringkas (110–160 kata) yang **berbeda redaksi** dari Surat Lamaran, bukan salinan identik.
8. **Time-Agnostic Greeting & Track-Specific Portfolio Routing:** Email, Surat Lamaran, Glints, dan LinkedIn wajib memakai sapaan formal lintas waktu (`Yth. Bapak/Ibu...` / `Dengan hormat,`), dilarang menulis literal `Selamat pagi/siang`. Khusus WhatsApp gunakan `{{SAPAAN_WAKTU}}` (otomatis disesuaikan jam kirim oleh `tracker/index.html`). Tautan `{{LINK_PORTOFOLIO_TRACK}}` diarahkan ke `https://misbahudin98.github.io/#studi-kasus-excel` untuk `TRACK-A` (Admin/Excel) & `TRACK-B` (Data), dan `https://misbahudin98.github.io/` untuk `TRACK-C` (IT Support) & `TRACK-D` (Developer).

---

## 1. KERANGKA HTML TERKUNCI #1: CV (1 HALAMAN A4)

Simpan ke `assets/cv/src/CV_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html`. **DILARANG** mengubah CSS, urutan 6 seksi, atau menyematkan tanda tangan.
- **Anggaran Bullet Pengalaman:** Total selalu **8 bullet** (`2-3-3` untuk `TRACK-A/B/C`; `3-2-3` untuk `TRACK-D`).

```html
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>CV Misbahudin - {{POSISI_EXACT_JD}} ({{PERUSAHAAN}})</title>
<style>
@page{size:A4;margin:0}
*{box-sizing:border-box}
body{margin:0;padding:1.1cm 1.5cm;font-family:"Segoe UI",Calibri,Arial,"Liberation Sans",Helvetica,sans-serif;font-size:9.3pt;line-height:1.27;color:#1F2937;font-variant-numeric:tabular-nums;-webkit-print-color-adjust:exact;print-color-adjust:exact}
.hd{border-left:3px solid #1E3A8A;padding-left:10px;margin-bottom:6px}
h1{font-size:17pt;margin:0;color:#0F172A;letter-spacing:.4px}
.hl{font-size:10.8pt;font-weight:600;color:#1E3A8A;margin:2px 0 4px}
.c{margin:0}.c span{display:inline-block;white-space:nowrap}
h2{font-size:10.2pt;text-transform:uppercase;color:#1E3A8A;border-bottom:1px solid #CBD5E1;margin:8.5px 0 4px;padding-bottom:1px;letter-spacing:.3px}
p{margin:0;text-align:justify}
.r{display:flex;justify-content:space-between;font-weight:700;margin-top:5px}
.r span:last-child{font-weight:400;white-space:nowrap}
ul{margin:2px 0 0;padding-left:15px}li{text-align:left;margin-bottom:1.5px}
</style></head><body>
<div class="hd">
<h1>Misbahudin, S.Tr.Kom.</h1>
<div class="hl">{{POSISI_EXACT_JD}} | {{TRACK_HEADLINE_SUFFIX}}</div>
<p class="c"><span>Kab. Malang, Jawa Timur, 65162</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span></p>
<p class="c"><span>Portofolio: {{LINK_PORTOFOLIO_TRACK}}</span> | <span>LinkedIn: https://www.linkedin.com/in/misbahudin98</span>{{OPSIONAL_GITHUB_UNTUK_TRACK_D}}</p>
</div>

<h2>Ringkasan Profesional</h2>
<p>{{RINGKASAN_45_65_KATA}}</p>

<h2>Keahlian Utama</h2>
<ul>
<li><b>{{SKILL_KAT_1}}:</b> {{JD_KW_1_3_DAN_SKILL_1}}</li>
<li><b>{{SKILL_KAT_2}}:</b> {{SKILL_ISI_2}}</li>
<li><b>{{SKILL_KAT_3}}:</b> {{SKILL_ISI_3}}</li>
</ul>

<h2>Pengalaman Kerja</h2>
<div class="r"><span>{{JABATAN_1}} | Freelance</span><span>Remote / Malang | September 2026 – Sekarang</span></div>
<ul>
<!-- 2 bullet untuk TRACK-A/B/C; 3 bullet untuk TRACK-D -->
{{EXP_1_BULLETS}}
</ul>
<div class="r"><span>{{JABATAN_2}} | SMKS Taruna Bhakti Malang</span><span>Malang | Juli 2025 – Juli 2026</span></div>
<ul>
<!-- 3 bullet untuk TRACK-A/B/C; 2 bullet untuk TRACK-D -->
{{EXP_2_BULLETS}}
</ul>
<div class="r"><span>{{JABATAN_3}} | Ar-Rohmah Putri Islamic Boarding School</span><span>Malang | Juni 2021 – Januari 2025</span></div>
<ul>
<!-- 3 bullet untuk semua Track -->
{{EXP_3_BULLETS}}
</ul>

<h2>{{JUDUL_PROYEK_PENDUKUNG}}</h2>
<p>{{PROYEK_PENDUKUNG_35_50_KATA}}</p>

<h2>Pendidikan</h2>
<div class="r"><span>Politeknik Negeri Malang – D4 / Sarjana Terapan (Setara S1) – Teknik Informatika (S.Tr.Kom.)</span><span>2016 – 2020</span></div>
<p>IPK 3.32 / 4.00 | PKL di PT. DELIV TEHNOLOGI INDORAYA (Nilai A)</p>
<div class="r"><span>SMKN 2 Singosari – Teknik Komputer dan Jaringan</span><span>2013 – 2016</span></div>
</body></html>
```

> **Catatan `{{OPSIONAL_GITHUB_UNTUK_TRACK_D}}`:** Untuk `TRACK-D`, isi ` | <span>GitHub: https://github.com/misbahudin98</span>`. Untuk `TRACK-A`, `TRACK-B`, `TRACK-C`, kosongkan agar tetap 2 baris bersih.

---

## 2. KERANGKA HTML TERKUNCI #2: SURAT LAMARAN (1 HALAMAN A4 + TTD, EXECUTIVE LETTERHEAD)

Desain standar internasional (*Harvard FAS / Cultivated Culture / TheLadders 7.4s*): **Matching Letterhead Header** selaras dengan CV + **Value-First Opener** + **2–3 Scannable Proof Bullets** (menggantikan tembok paragraf yang membosankan). Simpan ke `assets/cv/src/Surat_Lamaran_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html`.

```html
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>Surat Lamaran - {{POSISI_EXACT_JD}} ({{PERUSAHAAN}})</title>
<style>
@page{size:A4;margin:0}
*{box-sizing:border-box}
body{margin:0;padding:1.5cm 2cm;font-family:"Segoe UI",Calibri,Arial,"Liberation Sans",Helvetica,sans-serif;font-size:10.2pt;line-height:1.38;color:#1F2937;font-variant-numeric:tabular-nums;-webkit-print-color-adjust:exact;print-color-adjust:exact}
.lh{border-left:3px solid #1E3A8A;padding-left:10px;border-bottom:1px solid #CBD5E1;padding-bottom:8px;margin-bottom:14px}
.lh h1{font-size:15.5pt;margin:0;color:#0F172A;letter-spacing:.3px}
.lh .hl{font-size:10pt;font-weight:600;color:#1E3A8A;margin:2px 0 3px}
.lh .c{margin:0;font-size:9pt;color:#334155;text-align:left}.lh .c span{display:inline-block;white-space:nowrap}
p{margin:0 0 9px;text-align:justify}
.meta{color:#475569;font-size:9.5pt;margin-bottom:10px}
.subj{color:#0F172A;font-weight:700;border-bottom:1px solid #E2E8F0;padding-bottom:4px;margin-bottom:12px}
ul{margin:4px 0 10px;padding-left:18px}
li{text-align:left;margin-bottom:4px}
.sig{margin-left:55%;margin-top:14px}
.sig img{height:50px;width:auto;object-fit:contain;display:block;mix-blend-mode:multiply}
</style></head><body>
<div class="lh">
  <h1>Misbahudin, S.Tr.Kom.</h1>
  <div class="hl">{{POSISI_EXACT_JD}} | {{TRACK_HEADLINE_SUFFIX}}</div>
  <p class="c"><span>Kab. Malang, Jawa Timur</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span> | <span>Portofolio: {{LINK_PORTOFOLIO_TRACK}}</span></p>
</div>
<p class="meta">Malang, {{TANGGAL_SURAT}}</p>
<p>Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}}<br>{{KOTA_PERUSAHAAN}}</p>
<p class="subj">Perihal: Lamaran {{POSISI_EXACT_JD}} - Misbahudin, S.Tr.Kom.</p>
<p>Dengan hormat,</p>
<p>Melihat kebutuhan posisi {{POSISI_EXACT_JD}} di {{PERUSAHAAN}} melalui {{SUMBER_INFO}}, saya mengajukan diri dengan bekal 4+ tahun pengalaman {{BIDANG_TRACK}} dan bukti nyata {{SATU_BUKTI_METRIK_TRACK}}.</p>
<p>Berikut pengalaman kerja saya yang langsung relevan dengan kebutuhan {{KEBUTUHAN_UTAMA_JD}}:</p>
<ul>
{{BUKTI_BULLET_SURAT}}
</ul>
<p>{{PARAGRAF_3_SOP_FLIGHT_RISK_SHIELD_LAMPIRAN_30_45_KATA}}</p>
<p>Terima kasih atas waktu Bapak/Ibu. Saya siap mengikuti tahapan tes maupun wawancara sesuai jadwal yang ditentukan.</p>
<div class="sig"><p style="margin-bottom:4px">Hormat saya,</p>
<img src="../../ttd_cropped.png" alt="Tanda tangan Misbahudin">
<p style="margin:0"><b>Misbahudin, S.Tr.Kom.</b></p></div>
</body></html>
```

---

## 2B. KERANGKA HTML TERKUNCI #3: GABUNGAN 2 HALAMAN A4 (SURAT LAMARAN + CV ATS)

Gunakan kerangka ini jika pengguna meminta **1 file HTML gabungan** di `assets/cv/src/Lamaran_Gabungan_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html`. Salin CSS & struktur persis tanpa mengubah `.page-break` maupun penempatan `ttd_cropped.png` (hanya di Halaman 1).

```html
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>Lamaran Gabungan - {{POSISI_EXACT_JD}} ({{PERUSAHAAN}})</title>
<style>
@page{size:A4;margin:0}
*{box-sizing:border-box}
body{margin:0;font-family:"Segoe UI",Calibri,Arial,"Liberation Sans",Helvetica,sans-serif;color:#1F2937;font-variant-numeric:tabular-nums;-webkit-print-color-adjust:exact;print-color-adjust:exact}
.page-break{page-break-after:always;break-after:page}
/* Halaman 1: Surat Lamaran */
.cover-letter-page{padding:1.5cm 2cm;font-size:10.2pt;line-height:1.38}
.lh{border-left:3px solid #1E3A8A;padding-left:10px;border-bottom:1px solid #CBD5E1;padding-bottom:8px;margin-bottom:14px}
.lh h1{font-size:15.5pt;margin:0;color:#0F172A;letter-spacing:.3px}
.lh .hl{font-size:10pt;font-weight:600;color:#1E3A8A;margin:2px 0 3px}
.lh .c{margin:0;font-size:9pt;color:#334155;text-align:left}.lh .c span{display:inline-block;white-space:nowrap}
.cover-letter-page p{margin:0 0 9px;text-align:justify}
.cover-letter-page .meta{color:#475569;font-size:9.5pt;margin-bottom:10px}
.cover-letter-page .subj{color:#0F172A;font-weight:700;border-bottom:1px solid #E2E8F0;padding-bottom:4px;margin-bottom:12px}
.cover-letter-page ul{margin:4px 0 10px;padding-left:18px}
.cover-letter-page li{text-align:left;margin-bottom:4px}
.sig{margin-left:55%;margin-top:14px}
.sig img{height:50px;width:auto;object-fit:contain;display:block;mix-blend-mode:multiply}
/* Halaman 2: CV ATS */
.cv-page{padding:1.1cm 1.5cm;font-size:9.3pt;line-height:1.27}
.cv-page .hd{border-left:3px solid #1E3A8A;padding-left:10px;margin-bottom:6px}
.cv-page h1{font-size:17pt;margin:0;color:#0F172A;letter-spacing:.4px}
.cv-page .hl{font-size:10.8pt;font-weight:600;color:#1E3A8A;margin:2px 0 4px}
.cv-page .c{margin:0;text-align:left}.cv-page .c span{display:inline-block;white-space:nowrap}
.cv-page h2{font-size:10.2pt;text-transform:uppercase;color:#1E3A8A;border-bottom:1px solid #CBD5E1;margin:8.5px 0 4px;padding-bottom:1px;letter-spacing:.3px}
.cv-page p{margin:0;text-align:justify}
.cv-page .r{display:flex;justify-content:space-between;font-weight:700;margin-top:5px}
.cv-page .r span:last-child{font-weight:400;white-space:nowrap}
.cv-page ul{margin:2px 0 0;padding-left:15px}.cv-page li{text-align:left;margin-bottom:1.5px}
</style></head><body>
<div class="cover-letter-page">
  <div class="lh">
    <h1>Misbahudin, S.Tr.Kom.</h1>
    <div class="hl">{{POSISI_EXACT_JD}} | {{TRACK_HEADLINE_SUFFIX}}</div>
    <p class="c"><span>Kab. Malang, Jawa Timur</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span> | <span>Portofolio: {{LINK_PORTOFOLIO_TRACK}}</span></p>
  </div>
  <p class="meta">Malang, {{TANGGAL_SURAT}}</p>
  <p>Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}}<br>{{KOTA_PERUSAHAAN}}</p>
  <p class="subj">Perihal: Lamaran {{POSISI_EXACT_JD}} - Misbahudin, S.Tr.Kom.</p>
  <p>Dengan hormat,</p>
  <p>Melihat kebutuhan posisi {{POSISI_EXACT_JD}} di {{PERUSAHAAN}} melalui {{SUMBER_INFO}}, saya mengajukan diri dengan bekal 4+ tahun pengalaman {{BIDANG_TRACK}} dan bukti nyata {{SATU_BUKTI_METRIK_TRACK}}.</p>
  <p>Berikut pengalaman kerja saya yang langsung relevan dengan kebutuhan {{KEBUTUHAN_UTAMA_JD}}:</p>
  <ul>
  {{BUKTI_BULLET_SURAT}}
  </ul>
  <p>{{PARAGRAF_3_SOP_FLIGHT_RISK_SHIELD_LAMPIRAN_30_45_KATA}}</p>
  <p>Terima kasih atas waktu Bapak/Ibu. Saya siap mengikuti tahapan tes maupun wawancara sesuai jadwal yang ditentukan.</p>
  <div class="sig"><p style="margin-bottom:4px">Hormat saya,</p>
  <img src="../../ttd_cropped.png" alt="Tanda tangan Misbahudin">
  <p style="margin:0"><b>Misbahudin, S.Tr.Kom.</b></p></div>
</div>
<div class="page-break"></div>
<div class="cv-page">
  <div class="hd">
    <h1>Misbahudin, S.Tr.Kom.</h1>
    <div class="hl">{{POSISI_EXACT_JD}} | {{TRACK_HEADLINE_SUFFIX}}</div>
    <p class="c"><span>Kab. Malang, Jawa Timur, 65162</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span></p>
    <p class="c"><span>Portofolio: {{LINK_PORTOFOLIO_TRACK}}</span> | <span>LinkedIn: https://www.linkedin.com/in/misbahudin98</span>{{OPSIONAL_GITHUB_UNTUK_TRACK_D}}</p>
  </div>
  <h2>Ringkasan Profesional</h2>
  <p>{{RINGKASAN_45_65_KATA}}</p>
  <h2>Keahlian Utama</h2>
  <ul>
    <li><b>{{SKILL_KAT_1}}:</b> {{JD_KW_1_3_DAN_SKILL_1}}</li>
    <li><b>{{SKILL_KAT_2}}:</b> {{SKILL_ISI_2}}</li>
    <li><b>{{SKILL_KAT_3}}:</b> {{SKILL_ISI_3}}</li>
  </ul>
  <h2>Pengalaman Kerja</h2>
  <div class="r"><span>{{JABATAN_1}} | Freelance</span><span>Remote / Malang | September 2026 – Sekarang</span></div>
  <ul>{{EXP_1_BULLETS}}</ul>
  <div class="r"><span>{{JABATAN_2}} | SMKS Taruna Bhakti Malang</span><span>Malang | Juli 2025 – Juli 2026</span></div>
  <ul>{{EXP_2_BULLETS}}</ul>
  <div class="r"><span>{{JABATAN_3}} | Ar-Rohmah Putri Islamic Boarding School</span><span>Malang | Juni 2021 – Januari 2025</span></div>
  <ul>{{EXP_3_BULLETS}}</ul>
  <h2>{{JUDUL_PROYEK_PENDUKUNG}}</h2>
  <p>{{PROYEK_PENDUKUNG_35_50_KATA}}</p>
  <h2>Pendidikan</h2>
  <div class="r"><span>Politeknik Negeri Malang – D4 / Sarjana Terapan (Setara S1) – Teknik Informatika (S.Tr.Kom.)</span><span>2016 – 2020</span></div>
  <p>IPK 3.32 / 4.00 | PKL di PT. DELIV TEHNOLOGI INDORAYA (Nilai A)</p>
  <div class="r"><span>SMKN 2 Singosari – Teknik Komputer dan Jaringan</span><span>2013 – 2016</span></div>
</div>
</body></html>
```

---

## 3. BANK FAKTA & BULLET GOOGLE XYZ PER TRACK (ZERO AI FINGERPRINTS)

> **Aturan Kalibrasi Durasi Pengalaman (Tahan Audit Wawancara & ATS):** Jangan pernah mengklaim durasi 4 tahun untuk spesialisasi yang masa kerjanya baru 1 tahun (seperti pembukuan kas atau MikroTik) atau versi framework terbaru (Laravel 13/Svelte 5). Selalu gunakan payung **4+ tahun pengalaman relevan** yang diikuti **spesifikasi peran** sesuai Track di bawah ini untuk `Ringkasan` dan slot `{{BIDANG_TRACK}}`.

### A. `TRACK-A` (Admin / Operasional / Keuangan / Staff Produksi / Kasir / Gudang)
- **Headline Suffix:** `Microsoft Excel, Pembukuan Kas & Pengarsipan`
- **Slot `{{BIDANG_TRACK}}` (Surat & Pesan, bebas kurung):** `pengelolaan data dan administrasi operasional, termasuk 1 tahun sebagai Tata Usaha dan Bendahara`
- **Slot `{{SATU_BUKTI_METRIK_TRACK}}` (untuk P1 & Chat):** `akurasi data Microsoft Excel 100% serta rekonsiliasi 12.117 data tanpa selisih`
- **Ringkasan (63 kata):** `Lulusan D4 / Sarjana Terapan (Setara S1) Teknik Informatika Politeknik Negeri Malang dengan pengalaman 4+ tahun di bidang pengelolaan data dan administrasi operasional, termasuk 1 tahun penuh sebagai Tata Usaha dan Bendahara. Terbiasa menjaga akurasi data 100%, membersihkan 12.117 data tanpa selisih, dan menata arsip fisik maupun digital secara tertib menggunakan Microsoft Excel dengan komitmen bekerja penuh waktu sesuai SOP.`
- **3 Keahlian Utama:**
  - `Microsoft Office & Excel`: `{{JD_KW_1_3}}, Microsoft Excel (SUMIFS, COUNTIFS, VLOOKUP, Pivot Table, Data Validation), Microsoft Word, pengarsipan digital.`
  - `Administrasi & Pembukuan`: `Pencatatan kas masuk-keluar, penyusunan laporan rutin, pemeriksaan kelengkapan kuitansi, penomoran register berkas, pengarsipan fisik.`
  - `Ketelitian & Kepatuhan SOP`: `Entri dan verifikasi data massal, pembersihan data duplikat, rekonsiliasi selisih antarbagian, ketepatan tenggat kerja.`
- **8 Bullet Pengalaman Kerja (Pola 2-3-3, Google XYZ, maks 26 kata, 0 `"serta"` berlebih):**
  - `#1 Penyusun Sistem Pencatatan & Administrasi Berkas (Proyek Lepas / By-Request)`:
    1. `<li><b>Penataan Register & Arsip:</b> Menerapkan penomoran berkas otomatis dan pelacakan lokasi fisik (Map, Box, Rak) agar pencarian dokumen klien lebih cepat.</li>`
    2. `<li><b>Pemisahan Kas & Kuitansi:</b> Memisahkan pencatatan kas kantor dari titipan pajak dan memantau status piutang (Termin-Lunas) untuk menghasilkan laporan rekap siap audit.</li>`
  - `#2 Tata Usaha (TU) & Bendahara`:
    1. `<li><b>Pembukuan Kas Sekolah:</b> Mencatat dan merekap kas harian serta pelaporan dana BOS, PIP, dan Prasejahtera secara tertib sesuai ketentuan dinas.</li>`
    2. `<li><b>Validasi Portal Pendidikan:</b> Memverifikasi dan menjaga akurasi data 100% pada portal Dapodik, Datadik, e-Ijazah, dan ANBK tanpa temuan selisih.</li>`
    3. `<li><b>Ketuntasan Masa Transisi:</b> Menyelesaikan 100% administrasi operasional dan rekap nilai tepat waktu bersama tim meski tanpa dokumen serah terima awal.</li>`
  - `#3 Staf Administrasi & Pengelola Data`:
    1. `<li><b>Pembersihan 12.117 Data:</b> Membersihkan dan menyeragamkan 12.117 data santri dan pegawai dari Excel/SQL lama dengan 0% data hilang.</li>`
    2. `<li><b>Koordinasi & Rekonsiliasi:</b> Berkoordinasi dengan Keuangan dan Humas untuk menjaga alur informasi satu arah dan menyamakan format Virtual Account manual bank.</li>`
    3. `<li><b>Sosialisasi TU & Formulir:</b> Mensosialisasikan aplikasi Santri ke TU tiap unit dan menertibkan formulir cuti serta kontrak agar penerapan berjalan optimal.</li>`
- **Proyek Pendukung:** `<b>Studi Kasus Rekap & Dashboard Microsoft Excel:</b> Mengolah 60 log transaksi menjadi 55 data valid (91,7%), memisahkan 5 data duplikat dan kode salah, lalu merekonsiliasi realisasi Rp 742.600.000 dan piutang Rp 51.600.000 via SUMIFS/COUNTIFS tanpa mengubah data asli (https://misbahudin98.github.io/#studi-kasus-excel).`
- **Slot Surat Lamaran `{{BUKTI_BULLET_SURAT}}` & P3 (`TRACK-A`):**
  - **Bullets (`{{BUKTI_BULLET_SURAT}}`):**
    - `<li><b>Pembukuan &amp; Dokumen:</b> Mengelola pembukuan kas rutin (BOS dan PIP) di SMKS Taruna Bhakti Malang, memeriksa kelengkapan berkas, dan menjaga akurasi data Microsoft Excel 100%.</li>`
    - `<li><b>Rekonsiliasi &amp; Arsip:</b> Menyelesaikan rekonsiliasi 12.117 data lintas bagian tanpa selisih dan menata penomoran arsip fisik maupun digital agar mudah ditelusuri.</li>`
    - `<li><b>Kesesuaian JD ({{JD_KW_1_3}}):</b> Terbiasa mengoperasikan Microsoft Office secara teliti dan mengikuti instruksi kerja harian dengan ketepatan tenggat.</li>`
  - **P3 (Flight-Risk Shield):** `Saya siap bekerja penuh waktu jangka panjang di {{KOTA_PENEMPATAN}}, terbiasa mengikuti prosedur operasional standar (SOP) dengan teliti, dan menjaga kerapian arsip fisik maupun digital. Sebagai bahan pertimbangan, saya lampirkan CV dan berkas pendukung.`

### B. `TRACK-B` (Data Entry / Data Analyst / Database / Admin Monitoring / Rekonsiliasi)
- **Headline Suffix:** `MySQL (3NF), Microsoft Excel & Rekonsiliasi Data`
- **Slot `{{BIDANG_TRACK}}` (Surat & Pesan, bebas kurung):** `pengelolaan basis data MySQL, pembersihan data, dan rekonsiliasi Microsoft Excel`
- **Slot `{{SATU_BUKTI_METRIK_TRACK}}` (untuk P1 & Chat):** `migrasi 12.117 data dengan 0% data hilang dan validitas laporan 100%`
- **Ringkasan (56 kata):** `Lulusan D4 / Sarjana Terapan (Setara S1) Teknik Informatika Politeknik Negeri Malang dengan pengalaman 4+ tahun dalam pengelolaan basis data MySQL (3NF), pembersihan data, dan rekonsiliasi laporan. Terbiasa memigrasikan 12.117 data dengan 0% data hilang, menjaga validitas data instansi 100%, dan menyusun analisis Microsoft Excel (SUMIFS, COUNTIFS, VLOOKUP, Pivot Table).`
- **3 Keahlian Utama:**
  - `Database & ETL Data`: `{{JD_KW_1_3}}, MySQL (Normalisasi 3NF, Optimasi Query), Pembersihan & Migrasi Data ETL (12.117+ rekaman, 0% data hilang).`
  - `Microsoft Excel Lanjutan`: `SUMIFS, COUNTIFS, COUNTIF, VLOOKUP, PROPER/TRIM, Pivot Table, Data Validation, Conditional Formatting, Audit Trail.`
  - `Validasi & Rekonsiliasi`: `Entri dan verifikasi data massal, deteksi duplikat dan anomali, rekonsiliasi lintas sumber, otomatisasi format penomoran Virtual Account.`
- **8 Bullet Pengalaman Kerja (Pola 2-3-3, Google XYZ):**
  - `#1 Data Systems & Database Engineer`:
    1. `<li><b>Arsitektur Register & Escrow:</b> Merancang skema database Dual-Pocket Escrow dan penomoran register otomatis untuk memisahkan kas kantor dari titipan pajak secara akurat.</li>`
    2. `<li><b>Ekspor Laporan & Integritas:</b> Menyediakan ekspor CSV aman dan pelindung saldo agar rekap piutang klien selalu terjaga 100% konsisten.</li>`
  - `#2 TU & Bendahara (Pengelola Data & Keuangan)`:
    1. `<li><b>Validasi Data Instansi 100%:</b> Memverifikasi dan menyinkronkan data sekolah pada portal Dapodik, Datadik, e-Ijazah, dan ANBK dengan tingkat validitas 100%.</li>`
    2. `<li><b>Rekap Nilai & Keuangan:</b> Menggabungkan rekapitulasi penilaian ujian siswa dan pembukuan dana BOS-PIP menjadi laporan terpusat bebas duplikasi.</li>`
    3. `<li><b>Ketuntasan Data Transisi:</b> Merapikan 100% arsip dan data operasional saat masa transisi pengurus baru tepat waktu tanpa dokumen serah terima.</li>`
  - `#3 Pengelola Basis Data & Migrasi Sistem`:
    1. `<li><b>Migrasi ETL 12.117 Data:</b> Membersihkan dan memigrasikan 12.117 data (9.312 santri lama, 2.005 pegawai, 800 pendaftar) dari SQL/Excel dengan 0% data hilang.</li>`
    2. `<li><b>Alur Data Satu Arah:</b> Berkoordinasi dengan tim pengembang, Keuangan, dan Humas untuk menyatukan alur data PPDB dan menghapus duplikat lintas unit.</li>`
    3. `<li><b>Otomasi Format Virtual Account:</b> Menyusun otomatisasi format penomoran Virtual Account yang sama dengan nomor VA manual bank untuk menekan kesalahan pencocokan.</li>`
- **Proyek Pendukung:** `<b>Pipeline ETL & Dashboard KPI Microsoft Excel:</b> Memproses 60 log transaksi lintas sumber menjadi 55 data valid (91,7%), memisahkan 5 anomali (3 duplikat dan 2 kode unit UNT-99), dan merekonsiliasi realisasi Rp 742.600.000 serta piutang Rp 51.600.000 memakai workbook 5 tab 100% formula standar (https://misbahudin98.github.io/#studi-kasus-excel).`
- **Slot Surat Lamaran `{{BUKTI_BULLET_SURAT}}` & P3 (`TRACK-B`):**
  - **Bullets (`{{BUKTI_BULLET_SURAT}}`):**
    - `<li><b>Migrasi ETL 12.117 Data:</b> Membersihkan dan memigrasikan 12.117 data dari Excel dan SQL ke MySQL (3NF) dengan 0% data hilang dan bebas duplikat.</li>`
    - `<li><b>Validitas &amp; Excel Lanjutan:</b> Menjaga validitas data instansi 100% dan menyusun rekap analisis memakai rumus Microsoft Excel (SUMIFS, COUNTIFS, VLOOKUP, Pivot Table).</li>`
  - **P3:** `Saya terbiasa bekerja dengan standar ketelitian tinggi, mematuhi SOP audit data, menjaga tenggat pelaporan rutin, dan siap bekerja penuh waktu di {{KOTA_PENEMPATAN}}. Sebagai bahan pertimbangan, saya lampirkan CV dan berkas pendukung.`

### C. `TRACK-C` (IT Support / Staf IT / Operator Sekolah / Jaringan)
- **Headline Suffix:** `Jaringan MikroTik, Perawatan PC & Sistem Data Instansi`
- **Slot `{{BIDANG_TRACK}}` (Surat & Pesan, bebas kurung):** `sistem informasi, jaringan MikroTik 60+ pengguna, dan dukungan IT operasional`
- **Slot `{{SATU_BUKTI_METRIK_TRACK}}` (untuk P1 & Chat):** `pengelolaan jaringan 300-400 Mbps untuk 60+ pengguna dan validitas data Dapodik 100%`
- **Ringkasan (58 kata):** `Lulusan D4 / Sarjana Terapan (Setara S1) Teknik Informatika Politeknik Negeri Malang dengan pengalaman 4+ tahun di bidang sistem informasi dan dukungan IT operasional, termasuk pengelolaan jaringan MikroTik 300-400 Mbps untuk 60+ pengguna, LAN printer sharing terpusat, perawatan PC spesifikasi rendah, dan pemeliharaan validitas data portal dinas 100%.`
- **3 Keahlian Utama:**
  - `Jaringan & Infrastruktur`: `{{JD_KW_1_3}}, MikroTik hEX RB750Gr3 (QoS Simple Queue, Firewall), bandwidth 300-400 Mbps untuk 60+ pengguna, LAN Printer Sharing.`
  - `Hardware, OS & Support`: `Perawatan dan tuning PC spesifikasi rendah (Intel Celeron RAM 4GB), troubleshooting software/hardware, backup data berkala, pendampingan staf.`
  - `Sistem Data & Web Dasar`: `Dapodik, Datadik, e-Ijazah, ANBK, MySQL dasar, Microsoft Excel, dan pemeliharaan aplikasi operasional harian.`
- **8 Bullet Pengalaman Kerja (Pola 2-3-3, Google XYZ):**
  - `#1 Systems & IT Infrastructure Engineer`:
    1. `<li><b>Optimasi Server Hemat Biaya:</b> Mengatasi kendala batas 25 koneksi MySQL (Error 1040) pada shared hosting hingga rata-rata waktu respons stabil di ~65ms.</li>`
    2. `<li><b>Keamanan Sesi & Backup:</b> Menerapkan pembatasan sesi aktif maksimal 3 perangkat dan manajemen penyimpanan berkala agar sistem operasional kantor berjalan stabil.</li>`
  - `#2 TU & Bendahara (IT Support & Operasional Sekolah)`:
    1. `<li><b>Rekayasa QoS MikroTik:</b> Mengatur uplink 300-400 Mbps via MikroTik hEX RB750Gr3 (Simple Queue) untuk menjaga kestabilan koneksi 60+ pengguna aktif.</li>`
    2. `<li><b>Hardware & LAN Printer Sharing:</b> Merawat PC Intel Celeron RAM 4GB dan membangun LAN printer sharing terpusat yang menghemat biaya beli printer 100%.</li>`
    3. `<li><b>Validasi Portal & Asesmen:</b> Menjaga validitas data 100% pada Dapodik, Datadik, e-Ijazah, sekaligus menyukseskan pelaksanaan ANBK, Sulinjar, dan TKA tanpa kendala.</li>`
  - `#3 Back End & IT Project Coordinator`:
    1. `<li><b>Koordinasi Proyek 3 Kampus:</b> Memimpin penyelesaian aplikasi PPDB (3+2 bulan) dan sistem Santri/Pegawai (6 bulan) untuk lebih dari 10.000 pengguna lintas 3 kampus.</li>`
    2. `<li><b>Migrasi 12.117 Data:</b> Memigrasikan dan membersihkan 12.117 data dari SQL/Excel lama ke sistem baru dengan 0% data hilang.</li>`
    3. `<li><b>Sosialisasi TU & Otomasi:</b> Mensosialisasikan aplikasi Santri ke TU tiap unit dan memasang notifikasi WhatsApp/Email otomatis untuk mengurangi beban kerja admin.</li>`
- **Proyek Pendukung:** `<b>Job Application Tracker & Infrastruktur Pendukung:</b> Membangun aplikasi pencatatan kerja berbasis HTML5, Tailwind CSS, PHP 8 JSON API, dan PowerShell auditor dengan alur kerja terstruktur serta mode demo publik aman (https://misbahudin98.github.io/tracker/).`
- **Slot Surat Lamaran `{{BUKTI_BULLET_SURAT}}` & P3 (`TRACK-C`):**
  - **Bullets (`{{BUKTI_BULLET_SURAT}}`):**
    - `<li><b>Jaringan &amp; Printer Sharing:</b> Menata bandwidth MikroTik 300-400 Mbps untuk 60+ pengguna di SMKS Taruna Bhakti Malang dan membangun LAN printer sharing yang menghemat 100% biaya printer baru.</li>`
    - `<li><b>Perawatan PC &amp; Portal Dinas:</b> Merawat PC spesifikasi rendah, menjaga validitas data Dapodik dan ANBK 100%, dan mendampingi staf non-IT selama 3,5 tahun.</li>`
  - **P3:** `Saya terbiasa menangani kendala teknis dengan cepat, berkomunikasi jelas dengan pengguna non-IT, mematuhi SOP perawatan perangkat, dan siap bekerja penuh waktu di {{KOTA_PENEMPATAN}}. Sebagai bahan pertimbangan, saya lampirkan CV dan berkas pendukung.`

### D. `TRACK-D` (Full Stack / Backend / Programmer / Web / Systems Engineer)
- **Headline Suffix:** `Laravel 13, Svelte 5, MySQL (3NF) & PHPUnit`
- **Slot `{{BIDANG_TRACK}}` (Surat & Pesan, bebas kurung):** `pengembangan sistem web Laravel, basis data MySQL, dan antarmuka JavaScript`
- **Slot `{{SATU_BUKTI_METRIK_TRACK}}` (untuk P1 & Chat):** `rilis sistem untuk >10.000 pengguna, migrasi 12.117 data tanpa hilang, dan 250+ pengujian PHPUnit`
- **Ringkasan (58 kata):** `Lulusan D4 / Sarjana Terapan (Setara S1) Teknik Informatika Politeknik Negeri Malang dengan pengalaman 4+ tahun membangun dan memelihara sistem web serta basis data (PHP/Laravel, MySQL 3NF, JavaScript/Svelte 5). Terbiasa memigrasikan 12.117 data dengan 0% data hilang, melayani lebih dari 10.000 pengguna, menjaga kestabilan server kuota terbatas, dan menulis 250+ pengujian otomatis PHPUnit.`
- **3 Keahlian Utama:**
  - `Backend & Pengujian`: `{{JD_KW_1_3}}, PHP 8.3/8.4, Laravel 13 (Sanctum, Passport OAuth 2.0), RESTful API, 6-Role RBAC, PHPUnit (250+ tests).`
  - `Frontend & UI`: `Svelte 5 Runes ($state, $derived, $props), JavaScript (ES6+), Tailwind CSS v4, HTML5 semantik, WCAG 2.2 AA, GSAP 3.12.`
  - `Database & Infrastruktur`: `MySQL (Normalisasi 3NF, Optimasi Query, Mitigasi Error 1040 kuota 25 koneksi), ETL 12.117 data, SESSION_DRIVER=file NVMe, Git/Vite.`
- **8 Bullet Pengalaman Kerja (Pola 3-2-3, Google XYZ):**
  - `#1 Full Stack Developer & Systems Engineer`:
    1. `<li><b>SIM Notaris & PPAT:</b> Membangun aplikasi Laravel 13 dan Svelte 5 dengan 6 peran RBAC, register berkas otomatis, arsip fisik, dan pencatatan kas-escrow ber-NTPN.</li>`
    2. `<li><b>SIM-PQTM Modul LTQ:</b> Mengembangkan manajemen halaqah, jurnal tahfidz 4 sesi atomik, ujian tasmi' 1-30 juz, dan portal wali dengan akses per halaqah.</li>`
    3. `<li><b>PHPUnit & Stabilitas Server:</b> Menulis 121 tests (1.148 assertions) di SIM Notaris (250+ lintas proyek) dan mengatasi Error 1040 MySQL hingga respons stabil ~65ms.</li>`
  - `#2 IT Support & Operasional Sekolah (TU & Bendahara)`:
    1. `<li><b>QoS MikroTik & LAN:</b> Mengatur bandwidth 300-400 Mbps untuk 60+ pengguna via MikroTik Simple Queue dan membangun LAN printer sharing terpusat.</li>`
    2. `<li><b>Integritas Data & Sistem:</b> Menjaga validitas data 100% pada portal dinas (Dapodik, Datadik, e-Ijazah, ANBK) dan merawat perangkat keras operasional sekolah.</li>`
  - `#3 Back End Developer & Technical Project Manager`:
    1. `<li><b>Backend >10.000 Pengguna:</b> Membangun SIM PPDB, Santri, dan Pegawai memakai Laravel Passport (OAuth 2.0), MySQL (3NF), serta WA/Email Gateway untuk meringankan beban admin.</li>`
    2. `<li><b>ETL 12.117 Data:</b> Memigrasikan 12.117 data santri dan pegawai dari SQL/Excel lama ke MySQL baru dengan 0% data hilang.</li>`
    3. `<li><b>Kepemimpinan Proyek & VA:</b> Memimpin rilis aplikasi Santri/Pegawai (6 bulan) dan PPDB (3+2 bulan), menjaga alur satu arah antarunit, dan menyusun format VA otomatis.</li>`
- **Proyek Pendukung:** `<b>SIM Notaris & PPAT dan Job Application Tracker:</b> Mengembangkan sistem produksi Laravel 13 dan Svelte 5 (121 PHPUnit tests / 1.148 assertions, cetak A4, ekspor CSV aman) serta web tracker open-source PHP 8 JSON API dan PowerShell auditor (https://misbahudin98.github.io/).`
- **Slot Surat Lamaran `{{BUKTI_BULLET_SURAT}}` & P3 (`TRACK-D`):**
  - **Bullets (`{{BUKTI_BULLET_SURAT}}`):**
    - `<li><b>Arsitektur Laravel &amp; Svelte 5:</b> Merancang RESTful API Laravel (Sanctum/OAuth 2.0), antarmuka Svelte 5, dan basis data MySQL (3NF) yang melayani lebih dari 10.000 pengguna.</li>`
    - `<li><b>Integritas Data &amp; Pengujian:</b> Memigrasikan 12.117 data dengan 0% data hilang, mengatasi batas koneksi server (Error 1040, respons ~65ms), dan menulis 250+ pengujian otomatis PHPUnit.</li>`
  - **P3:** `Saya terbiasa berkoordinasi dengan pengguna non-teknis agar aplikasi sesuai alur kerja nyata, menjaga kualitas kode siap produksi, dan siap bekerja di {{KOTA_PENEMPATAN}}. Sebagai bahan pertimbangan, saya lampirkan CV dan berkas pendukung, sedangkan portofolio serta repositori tersedia di https://misbahudin98.github.io/ dan https://github.com/misbahudin98.`

---

## 4. TEMPLATE SLOT-FILLING PESAN HRD (5 PLATFORM + FOLLOW-UP H+5/H+7)

> **Routing Tautan `{{LINK_PORTOFOLIO_TRACK}}` & Kontak WA Bernama:** Isi `https://misbahudin98.github.io/#studi-kasus-excel` untuk `TRACK-A` (Admin/Excel) & `TRACK-B` (Data), dan `https://misbahudin98.github.io/` untuk `TRACK-C` (IT Support) & `TRACK-D` (Developer). Untuk WhatsApp, `{{SAPAAN_WAKTU}}` otomatis disesuaikan oleh `tracker/index.html` berdasarkan jam kirim (`Selamat pagi`/`siang`/`sore`/`Salam hormat`). Jika poster mencantumkan **nama kontak WhatsApp / HRD** (mis. `Ibu Siti Kusrini` / `Bapak Andi`), simpan ke field JSON **`target_whatsapp_name`** dan langsung sebut namanya pada baris pertama pesan WhatsApp (tanpa menduplikasi `Bapak/Ibu`).

### 1. `email` (`subject` + `body`, 110–160 kata, Executive Cover Note — Anti Copy-Paste)
- **Subject:** `Lamaran Kerja - {{POSISI_EXACT_JD}} - Misbahudin, S.Tr.Kom.` *(ikuti aturan poster jika ada)*
- **Body:**
```text
Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}}
{{KOTA_OPSIONAL}}

Dengan hormat,

Melihat kebutuhan posisi {{POSISI_EXACT_JD}} di {{PERUSAHAAN}} melalui {{SUMBER_INFO}}, saya mengajukan diri dengan pengalaman 4+ tahun di bidang {{BIDANG_TRACK}} dan bukti nyata {{SATU_BUKTI_METRIK_TRACK}}.

Dua pengalaman yang paling relevan dengan {{KEBUTUHAN_UTAMA_JD}}:
- {{EMAIL_BULLET_1}}
- {{EMAIL_BULLET_2}}

Saya siap bekerja sesuai SOP dan menjaga ketepatan tenggat tim. Sebagai bahan pertimbangan, saya lampirkan {{DAFTAR_BERKAS_TERLAMPIR}}.

Portofolio: {{LINK_PORTOFOLIO_TRACK}}
LinkedIn: https://www.linkedin.com/in/misbahudin98
WhatsApp: +62 822-3282-8065

Terima kasih atas waktu Bapak/Ibu. Saya siap mengikuti tahap tes maupun wawancara sesuai jadwal yang ditentukan.

Hormat saya,
Misbahudin, S.Tr.Kom.
```

### 2. `whatsapp` (50–80 kata, tepat 3 paragraf mobile-first, maks 1 `"serta"`)

> **Tabel Keputusan Cepat (Hydrogen-Low Safe — Pilih Tepat 1 Mode):**
> | Ciri pada Poster / Tautan | Mode | Aksi pada Pesan WA |
> | :--- | :---: | :--- |
> | WA tercantum di kotak *"Cara Melamar / Kirim CV / HRD"* | **`WA-MODE-1`** | Pakai **Varian A (Kirim Berkas 1 PDF)**. Jika Email juga tercantum, tambahkan kalimat sudah kirim via email sebagai arsip. |
> | WA bertanda *"Info / More Info / CS / Admin / Narahubung"* sedangkan lamaran resmi via Email/Portal | **`WA-MODE-2`** | Pakai **Varian B (Konfirmasi Sopan Tanpa File)**. **DILARANG** melampirkan atau menawarkan kirim berkas di WA. |
> | Tidak ada nomor WA di poster | **`WA-MODE-3`** | Isi `target_whatsapp: ""` dan pakai **Varian B** sebagai draf cadangan. |

- **`WA-MODE-1` (Varian A — WA = Jalur Melamar Resmi / HRD):**
```text
{{SAPAAN_WAKTU}} Bapak/Ibu {{NAMA_ATAU_TIM_REKRUTMEN}}, mohon maaf mengganggu waktunya.

Saya Misbahudin dari Kabupaten Malang, melamar posisi {{POSISI_EXACT_JD}} di {{PERUSAHAAN}} dengan bekal 4+ tahun pengalaman {{BIDANG_TRACK}} dan capaian {{SATU_BUKTI_METRIK_TRACK}}.

Bersama pesan ini saya kirimkan 1 PDF gabungan lamaran (sudah dikirim juga via email sebagai arsip) serta portofolio di {{LINK_PORTOFOLIO_TRACK}}. Saya siap mengikuti seleksi sesuai jadwal. Terima kasih.
```
- **`WA-MODE-2` & `WA-MODE-3` (Varian B — WA = Info / CS / Konfirmasi Tanpa File):**
```text
{{SAPAAN_WAKTU}} Bapak/Ibu {{NAMA_ATAU_TIM_REKRUTMEN}}, mohon maaf mengganggu waktunya.

Saya Misbahudin dari Kabupaten Malang, telah mengirimkan lamaran untuk posisi {{POSISI_EXACT_JD}} di {{PERUSAHAAN}} melalui {{EMAIL_ATAU_PORTAL}} dengan bekal 4+ tahun pengalaman {{BIDANG_TRACK}}.

Saya izin mengonfirmasi pengiriman berkas tersebut agar dapat diteruskan ke tim rekrutmen, dengan portofolio pendukung di {{LINK_PORTOFOLIO_TRACK}}. Terima kasih atas waktu dan bantuannya.
```

### 3. `glints` (55–85 kata, tepat 3 paragraf, maks 1 `"serta"`, TANPA "Halo Kak" & TANPA "Selamat pagi/siang")
```text
Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}},

Saya Misbahudin, S.Tr.Kom. dari Kabupaten Malang, melamar posisi {{POSISI_EXACT_JD}} dengan pengalaman 4+ tahun di bidang {{BIDANG_TRACK}} dan capaian {{SATU_BUKTI_METRIK_TRACK}}.

Saya terbiasa bekerja teliti sesuai SOP untuk mendukung {{KEBUTUHAN_UTAMA_JD}}. Portofolio relevan tersedia di {{LINK_PORTOFOLIO_TRACK}}. Terima kasih atas kesempatannya, saya siap mengikuti tahap wawancara sesuai jadwal Bapak/Ibu.
```

### 4. `linkedin` (45–75 kata, 2–3 paragraf peer-to-peer executive)
```text
Yth. Bapak/Ibu Tim Rekrutmen {{PERUSAHAAN}},

Saya Misbahudin, S.Tr.Kom. dari Malang, tertarik pada posisi {{POSISI_EXACT_JD}} dengan bekal 4+ tahun pengalaman {{BIDANG_TRACK}} dan capaian {{SATU_BUKTI_METRIK_TRACK}}.

Ringkasan proyek relevan tersedia di {{LINK_PORTOFOLIO_TRACK}}. Saya siap berdiskusi pada tahap wawancara sesuai jadwal Bapak/Ibu. Terima kasih.
```

### 5. `other` (35–55 kata, tepat 1 paragraf elevator pitch)
```text
Misbahudin, S.Tr.Kom., domisili Kabupaten Malang, berpengalaman 4+ tahun di bidang {{BIDANG_TRACK}} dengan capaian {{SATU_BUKTI_METRIK_TRACK}}. Siap mendukung {{KEBUTUHAN_UTAMA_JD}} secara teliti sesuai SOP dan disiplin tenggat. Portofolio: {{LINK_PORTOFOLIO_TRACK}}
```

### 6. `follow_up` (H+5 / H+7 setelah lamaran dikirim, 40–60 kata)
```text
Yth. Bapak/Ibu {{NAMA_ATAU_TIM_REKRUTMEN}},

Saya Misbahudin, pelamar posisi {{POSISI_EXACT_JD}} pada {{TANGGAL_KIRIM}} dengan pengalaman 4+ tahun di bidang {{BIDANG_TRACK}}. Saya izin menanyakan perkembangan proses seleksi dan siap mengikuti tes atau wawancara sesuai jadwal Bapak/Ibu. Terima kasih.
```

---

## 5. MASTER PROMPT `@lamaran` v2.0 SIAP SALIN (HYDROGEN-LOW SAFE)

Gunakan prompt ringkas ini saat melamar lowongan baru agar model ringan maupun besar menghasilkan output identik, bebas jejak AI, berbeda antar-saluran, dan lolos `audit-redaksi.ps1`:

```xml
@lamaran
<role>
Senior Career Strategist & ATS Copywriter (EYD V baku-hangat, Value-First, bebas jejak AI).
</role>

<ssot_files>
- Profil Kandidat: docs/cv_memory_ssot.md
- Blueprint & Kerangka HTML #3: .agents/skills/job-application-tracker/references/redaksi_blueprints_and_html_templates.md
- Tracker JSON: tracker/applications.json
- Routing Tautan Portofolio Wajib:
  * TRACK-A (Admin/Excel) & TRACK-B (Data) -> https://misbahudin98.github.io/#studi-kasus-excel
  * TRACK-C (IT Support) & TRACK-D (Developer) -> https://misbahudin98.github.io/
</ssot_files>

<job_input>
[Tempel URL lowongan / path gambar poster / teks lowongan di sini]
</job_input>

<execution_steps>
1. BACA SUMBER DULU: Ekstrak perusahaan, POSISI_EXACT_JD, kota penempatan, jadwal kerja, gaji, benefit, kontak tujuan, 3 kata kunci JD (JD_KW_1..3), dan KEBUTUHAN_UTAMA_JD. Jika URL gagal dibuka/terblokir login, BERHENTI dan minta teks/gambar (DILARANG mengarang).
2. PILIH 1 TRACK & ROUTING: Pilih tepat 1 Track (TRACK-A..D) dan pasang {{LINK_PORTOFOLIO_TRACK}} sesuai tabel routing di <ssot_files>. Terapkan kalibrasi 4+ tahun pengalaman relevan + durasi spesifik peran + Anti-Overqualified / Flight-Risk Shield (khusus TRACK-A: tonjolkan kecocokan kerja harian, ketelitian, dan komitmen penuh waktu jangka panjang tanpa jargon teknis berlebih; pakai label Proyek Lepas / By-Request untuk Freelance).
3. BUAT 1 FILE HTML GABUNGAN A4 di assets/cv/src/Lamaran_Gabungan_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html dengan MENYALIN PERSIS Kerangka #3 dari blueprint:
   - Halaman 1: Surat Lamaran (Executive Letterhead + Value-First P1 + 2-3 bullet bukti + SOP/Flight-Risk P3 + ../../ttd_cropped.png).
   - Pisahkan dengan .page-break.
   - Halaman 2: CV ATS 1 halaman (8 bullet Google XYZ pola 2-3-3 atau 3-2-3, TANPA tanda tangan).
   - Jangan generate PDF/DOCX otomatis.
4. SUSUN 5 PESAN BERBEDA SALURAN (ANTI COPY-PASTE) & SIMPAN KE tracker/applications.json (ANTI-DUPLIKAT):
   - Cek tracker/applications.json dulu: jika perusahaan + posisi sudah ada, perbarui entri tersebut (jangan buat ID ganda); jika belum ada, tambahkan 1 entri baru dengan ID berurutan berikutnya (APP-XXX) tanpa menghapus entri lama.
   - Isi created_at (YYYY-MM-DD), primary_channel, benefits (array), keywords (array), required_docs (array), target_whatsapp_name (jika ada nama kontak), scheduled_at (opsional).
   - email: 110-160 kata, executive cover note (JANGAN salin isi Surat Lamaran), sapaan "Yth." + "Dengan hormat,".
   - whatsapp: 50-80 kata, 3 paragraf mobile-first, awali {{SAPAAN_WAKTU}}, pilih WA-MODE-1 (WA=HRD/Cara Melamar -> kirim 1 PDF) vs WA-MODE-2 (WA=Info/CS -> konfirmasi TANPA file) vs WA-MODE-3 (tanpa WA -> target_whatsapp: "").
   - glints: 55-85 kata, sapaan "Yth. Bapak/Ibu Tim Rekrutmen <Perusahaan>," (HARAM "Halo Kak" / "Selamat pagi/siang").
   - linkedin: 45-75 kata, peer-to-peer impact; other: 35-55 kata, 1 paragraf elevator pitch.
</execution_steps>

<anti_ai_rules>
- DILARANG mengubah fakta di luar docs/cv_memory_ssot.md atau memakai sapaan kasual ("Halo Kak", "Min") di saluran mana pun.
- DILARANG: em-dash ("—"), "Kepada Yth.", "Melalui surat ini, saya mengajukan/bermaksud", "secara efektif dan efisien", "dalam rangka", "di era", "berkomitmen penuh untuk memberikan", "Besar harapan saya", "passionate", "synergy", "antusias", "sinergi", "guna", "rekam jejak", "menyelaraskan", "komprehensif", atau nada minder.
- Maksimal 1 pasang tanda kurung per kalimat pada Surat Lamaran, Email, dan Chat.
- Batas kata "serta": <= 4 di CV, <= 2 di Surat Lamaran, <= 2 di Email, <= 1 di WA/Glints/LinkedIn/Other.
</anti_ai_rules>

<verification>
1. Jalankan wajib hingga STATUS: PASS:
   powershell -ExecutionPolicy Bypass -File ".agents/skills/job-application-tracker/scripts/audit-redaksi.ps1" -HtmlPath "assets/cv/src/Lamaran_Gabungan_<Posisi_PascalCase>_<Perusahaan_PascalCase>.html" -DocType combined -JsonPath "tracker/applications.json" -AppId "APP-XXX"
2. Tampilkan ringkasan ID (APP-XXX), 3 kata kunci JD, serta redaksi Email, WA, dan Chat Glints siap salin.
</verification>
```
