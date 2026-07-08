-- VIMRC

require("vim._core.ui2").enable({})

vim.o.number = true
vim.o.relativenumber = true
vim.o.autocomplete = true
vim.o.termguicolors = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.scrolloff = 8
vim.o.cmdheight = 0
vim.o.expandtab = true
vim.o.signcolumn = "yes"
vim.o.winborder = "single"
vim.o.inccommand = "split"
vim.o.path = "**/*"

vim.cmd([[autocmd CmdlineChanged [:\/\?] call wildtrigger()]])
vim.o.wildmode = "noselect:lastused,full"
vim.o.wildoptions = "pum"

local function ripgrep(search)
  local result = vim.fn.systemlist("rg --vimgrep " .. search)
  vim.fn.setqflist({}, "r", {
    title = "Result",
    lines = result,
  })
  vim.cmd("copen")
end
vim.api.nvim_create_user_command("Rg", function(args)
  ripgrep(args.args)
end, { nargs = 1 })

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/lewis6991/gitsigns.nvim",
})

require("mason").setup()
vim.lsp.enable({ "lua_ls", "ts_ls" })

---@type vim.lsp.Config
local config = {
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      workspace = {
        library = {
          vim.env.VIMRUNTIME,
        }
      },
    },
  },
}
vim.lsp.config('lua_ls', config)

require("oil").setup({ columns = { "icon" } })

require("gitsigns").setup({
  current_line_blame = true,
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal({']c', bang = true})
      else
        gitsigns.nav_hunk('next')
      end
    end)

    map('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal({'[c', bang = true})
      else
        gitsigns.nav_hunk('prev')
      end
    end)

    -- Actions
    map('n', '<leader>hs', gitsigns.stage_hunk)
    map('n', '<leader>hr', gitsigns.reset_hunk)

    map('v', '<leader>hs', function()
      gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end)

    map('v', '<leader>hr', function()
      gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end)

    map('n', '<leader>hS', gitsigns.stage_buffer)
    map('n', '<leader>hR', gitsigns.reset_buffer)
    map('n', '<leader>hp', gitsigns.preview_hunk)
    map('n', '<leader>hi', gitsigns.preview_hunk_inline)

    map('n', '<leader>hb', function()
      gitsigns.blame_line({ full = true })
    end)

    map('n', '<leader>hd', gitsigns.diffthis)

    map('n', '<leader>hD', function()
      gitsigns.diffthis('~')
    end)

    map('n', '<leader>hq', function() gitsigns.setqflist('all') end)

    -- Text object
    map({'o', 'x'}, 'ih', gitsigns.select_hunk)
  end
})

local function git_branch()
  local branch = vim.fn.systemlist("git branch --show-current")[1]

  if branch and branch ~= "" then
    return " " .. branch .. " "
  end

  return ""
end
_G.git_branch = git_branch

vim.o.statusline = "%{get(b:,'gitsigns_status','')} %{%v:lua.git_branch()%}%<%f %h%w%m%r %{% v:lua.require('vim._core.util').term_exitcode() %}%=%{% luaeval('(package.loaded[''vim.ui''] and vim.api.nvim_get_current_win() == tonumber(vim.g.actual_curwin or -1) and vim.ui.progress_status()) or '''' ')%}%{% &showcmdloc == 'statusline' ? '%-10.S ' : '' %}%{% exists('b:keymap_name') ? '<'..b:keymap_name..'> ' : '' %}%{% &busy > 0 ? '◐ ' : '' %}%{% luaeval('(package.loaded[''vim.diagnostic''] and next(vim.diagnostic.count()) and vim.diagnostic.status() .. '' '') or '''' ') %}%{% &ruler ? ( &rulerformat == '' ? '%-14.(%l,%c%V%) %P' : &rulerformat ) : '' %}"

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "-", "<cmd>Oil<CR>")
vim.keymap.set("n", "<leader>f", ":find ")
vim.keymap.set("n", "<leader>/", ":Rg ")
vim.keymap.set("n", "<leader>w", ":Rg <C-r><C-w><CR>")
vim.keymap.set("x", "<leader>w", "y:Rg --fixed-strings '<C-r>\"'<CR>")
vim.keymap.set("n", "<leader>b", ":buffer ")

vim.keymap.set("n", "<leader>a", function()
  vim.cmd("argadd %")
  vim.cmd("argdedup")
end)

vim.keymap.set("n", "<leader>e", function() vim.cmd.args() end)
vim.keymap.set("n", "<C-h>", function() vim.cmd("1argument") end)
vim.keymap.set("n", "<C-j>", function() vim.cmd("2argument") end)
vim.keymap.set("n", "<C-k>", function() vim.cmd("3argument") end)
vim.keymap.set("n", "<C-l>", function() vim.cmd("4argument") end)

vim.keymap.set("t", "<C-o>", "<C-\\><C-n>")

vim.keymap.set({ "n", "x" }, "<leader>y", '"+y')

