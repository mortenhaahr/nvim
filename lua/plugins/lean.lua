-- lean.nvim no longer has a `setup()` function; it reads `vim.g.lean_config`
-- instead. The LazyVim lean extra still passes `opts`, which makes lazy.nvim
-- call the missing `require("lean").setup(opts)`. Override that here.
return {
  "Julian/lean.nvim",
  init = function()
    vim.g.lean_config = {
      mappings = true,
      infoview = { autoopen = true },
    }
  end,
  config = function() end,
}
