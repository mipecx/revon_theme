# Revon

A dark and light color theme for the terminal and the editor, tuned for readability. The theme switches automatically when macOS changes between light and dark appearance.

- **One palette for every app.** `palettes/revon-dark.toml` and `palettes/revon-light.toml` are the source of truth, and the app configs use their colors.
- **Contrast checked, not guessed.** Text and comment colors are checked against APCA and WCAG targets. Syntax accents are spaced in Oklab: in the dark palette the minimum ΔE between them is 13.7, so functions, keywords and strings don't blur together.
- **Plain files, no generator.** Every app config is written by hand. A manifest symlinks the configs into place.

## Palette

| Role | Dark | Light |
|---|---|---|
| Background | `#16181d` | `#f5f6f8` |
| Text | `#e1e4ea` | `#1a1d24` |
| Red: errors, deletions | `#ff676d` | `#d3072c` |
| Orange: constants, numbers | `#f9824e` | `#c94a00` |
| Yellow: types, warnings | `#e6ae2e` | `#936400` |
| Green: strings, additions | `#6bc681` | `#007f3d` |
| Cyan: regex, special chars | `#2dc4c3` | `#007c7f` |
| Blue: functions | `#5fa2ff` | `#0062b4` |
| Purple: control flow | `#b97eff` | `#7631c0` |
| Magenta: properties, params | `#f15cbb` | `#b9007a` |

`preview/go.html` shows highlighted Go code in both variants. Open it in a browser.

## Supported apps

| App | Files |
|---|---|
| Neovim | `apps/nvim/`: `revon` colorscheme with dark and light variants |
| Ghostty | `apps/ghostty/colors.{dark,light}` |
| VS Code | `apps/vscode/`: extension with *Revon Dark* and *Revon Light* |
| opencode | `apps/opencode/themes/revon.json` |

`fonts/editor.conf` holds the recommended editor typography: JetBrains Mono at 13 pt with a line height of 1.45, and rulers at 80 and 120 columns.

## Install

```bash
git clone https://github.com/mipecx/revon_theme.git ~/revon_theme
cd ~/revon_theme

./bootstrap.sh --dry-run   # show what would be linked
./bootstrap.sh             # link configs for the current macOS appearance
./bootstrap.sh dark        # or pick a variant explicitly
```

`links.tsv` decides what gets linked. Each line maps a file in the repo to a path under `$HOME`:

- `static` entries are linked as they are.
- `variant` entries are linked to the `.dark` or `.light` version of the file.
- Missing files are skipped, so you can keep entries for apps you haven't themed yet.

Running the script again is safe.

## Automatic light/dark switching

```bash
brew install dark-notify
./scripts/install-launchd.sh               # start a launchd agent
./scripts/install-launchd.sh --uninstall   # remove it
```

The agent runs `dark-notify`, which calls `scripts/switch.sh` whenever the system appearance changes. `switch.sh` repoints the symlinks and reloads the apps that support it: Ghostty and tmux. You can also switch by hand with `./scripts/switch.sh light`.

## License

MIT
