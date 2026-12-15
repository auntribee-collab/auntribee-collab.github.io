$ROOT = 'C:\Users\aurah\Desktop\BRAND_IDENTITY_ROOS\AUN'
$DEST = "$ROOT\sito\grafiche\file"
$THUMB = "$ROOT\sito\grafiche\anteprime"
New-Item -ItemType Directory -Force $DEST, $THUMB | Out-Null
$lista = @(
 'awakening\AUN_Awakening_OBS_1920x1080_alpha.webm','awakening\AUN_Awakening_2560x1440_alpha.webm','awakening\AUN_Awakening_720p_anteprima.mp4',
 'starting_soon\AUN_Starting_Soon_60fps.webm','starting_soon\AUN_Starting_Soon_60fps.mp4','starting_soon\AUN_Starting_Soon_OBS.zip',
 'ufficiale\AUN_LOGO_UFFICIALE_trasparente.png','ufficiale\AUN_LOGO_UFFICIALE_sfondo_2400.png','brand_identity\AUN_logo3D_viola_trasparente.png',
 'ufficiale\AUN_foto_profilo_2048.png','ufficiale\AUN_foto_profilo_discord_512.png',
 'sfondi\AUN_sfondo1_2048.png','sfondi\AUN_sfondo2_2048.png','sfondi\AUN_sfondo3_2048.png','sfondi\AUN_sfondo1_logo_2048.png','sfondi\AUN_sfondo2_logo_2048.png','sfondi\AUN_sfondo3_logo_2048.png',
 'brand_identity\AUN_banner_twitter_discord_1500x500.png','brand_identity\AUN_WELCOME_1920x1080.png','brand_identity\AUN_GAMEDAY_1080x1350.png','brand_identity\AUN_WINNERS_1080x1350.png','brand_identity\AUN_pattern_kintsugi_1080.png',
 'social\stories\AUN_story_candidature.png','social\stories\AUN_story_live.png','social\stories\AUN_story_nata.png','social\AUN_presentazione_9x16.mp4','social\AUN_teaser_story_9x16_audio.mp4')
Remove-Item "$THUMB\*" -ErrorAction SilentlyContinue
foreach ($rel in $lista) {
  $src = Join-Path $ROOT $rel
  Copy-Item $src $DEST -Force
  $nome = [IO.Path]::GetFileNameWithoutExtension($rel); $ext = [IO.Path]::GetExtension($rel)
  $out = Join-Path $THUMB "$nome.jpg"
  if ($ext -eq '.png') { ffmpeg -v error -y -i $src -vf "scale='min(720,iw)':-2" -q:v 4 $out }
  elseif ($ext -eq '.webm') { ffmpeg -v error -y -c:v libvpx-vp9 -ss 6.5 -i $src -frames:v 1 -filter_complex "color=c=0x0E0D12:s=1920x1080[b];[0:v]scale=1920:1080[v];[b][v]overlay=shortest=1,scale=720:-2" -q:v 4 $out }
  elseif ($ext -eq '.mp4') { ffmpeg -v error -y -ss 4 -i $src -frames:v 1 -vf "scale='min(720,iw)':-2" -q:v 4 $out }
}
$tot = (Get-ChildItem $DEST | Measure-Object Length -Sum).Sum / 1MB
"FILE: {0}  MB: {1:N0}  ANTEPRIME: {2}" -f (Get-ChildItem $DEST).Count, $tot, (Get-ChildItem $THUMB).Count
Get-ChildItem $DEST | Where-Object Length -gt 95MB | Select-Object Name
