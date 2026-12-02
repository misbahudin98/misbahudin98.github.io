# Skema JSON Tracker & Standar Gaya Bahasa Multi-Platform

## 1. Skema Data `tracker/applications.json`

```json
{
  "schema_version": "1.0",
  "updated_at": "2026-11-27T12:20:00+07:00",
  "applications": [
    {
      "id": "APP-001",
      "created_at": "2026-11-27",
      "applied_at": "",
      "company": "Nama Perusahaan / Lembaga",
      "position": "Nama Posisi",
      "location": "Kota",
      "work_days": "Senin - Jumat / 6 Hari Kerja",
      "work_hours": "08.00 - 17.00 WIB / Shift",
      "placement": "Kantor Pusat / Cabang / WFO / Hybrid",
      "salary_range": "Rp X - Rp Y",
      "benefits": ["Fasilitas 1 (mis. BPJS/Makan)", "Fasilitas 2 (mis. Pelatihan/WFH)"],
      "primary_channel": "Email | WhatsApp | Glints | LinkedIn | Lainnya",
      "target_email": "hrd_rekrutmen[at]perusahaan.co.id",
      "target_whatsapp": "+62 812-3456-7890",
      "target_contact": "Link portal / catatan kontak tambahan",
      "status": "Draft | Siap Kirim | Terkirim | Proses / Tes | Wawancara | Diterima | Ditolak | Arsip",
      "required_docs": ["Surat Lamaran", "CV", "Ijazah & Transkrip", "Portofolio"],
      "filename_rule": "Aturan penamaan file dari poster (atau 'Standar HTML siap cetak')",
      "keywords": ["Kata kunci 1", "Kata kunci 2"],
      "merged_pdf": "../assets/cv/src/CV_Posisi_Perusahaan.html",
      "notes": "Catatan Track (TRACK-A..D) & kalibrasi nada anti-overqualified",
      "messages": {
        "email": { "subject": "...", "body": "..." },
        "whatsapp": "...",
        "glints": "...",
        "linkedin": "...",
        "other": "..."
      }
    }
  ]
}
```

---

## 2. Perbedaan Gaya Bahasa Antar Platform (Seragam Lintas Model, Humanis & Anti-AI)

> **Kunci Keseragaman:** Seluruh platform wajib mengikuti batas kata, jumlah paragraf, dan template slot pada [`.agents/rules/deterministic_redaksi_invariants.md`](../../../rules/deterministic_redaksi_invariants.md) serta [`redaksi_blueprints_and_html_templates.md`](./redaksi_blueprints_and_html_templates.md).

1. **Email (Formal-Hangat, 140–190 kata):**
   - Ada `Subjek` sesuai aturan lowongan.
   - Struktur: Salam pembuka sopan → perkenalan singkat (domisili & Setara S1) → 2 paragraf pengalaman paling relevan → daftar berkas terlampir & link `https://misbahudin98.github.io/` → penutup wajar.
2. **WhatsApp (Singkat, Baku & Santun):**
   - Awali permohonan maaf mengganggu waktu secara baku, maks. 3 paragraf pendek agar terbaca nyaman di layar perangkat seluler tanpa menggulir panjang.
   - Hindari partikel lisan dan kata percakapan (*ya, Bu/Pak*, *kalau*, *lewat*, *pakai*, *HP*).
   - Cantumkan tautan `https://misbahudin98.github.io/` secara utuh.
3. **Glints (Profesional-Ringkas & Baku — Non-Kasual):**
   - Gunakan sapaan formal-hangat (`Selamat pagi/siang Bapak/Ibu Tim Rekrutmen`), dilarang keras memakai *"Halo Kak"* atau sapaan kasual lainnya.
   - Langsung ke kecocokan posisi dan pekerjaan harian yang dicari; ringkas, baku sesuai EYD V, santun, dan ajak lanjut ke tahap wawancara.
4. **LinkedIn (Padat & Berbasis Dampak):**
   - Menonjolkan pencapaian terukur yang relevan dengan peran + tautan `https://misbahudin98.github.io/`.
5. **Other (JobStreet / Portal Web):**
   - Paragraf ringkas siap tempel di kolom *Additional Info / Cover Note*.

### Larangan Gaya AI, Bahasa Kasual & Negative Framing (Wajib Dihindari)
* Patuhi sepenuhnya [`.agents/rules/professional_language_invariants.md`](../../../rules/professional_language_invariants.md) sebagai aturan mutlak di seluruh saluran tanpa pengecualian.
* Jangan pakai pembuka klise seperti *"Dengan penuh antusiasme dan semangat yang membara..."* atau *"Saya adalah individu yang dinamis, berdedikasi tinggi, dan pembelajar cepat..."*.
* Dilarang memakai bahasa kasual/lisan (*Halo Kak, ya Bu, pakai, lewat, kalau, HP, cek ulang, sampai beres*) dan dilarang memakai *negative framing* (*"Saya sadar hal ini baru bagi saya"*, *"memang belum pernah"*).
* Gunakan kalimat baku EYD V yang sederhana, lugas, dan tetap hangat saat dibaca oleh HRD.

---

## 3. STANDAR TANDA TANGAN SURAT LAMARAN (`ttd.png`)

Khusus apabila lowongan atau pengguna meminta pembuatan **Surat Lamaran**:
* Gunakan berkas tanda tangan hasil crop transparan [`assets/ttd_cropped.png`](../../../../assets/ttd_cropped.png) (berasal dari `assets/ttd.png`).
* Letakkan tepat di atas nama `Misbahudin, S.Tr.Kom.` pada blok penutup sebelah kanan, tanpa membesar-besarkan ukuran atau menabrak teks di sekitarnya:

```html
<div class="signature-space">
  <img src="file:///D:/laragon/www/misbahudin-portfolio/assets/ttd_cropped.png" alt="Tanda tangan Misbahudin" style="height: 50px; width: auto; object-fit: contain; display: block; mix-blend-mode: multiply;" />
</div>
```

* Dilarang keras menaruh tanda tangan di halaman **CV** maupun **Portofolio**.
