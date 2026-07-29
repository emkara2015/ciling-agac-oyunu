Add-Type -AssemblyName System.Drawing

$assetDir = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\images"))
[System.IO.Directory]::CreateDirectory($assetDir) | Out-Null

function Draw-Pose(
	[string]$fileName,
	[System.Drawing.Point]$leftElbow,
	[System.Drawing.Point]$leftHand,
	[System.Drawing.Point]$rightElbow,
	[System.Drawing.Point]$rightHand,
	[System.Drawing.Point]$batGrip,
	[System.Drawing.Point]$batEnd,
	[float]$bodyLean
) {
	$bitmap = New-Object System.Drawing.Bitmap(360, 460, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
	$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
	$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias

	$skinColor = [System.Drawing.Color]::FromArgb(255, 224, 164, 110)
	$outlineColor = [System.Drawing.Color]::FromArgb(255, 45, 48, 45)
	$shirtColor = [System.Drawing.Color]::FromArgb(255, 38, 139, 145)
	$vestColor = [System.Drawing.Color]::FromArgb(255, 183, 62, 48)
	$pantsColor = [System.Drawing.Color]::FromArgb(255, 45, 63, 78)
	$shoeColor = [System.Drawing.Color]::FromArgb(255, 54, 39, 28)
	$hairColor = [System.Drawing.Color]::FromArgb(255, 53, 40, 34)

	$skinPen = New-Object System.Drawing.Pen($skinColor, 30)
	$skinPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
	$skinPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
	$outlinePen = New-Object System.Drawing.Pen($outlineColor, 6)
	$legPen = New-Object System.Drawing.Pen($pantsColor, 42)
	$legPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
	$legPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
	$batPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 190, 123, 55), 18)
	$batPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
	$batPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
	$batOutlinePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 92, 54, 29), 26)
	$batOutlinePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
	$batOutlinePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round

	$headX = [int](178 + $bodyLean)
	$shoulderLeft = [System.Drawing.Point]::new([int](130 + $bodyLean), 170)
	$shoulderRight = [System.Drawing.Point]::new([int](230 + $bodyLean), 170)

	$graphics.DrawLine($legPen, 150, 285, 135, 405)
	$graphics.DrawLine($legPen, 205, 285, 225, 405)
	$shoeBrush = New-Object System.Drawing.SolidBrush($shoeColor)
	$graphics.FillEllipse($shoeBrush, 92, 393, 82, 34)
	$graphics.FillEllipse($shoeBrush, 198, 393, 82, 34)

	# The bat is part of the character frame. Both hands are drawn over its grip.
	$graphics.DrawLine($batOutlinePen, $batGrip, $batEnd)
	$graphics.DrawLine($batPen, $batGrip, $batEnd)

	$shirtBrush = New-Object System.Drawing.SolidBrush($shirtColor)
	$vestBrush = New-Object System.Drawing.SolidBrush($vestColor)
	$torso = [System.Drawing.Point[]]@(
		[System.Drawing.Point]::new([int](120 + $bodyLean), 145),
		[System.Drawing.Point]::new([int](240 + $bodyLean), 145),
		[System.Drawing.Point]::new([int](225 + $bodyLean), 300),
		[System.Drawing.Point]::new([int](135 + $bodyLean), 300)
	)
	$graphics.FillPolygon($shirtBrush, $torso)
	$graphics.FillPolygon($vestBrush, [System.Drawing.Point[]]@(
		[System.Drawing.Point]::new([int](132 + $bodyLean), 150),
		[System.Drawing.Point]::new([int](180 + $bodyLean), 220),
		[System.Drawing.Point]::new([int](228 + $bodyLean), 150),
		[System.Drawing.Point]::new([int](218 + $bodyLean), 290),
		[System.Drawing.Point]::new([int](142 + $bodyLean), 290)
	))

	$graphics.DrawLine($skinPen, $shoulderLeft, $leftElbow)
	$graphics.DrawLine($skinPen, $leftElbow, $leftHand)
	$graphics.DrawLine($skinPen, $shoulderRight, $rightElbow)
	$graphics.DrawLine($skinPen, $rightElbow, $rightHand)

	$skinBrush = New-Object System.Drawing.SolidBrush($skinColor)
	$hairBrush = New-Object System.Drawing.SolidBrush($hairColor)
	$graphics.FillEllipse($skinBrush, $headX - 52, 36, 104, 116)
	$graphics.FillPie($hairBrush, $headX - 59, 25, 118, 100, 180, 180)
	$graphics.DrawEllipse($outlinePen, $headX - 52, 36, 104, 116)
	$eyePen = New-Object System.Drawing.Pen($outlineColor, 5)
	$graphics.DrawLine($eyePen, $headX - 26, 90, $headX - 20, 90)
	$graphics.DrawLine($eyePen, $headX + 20, 90, $headX + 26, 90)
	$graphics.DrawArc($eyePen, $headX - 22, 100, 44, 24, 15, 150)

	$graphics.Dispose()
	$bitmap.Save((Join-Path $assetDir $fileName), [System.Drawing.Imaging.ImageFormat]::Png)
	$bitmap.Dispose()
	$skinPen.Dispose(); $outlinePen.Dispose(); $legPen.Dispose(); $eyePen.Dispose()
	$batPen.Dispose(); $batOutlinePen.Dispose()
	$shoeBrush.Dispose(); $shirtBrush.Dispose(); $vestBrush.Dispose(); $skinBrush.Dispose(); $hairBrush.Dispose()
}

# All four files use the same 360x460 canvas and identical ground contact.
Draw-Pose "protocharacter-hazir-000.png" `
	([System.Drawing.Point]::new(185, 205)) ([System.Drawing.Point]::new(235, 250)) `
	([System.Drawing.Point]::new(225, 210)) ([System.Drawing.Point]::new(245, 250)) `
	([System.Drawing.Point]::new(240, 250)) ([System.Drawing.Point]::new(315, 390)) 0

Draw-Pose "protocharacter-kaldir-000.png" `
	([System.Drawing.Point]::new(135, 245)) ([System.Drawing.Point]::new(180, 320)) `
	([System.Drawing.Point]::new(210, 245)) ([System.Drawing.Point]::new(190, 318)) `
	([System.Drawing.Point]::new(185, 319)) ([System.Drawing.Point]::new(325, 405)) 8

Draw-Pose "protocharacter-vur-000.png" `
	([System.Drawing.Point]::new(215, 145)) ([System.Drawing.Point]::new(282, 135)) `
	([System.Drawing.Point]::new(250, 180)) ([System.Drawing.Point]::new(298, 142)) `
	([System.Drawing.Point]::new(290, 138)) ([System.Drawing.Point]::new(42, 92)) 12

Write-Output "Three character prototype frames generated in $assetDir"
