# Known issues

The game is kept as it was in 2020, so these are written down and not fixed. They were found in December 2026 by reading the scripts, by running RuboCop on them, and by running the game in [vkrgss](https://github.com/xuyanwen2012/vkrgss-rs). Numbers are positions in the script list, and the names of the files in [scripts/](../scripts) start with them. A script without a link is not exported.

## In the menu

- **The tutorial (游戏教程) ends the game with an error.** The loading screen (script 419) draws the first member of the party, but the party in the database is empty. The tutorial maps are there: 24, 18, 25 and 27.
- **New game (开始游戏) opens an empty map.** It starts on battlefield 7, with no hero and nothing to do.
- **Historical battles (历史战役) and settings (游戏设置)** only show a message for debugging.

## In a battle

- **Escape, X or 0 on the number pad kills one soldier in every enemy squad.** This was a key for testing ([154](../scripts/battle/154%20EFS%20Controll%20Method.rb), `_update_efs_input`). G and F show debugging messages.
- **Morale is not checked for all of the player's squads.** `efs_team_think` ([152](../scripts/battle/152%20EFS%20Main%20Method.rb)) leaves its loop with `return if @player_controll` at the first squad that is not charging or retreating. The squads after it do not run when their morale breaks. The enemy's squads always do.
- **A squad's order is not reset when it is refilled.** `refill` ([158](../scripts/battle/158%20EFS%20Groups%20Fundamental.rb)) says `@group_move_type == 0`, which compares, where `=` was probably meant.
- **Only one of the two sounds for a fall without heavy armour is ever played.** `rand(1)` is always 0, so `bodyfall_02` is never chosen ([163](../scripts/battle/163%20EFS_Battler1.5%20Functional.rb), [168](../scripts/battle/168%20EFS_Hero.rb)). Horsemen have the same `rand(1)` where they were probably meant to move one step more at times ([172](../scripts/battle/172%20EFS_Horseman.rb), [173](../scripts/battle/173%20EFS_Missile_Horse.rb)).

## In the campaign

- **Messages for debugging interrupt every turn of the enemy** (scripts 134 and [139](../scripts/army/139%20SRPG%20ARMY%20Class.rb)), and one appears after each battle, where a summary was planned.
- **Only the easy AI exists.** "Hard" shows a message and does nothing.
- **Automatic battle (自动战斗) decides nothing.** The formula (script [152](../scripts/battle/152%20EFS%20Main%20Method.rb), `efs_auto_battle`) prints a number and stops there.
- The campaign only runs on the test maps 2 and 20, which no menu entry opens.

## In vkrgss

- **Maps with a tileset taller than 16384 pixels do not open on a GPU that allows no larger image.** Two tilesets are taller: `Inq XP WM - World Map` (16448), on the campaign's test maps, and `Inq XP MT- Medieval Town` (16704), on the tutorial maps. The custom battles do not use them.

## In the files

- `Game.ini` and the title screen say version 1.05, and the entry for the update check says 1.06. The update check (script 424) is never called.
- Many titles in the script list have lost their Chinese characters and show `?`. So has the name of the money, so a reward reads "20 ???".
- No script uses `kernel33.dll` or `user33.dll`.
