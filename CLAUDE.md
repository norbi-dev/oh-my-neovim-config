# Neovim config

A personal LazyVim config for Neovim 0.13+, kept in git at `~/.config/nvim`. LazyVim
supplies the base; this repo holds only the changes to it.

## Layout

- `init.lua`: sets `vim.g.ai_cmp`, loads `config.lazy`, then the editor options. It
  also starts the socket that Claude Code's `neovim` MCP server connects to
  (`stdpath("cache")/mcp.sock`). Keep that block.
- `lua/config/lazy.lua`: bootstraps lazy.nvim. The spec order is LazyVim core, then the
  LazyVim extras (dap.core and the languages: TypeScript, which covers JavaScript, React and React Native; Python, Rust, Go, JSON, Markdown, TOML),
  then `{ import = "plugins" }`, which must stay last.
- `lua/plugins/bash.lua`: Bash support (bashls and shellcheck), since LazyVim has no bash extra.
- `lua/plugins/*.lua`: one plugin per file, each returning a lazy.nvim spec list. Every
  file is imported automatically: add a file to add a plugin, delete it to remove one.
- `terminal/`: Alacritty, Zellij (and its `ai` layout), zsh (`zsh/`) and Starship configs, linked into
  `~/.config` and `$HOME` by `setup-terminal.sh`. Keep Zellij's locked mode free of keys Neovim or
  Claude Code use (`Ctrl g`, `Alt j`, `Alt k`).
- `lazy-lock.json`: plugin versions, written by `:Lazy update` and `:Lazy sync`.
- `README.md` (features, prerequisites, keymaps) and `cheatsheets/keys.md`: update them
  when a change adds, moves or removes a keymap or feature.

## Rules

- **Check LazyVim before adding anything.** Many plugins and keymaps already come from
  LazyVim or an extra (dap-ui, gitsigns, venv-selector and codelldb for Rust are
  examples). Look in `~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/` first, and
  add a file only for a real difference.
- **To tweak a LazyVim plugin, use `opts`, never `config`.** A `config` function replaces
  LazyVim's, so all of its setup is lost. Use `optional = true` only on plugins LazyVim
  already manages.
- **Lazy-load new plugins** with `event`, `cmd`, `ft` or `keys`. Only colorschemes get
  `lazy = false` (with `priority = 1000`).
- **Set the colorscheme** through `LazyVim/LazyVim` `opts.colorscheme`, never with
  `vim.cmd.colorscheme`.
- **Never wrap an extra's import in `cond`.** It runs once at startup, before any file is
  open, so the extra would not load for a file outside its project root. The language
  extras already start their tools only for their own filetypes. To add a language,
  append `{ import = "lazyvim.plugins.extras.lang.<name>" }` to `lazy.lua` (list them in
  `.../lazyvim/plugins/extras/lang/`).
- **Put plugin keymaps in the spec's `keys` table**, so they also trigger the lazy load.
  Leader is `<Space>`, local leader is `\`. Keep to LazyVim's namespaces: `<leader>f`
  find, `g` git, `c` code, `d` debug, `u` UI toggles, `t` terminal. This config adds
  `<leader>z` (Zen Mode) and `<leader>uF` (inactive window dimming).
- **AI completion stays off** (`vim.g.ai_cmp = false` and `lua/plugins/no-ai.lua`): no
  ghost text, no inlay hints, no Copilot-style plugins.
- **Don't update plugins** (`:Lazy update`, `:Lazy sync`) unless asked. Commit
  `lazy-lock.json` on its own, never mixed with config changes.

## Checking a change

A plugin's `config` or `keys` error appears only at load time, so start Neovim and read
the messages. From a scratch folder holding a file of the affected type:

```bash
nvim --headless x.rs -c 'lua vim.defer_fn(function() io.write(vim.api.nvim_exec2("messages", {output=true}).output, "\n"); vim.cmd("qa!") end, 3000)'
nvim --headless -c 'checkhealth vim.deprecated lazy' -c 'sleep 3' -c 'w! /tmp/health.txt' -c 'qa!'
```

To see whether a plugin is in the spec, use `require("lazy.core.config").plugins["<name>"]`.
Interactively, use `:Lazy`, `:Lazy profile`, `:LspInfo`, `:Mason` and `:messages`.
The luarocks error in `checkhealth lazy` was there before; ignore it.
