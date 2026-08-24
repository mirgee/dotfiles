return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  branch = "main",
  config = function()
    require("nvim-treesitter").setup()

    require("nvim-treesitter").install({
      "c",
      "lua",
      "vim",
      "vimdoc",
      "query",
      "elixir",
      "heex",
      "javascript",
      "html",
      "rust",
      "typescript",
      "scss",
      "css",
    })

    local disabled = { c = true, rust = true }
    local max_filesize = 100 * 1024

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if disabled[vim.bo[args.buf].filetype] then
          return
        end
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if not lang or not vim.list_contains(require("nvim-treesitter").get_installed("parsers"), lang) then
          return
        end
        local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
        if ok and stats and stats.size > max_filesize then
          return
        end
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
