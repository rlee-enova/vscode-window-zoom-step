# Window Zoom Step

A small VS Code and VSCodium extension that zooms the window in 0.25-level steps, about 5% each, instead of whole levels of 20%.

The built-in zoom commands always step by 1 and round to a whole level, so no setting gives finer steps. This extension replaces the zoom shortcuts with its own commands. Each command changes the `window.zoomLevel` setting by a configurable amount.

## Install

You need `git` and `zip`. Node is not required.

```sh
git clone <this repo>
cd vscode-window-zoom-step
bash install.sh         # installs into codium, code and code-insiders, whichever are on PATH
bash install.sh codium  # VSCodium only
```

Then run **Developer: Reload Window**.

If `codium` is not on your PATH, open VSCodium and run **Shell Command: Install 'codium' command in PATH** from the Command Palette. Or run `bash build.sh` and install the `.vsix` it prints from the Extensions view: open the `...` menu and choose **Install from VSIX...**.

## Keys

| Action   | macOS                                    | Windows and Linux                           |
|----------|------------------------------------------|---------------------------------------------|
| Zoom in  | `Cmd+=`, `Cmd+Shift+=`, `Cmd+Numpad+`    | `Ctrl+=`, `Ctrl+Shift+=`, `Ctrl+Numpad+`    |
| Zoom out | `Cmd+-`, `Cmd+Shift+-`, `Cmd+Numpad-`    | `Ctrl+-`, `Ctrl+Shift+-`, `Ctrl+Numpad-`    |

Reset is unchanged: **View: Reset Zoom**, `Cmd+0` or `Ctrl+0`, sets the level to 0.

The commands are also in the Command Palette as **View: Zoom In (Small Step)** and **View: Zoom Out (Small Step)**.

## Settings

| Setting               | Default | Meaning                                                        |
|-----------------------|---------|----------------------------------------------------------------|
| `windowZoomStep.step` | `0.25`  | Change to `window.zoomLevel` per keypress, from 0.05 to 1.    |

The status bar shows the new level and its percentage for a moment after each keypress.

## Behavior notes

- The extension writes `window.zoomLevel` to your user settings. Every window then uses the new level.
- When `window.zoomPerWindow` is on, which is the default, the extension also runs **View: Reset Zoom**. That command applies the configured level to the active window, which matters if the window was zoomed earlier with the built-in commands. When `window.zoomPerWindow` is off, the extension skips the reset, because the reset would write 0 to the setting.
- The level is limited to the editor's own range of -8 to 8.
- I have not tested the keys with the integrated terminal focused. If the terminal takes the keys, add `windowZoomStep.zoomIn` and `windowZoomStep.zoomOut` to `terminal.integrated.commandsToSkipShell`.

## Uninstall

```sh
codium --uninstall-extension local.window-zoom-step
```

Use `code` instead of `codium` for VS Code.
