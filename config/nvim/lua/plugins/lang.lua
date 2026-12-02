-- Language extras live in lazyvim.json (toggle them with :LazyExtras).
-- Here: language servers that must not come from mason, and tweaks for boxes without nix.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- nil (nix LSP) comes from nix: mason would compile it with cargo
        nil_ls = { mason = false },
        -- mason has no clangd for Linux ARM64: use the system one (apt install clangd)
        clangd = { mason = vim.uv.os_uname().machine ~= "aarch64" },
        -- only used without node (see options.lua): same checking level as pyright
        basedpyright = { settings = { basedpyright = { analysis = { typeCheckingMode = "standard" } } } },
      },
    },
  },
  -- statix comes from nix: skip it where nix isn't installed instead of erroring on every save
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        statix = {
          condition = function()
            return vim.fn.executable("statix") == 1
          end,
        },
      },
    },
  },
}
