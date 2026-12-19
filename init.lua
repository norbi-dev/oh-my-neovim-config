vim.g.ai_cmp = false

require("config.lazy")

-- Sync with system clipboard
vim.opt.clipboard = "unnamedplus"

-- === Eye Comfort & UI Settings ===
vim.opt.termguicolors = true   -- Enable 24-bit RGB color
vim.opt.cursorline = true      -- Highlight the current line (helps eyes find the cursor)
vim.opt.laststatus = 3         -- Global statusline (cleaner look)
vim.opt.showmode = false       -- Hide the default "-- INSERT --" text (statusline handles it)
vim.opt.number = true          -- Show absolute line numbers
vim.opt.relativenumber = true  -- Show relative numbers (helps with movement commands)
vim.opt.scrolloff = 8          -- Keep context visible when scrolling
vim.opt.sidescrolloff = 8
vim.opt.undofile = true        -- Persistent undo history
vim.opt.swapfile = false       -- No swapfiles
vim.opt.backup = false         -- No backup files
vim.opt.listchars = { tab = "  ", trail = "-", nbsp = "+" } -- blank tabs: indent guides already show them

-- Fixed socket so Claude Code's neovim MCP server (NVIM_SOCKET_PATH) finds this nvim; the first one started wins.
local mcp_sock = vim.fn.stdpath("cache") .. "/mcp.sock"
if not vim.list_contains(vim.v.argv, "--headless") then
  local ok, ch = pcall(vim.fn.sockconnect, "pipe", mcp_sock)
  if ok and ch > 0 then
    vim.fn.chanclose(ch) -- another nvim already serves it
  else
    os.remove(mcp_sock) -- stale socket left by a crash
    pcall(vim.fn.serverstart, mcp_sock)
  end
end
