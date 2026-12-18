# Keeps the game windows of test runs off the screen, so they take neither the screen, the focus nor the mouse while
# someone uses the computer. selftest.sh starts this for each run. Only games started from this project are touched:
# a Minecraft you are playing yourself is left alone. Hidden windows keep drawing, so screenshots still work.
#
# Usage: test-window-guard.ps1 <file that, once it exists, ends this script> [-SecondMonitor]
#
# -SecondMonitor: for a game whose renderer may not draw while hidden (VulkanMod, GitHub issue 7), the window is put on
# the second monitor instead, never the main one. It still never keeps the focus: when
# it takes it, the window that had it gets it back at once (the game lets go of the mouse when it loses the focus).
param([string]$StopFile, [switch]$SecondMonitor)

Add-Type @"
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public static class TestWindows {
	delegate bool Visit(IntPtr window, IntPtr data);
	[DllImport("user32.dll")] static extern bool EnumWindows(Visit visit, IntPtr data);
	[DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr window);
	[DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr window, out uint process);
	[DllImport("user32.dll")] static extern bool ShowWindow(IntPtr window, int command);
	[DllImport("user32.dll")] static extern bool SetWindowPos(IntPtr window, IntPtr after, int x, int y, int width, int height, uint flags);
	[DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
	[DllImport("user32.dll")] static extern bool SetForegroundWindow(IntPtr window);
	[DllImport("user32.dll")] static extern bool AttachThreadInput(uint from, uint to, bool attach);
	[DllImport("user32.dll")] static extern bool ClipCursor(IntPtr rect);
	[DllImport("kernel32.dll")] static extern uint GetCurrentThreadId();
	static IntPtr lastOther = IntPtr.Zero;
	const uint NoActivate = 0x0010, NoZOrder = 0x0004;

	// Puts each visible game window in this rectangle, and gives the focus back to the last other window if it took it.
	public static int Place(HashSet<uint> processes, int x, int y, int width, int height) {
		int placed = 0;
		EnumWindows((window, data) => {
			uint process;
			GetWindowThreadProcessId(window, out process);
			if (processes.Contains(process) && IsWindowVisible(window)) {
				SetWindowPos(window, IntPtr.Zero, x, y, width, height, NoActivate | NoZOrder);
				placed++;
			}
			return true;
		}, IntPtr.Zero);
		IntPtr front = GetForegroundWindow();
		uint frontProcess;
		uint frontThread = GetWindowThreadProcessId(front, out frontProcess);
		if (front != IntPtr.Zero && processes.Contains(frontProcess)) {
			ClipCursor(IntPtr.Zero);
			if (lastOther != IntPtr.Zero) {
				uint me = GetCurrentThreadId();
				AttachThreadInput(me, frontThread, true);
				SetForegroundWindow(lastOther);
				AttachThreadInput(me, frontThread, false);
			}
		} else if (front != IntPtr.Zero) {
			lastOther = front;
		}
		return placed;
	}
	public static int Hide(HashSet<uint> processes) {
		int hidden = 0;
		EnumWindows((window, data) => {
			uint process;
			GetWindowThreadProcessId(window, out process);
			if (processes.Contains(process) && IsWindowVisible(window)) {
				ShowWindow(window, 0);
				hidden++;
			}
			return true;
		}, IntPtr.Zero);
		return hidden;
	}
}
"@

# The second monitor: any screen but the main one. Without one, the window is hidden as usual.
$second = $null
if ($SecondMonitor) {
	Add-Type -AssemblyName System.Windows.Forms
	$second = [System.Windows.Forms.Screen]::AllScreens | Where-Object { -not $_.Primary } | Select-Object -First 1
}
$games = New-Object 'System.Collections.Generic.HashSet[uint32]'
$round = 0
# A run is over long before this, even if whoever started the guard could not stop it.
$giveUp = (Get-Date).AddMinutes(40)
while (-not (Test-Path -LiteralPath $StopFile) -and (Get-Date) -lt $giveUp) {
	# Looking up processes is slow, hiding is not: new games are looked for every half second, windows every 30 ms.
	if ($round % 16 -eq 0) {
		$games.Clear()
		Get-CimInstance Win32_Process -Filter "Name='java.exe' or Name='javaw.exe'" |
			Where-Object { $_.CommandLine -match 'ragdolldeaths|Ragdoll Deaths' -and $_.CommandLine -notmatch 'GradleDaemon|GradleWrapperMain' } |
			ForEach-Object { [void]$games.Add([uint32]$_.ProcessId) }
	}
	if ($games.Count -gt 0) {
		if ($second) {
			$area = $second.WorkingArea
			[void][TestWindows]::Place($games, $area.X, $area.Y, $area.Width, $area.Height)
		} else {
			[void][TestWindows]::Hide($games)
		}
	}
	$round++
	Start-Sleep -Milliseconds 30
}
Remove-Item -LiteralPath $StopFile -ErrorAction SilentlyContinue
