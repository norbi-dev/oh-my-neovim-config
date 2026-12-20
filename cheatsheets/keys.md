# Keys cheatsheet

The keys this config really has: LazyVim's defaults, FzfLua as the picker, and the
additions in `lua/plugins/`. `<leader>` is `Space`. Lost? Press `Space` and wait:
which-key lists what comes next. `<leader>sk` searches every keymap, and `<leader>?`
lists the current buffer's.

## Files and explorer

| Keys | Action |
|------|--------|
| `<leader><space>` | Find files (project root) |
| `<leader>fF` | Find files (current folder) |
| `<leader>fg` | Find git files |
| `<leader>fr` / `<leader>fR` | Recent files (all / current folder) |
| `<leader>fc` | Find a config file |
| `<leader>fn` | New file |
| `<leader>e` / `<leader>E` | Neo-tree file explorer (root / current folder) |
| `<C-s>` | Save (any mode) |
| `<leader>qq` | Quit all |

In Neo-tree: `a` add (end with `/` for a folder), `d` delete, `r` rename, `m` move,
`c` copy, `H` hide or show dotfiles, `?` help.

## Buffers (open files)

The bar along the top lists buffers. Vim tabs are layouts (next sections).

| Keys | Action |
|------|--------|
| `H` / `L` | Previous / next buffer (also `[b` / `]b`) |
| `<leader>,` | Pick a buffer by name |
| `<leader>bb` or `` <leader>` `` | Back to the other buffer |
| `<leader>bj` | Jump to a buffer by its letter label |
| `<leader>bd` | Close buffer |
| `<leader>bo` | Close all other buffers |
| `<leader>bl` / `<leader>br` | Close buffers to the left / right |
| `<leader>bp` / `<leader>bP` | Pin buffer / close all unpinned |
| `[B` / `]B` | Move buffer left / right in the bar |

## Windows (splits)

| Keys | Action |
|------|--------|
| `<leader>\|` / `<leader>-` | Split right / below |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move to left / lower / upper / right window |
| `<C-Up>` `<C-Down>` `<C-Left>` `<C-Right>` | Resize |
| `<leader>wd` | Close window |
| `<C-w><space>` | Window mode: keep pressing window keys without `<C-w>` |
| `<leader>uF` | Toggle dimming of inactive windows |
| `<leader>z` | Zen Mode |

## Tabs (layouts)

| Keys | Action |
|------|--------|
| `<leader><tab><tab>` | New tab |
| `<leader><tab>]` / `<leader><tab>[` | Next / previous tab |
| `<leader><tab>f` / `<leader><tab>l` | First / last tab |
| `<leader><tab>d` | Close tab |
| `<leader><tab>o` | Close other tabs |

## Search

| Keys | Action |
|------|--------|
| `<leader>/` | Grep the project (root); `<leader>sG` greps the current folder |
| `<leader>sw` | Grep the word under the cursor (in visual mode: the selection) |
| `<leader>sb` | Lines of this buffer |
| `<leader>sR` | Reopen the last picker |
| `<leader>sr` | Search and replace across files (grug-far), also from a selection |
| `<leader>ss` / `<leader>sS` | Symbols in file / workspace |
| `<leader>sd` / `<leader>sD` | Diagnostics (project / buffer) |
| `<leader>st` | TODO comments |
| `<leader>sh` | Help pages |
| `<leader>s"` | Registers (yank history) |
| `<leader>sm` / `<leader>sj` | Marks / jumplist |

In a file: `/text` forward, `?text` back, `n` / `N` next / previous, `*` / `#` the word
under the cursor, `Esc` clears the highlight.

In the picker: type to filter, `<C-j>` / `<C-k>` move, `Enter` open, `<C-v>` / `<C-s>`
open in a vertical / horizontal split, `Tab` marks several results, `<C-q>` sends all to
the quickfix list, `<C-t>` sends them to Trouble.

## Jumping around

| Keys | Action |
|------|--------|
| `s` + 2 chars + label | Flash: jump anywhere on screen |
| `S` | Flash Treesitter: select a whole function, block or argument |
| `<C-o>` / `<C-i>` | Back / forward through jumps |
| `gd` / `gr` / `gI` / `gy` | Definition / references / implementation / type |
| `K` | Hover docs (press again to enter the window) |
| `]]` / `[[` | Next / previous use of the word under the cursor |
| `]d` `[d`, `]e` `[e`, `]w` `[w` | Next / previous diagnostic, error, warning |
| `]q` / `[q` | Next / previous quickfix or Trouble item |
| `]t` / `[t` | Next / previous TODO |
| `<C-Space>` | Select the syntax node; in visual mode `an` grows it, `in` shrinks it |

## Multi-cursor editing

No multi-cursor plugin is installed. These built-in moves cover the same jobs.

| Goal | Keys |
|------|------|
| Change a word everywhere, one at a time | `*` on the word, `cgn`, type the new text, `Esc`, then `.` for each next match (`n` skips one) |
| Same edit on a column of lines | `<C-v>` select the lines, then `I` (insert before), `A` (append after; `$A` at line ends) or `c`; type, `Esc` |
| Same edit on every line of a selection | `V` select, then `:norm Atext` (append), `:norm Itext`, or any normal-mode keys |
| Replace in file / selection | `:%s/old/new/gc` (`c` asks each time); on a selection `:s/old/new/g` |
| Replace across the project | `<leader>sr` (grug-far) |
| Rename a symbol everywhere | `<leader>cr` (LSP rename) |
| Repeat a complex edit | `qa` record, do the edit, `q`; then `@a`, `@@` again, `5@a` five times, `:'<,'>norm @a` on a selection |
| Move lines | `<A-j>` / `<A-k>` (normal, insert or visual) |
| Edit every line matching a pattern | `:g/pattern/norm A;` (`:v/pattern/` for lines not matching) |

## Code

| Keys | Action |
|------|--------|
| `<leader>ca` | Code action (quick fix) |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format |
| `<leader>cd` | Diagnostics of this line |
| `<leader>co` / `<leader>cM` | Organize imports / add missing imports (TypeScript) |
| `<leader>cs` | Symbol outline (Trouble) |
| `<leader>xx` / `<leader>xX` | Diagnostics list (project / buffer) |
| `gcc` / `gc` | Comment line / selection |
| `<leader>cm` | Mason (installed language servers and tools) |
| `<leader>cv` | Pick a Python virtualenv |

## Git

| Keys | Action |
|------|--------|
| `<leader>gg` | Lazygit (`<C-t>` on a file opens its diff in Neovim) |
| `]h` / `[h` | Next / previous changed hunk |
| `<leader>ghp` | Preview hunk |
| `<leader>ghs` / `<leader>ghr` | Stage / reset hunk |
| `<leader>ghS` / `<leader>ghR` | Stage / reset whole buffer |
| `<leader>ghb` | Blame line |
| `<leader>ghd` | Diff this file |
| `<leader>gf` | History of this file |
| `<leader>gs` / `<leader>gc` | Status / commits (picker) |
| `<leader>gB` | Open the line on GitHub |

In a diff: `]c` / `[c` next / previous change, `do` takes the other side, `dp` puts this
side into the other. `:qa` closes the diff.

## Terminal

| Keys | Action |
|------|--------|
| `<C-\>` | Toggle floating terminal |
| `<leader>tf` / `<leader>th` / `<leader>tv` | Float / horizontal / vertical terminal |
| `<C-/>` | Terminal at the project root |
| `<C-\><C-n>` | Leave terminal insert mode (to scroll or copy) |

### Zellij (outside Neovim)

Zellij starts locked. `Alt g` unlocks it; then `p` pane, `t` tab, `r` resize, `m` move,
`s` scroll, `o` session, and `Esc` locks again.

| Keys | Action |
|------|--------|
| `Alt h` / `Alt l` / `Alt ←→↑↓` | Move to the pane (or tab) left, right, up, down |
| `Alt n` / `Alt f` | New pane / toggle floating panes |
| `Alt [` / `Alt ]` | Previous / next swap layout |
| `Alt g` `s` `e` | Open the pane's scrollback in Neovim |
| `Alt g` `o` `w` | Session manager |
| `Shift Enter` | Newline in the Claude Code prompt |

`Alt j` / `Alt k` are left to Neovim (move lines); use `Alt ↓` / `Alt ↑` for panes.

## Debug (DAP)

| Keys | Action |
|------|--------|
| `<leader>db` | Toggle breakpoint (`<leader>dB` with a condition) |
| `<leader>dc` | Start / continue |
| `<leader>di` / `<leader>dO` / `<leader>do` | Step into / over / out |
| `<leader>dC` | Run to cursor |
| `<leader>du` | Debugger UI |
| `<leader>de` | Evaluate the expression under the cursor or the selection |
| `<leader>dt` | Stop |

## Sessions and UI

| Keys | Action |
|------|--------|
| `<leader>qs` / `<leader>ql` | Restore the session for this folder / the last one |
| `<leader>uw` | Toggle line wrap |
| `<leader>uC` | Try colorschemes with a preview |
| `<leader>n` / `<leader>un` | Notification history / dismiss all |
| `<leader>l` | Lazy (plugins) |
