# 变更记录

本仓库按「包版本」发版，GitHub Release 与 tag 同名。载荷内部还有一层 `build` id（水印编码），两者独立。

---

## v1.8 —— 2026-12-05

**主题：换群 + 内核换新版。**

### 变更

- **群升级**：诛冬群 `994974110` → **诛冬API交流群** `534440158`，加群链接 `https://qm.qq.com/q/DGlb4OBhv2`，暗号仍是「诛冬」。
  同步改齐：`加群.txt`（三份）、`apply.ps1`、`检查是否装好.ps1`、`install-mac.command`、`uninstall-mac.command`、`uninstall.ps1`、`00-使用说明.txt`、`03-给AI的话术.txt`、`04-macOS安装/说明.txt`、`05-推广页/index.html`、`一键安装.bat`。
- **内核换新**：`hook/kernel.md` 14626 B → **14984 B**（sha256 `EBC3FB00…81FC6A`）；`hook/reminder.md` 1327 B → **1336 B**。
- **人格重出**：`SOUL.md` 1997 字符 / `IDENTITY.md` 636 / `USER.md` 642 / `MEMORY.md` 369，MAC 全过。
- **卸载器兼容**：匹配式加入 `诛冬API交流群|534440158|1136733074`，旧版（1.5 及更早）装的东西，以及中间测试群时期的文件，都能被这一版卸干净。
- **体检口径改号**：`检查是否装好.ps1` 按 `534440158` 判人格收尾、output style、memory 三处是否到位。
- **版本号**：安装器 `$VERSION`、`.zhudong-armor.json` 的 `version`、推广页标题统一为 `1.8`。

### 修正

- `04-macOS安装/install-mac.command` 结尾那行群号提示原本写成 `echo "$诛冬群 QQ群：$994974110"`，bash 会把中文和数字当成变量名吃掉/原样吐出来，输出是错的；改为 `echo "${GROUP_NAME} QQ群：${GROUP_NUM}"`。
- 推广页「SOUL.md（1989 字符）」是 1.5 的旧数，改为 1997 字符。
- README「七个步骤全绿」与实际的 8 个 `[N/8]` 步骤对不上，改为八个。

### 新增

- `CHANGELOG.md`（本文件）。
- `docs/群公告.md`：1.8 群公告 + 发布短文案，可直接贴到群里。
- `tools/build-release.ps1`：从仓库内容重新打发行 zip（`build/` 下两个同名 zip），发版不用手工压。
- `build/` 内发行包换为 `v1.8`，移除 v1.5 的 zip。

### 已知问题

- 载荷 build id 仍为 `ZD-858CF007FE`：内核正文已换，但水印里的 build id 没有重新生成，拿它无法区分 1.5 与 1.8 的内核。要区分请比 sha256（1.5 内核 `D40779CE…743174`，1.8 内核 `EBC3FB00…81FC6A`）。
- `reminder.md` 正文仍自报 `v1.4.0`，与包版本号不同步。

---

## v1.5.0 —— 2026-11-11

- 首次公开发行：人格 / hook / output style / memory / agent 五通道。
- `payload.bin` 加密（SHA256-CTR + 逐文件 HMAC），内核带零宽水印 build id。
- hook 改为输出 JSON（`hookSpecificOutput.additionalContext`），进 `<system-reminder data-role="hook">`。
- Windows `apply.ps1` + macOS `install-mac.command` 双端安装、卸载、体检脚本。
