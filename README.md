# Datapad

<img src="assets/icons/datapad-animation.gif" width="96" alt="Datapad">

![Factorio](https://img.shields.io/badge/Factorio-2.1-EF8E24?style=flat-square&logo=factorio&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-5.2-2C2D72?style=flat-square&logo=lua)
![Space Age](https://img.shields.io/badge/Space_Age-Compatible-0A84FF?style=flat-square)
![Multiplayer](https://img.shields.io/badge/Multiplayer-Supported-2EA44F?style=flat-square)

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://buymeacoffee.com/spreed)

A small **Factorio** mod that lets you write notes on an item you can carry around and share with other players.

Keep a shopping list for your next outpost, leave instructions in a chest next to that circuit nobody remembers how to fix or write a little poem.

**The note goes wherever the Datapad goes.**

<img src="assets/icons/datapadicon_empty_256.png" width="96" alt="Empty Datapad">
<img src="assets/icons/datapadicon_256.png" width="96" alt="Datapad with a note">
<img src="assets/icons/datapad-alt_256.png" width="96" alt="Alternative Datapad design">

## Features

- Stores a name and a message on each Datapad
- Shows the name of your note in the item's tooltip
- Supports [Factorio rich text](https://wiki.factorio.com/Rich_text) for colors, fonts and item icons
- Lets you edit, clear and reuse Datapads without losing their quality
- Opens the **Datapad Reader** on pickup and remembers its position for each player
- Available in English, German and Polish

## Usage

You start with an empty Datapad. Research **Datapad** to craft more.

Pick up a Datapad and click the slot next to **Write** in the **Datapad Reader**. If the Datapad already contains a note, its name and message appear in the text fields.

|Action|What it does|
|---|---|
|Press `Ctrl + D`|Open or close the Datapad Reader|
|Enter a name and a message, then click **Write**|Save the note on the Datapad|
|Click **Clear**|Erase the note and reuse the Datapad|
|Click the slot with an empty cursor|Take the Datapad back out of the Reader|

If you prefer to use only the shortcut, disable **Auto open GUI on pickup** in your per-player mod settings.

## Screenshots

|Empty Datapad|Datapad Reader|Saved note|
|---|---|---|
|![Empty Datapad](screenshots/1.png)|![Datapad Reader](screenshots/2.png)|![Datapad tooltip showing the note's name](screenshots/3.png)|

### Rich text example

Enter `My first poem [item=raw-fish]` in **Name** and paste the following into **Content** to recreate the note above.

```text
Roses are [color=red]red[/color],
violets are [color=blue]blue[/color],
datapads [item=datapad-with-data] will save you!
```

## Contributing

Issues and pull requests are welcome!

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://buymeacoffee.com/spreed)
