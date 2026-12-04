<#
.SYNOPSIS
    Poster Job Vacancy Inspector & Footer-Zone WinRT OCR (Cross-Model Safe).
.DESCRIPTION
    Reads a job poster image, crops & upscales (2x) the bottom footer zone (bottom 18%),
    runs Windows Native WinRT OCR on both full image and footer crop, and applies
    WA-AGGREGATOR-GUARD to distinguish HRD WhatsApp vs job-repost admin numbers.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ImagePath,
    [string]$SaveFooterCropPath = ""
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ImagePath)) {
    Write-Error "File gambar tidak ditemukan: $ImagePath"
    exit 1
}

$resolvedImagePath = (Resolve-Path -LiteralPath $ImagePath).Path

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Runtime.WindowsRuntime

$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime]
$null = [Windows.Storage.FileAccessMode, Windows.Storage, ContentType = WindowsRuntime]
$null = [Windows.Graphics.Imaging.BitmapDecoder, Windows.Graphics.Imaging, ContentType = WindowsRuntime]
$null = [Windows.Graphics.Imaging.SoftwareBitmap, Windows.Graphics.Imaging, ContentType = WindowsRuntime]
$null = [Windows.Media.Ocr.OcrEngine, Windows.Foundation, ContentType = WindowsRuntime]

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and
    $_.IsGenericMethod -and
    $_.GetParameters().Count -eq 1 -and
    $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
})[0]

function Await-WinRT {
    param(
        $WinRtTask,
        [Type]$ResultType
    )
    $netTask = $asTaskGeneric.MakeGenericMethod($ResultType).Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    return $netTask.Result
}

function Invoke-WinRtOcr {
    param(
        [string]$FilePath,
        $OcrEngine
    )
    $file = Await-WinRT ([Windows.Storage.StorageFile]::GetFileFromPathAsync($FilePath)) ([Windows.Storage.StorageFile])
    $stream = Await-WinRT ($file.OpenAsync([Windows.Storage.FileAccessMode]::Read)) ([Windows.Storage.Streams.IRandomAccessStream])
    try {
        $decoder = Await-WinRT ([Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder])
        $bitmap = Await-WinRT ($decoder.GetSoftwareBitmapAsync()) ([Windows.Graphics.Imaging.SoftwareBitmap])
        try {
            $ocrResult = Await-WinRT ($OcrEngine.RecognizeAsync($bitmap)) ([Windows.Media.Ocr.OcrResult])
            return [string]$ocrResult.Text
        } finally {
            if ($bitmap -is [System.IDisposable]) { $bitmap.Dispose() }
        }
    } finally {
        if ($stream -is [System.IDisposable]) { $stream.Dispose() }
    }
}

function Get-DetectedPhones {
    param([string]$Text)
    if (-not $Text) { return @() }
    $matches = [regex]::Matches($Text, '(?:\+?62|0)\s*8[1-9](?:[\s\-]?\d){7,11}')
    $list = [System.Collections.Generic.List[string]]::new()
    foreach ($m in $matches) {
        $val = ($m.Value -replace '\s+', ' ').Trim()
        if ($val -and -not $list.Contains($val)) {
            $list.Add($val)
        }
    }
    return @($list)
}

function Normalize-WaPhone {
    param([string]$Phone)
    $digits = $Phone -replace '[^\d]', ''
    if ($digits.StartsWith('0')) {
        return '62' + $digits.Substring(1)
    }
    return $digits
}

$ocrEngine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages()
if ($null -eq $ocrEngine) {
    $lang = [Windows.Globalization.Language]::new("en-US")
    $ocrEngine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromLanguage($lang)
}
if ($null -eq $ocrEngine) {
    Write-Error "WinRT OcrEngine tidak tersedia di sistem ini."
    exit 1
}

$tempCrop = $false
$footerCropPath = $SaveFooterCropPath
if (-not $footerCropPath) {
    $footerCropPath = Join-Path ([System.IO.Path]::GetTempPath()) ("poster_footer_" + [System.Guid]::NewGuid().ToString("N") + ".png")
    $tempCrop = $true
}

$srcImg = $null
$cropBmp = $null
$scaledBmp = $null
$g1 = $null
$g2 = $null

try {
    $srcImg = [System.Drawing.Image]::FromFile($resolvedImagePath)
    $imgW = $srcImg.Width
    $imgH = $srcImg.Height

    $cropY = [int][Math]::Floor($imgH * 0.82)
    $cropH = $imgH - $cropY
    if ($cropH -lt 20) { $cropH = $imgH; $cropY = 0 }

    $cropBmp = New-Object System.Drawing.Bitmap($imgW, $cropH)
    $g1 = [System.Drawing.Graphics]::FromImage($cropBmp)
    $g1.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $srcRect = New-Object System.Drawing.Rectangle(0, $cropY, $imgW, $cropH)
    $dstRect = New-Object System.Drawing.Rectangle(0, 0, $imgW, $cropH)
    $g1.DrawImage($srcImg, $dstRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)

    $scaledW = $imgW * 2
    $scaledH = $cropH * 2
    $scaledBmp = New-Object System.Drawing.Bitmap($scaledW, $scaledH)
    $g2 = [System.Drawing.Graphics]::FromImage($scaledBmp)
    $g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g2.DrawImage($cropBmp, 0, 0, $scaledW, $scaledH)
    $scaledBmp.Save($footerCropPath, [System.Drawing.Imaging.ImageFormat]::Png)

    $fullText = Invoke-WinRtOcr -FilePath $resolvedImagePath -OcrEngine $ocrEngine
    $footerText = Invoke-WinRtOcr -FilePath $footerCropPath -OcrEngine $ocrEngine

    $emails = [System.Collections.Generic.List[string]]::new()
    foreach ($m in [regex]::Matches($fullText, '[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}')) {
        $e = $m.Value.Trim().ToLowerInvariant()
        if (-not $emails.Contains($e)) { $emails.Add($e) }
    }

    $handles = [System.Collections.Generic.List[string]]::new()
    foreach ($m in [regex]::Matches(($fullText + "`n" + $footerText), '(?<![a-zA-Z0-9._%+\-])@[a-zA-Z0-9_.]{3,}')) {
        $hVal = $m.Value.Trim()
        if (-not $handles.Contains($hVal)) { $handles.Add($hVal) }
    }

    $allFullPhones = @(Get-DetectedPhones -Text $fullText)
    $footerPhones = @(Get-DetectedPhones -Text $footerText)
    $footerNormSet = [System.Collections.Generic.HashSet[string]]::new()
    foreach ($fp in $footerPhones) {
        $null = $footerNormSet.Add((Normalize-WaPhone -Phone $fp))
    }

    $bodyPhones = [System.Collections.Generic.List[string]]::new()
    foreach ($bp in $allFullPhones) {
        $norm = Normalize-WaPhone -Phone $bp
        if (-not $footerNormSet.Contains($norm) -and -not $bodyPhones.Contains($bp)) {
            $bodyPhones.Add($bp)
        }
    }

    $aggregatorKeywords = '(?i)(@loker|loker\w*|\(admin\)|\badmin\b|info\s*loker|pasang\s*iklan|repost)'
    $footerHasAggregator = ($footerText -match $aggregatorKeywords) -or (@($handles | Where-Object { $_ -match '(?i)loker|karir|lowongan|info' }).Count -gt 0)

    $aggregatorAdminPhones = [System.Collections.Generic.List[string]]::new()
    $waAggregatorWarning = $false
    if ($footerPhones.Count -gt 0 -and ($bodyPhones.Count -eq 0 -or $footerHasAggregator)) {
        $waAggregatorWarning = $true
        foreach ($fp in $footerPhones) {
            if (-not $aggregatorAdminPhones.Contains($fp)) {
                $aggregatorAdminPhones.Add($fp)
            }
        }
    }

    $recommendedWaMode = "WA-MODE-3"
    if ($bodyPhones.Count -gt 0) {
        if ($emails.Count -gt 0) {
            # Email dan WA keduanya tersedia -> WA otomatis berfungsi mengonfirmasi pengiriman email
            $recommendedWaMode = "WA-MODE-2"
        } elseif ($fullText -match '(?i)(kirim\s*cv|kirim\s*lamaran|hrd|rekrutmen|whatsapp\s*:)') {
            $recommendedWaMode = "WA-MODE-1"
        } else {
            $recommendedWaMode = "WA-MODE-2"
        }
    }

    $result = [ordered]@{
        image_path              = $resolvedImagePath
        dimensions              = "${imgW}x${imgH}"
        full_text               = $fullText.Trim()
        footer_text             = $footerText.Trim()
        detected_emails         = @($emails)
        detected_social_handles = @($handles)
        detected_phones_body    = @($bodyPhones)
        detected_phones_footer  = @($footerPhones)
        aggregator_admin_phones = @($aggregatorAdminPhones)
        wa_aggregator_warning   = $waAggregatorWarning
        recommended_wa_mode     = $recommendedWaMode
    }

    $result | ConvertTo-Json -Depth 6
} finally {
    if ($g2) { $g2.Dispose() }
    if ($scaledBmp) { $scaledBmp.Dispose() }
    if ($g1) { $g1.Dispose() }
    if ($cropBmp) { $cropBmp.Dispose() }
    if ($srcImg) { $srcImg.Dispose() }
    if ($tempCrop -and (Test-Path -LiteralPath $footerCropPath)) {
        Remove-Item -LiteralPath $footerCropPath -Force -ErrorAction SilentlyContinue
    }
}
