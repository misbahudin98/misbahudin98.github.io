<#
.SYNOPSIS
    Deterministic Job Application HTML & Tracker JSON Compiler (Cross-Model Safe).
.DESCRIPTION
    Compiles atomic slot JSON into locked A4 HTML (CV / Surat / Combined),
    5-channel messages, and upserts into tracker/applications.json, then runs audit-redaksi.ps1.
#>

[CmdletBinding()]
param(
    [string]$SpecPath = "",
    [string]$SpecJson = "",
    [ValidateSet("combined", "cv", "surat")]
    [string]$DocType = "combined",
    [string]$TrackerPath = "tracker/applications.json",
    [switch]$SkipTrackerUpdate,
    [switch]$SkipAudit
)

$ErrorActionPreference = "Stop"

if (-not $SpecPath -and -not $SpecJson) {
    Write-Error "Berikan -SpecPath atau -SpecJson."
    exit 1
}

$rawSpec = if ($SpecPath) {
    if (-not (Test-Path -LiteralPath $SpecPath)) {
        Write-Error "File spec tidak ditemukan: $SpecPath"
        exit 1
    }
    Get-Content -LiteralPath $SpecPath -Raw -Encoding UTF8
} else {
    $SpecJson
}

$spec = $rawSpec | ConvertFrom-Json

$requiredFields = @("company", "position", "location", "track", "wa_mode", "jd_keywords", "jd_core_need")
foreach ($rf in $requiredFields) {
    $val = $spec.$rf
    if ($null -eq $val -or ($val -is [string] -and [string]::IsNullOrWhiteSpace($val))) {
        Write-Error "Field wajib '$rf' kosong atau tidak ada di spec."
        exit 1
    }
}

$trackBanksPath = Join-Path $PSScriptRoot "..\references\track_banks.json"
if (-not (Test-Path -LiteralPath $trackBanksPath)) {
    Write-Error "File track_banks.json tidak ditemukan: $trackBanksPath"
    exit 1
}
$trackBanks = Get-Content -LiteralPath $trackBanksPath -Raw -Encoding UTF8 | ConvertFrom-Json

$trackKey = ([string]$spec.track).Trim().ToUpperInvariant()
$tb = $trackBanks.$trackKey
if ($null -eq $tb) {
    Write-Error "Track tidak valid: '$trackKey'. Gunakan TRACK-A, TRACK-B, TRACK-C, atau TRACK-D."
    exit 1
}

function Get-OptionalProp {
    param($Obj, [string]$Name, $DefaultValue)
    $p = $Obj.PSObject.Properties[$Name]
    if ($null -eq $p -or $null -eq $p.Value) { return $DefaultValue }
    if ($p.Value -is [string] -and [string]::IsNullOrWhiteSpace($p.Value)) { return $DefaultValue }
    return $p.Value
}

function ConvertTo-PascalToken {
    param([string]$Text)
    $tokens = [regex]::Split($Text, '[^a-zA-Z0-9]+') | Where-Object { $_ -ne '' }
    $sb = [System.Text.StringBuilder]::new()
    foreach ($t in $tokens) {
        $null = $sb.Append($t.Substring(0, 1).ToUpperInvariant())
        if ($t.Length -gt 1) {
            $null = $sb.Append($t.Substring(1))
        }
    }
    return $sb.ToString()
}

function Format-IndonesianDate {
    param([datetime]$Dt)
    $months = @("", "Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember")
    return "$($Dt.Day) $($months[$Dt.Month]) $($Dt.Year)"
}

function HtmlEnc {
    param([string]$Text)
    return [System.Net.WebUtility]::HtmlEncode($Text)
}

function Resolve-CleanLocationText {
    param([string]$RawText)
    if ([string]::IsNullOrWhiteSpace($RawText)) { return "" }
    $t = $RawText.Trim()
    if ($t -match '(?i)^(?:-|n/?a|tidak\s+(?:dicantumkan|disebutkan|diketahui).*|belum\s+.*|cek\s+di\s+formulir.*)$') {
        return ""
    }
    $t = $t -replace '(?i)\b(?:kerja\s+di\s+lokasi|wfo|wfh|hybrid|remote|on[\-\s]?site|full[\-\s]?time|penuh\s+waktu)\b', ' '
    $t = ($t -replace '\s+', ' ').Trim()
    $t = $t -replace '^[\s,\-\/\(\)\|]+|[\s,\-\/\(\)\|]+$', ''
    $t = $t -replace '(?i)^di\s+', ''
    $t = ($t -replace '\s+', ' ').Trim()
    if ([string]::IsNullOrWhiteSpace($t)) { return "" }
    return $t
}

function Resolve-SuratCity {
    param(
        [string]$Loc,
        [string]$Place
    )
    $clean = Resolve-CleanLocationText $Loc
    if (-not $clean) {
        $clean = Resolve-CleanLocationText $Place
    }
    if (-not $clean) {
        return @{
            SuratAddress = "di Tempat"
            EmailAddress = ""
        }
    }
    $segments = @($clean -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
    while ($segments.Count -gt 1) {
        $last = $segments[$segments.Count - 1]
        if ($last -match '^\d{5}$' -or $last -match '(?i)^(?:jawa\s+timur|jawa\s+tengah|jawa\s+barat|dki\s+jakarta|di\s+yogyakarta|yogyakarta|banten|bali|indonesia)$') {
            $segments = @($segments[0..($segments.Count - 2)])
        } else {
            break
        }
    }
    $city = if ($segments.Count -gt 0) { $segments[$segments.Count - 1] } else { $clean }
    return @{
        SuratAddress = $city
        EmailAddress = $city
    }
}

function Resolve-PlacementPhrase {
    param(
        [string]$Place,
        [string]$Loc
    )
    $cleanPlace = Resolve-CleanLocationText $Place
    if (-not $cleanPlace) {
        $cleanPlace = Resolve-CleanLocationText $Loc
    }
    if ($cleanPlace) {
        return "di $cleanPlace"
    }
    $combined = "$Place $Loc"
    if ($combined -match '(?i)\b(?:remote|wfh)\b') {
        return "secara remote"
    }
    if ($combined -match '(?i)\b(?:kerja\s+di\s+lokasi|wfo|on[\-\s]?site)\b') {
        return "di lokasi kerja yang ditetapkan"
    }
    return "sesuai penempatan perusahaan"
}

$company      = ([string]$spec.company).Trim()
$position     = ([string]$spec.position).Trim()
$location     = ([string]$spec.location).Trim()
$placement    = ([string](Get-OptionalProp $spec "placement" $location)).Trim()
$sourceInfo   = ([string](Get-OptionalProp $spec "source" "informasi lowongan")).Trim()
$targetEmail  = ([string](Get-OptionalProp $spec "target_email" "")).Trim()
$waMode       = ([string]$spec.wa_mode).Trim().ToUpperInvariant()
$targetWa     = ([string](Get-OptionalProp $spec "target_whatsapp" "")).Trim()
$targetWaName = ([string](Get-OptionalProp $spec "target_whatsapp_name" "")).Trim()
$primaryCh    = ([string](Get-OptionalProp $spec "primary_channel" "Email")).Trim()
$salaryRange  = ([string](Get-OptionalProp $spec "salary_range" "Tidak dicantumkan")).Trim()
$workDays     = ([string](Get-OptionalProp $spec "work_days" "")).Trim()
$workHours    = ([string](Get-OptionalProp $spec "work_hours" "")).Trim()
$filenameRule = ([string](Get-OptionalProp $spec "filename_rule" "")).Trim()
$qualNote     = ([string](Get-OptionalProp $spec "qualifications_note" "")).Trim()
$statusVal    = ([string](Get-OptionalProp $spec "status" "Siap Kirim")).Trim()
$now          = Get-Date
$dateId       = ([string](Get-OptionalProp $spec "date_id" (Format-IndonesianDate $now))).Trim()
$createdAt    = ([string](Get-OptionalProp $spec "created_at" ($now.ToString("yyyy-MM-dd")))).Trim()
$jdCoreNeed   = ([string]$spec.jd_core_need).Trim()

$jdKeywords = @($spec.jd_keywords | ForEach-Object { ([string]$_).Trim() } | Where-Object { $_ -ne "" })
if ($jdKeywords.Count -eq 0) {
    Write-Error "jd_keywords wajib berisi minimal 1 kata kunci."
    exit 1
}
$jdKwStr = $jdKeywords -join ", "

$benefitsArr = @($spec.benefits | ForEach-Object { ([string]$_).Trim() } | Where-Object { $_ -ne "" })
if ($benefitsArr.Count -eq 0) { $benefitsArr = @("Tidak dicantumkan di poster") }

$reqDocsArr = @($spec.required_docs | ForEach-Object { ([string]$_).Trim() } | Where-Object { $_ -ne "" })
if ($reqDocsArr.Count -eq 0) { $reqDocsArr = @("CV", "Dokumen Lengkap") }

# WA-MODE-3 Lock, Empty-WA Guard, Dual-Channel Guard & Phone Normalization
if ($waMode -eq "WA-MODE-3") {
    $targetWa = ""
    $targetWaName = ""
} else {
    if ($targetWa) {
        $digits = $targetWa -replace '[^\d]', ''
        if ($digits.StartsWith('0')) { $digits = '62' + $digits.Substring(1) }
        $targetWa = $digits
    }
    if ([string]::IsNullOrWhiteSpace($targetWa)) {
        $waMode = "WA-MODE-3"
        $targetWaName = ""
        Write-Host "[COMPILER] Empty-WA Guard: target_whatsapp kosong -> otomatis dikalibrasi ke WA-MODE-3." -ForegroundColor Yellow
    } elseif ($targetEmail -and $waMode -eq "WA-MODE-1") {
        $waMode = "WA-MODE-2"
        Write-Host "[COMPILER] Dual-Channel Guard: target_email dan target_whatsapp keduanya ada -> otomatis dikalibrasi ke WA-MODE-2 (konfirmasi email)." -ForegroundColor Yellow
    }
}

$posPascal = ConvertTo-PascalToken $position
$compPascal = ConvertTo-PascalToken $company

$outFileName = switch ($DocType) {
    "combined" { "Lamaran_Gabungan_${posPascal}_${compPascal}.html" }
    "cv"       { "CV_${posPascal}_${compPascal}.html" }
    "surat"    { "Surat_Lamaran_${posPascal}_${compPascal}.html" }
}
$outDir = "assets/cv/src"
if (-not (Test-Path -LiteralPath $outDir)) {
    $null = New-Item -ItemType Directory -Path $outDir -Force
}
$outHtmlPath = Join-Path $outDir $outFileName

# Build HTML Fragments
$hlHtml = "$(HtmlEnc $position) | $(HtmlEnc $tb.headline_suffix)"
$linkHtml = HtmlEnc $tb.portfolio_link
$githubHtml = $tb.github_snippet

$skillsHtmlLines = [System.Collections.Generic.List[string]]::new()
foreach ($sk in $tb.skills) {
    $isi = ([string]$sk.template).Replace("{{JD_KW_1_3}}", $jdKwStr)
    $skillsHtmlLines.Add("    <li><b>$(HtmlEnc $sk.category):</b> $(HtmlEnc $isi)</li>")
}
$skillsHtml = $skillsHtmlLines -join "`n"

$expHtmlLines = [System.Collections.Generic.List[string]]::new()
foreach ($ex in $tb.experience) {
    $expHtmlLines.Add("  <div class=`"r`"><span>$(HtmlEnc $ex.role) | $(HtmlEnc $ex.org)</span><span>$(HtmlEnc $ex.period_loc)</span></div>")
    $expHtmlLines.Add("  <ul>")
    foreach ($b in $ex.bullets) {
        $expHtmlLines.Add("    $b")
    }
    $expHtmlLines.Add("  </ul>")
}
$expHtml = $expHtmlLines -join "`n"

$suratBulletsLines = [System.Collections.Generic.List[string]]::new()
foreach ($sb in $tb.surat_bullets) {
    $filled = ([string]$sb).Replace("{{JD_KW_1_3}}", (HtmlEnc $jdKwStr))
    $suratBulletsLines.Add("    $filled")
}
$suratBulletsHtml = $suratBulletsLines -join "`n"

$cityInfo = Resolve-SuratCity -Loc $location -Place $placement
$placementPhrase = Resolve-PlacementPhrase -Place $placement -Loc $location
$suratP3 = ([string]$tb.surat_p3_template).Replace("di {{KOTA_PENEMPATAN}}", $placementPhrase).Replace("{{KOTA_PENEMPATAN}}", $placementPhrase)
$kotaPerusahaan = $cityInfo.SuratAddress

$suratBodyInner = @"
  <div class="lh">
    <h1>Misbahudin, S.Tr.Kom.</h1>
    <div class="hl">$hlHtml</div>
    <p class="c"><span>Kab. Malang, Jawa Timur</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span> | <span>Portofolio: $linkHtml</span></p>
  </div>
  <p class="meta">Malang, $(HtmlEnc $dateId)</p>
  <p>Yth. Bapak/Ibu Tim Rekrutmen $(HtmlEnc $company)<br>$(HtmlEnc $kotaPerusahaan)</p>
  <p class="subj">Perihal: Lamaran $(HtmlEnc $position) - Misbahudin, S.Tr.Kom.</p>
  <p>Dengan hormat,</p>
  <p>Melihat kebutuhan posisi $(HtmlEnc $position) di $(HtmlEnc $company) melalui $(HtmlEnc $sourceInfo), saya mengajukan diri dengan bekal 4+ tahun pengalaman $(HtmlEnc $tb.bidang_track) dan bukti nyata $(HtmlEnc $tb.satu_bukti_metrik).</p>
  <p>Berikut pengalaman kerja saya yang langsung relevan dengan kebutuhan $(HtmlEnc $jdCoreNeed):</p>
  <ul>
$suratBulletsHtml
  </ul>
  <p>$(HtmlEnc $suratP3)</p>
  <p>Terima kasih atas waktu Bapak/Ibu. Saya siap mengikuti tahapan tes maupun wawancara sesuai jadwal yang ditentukan.</p>
  <div class="sig"><p style="margin-bottom:4px">Hormat saya,</p>
  <img src="../../ttd_cropped.png" alt="Tanda tangan Misbahudin">
  <p style="margin:0"><b>Misbahudin, S.Tr.Kom.</b></p></div>
"@

$cvBodyInner = @"
  <div class="hd">
    <h1>Misbahudin, S.Tr.Kom.</h1>
    <div class="hl">$hlHtml</div>
    <p class="c"><span>Kab. Malang, Jawa Timur, 65162</span> | <span>WhatsApp: +62 822-3282-8065</span> | <span>Email: misbah.udin@outlook.co.id</span></p>
    <p class="c"><span>Portofolio: $linkHtml</span> | <span>LinkedIn: https://www.linkedin.com/in/misbahudin98</span>$githubHtml</p>
  </div>
  <h2>Ringkasan Profesional</h2>
  <p>$(HtmlEnc $tb.ringkasan)</p>
  <h2>Keahlian Utama</h2>
  <ul>
$skillsHtml
  </ul>
  <h2>Pengalaman Kerja</h2>
$expHtml
  <h2>$(HtmlEnc $tb.proyek_judul)</h2>
  <p>$($tb.proyek_pendukung)</p>
  <h2>Pendidikan</h2>
  <div class="r"><span>Politeknik Negeri Malang – D4 / Sarjana Terapan (Setara S1) – Teknik Informatika (S.Tr.Kom.)</span><span>2016 – 2020</span></div>
  <p>$(HtmlEnc $tb.pendidikan_note)</p>
  <div class="r"><span>SMKN 2 Singosari – Teknik Komputer dan Jaringan</span><span>2013 – 2016</span></div>
"@

$finalHtml = switch ($DocType) {
    "combined" {
@"
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>Lamaran Gabungan - $(HtmlEnc $position) ($(HtmlEnc $company))</title>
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
$suratBodyInner
</div>
<div class="page-break"></div>
<div class="cv-page">
$cvBodyInner
</div>
</body></html>
"@
    }
    "cv" {
@"
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>CV Misbahudin - $(HtmlEnc $position) ($(HtmlEnc $company))</title>
<style>
@page{size:A4;margin:0}
*{box-sizing:border-box}
body{margin:0;padding:1.1cm 1.5cm;font-family:"Segoe UI",Calibri,Arial,"Liberation Sans",Helvetica,sans-serif;font-size:9.3pt;line-height:1.27;color:#1F2937;font-variant-numeric:tabular-nums;-webkit-print-color-adjust:exact;print-color-adjust:exact}
.hd{border-left:3px solid #1E3A8A;padding-left:10px;margin-bottom:6px}
h1{font-size:17pt;margin:0;color:#0F172A;letter-spacing:.4px}
.hl{font-size:10.8pt;font-weight:600;color:#1E3A8A;margin:2px 0 4px}
.c{margin:0;text-align:left}.c span{display:inline-block;white-space:nowrap}
h2{font-size:10.2pt;text-transform:uppercase;color:#1E3A8A;border-bottom:1px solid #CBD5E1;margin:8.5px 0 4px;padding-bottom:1px;letter-spacing:.3px}
p{margin:0;text-align:justify}
.r{display:flex;justify-content:space-between;font-weight:700;margin-top:5px}
.r span:last-child{font-weight:400;white-space:nowrap}
ul{margin:2px 0 0;padding-left:15px}li{text-align:left;margin-bottom:1.5px}
</style></head><body>
$cvBodyInner
</body></html>
"@
    }
    "surat" {
@"
<!DOCTYPE html>
<html lang="id"><head><meta charset="utf-8"><title>Surat Lamaran - $(HtmlEnc $position) ($(HtmlEnc $company))</title>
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
$suratBodyInner
</body></html>
"@
    }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path (Get-Location).Path $outHtmlPath), $finalHtml, $utf8NoBom)
Write-Host "[COMPILER] HTML tersimpan: $outHtmlPath" -ForegroundColor Green

# Build 5-Channel Messages
$emailSubject = "Lamaran Kerja - $position - Misbahudin, S.Tr.Kom."
$emailCityLine = if ($cityInfo.EmailAddress) { "`n$($cityInfo.EmailAddress)" } else { "" }
$emailBody = @"
Yth. Bapak/Ibu Tim Rekrutmen $company$emailCityLine

Dengan hormat,

Melihat kebutuhan posisi $position di $company melalui $sourceInfo, saya mengajukan diri dengan pengalaman 4+ tahun di bidang $($tb.bidang_track) dan bukti nyata $($tb.satu_bukti_metrik).

Dua pengalaman yang paling relevan dengan $($jdCoreNeed):
- $($tb.email_bullets[0])
- $($tb.email_bullets[1])

Saya siap bekerja sesuai SOP dan menjaga ketepatan tenggat tim $placementPhrase. Sebagai bahan pertimbangan, saya lampirkan 1 berkas PDF gabungan Surat Lamaran dan CV.

Portofolio: $($tb.portfolio_link)
LinkedIn: https://www.linkedin.com/in/misbahudin98
WhatsApp: +62 822-3282-8065

Terima kasih atas waktu Bapak/Ibu. Saya siap mengikuti tahap tes maupun wawancara sesuai jadwal yang ditentukan.

Hormat saya,
Misbahudin, S.Tr.Kom.
"@

$waGreetingTarget = if ($targetWaName) { $targetWaName } else { "Bapak/Ibu Tim Rekrutmen $company" }
$emailOrPortal = if ($targetEmail) { "email $targetEmail" } else { "portal resmi perusahaan" }

$waBody = if ($waMode -eq "WA-MODE-1") {
@"
{{SAPAAN_WAKTU}} $waGreetingTarget, mohon maaf mengganggu waktunya.

Saya Misbahudin dari Kabupaten Malang, melamar posisi $position di $company dengan bekal 4+ tahun pengalaman $($tb.bidang_track) dan capaian $($tb.satu_bukti_metrik).

Bersama pesan ini saya kirimkan 1 PDF gabungan lamaran serta portofolio di $($tb.portfolio_link). Saya siap mengikuti seleksi sesuai jadwal. Terima kasih.
"@
} else {
@"
{{SAPAAN_WAKTU}} $waGreetingTarget, mohon maaf mengganggu waktunya.

Saya Misbahudin dari Kabupaten Malang, telah mengirimkan berkas lamaran untuk posisi $position di $company melalui $emailOrPortal dengan bekal 4+ tahun pengalaman $($tb.bidang_track).

Melalui pesan ini, saya izin mengonfirmasi pengiriman berkas tersebut. Portofolio pendukung tersedia di $($tb.portfolio_link). Terima kasih atas waktu dan perhatian Bapak/Ibu.
"@
}

$glintsBody = @"
Yth. Bapak/Ibu Tim Rekrutmen $company,

Saya Misbahudin, S.Tr.Kom. dari Kabupaten Malang, melamar posisi $position dengan pengalaman 4+ tahun di bidang $($tb.bidang_track) dan capaian $($tb.satu_bukti_metrik).

Saya terbiasa bekerja teliti sesuai SOP untuk mendukung $jdCoreNeed. Portofolio relevan tersedia di $($tb.portfolio_link). Terima kasih atas kesempatannya, saya siap mengikuti tahap wawancara sesuai jadwal Bapak/Ibu.
"@

$linkedinBody = @"
Yth. Bapak/Ibu Tim Rekrutmen $company,

Saya Misbahudin, S.Tr.Kom. dari Malang, tertarik pada posisi $position dengan bekal 4+ tahun pengalaman $($tb.bidang_track) dan capaian $($tb.satu_bukti_metrik).

Ringkasan proyek relevan tersedia di $($tb.portfolio_link). Saya siap berdiskusi pada tahap wawancara sesuai jadwal Bapak/Ibu. Terima kasih.
"@

$otherBody = "Misbahudin, S.Tr.Kom., domisili Kabupaten Malang, berpengalaman 4+ tahun di bidang $($tb.bidang_track) dengan capaian $($tb.satu_bukti_metrik). Siap mendukung $jdCoreNeed secara teliti sesuai SOP dan disiplin tenggat. Portofolio: $($tb.portfolio_link)"

$targetAppId = ""

if (-not $SkipTrackerUpdate) {
    if (-not (Test-Path -LiteralPath $TrackerPath)) {
        Write-Error "File tracker tidak ditemukan: $TrackerPath"
        exit 1
    }
    $trackerObj = Get-Content -LiteralPath $TrackerPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $appsList = [System.Collections.Generic.List[object]]::new()
    if ($trackerObj.applications) {
        foreach ($item in $trackerObj.applications) { $appsList.Add($item) }
    }

    $existingIdx = -1
    $maxNum = 0
    for ($i = 0; $i -lt $appsList.Count; $i++) {
        $item = $appsList[$i]
        if ($item.id -match '^APP-(\d+)$') {
            $n = [int]$Matches[1]
            if ($n -gt $maxNum) { $maxNum = $n }
        }
        if (([string]$item.company).Trim().ToLowerInvariant() -eq $company.ToLowerInvariant() -and
            ([string]$item.position).Trim().ToLowerInvariant() -eq $position.ToLowerInvariant()) {
            $existingIdx = $i
        }
    }

    $targetAppId = if ($existingIdx -ge 0) { [string]$appsList[$existingIdx].id } else { "APP-" + ($maxNum + 1).ToString("000") }
    $notesParts = [System.Collections.Generic.List[string]]::new()
    $notesParts.Add("$trackKey ($waMode)")
    if ($qualNote) { $notesParts.Add($qualNote) }
    $notesText = $notesParts -join ". "

    $targetContactParts = [System.Collections.Generic.List[string]]::new()
    if ($targetEmail) { $targetContactParts.Add("Email: $targetEmail") }
    if ($targetWa) { $targetContactParts.Add("WA: $targetWa") }
    if ($location) { $targetContactParts.Add("Alamat: $location") }
    if ($sourceInfo) { $targetContactParts.Add("(sumber: $sourceInfo)") }
    $targetContact = $targetContactParts -join " | "

    $newEntry = [ordered]@{
        id                   = $targetAppId
        created_at           = $createdAt
        applied_at           = if ($existingIdx -ge 0 -and $appsList[$existingIdx].applied_at) { [string]$appsList[$existingIdx].applied_at } else { $createdAt }
        scheduled_at         = if ($existingIdx -ge 0 -and $appsList[$existingIdx].scheduled_at) { [string]$appsList[$existingIdx].scheduled_at } else { "" }
        company              = $company
        position             = $position
        location             = $location
        work_days            = $workDays
        work_hours           = $workHours
        placement            = $placement
        salary_range         = $salaryRange
        benefits             = @($benefitsArr)
        primary_channel      = $primaryCh
        target_email         = $targetEmail
        target_whatsapp      = $targetWa
        target_whatsapp_name = $targetWaName
        target_contact       = $targetContact
        status               = $statusVal
        required_docs        = @($reqDocsArr)
        filename_rule        = $filenameRule
        keywords             = @($jdKeywords)
        merged_pdf           = "../assets/cv/src/$outFileName"
        notes                = $notesText
        messages             = [ordered]@{
            email    = [ordered]@{
                subject = $emailSubject
                body    = $emailBody.Replace("`r`n", "`n")
            }
            whatsapp = $waBody.Replace("`r`n", "`n")
            glints   = $glintsBody.Replace("`r`n", "`n")
            linkedin = $linkedinBody.Replace("`r`n", "`n")
            other    = $otherBody.Replace("`r`n", "`n")
        }
    }

    if ($existingIdx -ge 0) {
        $appsList[$existingIdx] = $newEntry
        Write-Host "[COMPILER] Memperbarui entri $targetAppId di $TrackerPath" -ForegroundColor Cyan
    } else {
        $appsList.Add($newEntry)
        Write-Host "[COMPILER] Menambahkan entri baru $targetAppId di $TrackerPath" -ForegroundColor Cyan
    }

    $trackerObj.applications = @($appsList)
    $jsonOut = $trackerObj | ConvertTo-Json -Depth 10
    [System.IO.File]::WriteAllText((Resolve-Path -LiteralPath $TrackerPath).Path, $jsonOut, $utf8NoBom)
}

if (-not $SkipAudit) {
    $auditScript = Join-Path $PSScriptRoot "audit-redaksi.ps1"
    $auditArgs = @("-ExecutionPolicy", "Bypass", "-File", $auditScript, "-HtmlPath", $outHtmlPath, "-DocType", $DocType)
    if (-not $SkipTrackerUpdate -and $targetAppId) {
        $auditArgs += @("-JsonPath", $TrackerPath, "-AppId", $targetAppId)
    }
    & powershell @auditArgs
    exit $LASTEXITCODE
}

exit 0
