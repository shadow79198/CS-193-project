# CS 193 Project

This project will run an AHK script depending on user input to do the daily challenges for the gacha Princess Connect Re Dive

## Why?
As a kid I used to play this game for a while and it interested me that there were spreadsheets with multiple timestamps to maximize the damages on the clan battle system of the game. Because of it I wanted to try something similar and try to automatize the daily challenges that the player can do within the game


## How It Works

First it runs an AutoHotkey command asking for the user if it wishes to do the stamina related quests in the game, depending on the answer it will run a different file for it

![System diagram](docs/diagram.png)

## Tech Stack

- **Language:** AHK


## Usage

if the user wants to do the stamina related quests it needs to make sure that under the skip button on the game thw first section has the challenges the program will run with the following order (first skip section only the normal challenges, second skip section the hard and extra hard challenges)



## Roadmap

Features you haven't built yet but plan to (pull these from your
"Schedule" quadrant in the Eisenhower Matrix).

- [x] Ask the user which stamina quests it wants it to run 
- [ ] Buy certain specifications from the shop of the game
- [ ] Have the script open the game


## Limitations of the Script
for now the code works with the english translation of the following repository and the game being on full screen

https://github.com/tynave/PriconneReTL-Installer/releases/tag/2.3.0
All credit is due to them since I'm only using their translated version of the game to make the program works, it only works with that patch since there can be translation differences
between different patches so if you want to use this script make sure to use that translation patch

Here is a link in order to download the game yourself
https://discord.com/channels/413766882277982228/413818124136087573/1248912686805159946

## Author

William Rodriguez, https://github.com/shadow79198.
