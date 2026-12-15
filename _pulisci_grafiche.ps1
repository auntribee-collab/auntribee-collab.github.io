Set-Location 'C:\Users\aurah\Desktop\BRAND_IDENTITY_ROOS\AUN\sito'
$keep = @('AUN_Awakening_2560x1440_alpha','AUN_LOGO_UFFICIALE_trasparente','AUN_foto_profilo_2048','AUN_presentazione_9x16')
foreach ($n in 'ROOS','HOHOEMI','IMJUSTGIRL','PIETROX36','STEKY','MATTE','LADY','POLES') { $keep += "AUN_${n}_LOGO" }
foreach ($n in 'ROOS','HOHOEMI','IMJUSTGIRL','PIETROX36','STEKY','ARY') { $keep += "AUN_membro_$n" }
foreach ($dir in 'grafiche\file','grafiche\anteprime') {
  Get-ChildItem $dir -File | Where-Object { $keep -notcontains $_.BaseName } | ForEach-Object { git rm -q --cached $_.FullName 2>$null; Remove-Item $_.FullName -Force }
}
Copy-Item 'C:\Users\aurah\Downloads\roos_render\out\AUN_presentazione_9x16.mp4' 'grafiche\file\AUN_presentazione_9x16.mp4' -Force
ffmpeg -v error -y -ss 4 -i 'grafiche\file\AUN_presentazione_9x16.mp4' -frames:v 1 -vf "scale=540:-2" -q:v 4 'grafiche\anteprime\AUN_presentazione_9x16.jpg'
git add -A grafiche
git commit -q -m "Grafiche: solo foto profilo con logo, post membri, banner 2K, logo, icona Discord e video presentazione"
cmd /c "git -c credential.helper= -c credential.helper=""!gh auth git-credential"" push -q origin main" 2>&1 | Select-Object -Last 2
"file: " + (Get-ChildItem grafiche\file).Count + "  anteprime: " + (Get-ChildItem grafiche\anteprime).Count
git status -sb | Select-Object -First 1
