<#
.SYNOPSIS
    Deterministic Redaksi, Senior HRD Conversion & HTML-Only Linter.
.DESCRIPTION
    Validates HTML job application documents (CV / Surat Lamaran) and tracker JSON messages
    against deterministic_redaksi_invariants.md and professional_language_invariants.md.
#>

[CmdletBinding()]
param(
    [string]$HtmlPath = "",
    [ValidateSet("cv", "surat", "combined", "auto")]
    [string]$DocType = "auto",
    [string]$JsonPath = "",
    [string]$AppId = "",
    [switch]$AllowTemplatePlaceholders
)

$ErrorActionPreference = "Stop"

if (-not $HtmlPath -and -not $JsonPath) {
    Write-Error "Berikan minimal -HtmlPath atau -JsonPath."
    exit 1
}

$failures = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()
$passes = [System.Collections.Generic.List[string]]::new()

function Test-ForbiddenLanguage {
    param(
        [string]$Text,
        [string]$ContextLabel,
        [switch]$AllowDynamicWaPlaceholders
    )

    $casualPatterns = @(
        @{ Name = "Sapaan kasual (Halo Kak / Kak / Min)"; Pattern = '(?i)\b(halo\s+kak|kak|min|bro|sis|gan)\b' },
        @{ Name = "Partikel lisan (ya, Bu/Pak / nih / sih / dong)"; Pattern = '(?i)(\bya,?\s*(bu|pak)\b|\b(nih|sih|dong|kok|deh|lho)\b)' },
        @{ Name = "Kosakata lisan (pakai/lewat/kalau/HP/beres/ketemu/cek ulang)"; Pattern = '(?i)(\b(pakai|lewat|kalau|bikin|nggak|gak|enggak|banget|beres|ketemu|cek\s+ulang|hp|pengen|coba-coba|ngurus|nyambung)\b|(?<!terima\s)\bkasih\b)' },
        @{ Name = "Singkatan chat (yg/dgn/utk/tdk/tks/makasih)"; Pattern = '(?i)\b(yg|dgn|utk|tdk|tks|makasih|sy|bpk|krn)\b' },
        @{ Name = "Klise AI (passionate/synergy/semangat membara/visioner/fast learner/antusias/sinergi)"; Pattern = '(?i)\b(passionate|synergy|semangat\s+membara|individu\s+(?:yang\s+)?dinamis|visioner|fast\s+learner|cutting-edge|leverage|antusias|sinergi)\b' },
        @{ Name = "Klise pasif HRD (bertanggung jawab atas/untuk, pekerja keras, berdedikasi tinggi, berkontribusi maksimal, besar harapan saya)"; Pattern = '(?i)(bertanggung\s+jawab\s+(?:untuk|atas)|mampu\s+bekerja\s+di\s+bawah\s+tekanan|pekerja\s+keras|berdedikasi\s+tinggi|berkontribusi\s+maksimal|besar\s+harapan\s+saya|jujur\s+dan\s+ulet|memiliki\s+motivasi\s+tinggi)' },
        @{ Name = "Jejak AI / Bocoran Prompt (em-dash, tanpa placeholder, jargon AI, guna, rekam jejak)"; Pattern = "(?i)(\u2014|tanpa\s+placeholder|NO_PLACEHOLDER|Enterprise\s+Vault|Little'?s\s+Law|berproteksi\s+BOLA|CWE-1236|\bguna\b|terbukti\s+mengeksekusi|rekam\s+jejak|menyelaraskan|\bkomprehensif\b|\bholistik\b)" },
        @{ Name = "Frasa birokratis/AI template (secara efektif dan efisien/dalam rangka/di era/berkomitmen penuh/Melalui surat ini, saya mengajukan)"; Pattern = '(?i)(secara\s+efektif\s+dan\s+efisien|\bdalam\s+rangka\b|\bdi\s+era\b|berkomitmen\s+penuh\s+untuk\s+memberikan|melalui\s+surat\s+ini,?\s+saya\s+(?:mengajukan|bermaksud))' },
        @{ Name = "Jejak AI halus (sangat antusias/tidak diragukan lagi/solusi inovatif/sebagai individu yang)"; Pattern = '(?i)(sangat\s+antusias|tidak\s+diragukan\s+lagi|berkontribusi\s+secara\s+signifikan|solusi\s+inovatif|nilai\s+tambah\s+yang\s+signifikan|sebagai\s+individu\s+yang|memiliki\s+minat\s+yang\s+kuat|memiliki\s+ketertarikan\s+yang\s+besar|dengan\s+senang\s+hati\s+saya)' },
        @{ Name = "Negative framing (belum pernah / hal baru bagi saya)"; Pattern = '(?i)(belum\s+pernah|hal\s+baru\s+bagi\s+saya|meskipun\s+saya\s+belum)' },
        @{ Name = "Kebocoran istilah template/prompt (Kesesuaian JD / melalui informasi lowongan)"; Pattern = '(?i)(\bkesesuaian\s+jd\b|melalui\s+informasi\s+lowongan)' },
        @{ Name = "Kolokasi kata kerja tidak alami (menjaga migrasi / menjaga rilis)"; Pattern = '(?i)\bmenjaga\s+(?:migrasi|rilis)\b' },
        @{ Name = "Pengulangan frasa identik (duplikasi slot)"; Pattern = '(?i)\b(secara\s+teliti|sesuai\s+sop)\b(?:\s+\w+){0,3}\s+\1\b' }
    )

    foreach ($rule in $casualPatterns) {
        if ($Text -match $rule.Pattern) {
            $failures.Add("[$ContextLabel] Pelanggaran bahasa: $($rule.Name) -> cocok dengan '$($Matches[0])'")
        }
    }

    if (-not $AllowTemplatePlaceholders) {
        $textToCheck = $Text
        if ($AllowDynamicWaPlaceholders) {
            $textToCheck = $textToCheck -replace '\{\{(?:SAPAAN_WAKTU|NAMA_WA)\}\}', ''
        }
        if ($textToCheck -match '\{\{[^}]+\}\}|\[(?:Tanggal|Nama|Kota|Sumber|Posisi|Perusahaan|Kebutuhan)[^\]]*\]') {
            $failures.Add("[$ContextLabel] Terdeteksi placeholder belum diganti -> '$($Matches[0])'")
        }
    }

    if ($Text -match '[\uD83C-\uDBFF][\uDC00-\uDFFF]') {
        $failures.Add("[$ContextLabel] Pelanggaran bahasa: Terdeteksi emoji.")
    }
}

function Test-LocationLeak {
    param(
        [string]$PlainText,
        [string]$HtmlSnippet,
        [string]$ContextLabel
    )
    if ($PlainText -match '(?i)\bdi\s+(?:Kerja\s+di\s+lokasi|WFO|WFH|Hybrid|On[\-\s]?site|Tidak\s+dicantumkan|di\s+)') {
        $failures.Add("[$ContextLabel] Kebocoran non-lokasi pada frasa penempatan -> cocok dengan '$($Matches[0])'")
    }
    if ($HtmlSnippet -and $HtmlSnippet -match '(?is)Yth\.\s*Bapak/Ibu[^<]*<br\s*/?>\s*([^<\r\n]+)') {
        $addrLine = $Matches[1].Trim()
        if ($addrLine -match '(?i)^(?:Kerja\s+di\s+lokasi|WFO|WFH|Hybrid|On[\-\s]?site|Tidak\s+dicantumkan.*)$') {
            $failures.Add("[$ContextLabel] Baris alamat tujuan tidak valid (non-lokasi): '$addrLine'")
        }
    }
}

function Test-ParentheticalOverload {
    param(
        [string]$Text,
        [string]$ContextLabel
    )
    $sentences = $Text -split '[.!?\r\n]+'
    foreach ($s in $sentences) {
        $parens = ([regex]::Matches($s, '\([^)]+\)')).Count
        if ($parens -ge 2) {
            $warnings.Add("[$ContextLabel] Terdeteksi >= 2 tanda kurung dalam 1 kalimat (kurangi ritme robotik).")
            break
        }
    }
}

function Get-WordCount {
    param([string]$PlainText)
    $trimmed = ($PlainText -replace '\s+', ' ').Trim()
    if (-not $trimmed) { return 0 }
    return ($trimmed -split '\s+').Count
}

Write-Host "`n================================================================================" -ForegroundColor Cyan
Write-Host " [AUDIT] DETERMINISTIC REDAKSI, HRD CONVERSION & HTML-ONLY LINTER" -ForegroundColor Cyan
Write-Host "================================================================================`n" -ForegroundColor Cyan

# --- 1. AUDIT HTML DOCUMENT ---
if ($HtmlPath) {
    if (-not (Test-Path $HtmlPath)) {
        $failures.Add("[HTML] Berkas tidak ditemukan: $HtmlPath")
    } else {
        $ext = [System.IO.Path]::GetExtension($HtmlPath).ToLowerInvariant()
        if ($ext -ne ".html") {
            $failures.Add("[HTML] Format wajib .html (ditemukan '$ext'). Dilarang generate PDF/DOCX otomatis.")
        } else {
            $passes.Add("[HTML] Ekstensi .html valid (HTML-Only).")
        }

        $rawHtml = Get-Content -Path $HtmlPath -Raw -Encoding UTF8
        $resolvedType = $DocType
        if ($resolvedType -eq "auto") {
            if ($HtmlPath -match '(?i)lamaran_gabungan' -or ($rawHtml -match 'page-break' -and $rawHtml -match 'cover-letter-page' -and $rawHtml -match 'cv-page')) {
                $resolvedType = "combined"
            } elseif ($HtmlPath -match '(?i)surat_lamaran') {
                $resolvedType = "surat"
            } else {
                $resolvedType = "cv"
            }
        }

        # CSS & A4 Layout
        if ($rawHtml -match '@page' -and $rawHtml -match 'size:\s*A4') {
            $passes.Add("[HTML] Aturan cetak @page size:A4 ditemukan.")
        } else {
            $failures.Add("[HTML] CSS @page { size: A4 } tidak ditemukan.")
        }

        if ($rawHtml -match 'white-space:\s*nowrap') {
            $passes.Add("[HTML] Anti-truncation white-space:nowrap ditemukan.")
        } else {
            $failures.Add("[HTML] CSS white-space:nowrap tidak ditemukan pada blok kontak/baris.")
        }

        # Official URL & Zero Truncation
        if ($rawHtml -match 'https://misbahudin98\.github\.io/') {
            $passes.Add("[HTML] Tautan portofolio resmi https://misbahudin98.github.io/ terpasang.")
        } else {
            $failures.Add("[HTML] Tautan resmi https://misbahudin98.github.io/ tidak ditemukan.")
        }

        if ($rawHtml -match '(?i)misbahudin\.com|misbahudin98/github\.io') {
            $failures.Add("[HTML] Terdeteksi tautan lama/typo (misbahudin.com atau misbahudin98/github.io).")
        }

        if ($rawHtml -match 'https://misbahudin98\.github\.io/\.(\s*<|\s*$)') {
            $failures.Add("[HTML] Terdeteksi titik di akhir URL portofolio pada elemen kontak.")
        }

        # Setara S1 & Privacy (wajib pada CV dan Combined; opsional pada Surat Lamaran Value-First)
        if ($resolvedType -ne "surat") {
            if ($rawHtml -match 'Setara S1') {
                $passes.Add("[HTML] Keterangan 'Setara S1' ditemukan.")
            } else {
                $failures.Add("[HTML] Keterangan wajib 'Setara S1' tidak ditemukan.")
            }
        }

        if ($rawHtml -match '\bNIK\b|Nomor\s+SK|No\.\s*SK') {
            $failures.Add("[HTML] Terdeteksi kebocoran data sensitif (NIK atau Nomor SK).")
        }

        # VA Non-API
        if ($rawHtml -match '(?i)integrasi\s+API\s+Virtual\s+Account|Payment\s+Gateway\s+API|API\s+Virtual\s+Account') {
            $failures.Add("[HTML] Klaim tidak akurat: menyebut API Virtual Account / Payment Gateway API.")
        }

        # Strip HTML for text checks
        $bodyMatch = [regex]::Match($rawHtml, '(?s)<body[^>]*>(.*)</body>')
        $bodyHtml = if ($bodyMatch.Success) { $bodyMatch.Groups[1].Value } else { $rawHtml }
        $plainBody = [System.Net.WebUtility]::HtmlDecode(($bodyHtml -replace '<[^>]+>', ' '))
        $wordCount = Get-WordCount -PlainText $plainBody

        Test-ForbiddenLanguage -Text $plainBody -ContextLabel "HTML-$resolvedType"

        if ($resolvedType -eq "combined") {
            $splitMatch = [regex]::Match($bodyHtml, '(?s)^(.*?)<div[^>]*class="[^"]*page-break[^"]*"[^>]*>(.*)$')
            if (-not $splitMatch.Success) {
                $failures.Add("[Combined] Pemisah halaman .page-break tidak ditemukan antara Surat Lamaran dan CV.")
            } else {
                $suratPartHtml = $splitMatch.Groups[1].Value
                $cvPartHtml = $splitMatch.Groups[2].Value
                $suratPlain = [System.Net.WebUtility]::HtmlDecode(($suratPartHtml -replace '<[^>]+>', ' '))
                $cvPlain = [System.Net.WebUtility]::HtmlDecode(($cvPartHtml -replace '<[^>]+>', ' '))
                $suratWc = Get-WordCount -PlainText $suratPlain
                $cvWc = Get-WordCount -PlainText $cvPlain

                Test-ForbiddenLanguage -Text $suratPlain -ContextLabel "Combined-Surat"
                Test-ForbiddenLanguage -Text $cvPlain -ContextLabel "Combined-CV"

                if ($suratPartHtml -match 'ttd_cropped\.png') {
                    $passes.Add("[Combined-Surat] Gambar tanda tangan ttd_cropped.png terpasang di Halaman 1.")
                } else {
                    $failures.Add("[Combined-Surat] Wajib menyematkan ttd_cropped.png pada Halaman 1 (Surat Lamaran).")
                }
                if ($cvPartHtml -match 'ttd_cropped\.png|ttd\.png') {
                    $failures.Add("[Combined-CV] Dilarang memasang tanda tangan pada Halaman 2 (CV).")
                } else {
                    $passes.Add("[Combined-CV] Halaman 2 (CV) bebas gambar tanda tangan.")
                }

                if ($suratPlain -match '(?i)\bKepada\s+Yth\.') {
                    $failures.Add("[Combined-Surat] Pleonasme EYD V: gunakan 'Yth.' tanpa 'Kepada'.")
                }
                Test-LocationLeak -PlainText $suratPlain -HtmlSnippet $suratPartHtml -ContextLabel "Combined-Surat"
                Test-ParentheticalOverload -Text $suratPlain -ContextLabel "Combined-Surat"

                if ($suratWc -lt 130 -or $suratWc -gt 380) {
                    $failures.Add("[Combined-Surat] Jumlah kata ($suratWc) di luar batas aman 1 halaman A4 (130-380 kata).")
                } else {
                    $passes.Add("[Combined-Surat] Jumlah kata ideal ($suratWc kata).")
                }
                $sertaSurat = ([regex]::Matches($suratPlain, '(?i)\bserta\b')).Count
                if ($sertaSurat -gt 2) {
                    $failures.Add("[Combined-Surat] Terlalu banyak pengulangan kata 'serta' ($sertaSurat kali, maks 2).")
                } else {
                    $passes.Add("[Combined-Surat] Ritme kata 'serta' natural ($sertaSurat/2).")
                }

                $idx1 = $cvPartHtml.IndexOf("September 2026")
                $idx2 = $cvPartHtml.IndexOf("Juli 2025")
                $idx3 = $cvPartHtml.IndexOf("Juni 2021")
                if ($idx1 -ge 0 -and $idx2 -gt $idx1 -and $idx3 -gt $idx2) {
                    $passes.Add("[Combined-CV] Urutan kronologis mundur valid (September 2026 -> Juli 2025 -> Juni 2021).")
                } else {
                    $failures.Add("[Combined-CV] Urutan kronologis pengalaman kerja tidak valid.")
                }

                $metricMatches = [regex]::Matches($cvPlain, '(?i)(?:\b\d+(?:[.,]\d+)*\s*(?:%|tahun|data|pengguna|user|Mbps|tests?|assertions|kampus|log|anomali|juz|sesi|peran)\b|Rp\s*\d+|\b\d+\+)')
                if ($metricMatches.Count -ge 4) {
                    $passes.Add("[Combined-CV] Bukti metrik terukur memadai ($($metricMatches.Count) metrik angka ditemukan).")
                } else {
                    $failures.Add("[Combined-CV] Bukti metrik angka kurang ($($metricMatches.Count) ditemukan, minimal 4).")
                }

                $liMatches = [regex]::Matches($cvPartHtml, '(?s)<li[^>]*>(.*?)</li>')
                $overLimitBullets = 0
                foreach ($li in $liMatches) {
                    $liText = [System.Net.WebUtility]::HtmlDecode(($li.Groups[1].Value -replace '<[^>]+>', ' '))
                    $liWords = Get-WordCount -PlainText $liText
                    if ($liWords -gt 34) {
                        $overLimitBullets++
                        $failures.Add("[Combined-CV] Bullet terlalu panjang ($liWords kata, maks 34): '$($liText.Substring(0, [Math]::Min(55, $liText.Length)))...'")
                    }
                }
                if ($overLimitBullets -eq 0 -and $liMatches.Count -gt 0) {
                    $passes.Add("[Combined-CV] Seluruh $($liMatches.Count) bullet ringkas & scannable.")
                }

                if ($cvWc -lt 320 -or $cvWc -gt 580) {
                    $failures.Add("[Combined-CV] Jumlah kata ($cvWc) di luar batas aman 1 halaman A4 (320-580 kata).")
                } else {
                    $passes.Add("[Combined-CV] Jumlah kata ideal ($cvWc kata, pas 1 halaman A4).")
                }

                $sertaCv = ([regex]::Matches($cvPlain, '(?i)\bserta\b')).Count
                if ($sertaCv -gt 4) {
                    $failures.Add("[Combined-CV] Terlalu banyak pengulangan kata 'serta' ($sertaCv kali, maks 4).")
                } else {
                    $passes.Add("[Combined-CV] Ritme kata 'serta' natural ($sertaCv/4).")
                }

                $expSectionMatch = [regex]::Match($cvPartHtml, '(?s)<h2>\s*Pengalaman\s+Kerja\s*</h2>(.*?)<h2>\s*(?:Proyek|Studi)')
                if ($expSectionMatch.Success) {
                    $expBullets = ([regex]::Matches($expSectionMatch.Groups[1].Value, '(?s)<li[^>]*>')).Count
                    if ($expBullets -ne 8) {
                        $failures.Add("[Combined-CV] Jumlah bullet Pengalaman Kerja wajib tepat 8 (ditemukan $expBullets).")
                    } else {
                        $passes.Add("[Combined-CV] Jumlah bullet Pengalaman Kerja tepat 8.")
                    }
                }
            }
        } elseif ($resolvedType -eq "cv") {
            # Chronological order: Sep 2026 < Jul 2025 < Jun 2021
            $idx1 = $rawHtml.IndexOf("September 2026")
            $idx2 = $rawHtml.IndexOf("Juli 2025")
            $idx3 = $rawHtml.IndexOf("Juni 2021")
            if ($idx1 -ge 0 -and $idx2 -gt $idx1 -and $idx3 -gt $idx2) {
                $passes.Add("[CV] Urutan kronologis mundur valid (September 2026 -> Juli 2025 -> Juni 2021).")
            } else {
                $failures.Add("[CV] Urutan kronologis pengalaman kerja tidak valid (wajib September 2026 -> Juli 2025 -> Juni 2021).")
            }

            if ($rawHtml -match 'ttd_cropped\.png|ttd\.png') {
                $failures.Add("[CV] Dilarang memasang tanda tangan pada halaman CV.")
            } else {
                $passes.Add("[CV] Bebas gambar tanda tangan.")
            }

            # Quantified Proof Floor (>= 4 numeric metrics)
            $metricMatches = [regex]::Matches($plainBody, '(?i)(?:\b\d+(?:[.,]\d+)*\s*(?:%|tahun|data|pengguna|user|Mbps|tests?|assertions|kampus|log|anomali|juz|sesi|peran)\b|Rp\s*\d+|\b\d+\+)')
            if ($metricMatches.Count -ge 4) {
                $passes.Add("[CV] Bukti metrik terukur memadai ($($metricMatches.Count) metrik angka ditemukan).")
            } else {
                $failures.Add("[CV] Bukti metrik angka kurang ($($metricMatches.Count) ditemukan, minimal 4 metrik terukur).")
            }

            # Per-bullet word count check (Google XYZ scannability)
            $liMatches = [regex]::Matches($bodyHtml, '(?s)<li[^>]*>(.*?)</li>')
            $longBullets = 0
            $overLimitBullets = 0
            foreach ($li in $liMatches) {
                $liText = [System.Net.WebUtility]::HtmlDecode(($li.Groups[1].Value -replace '<[^>]+>', ' '))
                $liWords = Get-WordCount -PlainText $liText
                if ($liWords -gt 34) {
                    $overLimitBullets++
                    $failures.Add("[CV] Bullet terlalu panjang ($liWords kata, maks 34 kata): '$($liText.Substring(0, [Math]::Min(55, $liText.Length)))...'")
                } elseif ($liWords -gt 28) {
                    $longBullets++
                    $warnings.Add("[CV] Bullet agak panjang ($liWords kata, ideal <= 26 kata): '$($liText.Substring(0, [Math]::Min(55, $liText.Length)))...'")
                }
            }
            if ($overLimitBullets -eq 0 -and $longBullets -eq 0 -and $liMatches.Count -gt 0) {
                $passes.Add("[CV] Seluruh $($liMatches.Count) bullet ringkas & scannable (<= 28 kata/bullet).")
            }

            if ($wordCount -lt 320 -or $wordCount -gt 580) {
                $failures.Add("[CV] Jumlah kata ($wordCount) di luar batas aman 1 halaman A4 (320-580 kata).")
            } elseif ($wordCount -lt 400 -or $wordCount -gt 560) {
                $warnings.Add("[CV] Jumlah kata ($wordCount) sedikit di luar rentang ideal 400-560 kata.")
            } else {
                $passes.Add("[CV] Jumlah kata ideal ($wordCount kata, pas 1 halaman A4).")
            }

            $sertaCount = ([regex]::Matches($plainBody, '(?i)\bserta\b')).Count
            if ($sertaCount -gt 4) {
                $failures.Add("[CV] Terlalu banyak pengulangan kata 'serta' ($sertaCount kali, maks 4).")
            } else {
                $passes.Add("[CV] Ritme kata 'serta' natural ($sertaCount/4).")
            }

            $expSectionMatch = [regex]::Match($bodyHtml, '(?s)<h2>\s*Pengalaman\s+Kerja\s*</h2>(.*?)<h2>\s*(?:Proyek|Studi)')
            if ($expSectionMatch.Success) {
                $expBullets = ([regex]::Matches($expSectionMatch.Groups[1].Value, '(?s)<li[^>]*>')).Count
                if ($expBullets -ne 8) {
                    $failures.Add("[CV] Jumlah bullet Pengalaman Kerja wajib tepat 8 (ditemukan $expBullets).")
                } else {
                    $passes.Add("[CV] Jumlah bullet Pengalaman Kerja tepat 8.")
                }
            }
        } elseif ($resolvedType -eq "surat") {
            if ($rawHtml -match 'ttd_cropped\.png') {
                $passes.Add("[Surat] Gambar tanda tangan ttd_cropped.png terpasang.")
            } else {
                $failures.Add("[Surat] Wajib menyematkan ttd_cropped.png pada blok tanda tangan.")
            }

            if ($plainBody -match '(?i)siap' -and $plainBody -match '(?i)(wawancara|seleksi|tes)') {
                $passes.Add("[Surat] Low-Friction CTA & kesiapan seleksi ditemukan.")
            } else {
                $warnings.Add("[Surat] Pertimbangkan menuliskan kesiapan mengikuti tes/wawancara secara eksplisit.")
            }

            if ($plainBody -match '(?i)\bKepada\s+Yth\.') {
                $failures.Add("[Surat] Pleonasme EYD V: gunakan 'Yth.' tanpa 'Kepada'.")
            }
            Test-LocationLeak -PlainText $plainBody -HtmlSnippet $bodyHtml -ContextLabel "Surat"
            Test-ParentheticalOverload -Text $plainBody -ContextLabel "Surat"

            if ($wordCount -lt 130 -or $wordCount -gt 380) {
                $failures.Add("[Surat] Jumlah kata ($wordCount) di luar batas aman 1 halaman A4 (130-380 kata).")
            } else {
                $passes.Add("[Surat] Jumlah kata ideal ($wordCount kata).")
            }

            $sertaCount = ([regex]::Matches($plainBody, '(?i)\bserta\b')).Count
            if ($sertaCount -gt 2) {
                $failures.Add("[Surat] Terlalu banyak pengulangan kata 'serta' ($sertaCount kali, maks 2).")
            } else {
                $passes.Add("[Surat] Ritme kata 'serta' natural ($sertaCount/2).")
            }
        }
    }
}

# --- 2. AUDIT TRACKER JSON MESSAGES ---
if ($JsonPath) {
    if (-not (Test-Path $JsonPath)) {
        $failures.Add("[JSON] Berkas tidak ditemukan: $JsonPath")
    } else {
        $jsonObj = Get-Content -Path $JsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $apps = @($jsonObj.applications)
        if ($AppId) {
            $apps = @($apps | Where-Object { $_.id -eq $AppId })
            if ($apps.Count -eq 0) {
                $failures.Add("[JSON] ID '$AppId' tidak ditemukan di $JsonPath.")
            }
        }

        $limits = @{
            email    = 230
            whatsapp = 110
            glints   = 110
            linkedin = 100
            other    = 75
        }

        $jsonDir = Split-Path -Parent (Resolve-Path -LiteralPath $JsonPath).Path
        foreach ($app in $apps) {
            $id = $app.id
            if ([string]::IsNullOrWhiteSpace([string]$app.company) -or [string]::IsNullOrWhiteSpace([string]$app.position) -or [string]::IsNullOrWhiteSpace([string]$app.primary_channel)) {
                $failures.Add("[$id/JSON] Field wajib (company / position / primary_channel) tidak boleh kosong.")
            }

            if (([string]$app.notes) -match '(?i)WA-MODE-3|tanpa\s+WA\s+HRD|admin\s+@loker' -and -not [string]::IsNullOrWhiteSpace([string]$app.target_whatsapp)) {
                $failures.Add("[$id/WA-GUARD] Kontradiksi WA-MODE-3/Aggregator: target_whatsapp harus kosong, ditemukan '$($app.target_whatsapp)'.")
            }

            if (-not [string]::IsNullOrWhiteSpace([string]$app.target_email) -and -not [string]::IsNullOrWhiteSpace([string]$app.target_whatsapp)) {
                $waTxtGuard = if ($app.messages) { [string]$app.messages.whatsapp } else { "" }
                if ($waTxtGuard -match '(?i)kirimkan\s+1\s+PDF|bersama\s+pesan\s+ini\s+saya\s+kirimkan') {
                    $failures.Add("[$id/WA-GUARD] Email dan WA keduanya tersedia: redaksi WhatsApp wajib mode konfirmasi (WA-MODE-2), dilarang mengirim/mengklaim lampiran PDF di WA.")
                } elseif ($waTxtGuard -and $waTxtGuard -notmatch '(?i)konfirmasi|mengonfirmasi') {
                    $warnings.Add("[$id/WA-GUARD] Email dan WA keduanya tersedia: disarankan memakai redaksi konfirmasi pengiriman email (WA-MODE-2).")
                }
            }

            if (([string]$app.merged_pdf) -match '(?i)\.html$') {
                $resolvedMerged = Join-Path $jsonDir ([string]$app.merged_pdf)
                if (-not (Test-Path -LiteralPath $resolvedMerged)) {
                    $failures.Add("[$id/JSON] File merged_pdf HTML tidak ditemukan: $($app.merged_pdf)")
                } else {
                    $passes.Add("[$id/JSON] File merged_pdf HTML ditemukan.")
                }
            }

            $msgs = $app.messages
            if (-not $msgs) {
                $failures.Add("[$id/JSON] Objek messages tidak ditemukan.")
                continue
            }

            if (-not $msgs.email -or [string]::IsNullOrWhiteSpace([string]$msgs.email.subject) -or [string]::IsNullOrWhiteSpace([string]$msgs.email.body) -or
                [string]::IsNullOrWhiteSpace([string]$msgs.whatsapp) -or [string]::IsNullOrWhiteSpace([string]$msgs.glints) -or
                [string]::IsNullOrWhiteSpace([string]$msgs.linkedin) -or [string]::IsNullOrWhiteSpace([string]$msgs.other)) {
                $failures.Add("[$id/JSON] Pesan 5 saluran (email.subject, email.body, whatsapp, glints, linkedin, other) wajib terisi lengkap.")
            }

            $channels = @{
                email    = if ($msgs.email) { [string]$msgs.email.body } else { "" }
                whatsapp = [string]$msgs.whatsapp
                glints   = [string]$msgs.glints
                linkedin = [string]$msgs.linkedin
                other    = [string]$msgs.other
            }

            foreach ($ch in $channels.Keys) {
                $txt = $channels[$ch]
                if (-not $txt) { continue }
                $label = "$id/$ch"
                Test-ForbiddenLanguage -Text $txt -ContextLabel $label -AllowDynamicWaPlaceholders:($ch -eq "whatsapp")

                if ($txt -match '(?i)Perkenalkan,\s*nama\s+saya') {
                    $failures.Add("[$label] Pembuka pasif ('Perkenalkan, nama saya...'). Gunakan Value-Hook First.")
                }

                if ($txt -match '(?i)\bKepada\s+Yth\.') {
                    $warnings.Add("[$label] Pleonasme EYD V: gunakan 'Yth.' tanpa 'Kepada'.")
                }

                if ($ch -in @("email", "glints", "linkedin") -and $txt -match '(?i)\bSelamat\s+(?:pagi|siang|sore)\b') {
                    $warnings.Add("[$label] Gunakan sapaan formal lintas waktu ('Yth.' / 'Dengan hormat,') tanpa 'Selamat pagi/siang/sore'.")
                }

                if ($ch -eq "email" -and $txt -match '(?i)\bdi\s+Tempat\b') {
                    $warnings.Add("[$label] Hindari 'di Tempat' pada Email (cegah salinan format Surat Lamaran).")
                }

                if ($ch -eq "email") {
                    Test-LocationLeak -PlainText $txt -HtmlSnippet "" -ContextLabel $label
                    if ($txt -match '(?m)^Yth\.\s*Bapak/Ibu[^\r\n]*\r?\n(?:Kerja\s+di\s+lokasi|WFO|WFH|Hybrid|On[\-\s]?site|Tidak\s+dicantumkan[^\r\n]*)\r?$') {
                        $failures.Add("[$label] Baris kota pada Email tidak valid (non-lokasi).")
                    }
                }

                Test-ParentheticalOverload -Text $txt -ContextLabel $label

                $sertaChat = ([regex]::Matches($txt, '(?i)\bserta\b')).Count
                $maxSertaChat = if ($ch -eq "email") { 2 } else { 1 }
                if ($sertaChat -gt $maxSertaChat) {
                    $warnings.Add("[$label] Pengulangan 'serta' ($sertaChat kali) melebihi batas natural ($maxSertaChat).")
                }

                if ($txt -notmatch 'https://misbahudin98\.github\.io/') {
                    $warnings.Add("[$label] Tidak mencantumkan tautan resmi https://misbahudin98.github.io/.")
                }

                $wc = Get-WordCount -PlainText $txt
                $maxWc = $limits[$ch]
                if ($wc -gt $maxWc) {
                    $warnings.Add("[$label] Panjang pesan ($wc kata) melebihi batas target ($maxWc kata).")
                } else {
                    $passes.Add("[$label] Lolos cek bahasa & panjang ($wc kata).")
                }
            }
        }
    }
}

# --- 3. REPORT ---
if ($passes.Count -gt 0) {
    Write-Host "PASS ($($passes.Count)):" -ForegroundColor Green
    foreach ($p in $passes) { Write-Host "  [OK] $p" -ForegroundColor Green }
}
if ($warnings.Count -gt 0) {
    Write-Host "`nWARNINGS ($($warnings.Count)):" -ForegroundColor Yellow
    foreach ($w in $warnings) { Write-Host "  [WARN] $w" -ForegroundColor Yellow }
}
if ($failures.Count -gt 0) {
    Write-Host "`nFAILURES ($($failures.Count)):" -ForegroundColor Red
    foreach ($f in $failures) { Write-Host "  [FAIL] $f" -ForegroundColor Red }
    Write-Host "`nSTATUS: FAIL" -ForegroundColor Red
    exit 1
}

Write-Host "`nSTATUS: PASS (Semua gerbang deterministik terpenuhi)" -ForegroundColor Green
exit 0
