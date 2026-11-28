return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    ts.setup({})

    -- auto_install is gone on main, so list the parsers you want
    ts.install({
      "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
      "c", "cpp", "python", "java", "bash", "fish", "json", "yaml", "toml",
    })

    -- highlight and indent are now enabled by hand
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
