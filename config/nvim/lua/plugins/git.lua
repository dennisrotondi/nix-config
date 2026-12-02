-- Git review: CodeDiff for VS Code-style diffs you can edit in place (<leader>gv),
-- lazygit in a float (<leader>gg, LazyVim default) opening files back in this nvim.
return {
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "Review Changes (CodeDiff)" },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      lazygit = {
        -- `e` in lazygit: the nvim-remote preset opens files in a new tab, use the current window
        config = {
          os = {
            edit = '[ -z "$NVIM" ] && (nvim -- {{filename}}) || (nvim --server "$NVIM" --remote-send "q" && nvim --server "$NVIM" --remote {{filename}})',
            editAtLine = '[ -z "$NVIM" ] && (nvim +{{line}} -- {{filename}}) || (nvim --server "$NVIM" --remote-send "q" && nvim --server "$NVIM" --remote {{filename}} && nvim --server "$NVIM" --remote-send ":{{line}}<CR>")',
          },
        },
      },
    },
  },
}
