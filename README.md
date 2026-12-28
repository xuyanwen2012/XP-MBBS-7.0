# Legendary Warband (MBBS for RPG Maker XP)

English | [中文](README.zh.md)

Real-time battles between whole armies, on the map, in RPG Maker XP. Pick a battlefield, put together two armies, choose a hero and fight in the line with your men, in the style of *Mount & Blade*. This is the 2015 original of the [battle system for RPG Maker MV](https://github.com/xuyanwen2012/RMMV-Battle-System-JS).

![An army of four squads in formation before a battle](docs/images/army.png)

| | |
| --- | --- |
| ![The title screen, with a battle going on behind the menu](docs/images/title.png) | ![Choosing soldiers for the first squad](docs/images/choose-troops.png) |
| ![Two squads fighting](docs/images/battle.png) | ![Placing the squads before the battle](docs/images/deploy.png) |

## What is in it

- **Custom battles**: five battlefields, two armies of up to five squads with ten soldiers each, and four heroes to fight as. Or let the game choose everything.
- **More than thirty kinds of soldier**: the Empire, the Norsen, mercenaries and outlaws, on foot and on horse, with bows, crossbows, javelins, slings and guns. There is a catapult, too.
- **Squads that act as squads**: they hold a formation, advance, charge when the enemy is near, and run when their morale breaks.
- **Orders**: choose one squad or several, and tell them to follow, advance, hold a place, charge or retreat.

The game is in Chinese.

## Play

**On Windows**: clone this repository or download it as a ZIP, and start `Game.exe`. To look inside, open `Game.rxproj` in RPG Maker XP.

**On Linux, macOS or Android**: [vkrgss](https://github.com/xuyanwen2012/vkrgss-rs), by the same author, runs it. vkrgss needs the built-in scripts of RPG Maker XP, which it copies from an RGSS DLL of your own. The `RGSS104E.dll` in this repository is compressed and does not work for that: use version 1.00 or 1.02, such as `RGSS102E.dll`.

```sh
cargo xtask extract-rpg RGSS102E.dll ~/.local/share/vkrgss/rpg_builtin.rb
vkrgss XP-MBBS-7.0
```

In the title menu choose 快速战斗 (quick battle), then a map. 全部随机 (all random) picks the map, the armies and the hero for you. Before the battle, place each squad with the arrow keys and Space. It cannot stand where its tiles are orange.

| Key | In battle |
| --- | --- |
| Arrow keys | Move |
| Space, Enter or C | Attack |
| Shift | Run |
| Z | Raise the shield |
| A | Jump |
| 1 to 5, or 0 | Choose a squad, or all of them; hold Ctrl to add a squad |
| Q | Order: follow, advance or hold |
| W | Order: charge or retreat |
| Alt | Show all health bars |

## Status

A finished-looking demo of an unfinished game. The plan was a turn-based campaign on a large map, with battles like these wherever two armies meet. The custom battles work. The campaign runs on a test map: armies march in turns, attack each other and enter a battlefield that fits the terrain. No menu entry opens it, and the entries for a new game, historical battles and settings lead nowhere yet.

![The campaign on its test map: an enemy army attacks, and the player can enter the battle, let it run by itself or retreat](docs/images/campaign.png)

It is kept as it was in 2020. The known problems are listed in [docs/KNOWN-ISSUES.md](docs/KNOWN-ISSUES.md).

## Source code

RPG Maker XP keeps all scripts in one binary file, `Data/Scripts.rxdata`. The scripts of the battle system are also in [scripts/](scripts) as text, to read and search. The game does not load that folder. After a change in RPG Maker XP, `ruby tools/export_scripts.rb` writes it again.

[RuboCop](https://rubocop.org) looks for mistakes in the scripts: `bundle install`, then `bundle exec rubocop`. What it found in the old code is listed in `.rubocop_todo.yml`, so it only reports what is new. Do not let it correct `scripts/`: the game does not load that folder, and RPG Maker XP has Ruby 1.8, which cannot read all that RuboCop writes.

| Folder | Holds |
| --- | --- |
| [scripts/battle](scripts/battle) | The battle: squads, formations, soldiers, the hero, missiles |
| [scripts/army](scripts/army) | Armies, and some that are ready to use |
| [scripts/soldiers](scripts/soldiers) | One file for each kind of soldier |
| [scripts/states](scripts/states), [scripts/equipment](scripts/equipment) | Effects on soldiers, and equipment |
| [scripts/maps](scripts/maps) | Which battlefield belongs to which terrain |
| [scripts/custom-battle](scripts/custom-battle) | The menus for a custom battle |

## Family

| Year | Project |
| --- | --- |
| 2015 | Legendary Warband, for RPG Maker XP (this repository) |
| 2016 | [M&B Battle System for RPG Maker MV](https://github.com/xuyanwen2012/RMMV-Battle-System-JS), the one to use in a game of your own. [Play it in your browser](https://xuyanwen2012.github.io/RMMV-Battle-System-JS/) |
| 2026 | [vkrgss](https://github.com/xuyanwen2012/vkrgss-rs), a runtime in Rust and Vulkan that plays this game without Windows |

## License

The scripts in `scripts/` and the tool in `tools/` are under the [MIT License](LICENSE). Nothing else here is: not the engine, the scripts by others, the graphics, the music or the sounds. [THIRD-PARTY.md](THIRD-PARTY.md) has the details. An earlier version of this page said that the whole project was under the MIT License. That was a mistake.

## Credits

The game also uses scripts by whbm, SailCat, carol3, 柳柳, 后知后觉, 刺夜之枪, 你最珍贵, 黑暗之神Kaiser.DS, 葉子, joe59491, taroxd and RyanBern, 桜雅在土 (Xiderowg), Moghunter, LiTTleDRAgo, kellessdee, Lyaci, Goldencolor, Cybersam and Andreas21, many of them from [66RPG](https://rpg.blue). Their names are at the top of their scripts. If one of them is yours and something here is wrong or should go, please open an issue.

RPG Maker XP, its runtime and its standard graphics and sounds are by Enterbrain (now KADOKAWA / Gotcha Gotcha Games). Some music and sounds come from other games and were common in the modding community. They are not the author's work, and no licence for them is given here.
