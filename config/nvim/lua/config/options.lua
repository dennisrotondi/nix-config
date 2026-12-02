-- Options loaded before lazy.nvim
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.opt.scrolloff = 8 -- keep 8 lines of context around cursor
vim.opt.colorcolumn = "100" -- column guide at 100 chars
vim.opt.updatetime = 200 -- faster CursorHold / gitsigns refresh
vim.opt.spelllang = { "en_us" }

-- pyright installs through npm; where there's no node (boxes without nix or npm) use
-- basedpyright, which mason installs from PyPI with its own node (plugins/lang.lua)
if vim.fn.executable("node") == 0 then
  vim.g.lazyvim_python_lsp = "basedpyright"
end

-- System clipboard. Locally nvim uses pbcopy / wl-copy / xclip. Over SSH, yanks reach the
-- local clipboard via OSC 52 (Ghostty, through Zellij); paste reads nvim's own register,
-- since Zellij doesn't answer OSC 52 reads (paste from the laptop with Cmd/Ctrl+Shift+V).
vim.opt.clipboard = "unnamedplus"
if vim.env.SSH_CONNECTION then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
