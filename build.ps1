# 《我的他 · 攻略 wjy》—— Windows 一键构建（拼接 + 补丁链）
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
Get-Content parts/game.part*.txt -Raw -Encoding UTF8 | Set-Content -NoNewline -Encoding UTF8 index.html
Write-Host "✅ 已拼接基线"
foreach ($p in @("patch.txt","patch2.txt","patch3.txt","patch4.txt","patch5.txt","patch6.txt","patch7.txt")) {
  if (Test-Path $p) { python3 apply_patch.py $p }
}
Write-Host "预期 SHA256 (V11.28): 08d68daaeb1976bf646120e517f2f5947bfa7d47f8b9d99c5ae76d16bb9e1bf4"
Write-Host ("实际 SHA256: " + (Get-FileHash index.html -Algorithm SHA256).Hash.ToLower())
