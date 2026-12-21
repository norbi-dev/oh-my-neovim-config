# Neovim Config

A LazyVim-based Neovim setup focused on a clean editing experience, multi-language development, and debugger support — all with fast startup through lazy loading.

![screen](screenshots/neovim.png)

## Credits

This config was inspired by the YouTube video
[**0 to LSP: Neovim RC From Scratch**](https://www.youtube.com/watch?v=w7i4amO_zaE)
by ThePrimeagen.

From that foundation, the config focuses on editing, navigation, and language tooling.

## Features

- **Theme** — Everforest dark (hard contrast, italic text)
- **Languages** — Python, Rust, Go, JavaScript, TypeScript (React and React Native via JSX/TSX), Markdown, TOML, JSON, Bash — LSPs start only for files of that language
- **Debugger** — nvim-dap + nvim-dap-ui (LazyVim dap.core; rustaceanvim wires codelldb), auto-opens on session start
- **Completion** — blink.cmp with manual popup/documentation triggers
- **UI** — indent guides, rainbow brackets, git gutter signs, inactive window dimming, Zen Mode
- **File tree** — neo-tree with hidden files visible
- **Python** — venv selector for picking local environments
- **Terminal** — toggleterm with float/horizontal/vertical modes
- **Fuzzy finder** — FzfLua

## Prerequisites

| Tool | Min version | Required for |
|------|-------------|--------------|
| [Neovim](https://neovim.io) | **0.12.0** | everything |
| [git](https://git-scm.com) | any | lazy.nvim bootstrap, gitsigns |
| [curl](https://curl.se) | any | Mason |
| [fzf](https://github.com/junegunn/fzf) | any | FzfLua pickers, including LSP definitions |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | any | FzfLua live grep |
| [fd](https://github.com/sharkdp/fd) | any | Python venv picker |
| [lazygit](https://github.com/jesseduffield/lazygit) | any | `<leader>gg` |
| [Node.js](https://nodejs.org) (via [nvm](https://github.com/nvm-sh/nvm)) | 18+ | Mason LSP installers |
| [Python 3](https://www.python.org) + `python3-venv` | 3.10+ | Python LSP (pyright, ruff), nvim-dap-python |
| [Go](https://go.dev) | 1.21+ | Go LSP (gopls), only needed if using Go |
| [Rust](https://rustup.rs) | stable, with `cargo` and `rustc` in `PATH` | Rust LSP (rust-analyzer), only needed if using Rust |
| [Nerd Font](https://www.nerdfonts.com) | any | icons in the UI |

> **Note:** Language tools start only when you open a file of that type. You don't need all of them installed.

Homebrew's `rustup` formula is keg-only. Add its tool proxies to your shell path:

```bash
export PATH="/opt/homebrew/opt/rustup/bin:$PATH"
```

## Installation

### 1. Back up your existing config

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
```

### 2. Install prerequisites

```bash
# Node.js via nvm (avoids Mason permission errors)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
nvm install node

```

### 3. Clone this config

```bash
git clone https://github.com/YOUR_USERNAME/nvim-config ~/.config/nvim
```

### 4. Start Neovim

```bash
nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch. Mason will then install the language servers in the background — run `:Mason` to check progress.

## Guide

Every key is in [cheatsheets/keys.md](cheatsheets/keys.md). `<leader>` is `Space`: press it
and wait, and which-key shows what comes next.

### A day in a project

1. `cd` into the project and run `nvim`. `<leader>qs` brings back the files you had open
   there last time.
2. Open files with `<leader><space>` (by name), `<leader>/` (by content) or `<leader>e`
   (the file tree). `H` and `L` move between open files, and `<leader>bd` closes one.
3. Read code with `gd` (definition), `gr` (references) and `K` (docs). `<C-o>` jumps back.
4. Fix code with `<leader>ca` (code action), `<leader>cr` (rename) and `<leader>cf`
   (format). Problems are in `<leader>xx`, and `]d` / `[d` step through them.
5. Commit with `<leader>gg` (lazygit). `]h` / `[h` step through your changes in a file,
   and `<leader>ghp` previews one.

### Split, tab, terminal

- `<leader>|` and `<leader>-` split the window; `<C-h/j/k/l>` move between splits.
- `<leader><tab><tab>` opens a tab: a separate layout, for example for a second task.
- `<C-\>` toggles a floating terminal.

### Changing many places at once

There is no multi-cursor plugin. Use `*` then `cgn` and `.` to change matches one by one,
`<C-v>` and `I` / `A` for a column, `<leader>cr` to rename a symbol, and `<leader>sr` to
search and replace across files. The cheatsheet has the full list.

### Diffs

`git difftool` opens in this Neovim (`git config --global diff.tool nvimdiff`), so lazygit's
`<C-t>` shows diffs with this theme. In a diff, `]c` / `[c` move between changes and `:qa`
closes it.

### Claude Code

Every Neovim started from a terminal listens on `~/.cache/nvim/mcp.sock`. The `neovim` MCP
server in Claude Code connects to it, so Claude can open a file at a line in your running
editor ("open src/main.rs at line 40 in nvim"). Only the first Neovim you start gets the
socket. Register the server once:

```bash
claude mcp add -s user neovim -e NVIM_SOCKET_PATH=$HOME/.cache/nvim/mcp.sock -- npx -y mcp-neovim-server@0.5.5
```

### Alacritty, Zellij and zsh

`terminal/` holds Alacritty and Zellij configs tuned for working with AI agents, plus a zsh
and a Starship config. `./setup-terminal.sh` installs Alacritty, Zellij, the Nerd Font,
Starship, fzf, Podman, the two zsh plugins and Oh My Zsh (skip with `--no-install`), with
Homebrew on macOS or pacman on Arch/Manjaro. Machine-only shell settings go in
`~/.zshrc.local`, and Alacritty overrides such as `[font] size` in
`~/.config/alacritty/local.toml`. It then
links the configs (`~/.zshrc`, `~/.zprofile`, `~/.config`), moving any existing file to
`<file>.bak.<date>`. Run it again at any time.

- Every Alacritty window attaches the `main` Zellij session, so agents keep running when
  the window closes. Zellij starts locked: Neovim and Claude Code get every key.
- `Alt g` unlocks Zellij (`Ctrl g` stays free for Claude Code's "edit prompt in editor").
  Left Option is Alt; right Option still types layout characters.
- `zellij action new-tab --layout ai --cwd "$PWD"` opens Neovim beside Claude Code. Press
  `Enter` in a closed pane to restart it.
- A bell from an agent flashes the window and marks its tab with `[!]`.
- Scrollback is 100k lines; unlock, `s` then `e` opens a pane's output in Neovim.
- `Shift Enter` adds a newline in the Claude Code prompt.
- zsh uses Oh My Zsh with the git, podman, fzf and history-substring-search plugins: git
  and podman aliases and completion, `Ctrl-R` fuzzy history, Up/Down prefix search.
- zsh-autosuggestions and syntax highlighting are on, with the Starship prompt and 100k
  lines of shared history.
- `~/.zshrc.local` holds machine-only settings and secrets. Copy `~/.zsh_history` from
  the old machine to keep history.

[CLAUDE.md](CLAUDE.md) holds the rules for changing this config.

## Troubleshooting

### Mason npm permission error

```
spawn: npm failed — EACCES: permission denied
```

Use nvm instead of a system Node install — see the [Installation](#installation) section above. If you already have a system Node, fix permissions:

```bash
sudo chown -R $(whoami) ~/.local/share/nvim/mason
```

### Python LSP won't install

```bash
# Debian/Ubuntu
sudo apt install python3-venv

# Fedora/RHEL
sudo dnf install python3-virtualenv
```

### Check overall health

```
:checkhealth
```

## Contributing

This is a personal config. Pull requests are not accepted.

If you find it useful, feel free to fork it and adapt it however you like — that's the point. See the [LICENSE](LICENSE) for details.


## License

MIT — see [LICENSE](LICENSE).
