# Captures the second monitor while a test game runs there (see test-window-guard.ps1 -SecondMonitor): each time the
# self-test holds the camera still and the world frozen (its "flicker watch" line in the game's log), a burst of frames
# is taken from the desktop itself, which shows what the player sees whatever draws it (VulkanMod's frames are not in
# the game's own screenshots). GitHub issue 7: bodies flickered with VulkanMod; selftest-flicker.py compares the frames.
#
# Usage: test-screen-capture.ps1 <game log> <folder for the frames> <file that, once it exists, ends this script>
param([string]$Log, [string]$Folder, [string]$StopFile)

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$second = [System.Windows.Forms.Screen]::AllScreens | Where-Object { -not $_.Primary } | Select-Object -First 1
if (-not $second) { exit }
New-Item -ItemType Directory -Force -Path $Folder | Out-Null
$area = $second.Bounds
$seen = 0
$burst = 0
$giveUp = (Get-Date).AddMinutes(40)
while (-not (Test-Path -LiteralPath $StopFile) -and (Get-Date) -lt $giveUp) {
	$count = 0
	if (Test-Path -LiteralPath $Log) {
		$count = @(Select-String -LiteralPath $Log -Pattern 'SELFTEST flicker watch$' -ErrorAction SilentlyContinue).Count
	}
	if ($count -gt $seen) {
		$seen = $count
		$burst++
		# 24 frames, about 60 ms apart (the watch lasts three seconds): a body that is drawn on some frames and not on others shows between them.
		for ($i = 0; $i -lt 24; $i++) {
			$image = New-Object System.Drawing.Bitmap $area.Width, $area.Height
			$graphics = [System.Drawing.Graphics]::FromImage($image)
			$graphics.CopyFromScreen($area.X, $area.Y, 0, 0, $image.Size)
			$image.Save((Join-Path $Folder ("burst{0:D2}_frame{1:D2}.png" -f $burst, $i)), [System.Drawing.Imaging.ImageFormat]::Png)
			$graphics.Dispose()
			$image.Dispose()
			Start-Sleep -Milliseconds 60
		}
	}
	Start-Sleep -Milliseconds 100
}
Remove-Item -LiteralPath $StopFile -ErrorAction SilentlyContinue
