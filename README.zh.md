# 传奇战团 Legendary Warband（RPG Maker XP 版 MBBS）

[English](README.md) | 中文

在 RPG Maker XP 的地图上，让两支军队实时交战。选一张战场，配好双方的部队，挑一位英雄，和士兵一起在阵中作战，风格类似《骑马与砍杀》。这是 2015 年的初代作品，后来有了 [RPG Maker MV 版](https://github.com/xuyanwen2012/RMMV-Battle-System-JS)。

![战斗开始前，四队士兵列好阵形](docs/images/army.png)

| | |
| --- | --- |
| ![标题画面，菜单后面正在打仗](docs/images/title.png) | ![为第一队挑选士兵](docs/images/choose-troops.png) |
| ![两队士兵交战](docs/images/battle.png) | ![战斗前部署各队](docs/images/deploy.png) |

## 有什么

- **自定义战斗**：五张战场，双方各最多五队、每队十人，四位英雄可选。也可以全部随机。
- **三十多种士兵**：帝国、诺尔森、雇佣兵和不法之徒，有步兵也有骑兵，用弓、弩、标枪、投石索和火枪，还有投石车。
- **以队为单位行动**：各队会保持阵形、推进，接近敌人时冲锋，士气崩溃时溃逃。
- **指挥**：选中一队或几队，命令他们跟随、前进、坚守、冲锋或撤退。

## 怎么玩

**Windows**：克隆或下载本仓库，运行 `Game.exe`。想看内部内容，用 RPG Maker XP 打开 `Game.rxproj`。

**Linux、macOS、Android**：可以用同一作者的 [vkrgss](https://github.com/xuyanwen2012/vkrgss-rs) 运行。vkrgss 需要 RPG Maker XP 的内置脚本，要从你自己的 RGSS DLL 里提取。本仓库的 `RGSS104E.dll` 是压缩过的，提取不了，请用 1.00 或 1.02 版，例如 `RGSS102E.dll`。

```sh
cargo xtask extract-rpg RGSS102E.dll ~/.local/share/vkrgss/rpg_builtin.rb
vkrgss XP-MBBS-7.0
```

在标题菜单选“快速战斗”，再选地图。选“全部随机”，地图、部队和英雄都由游戏决定。开战前用方向键和空格部署每一队，有格子显示橙色时放不下。

| 按键 | 战斗中 |
| --- | --- |
| 方向键 | 移动 |
| 空格、回车或 C | 攻击 |
| Shift | 奔跑 |
| Z | 举盾 |
| A | 跳跃 |
| 1 到 5，或 0 | 选中一队，或全部；按住 Ctrl 可以多选 |
| Q | 命令：跟随、前进、坚守 |
| W | 命令：冲锋、撤退 |
| Alt | 显示所有血条 |

## 现状

游戏没有做完，但演示已经相当完整。原本的计划是在大地图上进行回合制战役，两军相遇时进入这样的战场。自定义战斗可以玩。战役能在测试地图上运行：各军轮流行军、互相进攻，再进入与地形相配的战场。但菜单里没有入口，“开始游戏”“历史战役”和“游戏设置”也还没有内容。

![测试地图上的战役：敌军来攻，玩家可以进入战场、自动战斗或撤退](docs/images/campaign.png)

游戏保持 2020 年的原样。已知问题见 [docs/KNOWN-ISSUES.md](docs/KNOWN-ISSUES.md)（英文）。

## 源代码

RPG Maker XP 把全部脚本存在一个二进制文件 `Data/Scripts.rxdata` 里。战斗系统的脚本另外以文本形式放在 [scripts/](scripts)，方便阅读和搜索，游戏不会读取这个目录。在 RPG Maker XP 里改过脚本后，运行 `ruby tools/export_scripts.rb` 重新导出。

[RuboCop](https://rubocop.org) 用来检查脚本里的错误：先运行 `bundle install`，再运行 `bundle exec rubocop`。旧代码里已有的问题记在 `.rubocop_todo.yml`，所以它只报告新问题。不要用它自动修改 `scripts/`：游戏不读取这个目录，而且 RPG Maker XP 用的是 Ruby 1.8，不认识 RuboCop 改出的某些写法。

| 目录 | 内容 |
| --- | --- |
| [scripts/battle](scripts/battle) | 战斗：队伍、阵形、士兵、英雄、飞行物 |
| [scripts/army](scripts/army) | 军队，以及几支预设军队 |
| [scripts/soldiers](scripts/soldiers) | 每种士兵一个文件 |
| [scripts/states](scripts/states)、[scripts/equipment](scripts/equipment) | 士兵的状态和装备 |
| [scripts/maps](scripts/maps) | 哪种地形对应哪张战场 |
| [scripts/custom-battle](scripts/custom-battle) | 自定义战斗的菜单 |

## 同系列

| 年份 | 项目 |
| --- | --- |
| 2015 | 传奇战团，RPG Maker XP（本仓库） |
| 2016 | [RPG Maker MV 版](https://github.com/xuyanwen2012/RMMV-Battle-System-JS)，想用在自己的游戏里请选它。[在浏览器里试玩](https://xuyanwen2012.github.io/RMMV-Battle-System-JS/) |
| 2026 | [vkrgss](https://github.com/xuyanwen2012/vkrgss-rs)，用 Rust 和 Vulkan 写的运行环境，不需要 Windows 就能玩这个游戏 |

## 许可证

`scripts/` 里的脚本和 `tools/` 里的工具采用 [MIT 许可证](LICENSE)。其他内容都不在内，包括引擎、别人的脚本、图片、音乐和音效，详见 [THIRD-PARTY.md](THIRD-PARTY.md)。这一页以前写整个项目都采用 MIT 许可证，那是错的。

## 致谢

游戏还用到了 whbm、SailCat、carol3、柳柳、后知后觉、刺夜之枪、你最珍贵、黑暗之神Kaiser.DS、葉子、joe59491、taroxd 和 RyanBern、桜雅在土（Xiderowg）、Moghunter、LiTTleDRAgo、kellessdee、Lyaci、Goldencolor、Cybersam 和 Andreas21 的脚本，其中不少来自 [66RPG](https://rpg.blue)。作者名写在各脚本开头。如果其中有你的作品，而这里写得不对或应该移除，请开 issue。

RPG Maker XP、它的运行库和标准素材属于 Enterbrain（现为 KADOKAWA / Gotcha Gotcha Games）。部分音乐和音效来自其他游戏，当年在制作社区里很常见。它们不是作者的作品，这里不提供任何许可。
