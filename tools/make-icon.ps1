param(
    [int]$Size = 128,
    [string]$Out = "C:\ERA 3.6\QuickCmd\src\main\resources\assets\quickcmd\icon.png"
)
Add-Type -AssemblyName System.Drawing

$k = $Size / 128.0
function P([double]$v) { return [float]($v * $k) }

$bmp = New-Object System.Drawing.Bitmap($Size, $Size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear([System.Drawing.Color]::Transparent)

function New-RoundRect([double]$x, [double]$y, [double]$w, [double]$h, [double]$r) {
    $x = P $x; $y = P $y; $w = P $w; $h = P $h; $r = P $r
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $p.AddArc([float]$x, [float]$y, [float]$d, [float]$d, 180, 90)
    $p.AddArc([float]($x + $w - $d), [float]$y, [float]$d, [float]$d, 270, 90)
    $p.AddArc([float]($x + $w - $d), [float]($y + $h - $d), [float]$d, [float]$d, 0, 90)
    $p.AddArc([float]$x, [float]($y + $h - $d), [float]$d, [float]$d, 90, 90)
    $p.CloseFigure()
    return $p
}

# --- фон ---
$bg = New-RoundRect 2 2 124 124 24
$p1 = [System.Drawing.PointF]::new(0, 0)
$p2 = [System.Drawing.PointF]::new([float]$Size, [float]$Size)
$bgBrush = [System.Drawing.Drawing2D.LinearGradientBrush]::new(
    $p1, $p2,
    [System.Drawing.Color]::FromArgb(255, 18, 28, 38),
    [System.Drawing.Color]::FromArgb(255, 38, 58, 44))
$g.FillPath($bgBrush, $bg)

# зелёное свечение сверху
$glow = New-Object System.Drawing.Drawing2D.GraphicsPath
$glow.AddEllipse((P -30), (P -60), (P 190), (P 130))
$glowBrush = [System.Drawing.Drawing2D.PathGradientBrush]::new($glow)
$glowBrush.CenterColor = [System.Drawing.Color]::FromArgb(70, 140, 255, 90)
$glowBrush.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 140, 255, 90))
$g.FillPath($glowBrush, $glow)

# рамка
$border = New-RoundRect 2 2 124 124 24
$pen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(255, 120, 220, 80), (P 3))
$g.DrawPath($pen, $border)

# --- кейкап ---
$cap = New-RoundRect 20 40 88 56 14
$ct = [System.Drawing.PointF]::new(0, (P 40))
$cb = [System.Drawing.PointF]::new(0, (P 96))
$capBrush = [System.Drawing.Drawing2D.LinearGradientBrush]::new(
    $ct, $cb,
    [System.Drawing.Color]::FromArgb(255, 58, 74, 62),
    [System.Drawing.Color]::FromArgb(255, 32, 44, 38))
$g.FillPath($capBrush, $cap)
$capPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(255, 150, 255, 110), (P 3))
$g.DrawPath($capPen, $cap)

# --- буква G ---
$fmt = New-Object System.Drawing.StringFormat
$fmt.Alignment = [System.Drawing.StringAlignment]::Center
$fmt.LineAlignment = [System.Drawing.StringAlignment]::Center
$font = [System.Drawing.Font]::new("Segoe UI", (P 40), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$textBrush = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(255, 200, 255, 150))
$rectG = [System.Drawing.RectangleF]::new((P 20), (P 42), (P 88), (P 52))
$g.DrawString("G", $font, $textBrush, $rectG, $fmt)

# --- подпись /cmd ---
$small = [System.Drawing.Font]::new("Consolas", (P 15), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$slashBrush = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(190, 120, 220, 80))
$rectC = [System.Drawing.RectangleF]::new(0, (P 100), [float]$Size, (P 20))
$g.DrawString("/cmd", $small, $slashBrush, $rectC, $fmt)

$g.Dispose()
$bmp.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"OK: $Out  " + (Get-Item $Out).Length + " bytes"
