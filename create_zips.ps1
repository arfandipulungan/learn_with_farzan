Add-Type -Assembly System.IO.Compression.FileSystem
$packs = @('pack_fruits_01', 'pack_colors_01', 'pack_animals_01', 'pack_actions_01', 'pack_family_01', 'pack_school_01')
$base = 'C:\LEARN-VIBECODING\MobileApps-English\content-hosting'
foreach ($p in $packs) {
    $src = Join-Path $base 'source'
    $src = Join-Path $src $p
    $destDir = Join-Path $base 'packs'
    $dest = Join-Path $destDir ($p + '_v1.0.0.zip')
    if (Test-Path $dest) { Remove-Item $dest -Force }
    [System.IO.Compression.ZipFile]::CreateFromDirectory($src, $dest)
    Write-Host "Created $dest"
}