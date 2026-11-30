# Kit Latihan & Portofolio Data Analyst (Zero-to-Lead 2026)
> **Pendamping Resmi:** [`doc/data_mastery_playlist_guide.html`](../data_mastery_playlist_guide.html)  
> **Standar Internasional:** Stephen Few, Edward Tufte, Ralph Kimball, Bill Inmon, Barbara Minto, David Parmenter, Bernard Marr, Douglas Hubbard, Reis & Housley, Barr Moses, Okabe & Ito, Latanya Sweeney, Claus O. Wilke, Alberto Cairo, CRISP-DM, DAMA-DMBOK, & Hyperion Vault (`[INV-DASH-01..16]`).

---

## 1. ISI FOLDER KIT PRAKTIK & PORTOFOLIO

| Berkas | Fungsi & Cara Pakai |
| :--- | :--- |
| [`practice_dataset_and_sql_workbook.sql`](./practice_dataset_and_sql_workbook.sql) | Skema Star Schema SQLite lengkap + data sintetis realistis (memuat outlier, duplikat, streak login, jeda sesi, funnel, kohort, A/B test, dan *Simpson's Paradox*) + **15 Solusi SQL Teruji (termasuk Pareto 80/20, SPC Control $\pm 3\sigma$, Histogram Binning, Donut Share 3 Status, Low-$n$ Sample Guard, k-Anonymity Suppression `COUNT(*) < 5`, 100% Stacked Bar Composition, Bump Chart Ranking, &amp; DWH Data Mart Rekonsiliasi Akurasi)**. |
| [`portfolio_dashboard_starter.html`](./portfolio_dashboard_starter.html) | Template **Dashboard Interaktif Pure-SVG (0 KB Library Chart)** siap buka di browser: 8 Horizon Multi-Temporal, Bullet Graph, **12 Grafik Pure-SVG dalam 4 Lensa** (Fundamental Klasik: Line/Area, Donut 2D $< 8$ kategori, Histogram; Eksekutif: Waterfall, Small Multiples, Box Plot + Raw Dots; Senior Ops: Pareto 80/20, SPC Control, Forest 95% CI; Strategi &amp; Alur: Left-Aligned Funnel Bar, 100% Stacked Bar, Bump Chart Ranking), Stempel `Data per:`, Kamus Metrik `(i)`, Badge `Sampel Kecil`, Ikon Redundan `▲`/`▼`, Anotasi Tren, Cross-Filtering, 4 Visual States, Ekspor CSV UTF-8 BOM (anti CWE-1236), dan Cetak A4. |
| [`README.md`](./README.md) | Panduan pengerjaan latihan & **Template Dokumentasi GitHub Portofolio** + **Blueprint 3 Proyek Portofolio 2026 (Metode Sundas Khalid &amp; BLUF Josh Brindley)**. |

---

## 2. CARA MENJALANKAN LATIHAN SQL (LANGKAH DEMI LANGKAH)

Anda bisa menjalankan workbook SQL ini memakai **DB Browser for SQLite**, **VS Code SQLite extension**, atau CLI `sqlite3` / `python`:

```powershell
# Menjalankan workbook SQL di terminal menggunakan Python (built-in sqlite3, tanpa instalasi tambahan)
python -c "import sqlite3; con = sqlite3.connect('lab_practice.db'); con.executescript(open('doc/portfolio_data_lab/practice_dataset_and_sql_workbook.sql', encoding='utf-8').read()); print('Database lab_practice.db siap!')"
```

---

## 3. TEMPLATE README PORTOFOLIO GITHUB (STANDAR PHASE 3 & PHASE 6 ROADMAP 2026)

Salin struktur ini ke repositori portofolio GitHub Anda agar perekrut langsung melihat kedalaman bisnis, integritas statistik, dan kemampuan desain visual Anda:

```markdown
# 📊 [Action Title BLUF: Unit Layanan Memicu 60% Lonjakan SLA >380m — Eskalasi & Otomasi Hemat Rp 45 Jt/Bln]

> **Executive Hook (BLUF — Josh Brindley & Barbara Minto):** Dalam 90 detik baca: Unit Layanan menyebabkan lonjakan ekor SLA ke 380–450 menit dengan tingkat penolakan tinggi; kami merekomendasikan pemisahan antrean L1/L2 dan otomasi triase untuk memangkas backlog sebesar 40% dalam 30 hari.

## 1. Masalah Bisnis & Keputusan Nyata (Douglas Hubbard)
- **Masalah:** Rata-rata waktu penyelesaian tampak tinggi karena outlier, dan retensi antar unit tidak seragam.
- **Keputusan yang Didukung:** Relokasi beban kerja tim, eskalasi tiket > SLA, dan evaluasi rollout fitur B.

## 2. Pemodelan Data (Kimball & Inmon 3-Tier DWH)
- **Staging & Transaction Fact:** `fact_orders` (1 baris = 1 transaksi order), `web_events`, `app_logins`.
- **Dimensions & Data Mart:** `dim_units`, `dim_users`, serta rollup Data Mart `dm_unit_monthly_kpi` (lulus rekonsiliasi `diff = 0.0`).
- **Audit Mutu Data (DAMA-DMBOK & AI Validation):** Deduplikasi `ROW_NUMBER()`, eksklusi status `cancelled`, cek outlier P50/P90/P99, serta lulus 3 Pilar Audit AI (**Accuracy, Speed, Cost**).

## 3. Kontrak KPI & Anti-Goodhart Guardrail (Parmenter & Marr)
| Role | Nama KPI | Tipe | Rumus Atomik | Counter-Metric (Guardrail) | Chart Terpilih |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `admin` | Net Completion Rate | KRI | `SUM(completed)/COUNT(*)` | Rejection Rate <= 3% | Bullet Graph + Waterfall |
| `manager` | Unit SLA Consistency | PI | Median & IQR per unit | Reopen Rate <= 4% | Small Multiples + Box Plot |
| `user` | Daily Priority Queue | KPI | Antrean aktif < jatuh tempo | - | Compact Actionable Table |

## 4. Temuan Statistik & Audit Kepercayaan (Video 1 & 3)
- **Skewness Check:** Mean = X menit vs Median (P50) = Y menit (P95 = Z menit) -> menggunakan uji Non-Parametrik.
- **A/B Testing:** Varian B menghasilkan lift +X% dengan Z-Score = Y (signifikan / belum signifikan).
- **Simpson's Paradox:** Breakdown per unit mengungkap Unit Support mengalami penurunan walau agregat total stabil.

## 5. Dampak Bisnis & Rencana Tindak Lanjut
- Estimasi penghematan/tambahan pendapatan: [Rp X / bulan].
- Link Dashboard Interaktif: `[portfolio_dashboard_starter.html]`.
```

---

## 4. CHECKLIST AUDIT SENIOR DATA ANALYST SEBELUM PUBLIKASI (12-POIN SCORECARD)

- [ ] Bebas *Averaging of Averages* (seluruh persentase memakai $\frac{\sum \text{Numerator}}{\sum \text{Denominator}}$).
- [ ] Bebas `LIMIT 1000` pada kueri agregasi metrik/grafik OLAP.
- [ ] Mematuhi batas beban kognitif (4–5 Kartu KPI + 2–3 Grafik SVG komplementer per layar).
- [ ] Pie / Donut Chart hanya digunakan untuk $< 8$ kategori (2D datar, urut jam 12); $\ge 8$ kategori memakai Horizontal Bar/Treemap, **bebas Radar/Spider, Radial Bar, Word Cloud, Speedometer &amp; efek 3D**.
- [ ] Menyertakan Counter-Metric untuk mencegah *Goodhart's Law*.
- [ ] (`[INV-DASH-15]`) Menyertakan stempel `Data per:`, penanda periode berjalan parsial (MTD/YTD), Tooltip Kamus Metrik `(i)`, &amp; peringatan `Sampel Kecil` di samping persentase.
- [ ] (`[INV-DASH-16]`) Redundansi ikon `▲`/`▼` non-warna untuk buta warna, anotasi peristiwa tren, &amp; *small-cell suppression* ($k \ge 5$) pada sel sensitif.
- [ ] (`[INV-DASH-14 BLUF]`) Judul grafik &amp; ringkasan memakai *Action Title* (`Context → Insight → Action` / BLUF).
- [ ] Lulus peninjauan menggunakan klausa wajib: *"Jadilah seorang Senior Data Analyst profesional dengan referensi kredibel internasional..."* (Skor $\ge 11/12$).

---

## 5. BLUEPRINT 3 PROYEK PORTOFOLIO SIAP KERJA 2026 (METODE SUNDAS KHALID — EX-GOOGLE)

Jangan menaruh dataset klise (Titanic / Iris) di GitHub. Gunakan dataset bisnis nyata `practice_dataset_and_sql_workbook.sql` untuk membangun 3 proyek berdampak terukur:
1. **Proyek 1 — Data Warehouse ETL, Quality Audit &amp; Rekonsiliasi Akurasi:** Terapkan deduplikasi `ROW_NUMBER()`, eksklusi status `cancelled`, penyusunan Data Mart bulanan (`[SOAL 15]`), serta pembuktian rekonsiliasi 0 selisih (`Accuracy Gate`).
2. **Proyek 2 — Diagnostik SLA, Cohort Retention, Funnel &amp; Uji Statistik A/B:** Audit skewness (Box Plot + Raw Dots), identifikasi *Simpson's Paradox* per unit (`[SOAL 7]`), hitung retensi kohort, dan laporkan Z-Test 95% CI eksperimen rollout (`[SOAL 6]`).
3. **Proyek 3 — Dashboard Eksekutif Interaktif BLUF (`portfolio_dashboard_starter.html`):** Sajikan 12 grafik Pure-SVG 0 KB dalam 4 lensa, kamus metrik `(i)`, proteksi *k-Anonymity* (`[SOAL 12]`), dan ringkasan eksekutif 3 kalimat (*Hook → Insight → Rekomendasi ROI*).
