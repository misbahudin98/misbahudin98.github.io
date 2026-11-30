-- ============================================================================
-- HYPERION VAULT: DATA MASTERY SQL WORKBOOK & REALISTIC PRACTICE DATASET
-- Kompatibel: SQLite 3 (dapat dijalankan langsung via sqlite3 / Python sqlite3)
-- Mencakup: Video 1 (Statistik/Outlier), Video 3 (Audit AVG & A/B Z-Test),
--           Video 4 (12 Pola SQL), dan Aturan Repo ([INV-DASH-04 & 07]).
-- ============================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS web_events;
DROP TABLE IF EXISTS app_logins;
DROP TABLE IF EXISTS ab_experiment_users;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS dim_users;
DROP TABLE IF EXISTS dim_units;

-- 1. DIMENSION TABLES (Kimball Star Schema)
CREATE TABLE dim_units (
    unit_id INTEGER PRIMARY KEY,
    unit_code TEXT NOT NULL UNIQUE,
    unit_name TEXT NOT NULL
);

CREATE TABLE dim_users (
    user_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    plan_type TEXT NOT NULL CHECK (plan_type IN ('Starter', 'Enterprise')),
    unit_code TEXT NOT NULL,
    joined_at DATE NOT NULL
);

-- 2. TRANSACTION FACT TABLES
CREATE TABLE fact_orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    unit_code TEXT NOT NULL,
    order_date DATE NOT NULL,
    amount REAL NOT NULL,
    resolution_minutes INTEGER NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('completed', 'pending', 'rejected', 'cancelled')),
    FOREIGN KEY (user_id) REFERENCES dim_users(user_id)
);

CREATE INDEX idx_orders_date_status ON fact_orders(order_date, status);
CREATE INDEX idx_orders_unit_date ON fact_orders(unit_code, order_date);

CREATE TABLE web_events (
    event_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_time DATETIME NOT NULL,
    event_name TEXT NOT NULL CHECK (event_name IN ('view_product', 'add_to_cart', 'checkout_paid'))
);

CREATE TABLE app_logins (
    login_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    login_timestamp DATETIME NOT NULL
);

CREATE TABLE ab_experiment_users (
    exp_user_id INTEGER PRIMARY KEY,
    variant TEXT NOT NULL CHECK (variant IN ('A', 'B')),
    converted INTEGER NOT NULL CHECK (converted IN (0, 1))
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    manager_id INTEGER NULL,
    salary INTEGER NOT NULL
);

-- ============================================================================
-- SEED DATA REALISTIS (Dengan Outlier, Duplikat, Streak, Session & Simpson)
-- ============================================================================
INSERT INTO dim_units VALUES
    (1, 'operations', 'Operasional'),
    (2, 'finance', 'Keuangan'),
    (3, 'support', 'Layanan');

INSERT INTO dim_users VALUES
    (1, 'Alya Putri',   'alya@example.com',  'Enterprise', 'operations', '2026-01-05'),
    (2, 'Bima Pratama', 'bima@example.com',  'Enterprise', 'operations', '2026-01-12'),
    (3, 'Citra Lestari','citra@example.com', 'Starter',    'finance',    '2026-01-18'),
    (4, 'Dimas Saputra','dimas@example.com', 'Starter',    'finance',    '2026-02-02'),
    (5, 'Eka Wijaya',   'eka@example.com',   'Enterprise', 'support',    '2026-02-10'),
    (6, 'Farah Nadia',  'farah@example.com', 'Starter',    'support',    '2026-02-14'),
    (7, 'Gilang Ramadhan','gilang@example.com','Starter',  'support',    '2026-03-01'),
    (8, 'Hana Kusuma',  'hana@example.com',  'Enterprise', 'operations', '2026-03-04');

-- Order data: mencakup outlier waktu 4500 menit & unit support bervolume kecil tapi rasio rendah
INSERT INTO fact_orders VALUES
    (101, 1, 'operations', '2026-03-01', 1500000, 15, 'completed'),
    (102, 1, 'operations', '2026-03-02', 2200000, 18, 'completed'),
    (103, 2, 'operations', '2026-03-03', 1800000, 14, 'completed'),
    (104, 2, 'operations', '2026-03-04', 2500000, 22, 'completed'),
    (105, 8, 'operations', '2026-03-05', 3100000, 19, 'completed'),
    (106, 8, 'operations', '2026-03-06', 1200000, 16, 'completed'),
    (107, 1, 'operations', '2026-03-07', 2700000, 20, 'completed'),
    (108, 2, 'operations', '2026-03-08', 1900000, 21, 'completed'),
    (109, 8, 'operations', '2026-03-09', 1400000, 17, 'completed'),
    (110, 1, 'operations', '2026-03-10',  950000, 45, 'pending'),
    (111, 3, 'finance',    '2026-03-01', 4200000, 12, 'completed'),
    (112, 3, 'finance',    '2026-03-03', 3800000, 14, 'completed'),
    (113, 4, 'finance',    '2026-03-05',  650000, 25, 'completed'),
    (114, 4, 'finance',    '2026-03-07',  750000, 28, 'rejected'),
    (115, 5, 'support',    '2026-03-02',  500000, 24, 'completed'),
    (116, 6, 'support',    '2026-03-04',  450000, 35, 'rejected'),
    (117, 7, 'support',    '2026-03-06',  300000, 4500, 'rejected'), -- Outlier ekstrem 4500 menit!
    (118, 6, 'support',    '2026-03-08',  400000, 3800, 'pending'),  -- Outlier ekstrem 3800 menit!
    (119, 7, 'support',    '2026-03-09',  550000, 20, 'cancelled'); -- Wajib dieksklusi dari pipeline aktif!

-- App Logins (terdapat login ganda di hari sama + streak 4 hari berturut untuk user 1)
INSERT INTO app_logins VALUES
    (1, 1, '2026-03-01 08:05:00'),
    (2, 1, '2026-03-01 19:20:00'), -- login ke-2 di hari sama
    (3, 1, '2026-03-02 09:00:00'),
    (4, 1, '2026-03-03 09:15:00'),
    (5, 1, '2026-03-04 10:00:00'), -- streak 4 hari (1..4 Mar)
    (6, 1, '2026-03-07 11:00:00'), -- gap
    (7, 2, '2026-03-01 07:45:00'),
    (8, 2, '2026-03-02 08:10:00'); -- hanya 2 hari

-- Clickstream Web Events (jeda > 30 menit membentuk sesi baru)
INSERT INTO web_events VALUES
    (1, 1, '2026-03-10 09:00:00', 'view_product'),
    (2, 1, '2026-03-10 09:06:00', 'add_to_cart'),
    (3, 1, '2026-03-10 09:12:00', 'checkout_paid'), -- Sesi 1 sukses bayar
    (4, 1, '2026-03-10 11:30:00', 'view_product'),  -- Jeda > 30 menit = Sesi 2
    (5, 1, '2026-03-10 11:35:00', 'add_to_cart'),   -- Sesi 2 drop sebelum bayar
    (6, 3, '2026-03-10 14:00:00', 'view_product'),
    (7, 3, '2026-03-10 14:04:00', 'checkout_paid');

-- A/B Test records
INSERT INTO ab_experiment_users VALUES
    (1,'A',0),(2,'A',0),(3,'A',1),(4,'A',0),(5,'A',0),(6,'A',0),(7,'A',0),(8,'A',1),(9,'A',0),(10,'A',0),
    (11,'B',1),(12,'B',1),(13,'B',0),(14,'B',1),(15,'B',0),(16,'B',1),(17,'B',1),(18,'B',0),(19,'B',1),(20,'B',0);

-- Employees hierarchy
INSERT INTO employees VALUES
    (100, 'Nadia (VP)',      NULL, 45000000),
    (101, 'Rafi (Manager)',  100,  25000000),
    (102, 'Sinta (Lead)',    101,  27000000), -- Bergaji > manajernya!
    (103, 'Taufik (Staff)',  102,  12000000);

-- ============================================================================
-- SOLUSI REFERENSI LATIHAN (Silakan coba dulu sebelum membaca bagian bawah)
-- ============================================================================

-- [SOAL 1 — Video 3 & 1] Audit Mean vs Outlier SLA per Unit
SELECT
    unit_code,
    COUNT(*) AS total_orders,
    ROUND(AVG(resolution_minutes), 1) AS mean_minutes,
    MAX(resolution_minutes) AS max_outlier_minutes,
    SUM(CASE WHEN resolution_minutes > 60 THEN 1 ELSE 0 END) AS outlier_count
FROM fact_orders
WHERE status <> 'cancelled'
GROUP BY unit_code;

-- [SOAL 2 — Repo INV-DASH-07] Perbandingan Averaging of Averages (SALAH) vs Rasio Atomik (BENAR)
WITH per_unit AS (
    SELECT
        unit_code,
        SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS comp_cnt,
        COUNT(*) AS tot_cnt,
        ROUND(SUM(CASE WHEN status = 'completed' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2) AS unit_rate
    FROM fact_orders
    WHERE status <> 'cancelled'
    GROUP BY unit_code
)
SELECT
    ROUND(AVG(unit_rate), 2) AS salah_averaging_of_averages,
    ROUND(SUM(comp_cnt) * 100.0 / NULLIF(SUM(tot_cnt), 0), 2) AS benar_atomic_weighted_rate
FROM per_unit;

-- [SOAL 3 — Video 4 Pola 4] Gaps & Islands (Streak Login >= 3 Hari Berturut-turut)
WITH uniq_days AS (
    SELECT DISTINCT user_id, DATE(login_timestamp) AS dt
    FROM app_logins
),
islands AS (
    SELECT
        user_id,
        dt,
        DATE(dt, '-' || ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY dt) || ' days') AS grp_key
    FROM uniq_days
)
SELECT user_id, MIN(dt) AS streak_start, MAX(dt) AS streak_end, COUNT(*) AS streak_days
FROM islands
GROUP BY user_id, grp_key
HAVING COUNT(*) >= 3;

-- [SOAL 4 — Video 4 Pola 5 & 6] Event Sessionization (gap > 30m) + Session Conversion
WITH flagged AS (
    SELECT
        user_id,
        event_time,
        event_name,
        CASE
            WHEN LAG(event_time) OVER (PARTITION BY user_id ORDER BY event_time) IS NULL THEN 1
            WHEN (JULIANDAY(event_time) - JULIANDAY(LAG(event_time) OVER (PARTITION BY user_id ORDER BY event_time))) * 1440 > 30 THEN 1
            ELSE 0
        END AS is_new_session
    FROM web_events
),
sessions AS (
    SELECT
        user_id,
        event_name,
        SUM(is_new_session) OVER (PARTITION BY user_id ORDER BY event_time) AS session_id
    FROM flagged
),
per_session AS (
    SELECT user_id, session_id, MAX(CASE WHEN event_name = 'checkout_paid' THEN 1 ELSE 0 END) AS is_paid
    FROM sessions
    GROUP BY user_id, session_id
)
SELECT
    COUNT(*) AS total_sessions,
    SUM(is_paid) AS paid_sessions,
    ROUND(SUM(is_paid) * 100.0 / NULLIF(COUNT(*), 0), 2) AS session_conversion_pct
FROM per_session;

-- [SOAL 5 — Video 4 Pola 11] Recursive CTE Menelusuri Bawahan VP (id = 100)
WITH RECURSIVE org_tree AS (
    SELECT id, name, manager_id, 0 AS depth_level FROM employees WHERE id = 100
    UNION ALL
    SELECT e.id, e.name, e.manager_id, t.depth_level + 1
    FROM employees e
    JOIN org_tree t ON e.manager_id = t.id
)
SELECT id, name, depth_level FROM org_tree WHERE depth_level > 0;

-- [SOAL 6 — Video 3] Two-Proportion Z-Test A/B Testing di SQLite
WITH ab AS (
    SELECT
        SUM(CASE WHEN variant = 'A' THEN 1 ELSE 0 END) AS n_a,
        SUM(CASE WHEN variant = 'A' THEN converted ELSE 0 END) AS c_a,
        SUM(CASE WHEN variant = 'B' THEN 1 ELSE 0 END) AS n_b,
        SUM(CASE WHEN variant = 'B' THEN converted ELSE 0 END) AS c_b
    FROM ab_experiment_users
),
rates AS (
    SELECT
        n_a, c_a, c_a * 1.0 / n_a AS p_a,
        n_b, c_b, c_b * 1.0 / n_b AS p_b,
        (c_a + c_b) * 1.0 / (n_a + n_b) AS p_pool
    FROM ab
)
SELECT
    ROUND(p_a * 100, 2) AS conv_a_pct,
    ROUND(p_b * 100, 2) AS conv_b_pct,
    ROUND((p_b - p_a) / SQRT(p_pool * (1.0 - p_pool) * (1.0 / n_a + 1.0 / n_b)), 3) AS z_score
FROM rates;

-- [SOAL 7 — Senior Analyst Chart] Pareto 80/20 Kontribusi Nilai Kegagalan/Pending per Unit
WITH issues AS (
    SELECT
        unit_code,
        COUNT(*) AS issue_count,
        SUM(amount) AS at_risk_amount
    FROM fact_orders
    WHERE status IN ('rejected', 'pending')
    GROUP BY unit_code
)
SELECT
    unit_code,
    issue_count,
    at_risk_amount,
    ROUND(SUM(at_risk_amount) OVER (ORDER BY at_risk_amount DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) * 100.0
          / NULLIF(SUM(at_risk_amount) OVER (), 0), 2) AS cumulative_pct
FROM issues
ORDER BY at_risk_amount DESC;

-- [SOAL 8 — Senior Analyst Chart] SPC Control Chart (Rata-rata + Batas Kendali UCL/LCL +-3 Sigma)
WITH stats AS (
    SELECT
        AVG(resolution_minutes) AS center_line,
        SQRT(AVG(resolution_minutes * resolution_minutes) - AVG(resolution_minutes) * AVG(resolution_minutes)) AS sigma
    FROM fact_orders
    WHERE status <> 'cancelled'
)
SELECT
    f.order_id,
    f.unit_code,
    f.resolution_minutes,
    ROUND(s.center_line, 1) AS avg_cl,
    ROUND(s.center_line + 3 * s.sigma, 1) AS ucl_3sigma,
    CASE WHEN f.resolution_minutes > (s.center_line + 3 * s.sigma) THEN 'OUTLIER_SPECIAL_CAUSE' ELSE 'IN_CONTROL' END AS spc_status
FROM fact_orders f
CROSS JOIN stats s
WHERE f.status <> 'cancelled'
ORDER BY f.order_id;

-- [SOAL 9 — Grafik Klasik Histogram] Pengelompokan Bin Durasi SLA untuk Audit Skewness
SELECT
    CASE
        WHEN resolution_minutes <= 20 THEN '01. <= 20 mnt (Cepat)'
        WHEN resolution_minutes <= 60 THEN '02. 21-60 mnt (Normal)'
        WHEN resolution_minutes <= 500 THEN '03. 61-500 mnt (Lambat)'
        ELSE '04. > 500 mnt (Outlier Ekstrem)'
    END AS sla_bin,
    COUNT(*) AS freq_count
FROM fact_orders
WHERE status <> 'cancelled'
GROUP BY sla_bin
ORDER BY sla_bin;

-- [SOAL 10 — Grafik Klasik Pie/Donut < 8 Kategori] Proporsi 3 Status Order Aktif (Urut Terbesar -> Terkecil)
SELECT
    status,
    COUNT(*) AS status_count,
    ROUND(COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (), 0), 2) AS share_pct
FROM fact_orders
WHERE status <> 'cancelled'
GROUP BY status
ORDER BY status_count DESC;

-- [SOAL 11 — Guardrail INV-DASH-15] Low-Denominator / Small-Sample Guard per Unit
-- Mencegah bias 1/1 = 100% mengalahkan unit bervolume besar dengan flag eksplisit
SELECT
    u.unit_name,
    COUNT(*) AS sample_n,
    SUM(CASE WHEN f.status = 'completed' THEN 1 ELSE 0 END) AS completed_n,
    ROUND(
        SUM(CASE WHEN f.status = 'completed' THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS completion_rate_pct,
    CASE
        WHEN COUNT(*) < 5 THEN 'LOW_SAMPLE (n < 5) - Baca Hati-Hati'
        ELSE 'STATISTICALLY_STABLE'
    END AS sample_guard_flag
FROM fact_orders f
JOIN dim_units u ON f.unit_code = u.unit_code
WHERE f.status <> 'cancelled'
GROUP BY u.unit_code, u.unit_name
ORDER BY (CASE WHEN COUNT(*) >= 5 THEN 0 ELSE 1 END), completion_rate_pct DESC;

-- [SOAL 12 — Guardrail INV-DASH-16] Privasi k-Anonymity (Small-Cell Suppression k >= 5)
-- Sel agregat Unit x Bulan dengan COUNT(*) < 5 wajib disupresi (NULL) agar individu tidak terlacak balik
SELECT
    u.unit_name,
    strftime('%Y-%m', f.order_date) AS month_key,
    COUNT(*) AS cell_count,
    CASE
        WHEN COUNT(*) < 5 THEN NULL
        ELSE SUM(f.amount)
    END AS protected_total_amount,
    CASE
        WHEN COUNT(*) < 5 THEN NULL
        ELSE ROUND(AVG(f.resolution_minutes), 1)
    END AS protected_avg_sla_min,
    CASE
        WHEN COUNT(*) < 5 THEN 'SUPPRESSED_K_LT_5'
        ELSE 'VISIBLE'
    END AS privacy_status
FROM fact_orders f
JOIN dim_units u ON f.unit_code = u.unit_code
WHERE f.status <> 'cancelled'
GROUP BY u.unit_code, u.unit_name, strftime('%Y-%m', f.order_date)
ORDER BY u.unit_name, month_key;

-- [SOAL 13 — 100% Stacked Bar Composition] Proporsi Status (%) per Unit Secara Adil
-- Menggantikan banyak Donut/Pie Chart berjajar dengan perbandingan komposisi proporsi per grup
SELECT
    u.unit_name,
    f.status,
    COUNT(*) AS status_count,
    ROUND(
        COUNT(*) * 100.0 / NULLIF(SUM(COUNT(*)) OVER (PARTITION BY u.unit_code), 0),
        2
    ) AS unit_share_pct
FROM fact_orders f
JOIN dim_units u ON f.unit_code = u.unit_code
WHERE f.status <> 'cancelled'
GROUP BY u.unit_code, u.unit_name, f.status
ORDER BY u.unit_name, unit_share_pct DESC;

-- [SOAL 14 — Bump Chart Ranking Over Time] Pergeseran Peringkat Omzet Unit Lintas Bulan
-- Melacak siapa naik ke peringkat #1 dan siapa turun sepanjang Q1 2026
WITH monthly_unit_rev AS (
    SELECT
        strftime('%Y-%m', f.order_date) AS month_key,
        u.unit_name,
        SUM(CASE WHEN f.status = 'completed' THEN f.amount ELSE 0 END) AS completed_revenue
    FROM fact_orders f
    JOIN dim_units u ON f.unit_code = u.unit_code
    GROUP BY strftime('%Y-%m', f.order_date), u.unit_code, u.unit_name
)
SELECT
    month_key,
    unit_name,
    completed_revenue,
    RANK() OVER (PARTITION BY month_key ORDER BY completed_revenue DESC) AS monthly_rank
FROM monthly_unit_rev
ORDER BY month_key, monthly_rank;

-- [SOAL 15 — Video 5 & 7: DWH Data Mart Rollup & Audit Rekonsiliasi Akurasi (Accuracy Gate)]
-- Mensimulasikan Data Mart bulanan teragregasi lalu merekonsiliasi nilainya terhadap fact_orders mentah (diff = 0.0)
WITH dm_unit_monthly_kpi AS (
    SELECT
        strftime('%Y-%m', f.order_date) AS month_key,
        u.unit_code,
        COUNT(*) AS active_orders_cnt,
        SUM(CASE WHEN f.status = 'completed' THEN f.amount ELSE 0 END) AS dm_completed_revenue
    FROM fact_orders f
    JOIN dim_units u ON f.unit_code = u.unit_code
    WHERE f.status <> 'cancelled'
    GROUP BY strftime('%Y-%m', f.order_date), u.unit_code
),
raw_fact_totals AS (
    SELECT
        COUNT(*) AS raw_active_cnt,
        SUM(CASE WHEN status = 'completed' THEN amount ELSE 0 END) AS raw_completed_revenue
    FROM fact_orders
    WHERE status <> 'cancelled'
),
mart_totals AS (
    SELECT
        SUM(active_orders_cnt) AS mart_active_cnt,
        SUM(dm_completed_revenue) AS mart_completed_revenue
    FROM dm_unit_monthly_kpi
)
SELECT
    r.raw_active_cnt,
    m.mart_active_cnt,
    (r.raw_active_cnt - m.mart_active_cnt) AS row_count_diff,
    r.raw_completed_revenue,
    m.mart_completed_revenue,
    ROUND(r.raw_completed_revenue - m.mart_completed_revenue, 2) AS revenue_diff,
    CASE
        WHEN r.raw_active_cnt = m.mart_active_cnt AND ABS(r.raw_completed_revenue - m.mart_completed_revenue) < 0.01
        THEN 'RECONCILED_OK'
        ELSE 'MISMATCH_ALERT'
    END AS reconciliation_status
FROM raw_fact_totals r
CROSS JOIN mart_totals m;


