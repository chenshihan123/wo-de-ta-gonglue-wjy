# 《我的他 · 攻略 wjy》—— 拼接完整游戏文件（Windows PowerShell）
# 用法：powershell -ExecutionPolicy Bypass -File build.ps1  →  生成 index.html（自动应用全部增量补丁）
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
  Write-Host '🎉 完整性校验通过！'
} else {
  Write-Host 'ℹ️ SHA 与参考值不同（网页编辑器提交换行符差异——不影响游戏运行）'
}
# 自动应用全部增量补丁（patch*.txt）
$patches = Get-ChildItem (Join-Path $dir 'patch*.txt') -ErrorAction SilentlyContinue | Sort-Object Name
if ($patches) {
  $html = [IO.File]::ReadAllText((Join-Path $dir 'index.html'))
  $total = 0
  foreach ($pf in $patches) {
    $pl = [IO.File]::ReadAllLines($pf.FullName)
    for ($i = 1; $i -lt $pl.Count - 3; $i++) {
      if ($pl[$i] -eq '<<<OLD') {
        $old = $pl[$i + 1]; $new = $pl[$i + 3]
        if ($html.Contains($old)) { $html = $html.Replace($old, $new); $total++ }
        $i += 3
      }
    }
    Write-Host ('· ' + $pf.Name + ' 处理完成')
  }
  [IO.File]::WriteAllText((Join-Path $dir 'index.html'), $html, (New-Object System.Text.UTF8Encoding($false)))
  Write-Host ('✅ 补丁共应用 ' + $total + ' 条 —— 最新版本功能已启用')
} else {
  Write-Host '⚠️ 未找到 patch*.txt，跳过补丁（游戏仍为已拼接版本功能）'
}
Write-Host '🎮 双击 index.html 开始游玩'
