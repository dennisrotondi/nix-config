-- Markdown rendered in the buffer (headings, tables, code blocks, checkboxes); the cursor line and
-- insert mode show the raw text. From lazygit, `e` on a .md opens it here rendered.
-- Only this plugin, not LazyVim's markdown extra: that one also formats .md on save
-- (prettier + markdownlint) and installs npm tools, which fail where npm is blocked.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    opts = {},
    keys = {
      { "<leader>um", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Render Markdown", ft = "markdown" },
    },
  },
}
