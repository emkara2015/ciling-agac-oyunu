Add-Type -AssemblyName System.Drawing

$assetDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\images"))
[System.IO.Directory]::CreateDirectory($assetDir) | Out-Null

function New-Canvas([int]$width, [int]$height) {
	$bitmap = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
	$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
	$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
	$graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
	return @($bitmap, $graphics)
}

function Save-Canvas($bitmap, $graphics, [string]$name) {
	$graphics.Dispose()
	$path = Join-Path $assetDir $name
	$bitmap.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
	$bitmap.Dispose()
}

function New-RoundedPath([float]$x, [float]$y, [float]$width, [float]$height, [float]$radius) {
	$path = New-Object System.Drawing.Drawing2D.GraphicsPath
	$diameter = $radius * 2
	$path.AddArc($x, $y, $diameter, $diameter, 180, 90)
	$path.AddArc($x + $width - $diameter, $y, $diameter, $diameter, 270, 90)
	$path.AddArc($x + $width - $diameter, $y + $height - $diameter, $diameter, $diameter, 0, 90)
	$path.AddArc($x, $y + $height - $diameter, $diameter, $diameter, 90, 90)
	$path.CloseFigure()
	return $path
}

# Background
$canvas = New-Canvas 1920 1080
$bmp = $canvas[0]
$g = $canvas[1]
$skyRect = New-Object System.Drawing.Rectangle(0, 0, 1920, 740)
$skyBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
	$skyRect,
	[System.Drawing.Color]::FromArgb(255, 92, 177, 211),
	[System.Drawing.Color]::FromArgb(255, 223, 242, 222),
	90
)
$g.FillRectangle($skyBrush, $skyRect)
$skyBrush.Dispose()
$sunBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 255, 224, 126))
$g.FillEllipse($sunBrush, 1480, 105, 170, 170)
$sunBrush.Dispose()
$mountainBack = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 105, 153, 143))
$g.FillPolygon($mountainBack, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(-100, 690),
	[System.Drawing.Point]::new(290, 315),
	[System.Drawing.Point]::new(620, 690),
	[System.Drawing.Point]::new(920, 355),
	[System.Drawing.Point]::new(1290, 690),
	[System.Drawing.Point]::new(1590, 400),
	[System.Drawing.Point]::new(2020, 690)
))
$mountainBack.Dispose()
$mountainFront = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 70, 126, 105))
$g.FillPolygon($mountainFront, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(-100, 760),
	[System.Drawing.Point]::new(450, 505),
	[System.Drawing.Point]::new(860, 760),
	[System.Drawing.Point]::new(1280, 485),
	[System.Drawing.Point]::new(2020, 760)
))
$mountainFront.Dispose()
$fieldBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
	([System.Drawing.Rectangle]::new(0, 650, 1920, 430)),
	[System.Drawing.Color]::FromArgb(255, 117, 173, 82),
	[System.Drawing.Color]::FromArgb(255, 54, 112, 62),
	90
)
$g.FillRectangle($fieldBrush, 0, 650, 1920, 430)
$fieldBrush.Dispose()
$pathBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 191, 160, 102))
$g.FillPolygon($pathBrush, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(560, 680),
	[System.Drawing.Point]::new(1220, 680),
	[System.Drawing.Point]::new(1660, 1080),
	[System.Drawing.Point]::new(220, 1080)
))
$pathBrush.Dispose()
$houseBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 229, 214, 174))
$roofBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 151, 67, 45))
foreach ($houseX in @(115, 1640)) {
	$g.FillRectangle($houseBrush, $houseX, 570, 180, 125)
	$g.FillPolygon($roofBrush, [System.Drawing.Point[]]@(
		[System.Drawing.Point]::new($houseX - 20, 580),
		[System.Drawing.Point]::new($houseX + 90, 495),
		[System.Drawing.Point]::new($houseX + 200, 580)
	))
}
$houseBrush.Dispose()
$roofBrush.Dispose()
$linePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(90, 255, 255, 255), 4)
for ($i = 0; $i -lt 14; $i++) {
	$x = 90 + $i * 145
	$g.DrawLine($linePen, $x, 910, $x + 30, 870)
}
$linePen.Dispose()
Save-Canvas $bmp $g "protobackground-default-000.png"

# Character
$canvas = New-Canvas 300 420
$bmp = $canvas[0]
$g = $canvas[1]
$skin = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 224, 164, 110))
$hair = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 53, 40, 34))
$shirt = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 34, 129, 137))
$vest = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 183, 62, 48))
$pants = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 45, 63, 78))
$shoe = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 54, 39, 28))
$g.FillEllipse($skin, 95, 25, 110, 120)
$g.FillPie($hair, 88, 16, 124, 100, 180, 180)
$g.FillRectangle($shirt, 83, 140, 134, 135)
$g.FillPolygon($vest, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(100, 140),
	[System.Drawing.Point]::new(150, 205),
	[System.Drawing.Point]::new(200, 140),
	[System.Drawing.Point]::new(210, 270),
	[System.Drawing.Point]::new(90, 270)
))
$g.FillRectangle($skin, 45, 150, 45, 155)
$g.FillRectangle($skin, 210, 150, 45, 155)
$g.FillRectangle($pants, 100, 270, 48, 120)
$g.FillRectangle($pants, 154, 270, 48, 120)
$g.FillEllipse($shoe, 75, 375, 80, 35)
$g.FillEllipse($shoe, 148, 375, 80, 35)
$eyePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 47, 42, 38), 6)
$g.DrawLine($eyePen, 120, 82, 124, 82)
$g.DrawLine($eyePen, 174, 82, 178, 82)
$g.DrawArc($eyePen, 127, 84, 48, 35, 20, 140)
$eyePen.Dispose()
$skin.Dispose(); $hair.Dispose(); $shirt.Dispose(); $vest.Dispose(); $pants.Dispose(); $shoe.Dispose()
Save-Canvas $bmp $g "protocharacter-default-000.png"

# Chiling
$canvas = New-Canvas 160 45
$bmp = $canvas[0]
$g = $canvas[1]
$chilingBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 207, 137, 58))
$g.FillPolygon($chilingBrush, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(0, 22),
	[System.Drawing.Point]::new(22, 5),
	[System.Drawing.Point]::new(138, 5),
	[System.Drawing.Point]::new(160, 22),
	[System.Drawing.Point]::new(138, 40),
	[System.Drawing.Point]::new(22, 40)
))
$markPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(170, 92, 50, 24), 3)
$g.DrawLine($markPen, 45, 12, 118, 12)
$g.DrawLine($markPen, 58, 31, 130, 31)
$chilingBrush.Dispose(); $markPen.Dispose()
Save-Canvas $bmp $g "protochiling-default-000.png"

# Target / pit
$canvas = New-Canvas 180 120
$bmp = $canvas[0]
$g = $canvas[1]
$stone = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 118, 105, 83))
$dark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 50, 48, 38))
$earth = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 151, 105, 58))
$g.FillEllipse($earth, 8, 52, 164, 58)
$g.FillEllipse($dark, 35, 62, 110, 35)
$g.FillPolygon($stone, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(20, 70),
	[System.Drawing.Point]::new(42, 32),
	[System.Drawing.Point]::new(68, 75)
))
$g.FillPolygon($stone, [System.Drawing.Point[]]@(
	[System.Drawing.Point]::new(112, 75),
	[System.Drawing.Point]::new(142, 30),
	[System.Drawing.Point]::new(164, 72)
))
$stone.Dispose(); $dark.Dispose(); $earth.Dispose()
Save-Canvas $bmp $g "prototarget-default-000.png"

# Button
$canvas = New-Canvas 520 150
$bmp = $canvas[0]
$g = $canvas[1]
$shadowPath = New-RoundedPath 12 18 496 120 34
$shadowBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(135, 12, 40, 36))
$g.FillPath($shadowBrush, $shadowPath)
$buttonPath = New-RoundedPath 12 8 496 120 34
$buttonBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
	([System.Drawing.Rectangle]::new(12, 8, 496, 120)),
	[System.Drawing.Color]::FromArgb(255, 255, 222, 105),
	[System.Drawing.Color]::FromArgb(255, 232, 161, 48),
	90
)
$borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 255, 239, 157), 6)
$g.FillPath($buttonBrush, $buttonPath)
$g.DrawPath($borderPen, $buttonPath)
$shadowPath.Dispose(); $shadowBrush.Dispose(); $buttonPath.Dispose(); $buttonBrush.Dispose(); $borderPen.Dispose()
Save-Canvas $bmp $g "protobutton-default-000.png"

# Generic panel/meter
$canvas = New-Canvas 400 120
$bmp = $canvas[0]
$g = $canvas[1]
$panelPath = New-RoundedPath 5 5 390 110 24
$panelBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(235, 255, 255, 255))
$panelPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(150, 255, 255, 255), 5)
$g.FillPath($panelBrush, $panelPath)
$g.DrawPath($panelPen, $panelPath)
$panelPath.Dispose(); $panelBrush.Dispose(); $panelPen.Dispose()
Save-Canvas $bmp $g "protopanel-default-000.png"

# Impact star
$canvas = New-Canvas 200 200
$bmp = $canvas[0]
$g = $canvas[1]
$points = New-Object System.Collections.Generic.List[System.Drawing.PointF]
for ($i = 0; $i -lt 24; $i++) {
	$angle = -[Math]::PI / 2 + $i * [Math]::PI / 12
	$radius = if ($i % 2 -eq 0) { 92 } else { 38 }
	$points.Add([System.Drawing.PointF]::new(
		100 + [float]([Math]::Cos($angle) * $radius),
		100 + [float]([Math]::Sin($angle) * $radius)
	))
}
$impactBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(225, 255, 214, 41))
$impactPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(240, 255, 248, 198), 6)
$g.FillPolygon($impactBrush, $points.ToArray())
$g.DrawPolygon($impactPen, $points.ToArray())
$impactBrush.Dispose(); $impactPen.Dispose()
Save-Canvas $bmp $g "protoimpact-default-000.png"

Write-Output "Prototype assets generated in $assetDir"
