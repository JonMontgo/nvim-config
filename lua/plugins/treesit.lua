return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    lazy=false,
    config = function ()
      local parsers = {
        "c",
        "bash",
        "toml",
        "terraform",
        "html",
        "css",
        "nix",
        "go",
        "lua",
        "rust",
        "python",
        "tsx",
        "jsx",
        "typescript",
        "javascript",
        "dockerfile",
        "json",
        "json5",
        "yaml",
        "markdown",
        "markdown_inline",
        "qmljs"
      }
      local function try_install(attempts_left)
        local ts = require('nvim-treesitter')
        if type(ts.install) == 'function' then
          local installed = require('nvim-treesitter.config').get_installed()
          local missing = vim.tbl_filter(function(p) return not vim.list_contains(installed, p) end, parsers)
          if #missing == 0 then
            return
          end
          vim.notify('nvim-treesitter: installing/updating parsers in background: ' .. table.concat(missing, ', '), vim.log.levels.INFO)
          ts.install(missing):await(function(err)
            if err then
              vim.notify('nvim-treesitter: parser install failed: ' .. tostring(err), vim.log.levels.ERROR)
            else
              vim.notify('nvim-treesitter: parser install finished', vim.log.levels.INFO)
            end
          end)
        elseif attempts_left > 0 then
          vim.defer_fn(function() try_install(attempts_left - 1) end, 5000)
        else
          vim.notify('nvim-treesitter: install() still unavailable, giving up. Try :Lazy sync.', vim.log.levels.WARN)
        end
      end
      try_install(5)
      vim.api.nvim_create_autocmd('FileType', {
        pattern = {'*'},
        callback = function(args)
          if not pcall(vim.treesitter.start) then
            vim.bo[args.buf].syntax = 'on'
          end
          vim.wo.foldmethod = 'expr'
          vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end
  },
}

