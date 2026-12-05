param([string]$Dir, [double]$Rate = 1.05)
# Doc DU_ANx\kich_ban.txt -> giong\cau001.wav ... + giong\timeline.json (giong vi-VN cua Windows)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Media.SpeechSynthesis.SpeechSynthesizer, Windows.Media.SpeechSynthesis, ContentType = WindowsRuntime]
$null = [Windows.Storage.Streams.DataReader, Windows.Storage.Streams, ContentType = WindowsRuntime]
$asTask = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
  $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]
function Invoke-Await($op, [Type]$t) { $task = $asTask.MakeGenericMethod($t).Invoke($null, @($op)); $task.Wait(); $task.Result }

$synth = New-Object Windows.Media.SpeechSynthesis.SpeechSynthesizer
$voice = [Windows.Media.SpeechSynthesis.SpeechSynthesizer]::AllVoices | Where-Object { $_.Language -eq 'vi-VN' } | Select-Object -First 1
if (-not $voice) { throw 'May chua co giong vi-VN (Settings > Time & language > Speech > Add voices > Tieng Viet)' }
$synth.Voice = $voice
$synth.Options.SpeakingRate = $Rate

$txt = [IO.File]::ReadAllText((Join-Path $Dir 'kich_ban.txt'), [Text.Encoding]::UTF8)
$parts = [regex]::Split($txt.Replace("`r",''), '(?<=[.!?\u2026])\s+|\n+') | ForEach-Object { $_.Trim() } | Where-Object { $_.Length -gt 1 }
$out = Join-Path $Dir 'giong'
New-Item -ItemType Directory -Force $out | Out-Null
$tl = @()
$i = 0
foreach ($s in $parts) {
  $i++
  $stream = Invoke-Await ($synth.SynthesizeTextToStreamAsync($s)) ([Windows.Media.SpeechSynthesis.SpeechSynthesisStream])
  $reader = New-Object Windows.Storage.Streams.DataReader($stream.GetInputStreamAt(0))
  $size = [uint32]$stream.Size
  $null = Invoke-Await ($reader.LoadAsync($size)) ([uint32])
  $bytes = New-Object byte[] $size
  $reader.ReadBytes($bytes)
  $name = 'cau{0:D3}.wav' -f $i
  [IO.File]::WriteAllBytes((Join-Path $out $name), $bytes)
  # do dai tu header WAV
  $byteRate = [BitConverter]::ToInt32($bytes, 28); $off = 12; $dur = 0
  while ($off -lt $bytes.Length - 8) {
    $id = [Text.Encoding]::ASCII.GetString($bytes, $off, 4); $len = [BitConverter]::ToInt32($bytes, $off + 4)
    if ($id -eq 'data') { $dur = $len / $byteRate; break }
    $off += 8 + $len
  }
  $tl += [pscustomobject]@{ i = $i; file = $name; dur = [math]::Round($dur, 3); text = $s }
}
$json = ConvertTo-Json @($tl) -Depth 3
[IO.File]::WriteAllText((Join-Path $out 'timeline.json'), $json, (New-Object Text.UTF8Encoding($false)))
$total = ($tl | Measure-Object dur -Sum).Sum
"{0} cau, tong {1:N1} giay, giong: {2}" -f $tl.Count, $total, $voice.DisplayName
