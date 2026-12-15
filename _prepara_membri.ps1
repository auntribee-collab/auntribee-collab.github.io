$ROOT = 'C:\Users\aurah\Desktop\BRAND_IDENTITY_ROOS\AUN'
$DEST = "$ROOT\sito\grafiche\file"
$THUMB = "$ROOT\sito\grafiche\anteprime"
$ZIPS = "$env:TEMP\aunz"
Get-ChildItem $ZIPS -Recurse -Filter *.png | ForEach-Object {
  Copy-Item $_.FullName $DEST -Force
  ffmpeg -v error -y -i $_.FullName -vf "scale=360:-2" -q:v 4 (Join-Path $THUMB ($_.BaseName + '.jpg'))
}
Get-ChildItem "$ROOT\membri" -File | ForEach-Object {
  Copy-Item $_.FullName $DEST -Force
  ffmpeg -v error -y -i $_.FullName -vf "scale=540:-2" -q:v 4 (Join-Path $THUMB ($_.BaseName + '.jpg'))
}
Get-ChildItem $DEST -Filter 'AUN_*' | Where-Object { $_.Name -match '^AUN_(membro_|HOHOEMI|IMJUSTGIRL|LADY|MATTE|PIETROX36|POLES|ROOS|STEKY)' } | ForEach-Object { "{0}|{1:N1}" -f $_.Name, ($_.Length/1MB) }
