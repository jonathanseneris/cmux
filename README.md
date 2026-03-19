# dev

A tmux-based development environment launcher. Select a project, get a ready-to-go workspace with split panes, lazygit, and fuzzy file/search navigation.

## What it does

`dev` creates a tmux session with a consistent layout per project:

```
┌──────────────────────────┬─────────────────┐
│                          │    lazygit       │
│     main editor pane     ├─────────────────┤
│         (65%)            │     shell        │
│                          │                  │
└──────────────────────────┴─────────────────┘
```

Each project gets its own tmux window. Switch between projects without losing state.

## Install

```bash
git clone <this-repo> ~/dev
cd ~/dev
./install.sh
```

The installer will:
- Check for (and optionally install) dependencies
- Symlink `dev` and `dev-cheatsheet` to `~/.local/bin`
- Optionally install the tmux config

### Dependencies

All installable via `brew install`:

| Tool | Purpose |
|------|---------|
| [tmux](https://github.com/tmux/tmux) | Terminal multiplexer |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder (project/file selection) |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git TUI (optional, git pane) |
| [fd](https://github.com/sharkdp/fd) | Fast file finder |
| [bat](https://github.com/sharkdp/bat) | File previews with syntax highlighting |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Fast content search |

```bash
brew install tmux fzf lazygit fd bat ripgrep
```

## Usage

```bash
dev              # Open project selector (fzf)
dev myproject    # Open specific project
dev .            # Open current directory as a project
dev new myapp    # Create a new project and open it
```

### Inside tmux (prefix: Ctrl+Space)

| Key | Action |
|-----|--------|
| `Prefix + p` | Switch project |
| `Prefix + f` | Fuzzy find file (opens in `$EDITOR`) |
| `Prefix + /` | Search file contents (opens in `$EDITOR`) |
| `Prefix + g` | Lazygit popup |
| `Prefix + ?` | Show cheatsheet |
| `Prefix + -` | Split horizontal |
| `Prefix + \` | Split vertical |
| `Prefix + arrows` | Navigate panes |
| `Alt + arrows` | Navigate panes (no prefix) |

## Configuration

### Projects directory

By default, `dev` looks for projects in `~/projects`. Override with:

```bash
export DEV_PROJECTS_DIR="$HOME/code/projects"
```

### Editor

File finder and search open files in `$EDITOR` (defaults to `vim`).

### Shell alias

For quick access, add to your shell config:

```bash
alias d="dev"
```
