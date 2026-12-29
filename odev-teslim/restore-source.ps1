$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$first = Join-Path $here "source.part01"
$second = Join-Path $here "source.part02"
$archive = Join-Path $here "source.tar.xz"

if (!(Test-Path $first) -or !(Test-Path $second)) {
  throw "source.part01 ve source.part02 dosyaları aynı klasörde bulunmalı."
}

$out = [System.IO.File]::Create($archive)
try {
  foreach ($file in @($first, $second)) {
    $bytes = [System.IO.File]::ReadAllBytes($file)
    $out.Write($bytes, 0, $bytes.Length)
  }
}
finally {
  $out.Dispose()
}

tar -xJf $archive -C $here
Write-Host "Kaynak kodu çıkarıldı: $here"
