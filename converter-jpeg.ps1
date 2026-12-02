# Converte uma lista de PNGs em JPEG (qualidade 95) para publicar no Instagram.
# Uso: converter-jpeg.ps1 -Origem <png> -Destino <jpg> [-Origem ... ] (pares em ordem)
param([string[]]$Origem, [string[]]$Destino)
Add-Type -AssemblyName System.Drawing
$codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
$ep = New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 95L
for ($i = 0; $i -lt $Origem.Count; $i++) {
    $img = [System.Drawing.Image]::FromFile($Origem[$i])
    $bmp = New-Object System.Drawing.Bitmap $img.Width, $img.Height
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::White)
    $g.DrawImage($img, 0, 0, $img.Width, $img.Height)
    $g.Dispose()
    $bmp.Save($Destino[$i], $codec, $ep)
    $bmp.Dispose(); $img.Dispose()
    "ok $($Destino[$i] | Split-Path -Leaf)"
}
