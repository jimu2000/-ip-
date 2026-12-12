# 审计清单（2026-12-12）

## P0 仓库已归档（历史状态，已解决）

- 历史记录：审计时 -ip- 为 Public archive，归档仓库只读，建分支/PR 返回 403。
- 当前状态：仓库已取消归档（GitHub API archived=false），本 PR 即在取消归档后提交。

## P1 设计缺陷
1. 标题“同步时间”误导：只改时区/区域不校时钟。已备 README 改“同步时区与区域”并说明 NTP。
2. 单一第三方 ip-api.com：免费版 HTTP 明文、限速、无 SLA；出口 IP 与请求时间暴露。建议 HTTPS 源 + 多源交叉验证 + 超时重试。
3. 无确认/回滚：定位错直接改系统。建议先展示旧→新、确认后改、记录原值一键恢复、-DryRun 预览。
4. IANA→Windows 时区映射未说明：Asia/Shanghai 等需映射表，夏令时地区易错。建议用 CLDR 映射并校验 tzutil 列表。
5. IPv4/IPv6 出口不一致：双栈可能 v4/v6 不同国家。建议分别查询、不一致时提示用户选。
6. 区域 GeoID 与语言/格式混淆：改区域不等于改显示语言/日期格式，README 需写清范围。

## P2 提升
- 多源投票（ip-api + ipinfo + Cloudflare trace），不一致降级为仅提示。
- 离线缓存上次结果，断网不改设置。
- 日志文件与退出码，方便排障与计划任务调用。
- 计划任务模式：网络变化时自动重跑，带防抖。
- 测试：映射表单元测试、mock API 失败路径。

## 已备包
README.md / README_EN.md / .coderabbit.yaml / examples/Sync-TimezoneFromIP.ps1（骨架：DryRun、确认、回滚记录、多源占位）
