# 示例骨架：按 IP 同步时区（DryRun 默认，只预览不改系统）
param([switch]$Apply)
$ErrorActionPreference = 'Stop'
# 多源 HTTPS 查询，任一失败不改设置
$sources = @('https://ipapi.co/json/', 'https://ipinfo.io/json')
$result = $null
foreach ($url in $sources) {
  try { $r = Invoke-RestMethod -Uri $url -TimeoutSec 5; if ($r.timezone) { $result = $r; break } } catch { Write-Warning "源失败: $url" }
}
if (-not $result) { Write-Error '全部定位源失败，保持原设置'; exit 1 }
$current = (Get-TimeZone).Id
Write-Host "定位时区(IANA): $($result.timezone)  当前 Windows 时区: $current"
# TODO: IANA -> Windows 时区 ID 用 CLDR 映射表转换，并校验 tzutil /l 列表
if (-not $Apply) { Write-Host 'DryRun: 未修改。确认无误后加 -Apply 运行。'; exit 0 }
# 应用前记录原值供回滚，并二次确认
$backup = Join-Path $env:TEMP 'tz-backup.txt'; $current | Set-Content $backup
$confirm = Read-Host "将修改时区，输入 YES 确认"
if ($confirm -ne 'YES') { Write-Host '已取消'; exit 0 }
# Set-TimeZone -Id $windowsTzId  # 映射完成后启用
Write-Host "原时区已备份到 $backup"
