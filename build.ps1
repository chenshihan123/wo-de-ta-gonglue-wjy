# 《我的他 · 攻略 wjy》—— Windows 一键构建（拼接 + 补丁链）
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
Get-Content parts/game.part*.txt -Raw -Encoding UTF8 | Set-Content -NoNewline -Encoding UTF8 index.html
Write-Host "✅ 已拼接基线"
foreach ($p in @("patch.txt","patch2.txt","patch3.txt","patch4.txt","patch5.txt","patch6.txt","patch7.txt","patch8.txt","patch9.txt","patch10.txt")) {
  if (Test-Path $p) { python3 apply_patch.py $p }
}
Write-Host "预期 SHA256 (V11.30): 02d12c83ca7cf56c78d7626e205a6db40cef7b75d852ac31b0e085a08bd83b62"
Write-Host ("实际 SHA256: " + (Get-FileHash index.html -Algorithm SHA256).Hash.ToLower())
