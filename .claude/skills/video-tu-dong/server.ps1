param([string]$Root,[int]$Port=8765)
# Static server + POST /save?name=sub/file.mp4 (writes inside $Root only)
$Root = (Resolve-Path $Root).Path.TrimEnd('\')
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$Port/")
$l.Start()
Write-Output "listening $Port root=$Root"
$types=@{'.html'='text/html; charset=utf-8';'.js'='text/javascript; charset=utf-8';'.json'='application/json; charset=utf-8';'.txt'='text/plain; charset=utf-8';
 '.wav'='audio/wav';'.mp3'='audio/mpeg';'.m4a'='audio/mp4';'.mp4'='video/mp4';'.webm'='video/webm';'.png'='image/png';'.jpg'='image/jpeg';'.webp'='image/webp'}
function Get-SafePath([string]$rel) {
  $rel = [Uri]::UnescapeDataString($rel).TrimStart('/').Replace('/','\')
  if ($rel -match '\.\.' -or $rel -match ':') { return $null }
  $p = [IO.Path]::GetFullPath((Join-Path $Root $rel))
  if (-not $p.StartsWith($Root + '\')) { return $null }
  return $p
}
while ($l.IsListening) {
  $c = $l.GetContext(); $rq=$c.Request; $rs=$c.Response
  try {
    if ($rq.HttpMethod -eq 'POST' -and $rq.Url.AbsolutePath -eq '/save') {
      $out = Get-SafePath $rq.QueryString['name']
      if (-not $out) { $rs.StatusCode=400 } else {
        New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
        $fs = [IO.File]::Create($out); $rq.InputStream.CopyTo($fs); $fs.Close()
        $b=[Text.Encoding]::UTF8.GetBytes("saved " + (Get-Item $out).Length)
        $rs.OutputStream.Write($b,0,$b.Length)
      }
    } elseif ($rq.Url.AbsolutePath -eq '/quit') { $rs.Close(); $l.Stop(); break }
    else {
      $p = Get-SafePath $rq.Url.AbsolutePath
      if ($p -and (Test-Path $p -PathType Leaf)) {
        $ext=[IO.Path]::GetExtension($p).ToLower(); if($types[$ext]){$rs.ContentType=$types[$ext]}
        $rs.AddHeader('Cache-Control','no-store')
        $rs.AddHeader('Accept-Ranges','bytes')
        $fs = [IO.File]::OpenRead($p); $len = $fs.Length; $from = 0; $to = $len - 1
        $rg = $rq.Headers['Range']
        if ($rg -match '^bytes=(\d*)-(\d*)$') {
          if ($matches[1]) { $from = [long]$matches[1]; if ($matches[2]) { $to = [Math]::Min([long]$matches[2], $len - 1) } }
          elseif ($matches[2]) { $from = [Math]::Max(0, $len - [long]$matches[2]) }
          $rs.StatusCode = 206; $rs.AddHeader('Content-Range', "bytes $from-$to/$len")
        }
        $rs.ContentLength64 = $to - $from + 1
        if ($rq.HttpMethod -ne 'HEAD') {
          $fs.Position = $from; $left = $to - $from + 1; $buf = New-Object byte[] 1048576
          try { while ($left -gt 0) { $n = $fs.Read($buf, 0, [Math]::Min($buf.Length, $left)); if ($n -le 0) { break }; $rs.OutputStream.Write($buf, 0, $n); $left -= $n } } catch {}
        }
        $fs.Close()
      } else { $rs.StatusCode=404 }
    }
  } catch { $rs.StatusCode=500 } finally { try { $rs.Close() } catch {} }
}
