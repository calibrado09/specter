# Specter

A remote spy for Roblox. Shows the RemoteEvents a game fires and receives, and
lets you block or replay them. Fork of [Cobalt](https://github.com/notpoiu/cobalt)
with a few themes and smoother animations.

```lua
loadstring(game:HttpGet("https://github.com/calibrado09/specter/releases/latest/download/Specter.luau"))()
```

## Themes

Four themes in Settings > Appearance: Azure (default), Amethyst, Rose, and
Classic (the original Cobalt black). Switching applies live, no need to re-run.
There's also a toggle to turn animations off.

## Credits

Fork of Cobalt by deivid and upio, Apache-2.0 ([LICENSE.md](LICENSE.md)). Original
credits kept in the app. Executors can get you banned, so use an alt.

## Building

Needs [rokit](https://github.com/rojo-rbx/rokit). Then:

```
rokit install
lune run Build bundle header=Build/Header.luau
```

Output is `Distribution/Script.luau`. Themes live in `Src/Utils/UI/Theme.luau` —
copy a preset, change the colours, add it to `Theme.PresetIcons`, rebuild.
