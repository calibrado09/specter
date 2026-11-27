<div align="center">

# ⚡ Specter

A **remote spy** for Roblox — monitor and intercept the RemoteEvents a game
sends and receives, in a clean themeable UI.

### Load it

```lua
loadstring(game:HttpGet("https://github.com/calibrado09/specter/releases/latest/download/Specter.luau"))()
```

</div>

---

## Themes 🎨

Specter ships with four themes. Switch under **Settings → Appearance → Theme**
(re-execute Specter to apply a new one):

| Theme | Look |
| --- | --- |
| **Azure** *(default)* | Deep blue |
| **Amethyst** | Purple |
| **Rose** | Pink |
| **Classic** | The original near-black Cobalt look |

Turn motion off any time with the **UI Animations** toggle in the same menu.

## Features

- Incoming & outgoing event **monitoring** (Actors, `__index` hooking, UnreliableRemoteEvent)
- Event **interception**: block or replay events
- Copy the calling / intercept code for any event
- Pagination so big sessions don't lag
- File logs of captured traffic

## Credits & licence

Specter is a fork of **[Cobalt](https://github.com/notpoiu/cobalt)** by **deivid**
and **upio**, licensed under **Apache-2.0** (see [`LICENSE.md`](LICENSE.md)). All
original-author credits are kept in the app. This fork adds the theme system and
smoother animations.

> Using an executor can get your Roblox account banned. Use it at your own risk,
> preferably on an alt.

---

## Building it yourself

The published `Specter.luau` is bundled from the `Src/` folder. To rebuild:

1. Install [rokit](https://github.com/rojo-rbx/rokit).
2. `cd` into this repository and run `rokit install` to fetch the pinned tools
   (lune, darklua, rojo).
3. Build with `lune run Build bundle header=Build/Header.luau`, or press
   `CTRL + SHIFT + B` in VSCode.
4. The result lands in `Distribution/Script.luau`.

To test a local build without publishing, serve the `Distribution` folder
(`python -m http.server 5500`) and load
`loadstring(game:HttpGet("http://localhost:5500/Script.luau"))()`.

### Adding your own theme

Copy one of the presets in [`Src/Utils/UI/Theme.luau`](Src/Utils/UI/Theme.luau),
rename it, tweak the colours, and add an icon for it in `Theme.PresetIcons`.
Rebuild and it shows up in the Appearance dropdown.
