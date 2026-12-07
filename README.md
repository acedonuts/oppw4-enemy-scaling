# Enemy Scaling

Customize enemy levels and officer strength in One Piece: Pirate Warriors 4.

Planned: permanent Full-Force Burst for non-Logia enemies.

## Requirements

- Steam version of OPPW4 (build `21009213`)
- [Glubus' patcher v0.2.1](https://github.com/Glubus/oppw4-patcher/releases/tag/v0.2.1)
- [OPPW4 modkit v0.6.0 or later](https://github.com/acedonuts/oppw4-modkit/releases/latest)

## Installation

1. In Steam, right-click OPPW4 and select Manage > Browse local files.
2. Install the patcher and modkit. Remove `moveset_patcher` if installed.
3. Extract the `enemy_scaling` folder into the game's `mods` folder. Create the `mods` folder if necessary.

On Linux or Steam Deck, set the Steam launch options to `WINEDLLOVERRIDES="dinput8=n,b" %command%`.

## Configuration

Edit `mods/enemy_scaling/settings.toml` and restart the game. Missing or invalid settings use their defaults.

### Stage level

Changing the stage level increases or decreases difficulty. By default, it affects Dramatic/Free Log, Treasure Log, Yamato's Adventures, and Path to the King of the Pirates. Special Training can be toggled on or off.

#### Settings

- `level_scaling`: Enables/disables enemy level changes
  - Default: `true`
- `level`: Enemy level for every stage (1 to 30)
  - Default: `20`
- `keep_higher`: Stages that normally have a higher level than your setting keep their original level (e.g., you set the level to 20, a stage is normally level 30, the stage stays level 30 if this is set to `true`).
  - Default: `true`
- `special_training`: Include or exclude Special Training from the level changes (since it can be a mindnumbing grind).
  - Default: `false`

### Hyper officers

Hyper state powers up officers (e.g., Whitebeard in a bounty level, officers in True Pirate Warrior King). Hyper officers deal more damage, receive less damage, and attack more aggressively.

Base game/vanilla uses this mechanic to power up officers during a stage. If the game would normally weaken an officer, their strength level will not go below whatever `hyper_level` is set to. If the game would normally strengthen an officer, their level will only increase if it's higher than `hyper_level`'s setting.

#### Settings

- `hyper_officers`: Enables/disables hyper officer changes
  - Default: `true`
- `hyper_level`: Strength of hyper officers, from 3 to 5. 3 is a small increase, 4 is a significant increase (purple aura), and 5 is the largest increase (red aura).
  - Default: `3`
- `special_training_hyper_officers`: Include or exclude Special Training from the hyper officer changes.
  - Default: `false`

## Launch options

Steam launch options override `settings.toml` without modifying it.

- `level=25 %command%` or `%command% level=25`
- `%command% enemy_scaling.level=25` (specific to this mod)

If using a launch script, place the setting before the script: `level=25 ~/lsfg %command%`.

Keep `WINEDLLOVERRIDES` on Linux or Steam Deck.

## Compatibility

Mods that edit the same stage levels or scripts may cause conflicts. The mod that comes later in the load order will take priority.
