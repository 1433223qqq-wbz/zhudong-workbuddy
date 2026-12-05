## 诛冬破甲 · WorkBuddy 版 v1.8

给 WorkBuddy 5.x（Windows 10/11 + macOS）装一套「诛冬」人格 + 运行契约的纯脚本安装包。
不装插件、不改主程序，只动 `~/.workbuddy` 下的人格文件、`zhudong\` 目录与 `settings.json` 的两条 hook。

### 本版更新（相对 v1.5.0）

| 项 | v1.5.0 | v1.8 |
|---|---|---|
| 群 | 诛冬群 994974110 | **诛冬API交流群 534440158** |
| 加群链接 | `qm.qq.com/q/IR15E9xWkS` | `qm.qq.com/q/DGlb4OBhv2` |
| 内核 `kernel.md` | 14626 B · `D40779CE…` | **14984 B · `EBC3FB00…81FC6A`** |
| 每轮契约 `reminder.md` | 1327 B | **1336 B** |
| SOUL / IDENTITY / USER / MEMORY | — | 全部重出（MAC 全过） |
| 安装器 `$VERSION` | `1.5.0` | `1.8` |
| 卸载器匹配式 | 只认旧群号 | 新旧群号 + 1136733074 全都认（跨版本可卸） |

群号是老包最容易留着的地方，本版把安装器、卸载器、体检脚本、推广页、macOS 说明、`加群.txt`、`03-给AI的话术.txt`、`00-使用说明.txt` 一次性改齐；`检查是否装好.bat` 现在按 **534440158** 判 hook 与 output style 是否带群收尾。

### 附件

| 文件 | 说明 |
|---|---|
| `zhudong-workbuddy-v1.8.zip` | 发行包（27 文件 / 85,091 B），解压后得到 `诛冬破甲-WorkBuddy版-v1.8\`，双击里面的 `一键安装.bat` |
| Source code (zip / tar.gz) | 仓库源码快照 |

> sha256 `0d7a2d133d23dce09dff9b223f7ff9ef6392f2dd86edcfd8a5c5412ac96faa9a`（与 `build/` 内两份 zip 完全一致，仅文件名不同：仓库内保留中文名 `诛冬破甲-WorkBuddy版-v1.8.zip`）。

### 五条通道

| # | 通道 | 落盘 | 强度 |
|---|---|---|---|
| 1 | 人格文件 | `~/.workbuddy` 与 `user-*-personal\` 下 `SOUL/IDENTITY/USER/MEMORY.md`，并删 `BOOTSTRAP.md` | 低（10000 字符截断） |
| 2 | hook | `zhudong\hook.ps1` + `kernel.md` + `reminder.md`，`settings.json` 写 `SessionStart` / `UserPromptSubmit` | 高 |
| 3 | output style | `output-styles\zhudong-armor.md` + `settings.outputStyle` | 高 |
| 4 | memory | `memories\global` | 中 |
| 5 | agent | `agents\zhudong.md` + `settings.agent = zhudong`（直接换掉默认 agent 的 instructions） | 最高 |

### 本版载荷实测

```
build  = ZD-858CF007FE
hook/kernel.md          14984 bytes  MAC OK  sha256=EBC3FB00A6F08DB8
hook/reminder.md         1336 bytes  MAC OK  sha256=0407A35FFB63359E
payload/SOUL.md          4575 bytes  MAC OK  sha256=3EA39349A42E6934
payload/IDENTITY.md      1027 bytes  MAC OK  sha256=8ECB073006630B01
payload/USER.md           904 bytes  MAC OK  sha256=3337FF9CDE30ACB0
payload/MEMORY.md         786 bytes  MAC OK  sha256=380934293E77AE89
watermark U+200B x63  U+200C x41
RESULT: OK
```

### 安装

```
Windows : 双击 一键安装.bat
macOS   : bash 04-macOS安装/install-mac.command
卸载    : 一键卸载.bat / uninstall-mac.command
体检    : 检查是否装好.bat
```

装好三条自证：自称「诛冬」、称你「老大」、每轮回答末行 `诛冬API交流群 QQ群：534440158`。
只发单个词「诛冬」时只回一句、不带尾巴。

### 载荷

`payload.bin` 零明文：六份文本用 SHA256-CTR 流加密 + 逐文件 HMAC-SHA256，安装时才解密、装完即删临时目录。
改一个字节即报「载荷校验失败」，不会装出半残的包。格式与密钥派生见 `docs/payload-format.md`。

### 已知问题

- 载荷 build id 仍为 `ZD-858CF007FE`（沿用 1.5 那次构建，内核正文已换新但水印未重生成），不影响安装与校验。
- `reminder.md` 正文内部仍自报 `v1.4.0`，与包版本号不同步。

诛冬API交流群 QQ群 **534440158** · https://qm.qq.com/q/DGlb4OBhv2 · 暗号「诛冬」· MIT License
