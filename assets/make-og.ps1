# สร้างรูป OG image 1200x630 PNG
Add-Type -AssemblyName System.Drawing

$W = 1200
$H = 630
$logoPath = "$PSScriptRoot\tct_logo.png"
$outPath  = "$PSScriptRoot\og-image.png"

$bmp = New-Object System.Drawing.Bitmap $W, $H
$g   = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode     = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
$g.PixelOffsetMode   = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

# ---------- Background: soft blue gradient ----------
$bgRect = New-Object System.Drawing.Rectangle 0, 0, $W, $H
$brush  = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $bgRect,
    [System.Drawing.Color]::FromArgb(255, 240, 246, 255),
    [System.Drawing.Color]::FromArgb(255, 219, 234, 254),
    45
)
$g.FillRectangle($brush, $bgRect)
$brush.Dispose()

# ---------- Decorative circles ----------
$c1 = New-Object System.Drawing.Drawing2D.GraphicsPath
$c1.AddEllipse(-200, -200, 600, 600)
$pgb = New-Object System.Drawing.Drawing2D.PathGradientBrush($c1)
$pgb.CenterColor = [System.Drawing.Color]::FromArgb(120, 147, 197, 253)
$pgb.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 147, 197, 253))
$g.FillPath($pgb, $c1)
$pgb.Dispose(); $c1.Dispose()

$c2 = New-Object System.Drawing.Drawing2D.GraphicsPath
$c2.AddEllipse(800, 400, 600, 600)
$pgb2 = New-Object System.Drawing.Drawing2D.PathGradientBrush($c2)
$pgb2.CenterColor = [System.Drawing.Color]::FromArgb(110, 186, 230, 253)
$pgb2.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 186, 230, 253))
$g.FillPath($pgb2, $c2)
$pgb2.Dispose(); $c2.Dispose()

# ---------- Logo (centered top) ----------
$logo = [System.Drawing.Image]::FromFile($logoPath)
$targetW = 720
$ratio = $targetW / $logo.Width
$targetH = [int]($logo.Height * $ratio)
$logoX = [int](($W - $targetW) / 2)
$logoY = 130
$g.DrawImage($logo, $logoX, $logoY, $targetW, $targetH)
$logo.Dispose()

# ---------- Tagline ----------
$tagline = "เครื่องคำนวณสัดส่วน 60/40"
$fontFamily = New-Object System.Drawing.FontFamily("Tahoma")
$font = New-Object System.Drawing.Font($fontFamily, 38, [System.Drawing.FontStyle]::Bold)
$textBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 30, 58, 138))
$sf = New-Object System.Drawing.StringFormat
$sf.Alignment = [System.Drawing.StringAlignment]::Center
$g.DrawString($tagline, $font, $textBrush, ($W/2), 410, $sf)
$font.Dispose()
$textBrush.Dispose()

# ---------- Subtitle ----------
$subtitle = "รัฐช่วยจ่าย 60% สูงสุด 200 บาท/วัน"
$font2 = New-Object System.Drawing.Font($fontFamily, 24, [System.Drawing.FontStyle]::Regular)
$textBrush2 = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 71, 85, 105))
$g.DrawString($subtitle, $font2, $textBrush2, ($W/2), 480, $sf)
$font2.Dispose()
$textBrush2.Dispose()

# ---------- Pill: 60/40 ----------
$pillRect = New-Object System.Drawing.Rectangle 525, 540, 150, 56
$pillBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $pillRect,
    [System.Drawing.Color]::FromArgb(255, 59, 130, 246),
    [System.Drawing.Color]::FromArgb(255, 29, 78, 216),
    45
)
$pillPath = New-Object System.Drawing.Drawing2D.GraphicsPath
$radius = 28
$pillPath.AddArc(525, 540, $radius*2, $radius*2, 90, 180)
$pillPath.AddArc(525 + 150 - $radius*2, 540, $radius*2, $radius*2, 270, 180)
$pillPath.CloseFigure()
$g.FillPath($pillBrush, $pillPath)
$pillBrush.Dispose()

$pillFont = New-Object System.Drawing.Font("Arial", 26, [System.Drawing.FontStyle]::Bold)
$pillTextBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.DrawString("60/40", $pillFont, $pillTextBrush, 600, 553, $sf)
$pillFont.Dispose()
$pillTextBrush.Dispose()
$pillPath.Dispose()

# ---------- Save ----------
$bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$bmp.Dispose()

Write-Host "Saved: $outPath"
