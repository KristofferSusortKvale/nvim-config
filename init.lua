vim.pack.add {
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/mason-org/mason.nvim' },
	{ src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
	{ src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/nvim-tree/nvim-tree.lua' },
}

require('mason').setup()
require('mason-lspconfig').setup()

vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {
					'vim',
					'require'
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.enable('ols')

require("nvim-tree").setup()

-- Treesitter
vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
})
require('nvim-treesitter').install { 'rust', 'odin' }

-- Theme
vim.pack.add({
        "https://github.com/navarasu/onedark.nvim",
})
require('onedark').setup {
    style = 'deep'
}
require('onedark').load()

-- Todo highlighting and listing
vim.pack.add({
	"https://github.com/folke/todo-comments.nvim",
})

require('todo-comments').setup()

-- Config
vim.opt["tabstop"] = 2
vim.opt["shiftwidth"] = 2
vim.opt["foldmethod"] = "indent"
vim.opt["relativenumber"] = true

-- KEYBINDS --
vim.g.mapleader = " "

vim.keymap.set('n', '<leader>h', vim.lsp.buf.hover)
vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action)
vim.keymap.set('n', '<Leader>gd', vim.lsp.buf.definition)
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format)
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename)
vim.keymap.set('n', '<leader>b', ':NvimTreeToggle<CR>', { noremap = true, silent = true })

 -- Auto commands
  78 │ vim.api.nvim_create_autocmd("TextYankPost", {
  79 │     desc = "Highlight the text that was yanked",
  80 │     group = vim.api.nvim_create_augroup("highlight-yanked-text-group", { clear = true }),
  81 │     callback = function()
  82 │         vim.highlight.on_yank()
  83 │     end,
  84 │ })
