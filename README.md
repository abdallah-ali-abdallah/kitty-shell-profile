# Kitty Terminal Setup Guide

A complete guide to replicate this terminal setup with Kitty, Fish shell, Starship prompt, and Nerd Fonts.

## Prerequisites

- macOS with Homebrew installed
- Basic terminal knowledge

## Step 1: Install Kitty Terminal

```bash
brew install --cask kitty
```

## Step 2: Install Fish Shell

```bash
brew install fish
```

Set Fish as default shell (optional):
```bash
echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish
```

## Step 3: Install Nerd Font

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

## Step 4: Install Starship Prompt

```bash
brew install starship
```

## Step 5: Install Developer Tools

```bash
brew install fzf htop
```

## Step 6: Copy Configuration Files

### Kitty Config
```bash
mkdir -p ~/.config/kitty
cp kitty.conf ~/.config/kitty/
```

### Starship Config
```bash
cp starship.toml ~/.config/
```

### Fish Config
```bash
mkdir -p ~/.config/fish
cp config.fish ~/.config/fish/
```

## Step 7: Restart Kitty

Close and reopen Kitty to apply all changes.

---

## Keyboard Shortcuts Reference

### Window/Split Management
| Shortcut | Action |
|----------|--------|
| `Cmd+[` | Vertical split |
| `Cmd+]` | Horizontal split |
| `Cmd+E` | Close current split |
| `Cmd+H/J/K/L` | Navigate splits (vim-style) |
| `Cmd+Shift+H/J/K/L` | Resize splits |

### Tabs
| Shortcut | Action |
|----------|--------|
| `Cmd+T` | New tab |
| `Cmd+W` | Close tab |
| `Cmd+1-9` | Switch to tab |

### Font & Display
| Shortcut | Action |
|----------|--------|
| `Cmd++` | Increase font size |
| `Cmd+-` | Decrease font size |
| `Cmd+0` | Reset font size |

### Tools & Utilities
| Shortcut | Action |
|----------|--------|
| `Cmd+Ctrl+T` | Theme selector |
| `Cmd+F` | Search scrollback |
| `Cmd+Shift+F` | Fuzzy search scrollback (fzf) |
| `Cmd+Shift+E` | Click URLs |
| `Cmd+Shift+U` | Unicode input |
| `F1` | Open htop |
| `Cmd+Ctrl+,` | Reload config |

### fzf Shortcuts (in Fish)
| Shortcut | Action |
|----------|--------|
| `Ctrl+R` | Search command history |
| `Ctrl+T` | Search files |
| `Alt+C` | Change directory |

---

## Fish Shell Aliases

| Alias | Command |
|-------|---------|
| `e` | exit |
| `c` | clear |
| `u` | brew upgrade |
| `g` | git |
| `gs` | git status |
| `ga` | git add |
| `gc` | git commit |
| `gp` | git push |
| `gl` | git log --oneline -10 |
| `gd` | git diff |
| `ll` | ls -la |
| `..` | cd .. |
| `...` | cd ../.. |
| `icat` | kitty +kitten icat (display images) |
| `kdiff` | kitty +kitten diff |
| `kssh` | kitty +kitten ssh |

---

## Starship Prompt Segments

The prompt shows (left to right):
1. **Directory** (blue) - Current path
2. **Language** (teal) - Python/Node/Rust/Go version (when applicable)
3. **Git** (yellow) - Branch name and status
4. **Duration** - Last command execution time

### Git Status Symbols
| Symbol | Meaning |
|--------|---------|
| `?` | Untracked files |
| `!` | Modified files |
| `+` | Staged files |
| `-` | Deleted files |
| `=` | Conflicted |
| `*` | Stashed |

### Prompt Character
- `λ` (green) - Last command succeeded
- `λ` (red) - Last command failed

---

## Customization

### Change Theme
Press `Cmd+Ctrl+T` or run:
```bash
kitty +kitten themes
```

### Change Scrollback History
Edit `~/.config/kitty/kitty.conf`:
```conf
scrollback_lines 10000              # Number of lines to keep in scrollback (default: 2000)
scrollback_pager_history_size 100   # Size in MB for pager history (Cmd+F)
```
This allows you to scroll back through 10,000 lines of terminal output. Use `Cmd+F` to search through scrollback history.

### Change Transparency
Edit `~/.config/kitty/kitty.conf`:
```conf
background_opacity 0.95  # 0.0 (transparent) to 1.0 (opaque)
background_blur 20       # Blur amount
```

### Edit Starship Prompt
Edit `~/.config/starship.toml` to customize colors, symbols, and segments.

### Edit Fish Config
Edit `~/.config/fish/config.fish` to add aliases or environment variables.

---

## Troubleshooting

### Font icons not showing
Make sure JetBrainsMono Nerd Font is installed and Kitty is using it:
```bash
brew list --cask | grep font
```

### Starship not loading
Ensure this line is in your Fish config:
```fish
starship init fish | source
```

### Reload Kitty config without restart
Press `Cmd+Ctrl+,` or run:
```bash
kill -SIGUSR1 $(pgrep kitty)
```

---

## Files Included

- `kitty.conf` - Kitty terminal configuration
- `starship.toml` - Starship prompt configuration
- `config.fish` - Fish shell configuration
- `README.md` - This setup guide

---

## Credits

- [Kitty Terminal](https://sw.kovidgoyal.net/kitty/)
- [Fish Shell](https://fishshell.com/)
- [Starship Prompt](https://starship.rs/)
- [Nerd Fonts](https://www.nerdfonts.com/)
- [Catppuccin Theme](https://github.com/catppuccin)
