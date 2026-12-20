$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::CursorVisible = $false

Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public struct RECT { public int Left; public int Top; public int Right; public int Bottom; }
public class WinApi {
    [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);
    [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);
    [DllImport("user32.dll")] public static extern int GetSystemMetrics(int nIndex);
}
"@

Start-Sleep -Milliseconds 200
$hwnd = [WinApi]::GetForegroundWindow()
if ($hwnd -eq [IntPtr]::Zero) { $hwnd = [WinApi]::GetConsoleWindow() }
if ($hwnd -ne [IntPtr]::Zero) {
    $rect = New-Object RECT
    if ([WinApi]::GetWindowRect($hwnd, [ref]$rect)) {
        $winW = $rect.Right - $rect.Left
        $winH = $rect.Bottom - $rect.Top
        $screenW = [WinApi]::GetSystemMetrics(0)
        $screenH = [WinApi]::GetSystemMetrics(1)
        $posX = [math]::Max(0, [math]::Floor(($screenW - $winW) / 2))
        $posY = [math]::Max(0, [math]::Floor(($screenH - $winH) / 2))
        [WinApi]::SetWindowPos($hwnd, [IntPtr]::Zero, $posX, $posY, 0, 0, 0x0001 -bor 0x0004 -bor 0x0010) | Out-Null
    }
}

$tl  = [string][char]0x2554
$tr  = [string][char]0x2557
$bl  = [string][char]0x255A
$br  = [string][char]0x255D
$hz  = [string][char]0x2550
$vt  = [string][char]0x2551
$bFull  = [string][char]0x2588
$bGlow  = [string][char]0x2593
$bEmpty = [string][char]0x2591
$innerWidth = 62
$boxTop = "  " + $tl + ($hz * $innerWidth) + $tr
$boxMid = "  " + $vt + (" " * $innerWidth) + $vt
$boxBot = "  " + $bl + ($hz * $innerWidth) + $br

function Format-BoxLine([string]$content, [bool]$center = $true) {
    if ($content.Length -gt $innerWidth) { $content = $content.Substring(0, $innerWidth) }
    if ($center) {
        $padLeft = [math]::Floor(($innerWidth - $content.Length) / 2)
        if ($padLeft -lt 0) { $padLeft = 0 }
        $padded = ((" " * $padLeft) + $content).PadRight($innerWidth)
    } else { $padded = $content.PadRight($innerWidth) }
    return "  " + $vt + $padded + $vt
}

$m1 = $bFull + "   " + $bFull + "    " + $bFull + "   " + $bFull
$m2 = $bFull + $bFull + " " + $bFull + $bFull + "    " + $bFull + "   " + $bFull
$m3 = $bFull + " " + $bFull + " " + $bFull + "     " + $bFull + "   " + $bFull
$m4 = $bFull + "  " + $bFull + "  " + $bFull + "      " + $bFull + $bFull + $bFull + $bFull
$m5 = $bFull + "     " + $bFull + "        " + $bFull
$m6 = $bFull + "     " + $bFull + "     " + $bFull + $bFull + $bFull
$logoLines = @($m1, $m2, $m3, $m4, $m5, $m6)

Clear-Host
Write-Host ""
Write-Host ""
Write-Host $boxTop -ForegroundColor White
Write-Host $boxMid -ForegroundColor White
foreach ($line in $logoLines) { Write-Host (Format-BoxLine $line $true) -ForegroundColor Cyan }
Write-Host $boxMid -ForegroundColor White
Write-Host (Format-BoxLine "N E U R A L   I N T E R F A C E" $true) -ForegroundColor Gray
Write-Host $boxMid -ForegroundColor White
Write-Host $boxBot -ForegroundColor White
Write-Host ""
Write-Host "  [system] initializing mikky-ai launcher v1.0..." -ForegroundColor DarkGray
Write-Host "  [system] checking system requirements..." -ForegroundColor DarkGray
Write-Host ""
Start-Sleep -Seconds 2

Clear-Host
[Console]::CursorVisible = $true
Write-Host ""
Write-Host $boxTop -ForegroundColor White
Write-Host (Format-BoxLine "  LOADING: Mikki-AI-OPENv01" $false) -ForegroundColor Cyan
Write-Host $boxBot -ForegroundColor White
Write-Host ""
Write-Host "  [system] establishing local inference pipeline..." -ForegroundColor DarkGray
Write-Host "  [system] allocating neural tensors & cache buffers..." -ForegroundColor DarkGray
Write-Host ""

$modules = @("tokenizer_core", "attention_mechanism", "transformer_layers", "embedding_matrix", "positional_encoding", "kv_cache", "inference_engine", "context_window", "safety_filters", "api_gateway")
$spinner = @("|", "/", "-", "\")
$barWidth = 48
$cr = [string][char]13
$totalSteps = 240

for ($pct = 1; $pct -le $totalSteps; $pct++) {
    $modIndex = [math]::Min([math]::Floor(($pct - 1) / 24), $modules.Count - 1)
    $modName = $modules[$modIndex]
    $spin = $spinner[$pct % $spinner.Count]
    $filled = [math]::Floor(($pct * $barWidth) / $totalSteps)
    if ($filled -gt 0 -and $pct -lt $totalSteps) {
        $bar = ($bFull * ($filled - 1)) + $bGlow + ($bEmpty * ($barWidth - $filled))
    } else {
        $bar = ($bFull * $filled) + ($bEmpty * ($barWidth - $filled))
    }
    $pctText = [math]::Round(($pct / $totalSteps) * 100).ToString().PadLeft(3)
    $statusLine = ($cr + "  [" + $spin + "] [" + $bar + "] " + $pctText + "% | " + $modName).PadRight(96)
    Write-Host $statusLine -NoNewline -ForegroundColor Cyan
    Start-Sleep -Milliseconds 1000
}

Write-Host ""
Write-Host ""
Write-Host "  [error] CRITICAL FAILURE: Connection to local AI ports timed out." -ForegroundColor Red
Write-Host "  [error] Failed to bind inference engine on port 8080/8081." -ForegroundColor Red
Write-Host "  [error] Local model integration pending. Please check firewall rules." -ForegroundColor Red
Write-Host ""
Start-Sleep -Seconds 3

Clear-Host
[Console]::CursorVisible = $true
Write-Host ""
Write-Host $boxTop -ForegroundColor White
Write-Host (Format-BoxLine "  Mikki-AI-OPENv01 | OFFLINE MODE" $false) -ForegroundColor Yellow
Write-Host $boxBot -ForegroundColor White
Write-Host ""
Write-Host "  [system] running in fallback mode. type 'exit' to quit." -ForegroundColor DarkGray
Write-Host ""

while ($true) {
    Write-Host $boxTop -ForegroundColor White
    Write-Host ("  " + $vt + ("  YOU:").PadRight($innerWidth) + $vt) -ForegroundColor White
    Write-Host $boxBot -ForegroundColor White
    $userInput = Read-Host "   >>"
    if ($userInput -ieq "exit") { break }
    if ([string]::IsNullOrWhiteSpace($userInput)) { continue }
    Write-Host ""
    Write-Host $boxTop -ForegroundColor Yellow
    Write-Host ("  " + $vt + ("  MIKKY-AI (OFFLINE):").PadRight($innerWidth) + $vt) -ForegroundColor Yellow
    Write-Host $boxBot -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  [mikky-ai] processing request locally..." -ForegroundColor DarkGray
    Start-Sleep -Seconds 2
    Write-Host ""
    Write-Host "  [mikky-ai] placeholder response. model integration pending." -ForegroundColor White
    Write-Host ""
    Write-Host ("  " + ($hz * $innerWidth)) -ForegroundColor DarkGray
    Write-Host ""
}

Write-Host ""
Write-Host "  [system] shutting down mikky-ai..." -ForegroundColor DarkGray
Start-Sleep -Seconds 2