# 《我的他 · 攻略 wjy》—— 拼接完整游戏文件（Windows PowerShell）
# 用法：powershell -ExecutionPolicy Bypass -File build.ps1  →  生成 index.html
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$files = Get-ChildItem (Join-Path $dir 'parts') -Filter 'game.part*.txt' | Sort-Object Name
if ($files.Count -lt 18) { Write-Host ('⚠️ 只找到 ' + $files.Count + ' 个分块（应为 18 个）'); }
$sb = New-Object System.Text.StringBuilder
foreach ($f in $files) { [void]$sb.Append([IO.File]::ReadAllText($f.FullName)) }
[IO.File]::WriteAllText((Join-Path $dir 'index.html'), $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
Write-Host ('✅ 已生成 index.html (' + $sb.Length + ' 字符)')
Write-Host '参考 SHA256 (LF 版): d18885b0a9d98dc06d7fdc2be3aec1bb51d51e9a41cefc4440a05714fc75b5ba'
$sha = [System.Security.Cryptography.SHA256]::Create()
$hash = [BitConverter]::ToString($sha.ComputeHash([IO.File]::ReadAllBytes((Join-Path $dir 'index.html')))).Replace('-','').ToLower()
Write-Host ('实际 SHA256: ' + $hash)
if ($hash -eq 'd18885b0a9d98dc06d7fdc2be3aec1bb51d51e9a41cefc4440a05714fc75b5ba') {
  Write-Host '🎉 完整性校验通过！双击 index.html 开始游玩'
} else {
  Write-Host '⚠️ SHA 与参考值不同（若通过网页编辑器提交，换行符可能被转为 CRLF——不影响游戏运行）'
  Write-Host '   快速自检：文件应以 </html> 结尾且可正常打开游玩'
}
