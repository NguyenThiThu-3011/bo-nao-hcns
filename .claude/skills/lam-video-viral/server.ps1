param([string]$Root,[int]$Port=8765)
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$Port/")
$l.Start()
Write-Output "listening $Port"
$types=@{'.html'='text/html; charset=utf-8';'.webp'='image/webp';'.wav'='audio/wav';'.mp4'='video/mp4';'.webm'='video/webm'}
while ($l.IsListening) {
  $c = $l.GetContext(); $rq=$c.Request; $rs=$c.Response
  try {
    if ($rq.HttpMethod -eq 'POST' -and $rq.Url.AbsolutePath -eq '/save') {
      $name = [IO.Path]::GetFileName($rq.QueryString['name'])
      $out = Join-Path $Root $name
      $fs = [IO.File]::Create($out); $rq.InputStream.CopyTo($fs); $fs.Close()
      $b=[Text.Encoding]::UTF8.GetBytes("saved $name " + (Get-Item $out).Length)
      $rs.OutputStream.Write($b,0,$b.Length)
    } else {
      $p = Join-Path $Root ([IO.Path]::GetFileName([Uri]::UnescapeDataString($rq.Url.AbsolutePath)))
      if (Test-Path $p -PathType Leaf) {
        $ext=[IO.Path]::GetExtension($p); if($types[$ext]){$rs.ContentType=$types[$ext]}
        $b=[IO.File]::ReadAllBytes($p); $rs.ContentLength64=$b.Length; $rs.OutputStream.Write($b,0,$b.Length)
      } else { $rs.StatusCode=404 }
    }
  } catch { $rs.StatusCode=500 } finally { $rs.Close() }
}
