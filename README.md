# Spacegrey Eighties Theme Suite

A port of the Sublime Text "Spacegrey Eighties" (Base16 Eighties Dark) palette to **opencode**, **Doom Emacs**, and **Ghostty** terminal. One palette, three apps, zero inconsistency.

## Color Palette

Base16 Eighties Dark, the palette behind Spacegrey Eighties.

| Color | Hex | Usage |
|-------|-----|-------|
| base-00 (deepest) | `#1E1E1E` | Title bar, panels |
| base-01 | `#262626` | Sidebar |
| base00 (bg) | `#2D2D2D` | Editor background |
| base01 | `#393939` | Selection border |
| base02 | `#515151` | Selection bg, indent guides |
| base03 | `#747369` | Comments, gutter text |
| base04 | `#A09F93` | Fold markers |
| base05 (fg) | `#D3D0C8` | Default foreground |
| base06 | `#E8E6DF` | Variables, active elements |
| base07 (lightest) | `#F2F0EC` | Tooltips |
| Red | `#F2777A` | Tags, operators, errors |
| Orange | `#F99157` | Numbers, constants |
| Yellow | `#FFCC66` | Classes, entities |
| Green | `#99CC99` | Strings, symbols |
| Cyan | `#66CCCC` | Delimiters, escapes |
| Blue | `#6699CC` | Functions |
| Purple | `#CC99CC` | Keywords, types |
| Brown | `#D27B53` | Deprecated/rarely used |

## Activation

### opencode

```bash
# The theme is already symlinked to ~/.config/opencode/themes/spacegrey-eighties.json
# Activate with one of:
# Option A: In opencode TUI, type /theme and select "spacegrey-eighties"
# Option B: Add to ~/.config/opencode/tui.json:
#   { "theme": "spacegrey-eighties" }
```

### Doom Emacs

```elisp
;; The theme is already symlinked to ~/.config/doom/themes/doom-spacegrey-eighties-theme.el
;; Doom automatically discovers themes in ~/.config/doom/themes/
;; Activate by editing ~/.config/doom/config.el:
(setq doom-theme 'doom-spacegrey-eighties)
;; Then restart Emacs or run: M-x doom/reload-theme
```

### Ghostty

```bash
# The theme is already symlinked to ~/.config/ghostty/themes/spacegrey-eighties
# Activate by adding to ~/.config/ghostty/config:
theme = spacegrey-eighties
# Then reload with Cmd+, (macOS) or Ctrl+Shift+, (Linux)
```

## Notes

All three themes are **symlinked** from this repo into their respective app config directories. Edits in one place propagate everywhere. Symlinks are local-only and not committed to git.
