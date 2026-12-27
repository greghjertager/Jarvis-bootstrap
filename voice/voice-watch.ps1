# Jarvis voice watch: while this window is open, new text in speak.txt is spoken aloud.
# Main voice: an Edge neural voice (set in voice-config.txt; Thomas by default), through the free edge-tts tool.
# Fallback: the built-in Windows George voice, used automatically if edge-tts is missing or offline.
# Close the window to turn voice off. Without the upgrade it works exactly as before, with the built-in voice.
# Note: with the upgrade, the spoken text is sent to Microsoft's online speech service to be voiced.
$ErrorActionPreference = 'Stop'
$dir  = $PSScriptRoot
$file = Join-Path $dir 'speak.txt'
$cfg = @{ voice = 'en-GB-ThomasNeural'; rate = '-5%'; fallback = 'George' }
$cfgFile = Join-Path $dir 'voice-config.txt'
if (Test-Path $cfgFile) { Get-Content $cfgFile -Encoding UTF8 | Where-Object { $_ -match '^\s*[^#].*=' } | ForEach-Object {
  $k, $v = $_ -split '=', 2; $cfg[$k.Trim()] = $v.Trim() } }

# --- Fallback voice (Windows built-in) ---
try {
  Add-Type -AssemblyName System.Runtime.WindowsRuntime
  $asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]
  [Windows.Media.SpeechSynthesis.SpeechSynthesizer,Windows.Media.SpeechSynthesis,ContentType=WindowsRuntime] | Out-Null
  $fbVoice = [Windows.Media.SpeechSynthesis.SpeechSynthesizer]::AllVoices | Where-Object { $_.DisplayName -like "*$($cfg.fallback)*" } | Select-Object -First 1
  $synth = New-Object Windows.Media.SpeechSynthesis.SpeechSynthesizer
  if ($fbVoice) { $synth.Voice = $fbVoice }
  try { $synth.Options.SpeakingRate = 0.95 } catch { }
} catch { Write-Host "Jarvis: fallback voice setup failed. $_"; $synth = $null }
function SayFallback([string]$text) {
  if (-not $synth) { return }
  $op = $synth.SynthesizeTextToStreamAsync($text)
  $task = $asTaskGeneric.MakeGenericMethod([Windows.Media.SpeechSynthesis.SpeechSynthesisStream]).Invoke($null, @($op))
  $task.Wait(-1) | Out-Null
  $in = [System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($task.Result)
  $ms = New-Object System.IO.MemoryStream
  $in.CopyTo($ms); $in.Close(); $ms.Position = 0
  (New-Object System.Media.SoundPlayer $ms).PlaySync()
  $ms.Close()
}

# --- Main voice (Edge neural, via edge-tts) ---
function Find-Python {
  $cands = @()
  $pyl = Get-Command py -ErrorAction SilentlyContinue; if ($pyl) { $cands += ,@($pyl.Source, '-3') }
  $p = Get-Command python -ErrorAction SilentlyContinue; if ($p) { $cands += ,@($p.Source) }
  Get-ChildItem "$env:LOCALAPPDATA\Programs\Python\Python3*\python.exe" -ErrorAction SilentlyContinue | ForEach-Object { $cands += ,@($_.FullName) }
  foreach ($c in $cands) {
    try { $args2 = @($c | Select-Object -Skip 1) + @('-c', 'import edge_tts')
      & $c[0] @args2 2>$null; if ($LASTEXITCODE -eq 0) { return ,$c } } catch { }
  }
  return $null
}
$py = Find-Python
Add-Type -AssemblyName PresentationCore
$tmpTxt = Join-Path $env:TEMP 'jarvis-speak.txt'
$tmpMp3 = Join-Path $env:TEMP 'jarvis-speak.mp3'
function SayNeural([string]$text) {
  if (-not $py) { return $false }
  try {
    Remove-Item $tmpMp3 -ErrorAction SilentlyContinue
    [System.IO.File]::WriteAllText($tmpTxt, $text, (New-Object System.Text.UTF8Encoding $false))
    $a = @($py | Select-Object -Skip 1) + @('-m', 'edge_tts', '--voice', $cfg.voice, "--rate=$($cfg.rate)", '--file', $tmpTxt, '--write-media', $tmpMp3)
    & $py[0] @a 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path $tmpMp3) -or (Get-Item $tmpMp3).Length -lt 1000) { return $false }
    $player = New-Object System.Windows.Media.MediaPlayer
    $player.Open([uri]$tmpMp3)
    $w = 0; while (-not $player.NaturalDuration.HasTimeSpan -and $w -lt 50) { Start-Sleep -Milliseconds 100; $w++ }
    $player.Play()
    $ms = if ($player.NaturalDuration.HasTimeSpan) { [int]$player.NaturalDuration.TimeSpan.TotalMilliseconds } else { 5000 }
    Start-Sleep -Milliseconds ($ms + 250)
    $player.Close()
    return $true
  } catch { return $false }
}
function Say([string]$text) {
  if (-not (SayNeural $text)) {
    if ($py) { Write-Host "  (neural voice unavailable just now; using $($cfg.fallback))" }
    SayFallback $text
  }
}

if ($py) { Write-Host "Jarvis voice is ON ($($cfg.voice), rate $($cfg.rate); fallback $($cfg.fallback))." }
else { Write-Host "Jarvis voice is ON ($($cfg.fallback)). The neural voice isn't installed yet: run 'Install Jarvis Voice Upgrade.bat'." }
Write-Host "Watching $file"
Write-Host "Leave this window open. Close it to turn voice off."
Say "Voice is on."
$last = if (Test-Path $file) { (Get-Item $file).LastWriteTimeUtc } else { [datetime]::MinValue }
while ($true) {
  Start-Sleep -Milliseconds 700
  try {
    if (-not (Test-Path $file)) { continue }
    $now = (Get-Item $file).LastWriteTimeUtc
    if ($now -ne $last) {
      Start-Sleep -Milliseconds 300
      $last = (Get-Item $file).LastWriteTimeUtc
      $text = (Get-Content $file -Raw -Encoding UTF8)
      if ($text -and $text.Trim()) {
        $dict = Join-Path $dir 'pronounce.txt'
        if (Test-Path $dict) { Get-Content $dict -Encoding UTF8 | Where-Object { $_ -match '^[^#].*=' } | ForEach-Object {
          $k, $v = $_ -split '=', 2; $text = [regex]::Replace($text, '\b' + [regex]::Escape($k.Trim()) + '\b', $v.Trim(), 'IgnoreCase') } }
        Write-Host "[$(Get-Date -Format T)] Speaking: $($text.Trim().Substring(0, [Math]::Min(70, $text.Trim().Length)))..."
        Say $text
      }
    }
  } catch { Write-Host "Jarvis: couldn't speak that one. $_" }
}
