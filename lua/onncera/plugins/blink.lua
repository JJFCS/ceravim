
--** TODO
-- update once LSP comes in
--**


vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.x") },
})

require("blink.cmp").setup({
	keymap = {
		preset = "none",
		-- @bindings
		['<CR>']   = { 'accept', 'fallback' },
		['<M-\\>'] = { 'show', 'hide', 'fallback' },
		['<C-Space>'] = { 'show_documentation', 'hide_documentation' },
		['<C-n>']  = { 'select_next', 'show' },
		['<C-p>']  = { 'select_prev', 'show' },
		['<C-u>']  = { 'scroll_documentation_up', 'fallback' }, ['<C-d>'] = { 'scroll_documentation_down', 'fallback' },
		['<C-k>']  = { 'show_signature', 'hide_signature', 'fallback' },
	},
	completion = {
		list = {
			selection = { preselect = false, auto_insert = false },
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 500,
		},
	},
	cmdline = { enabled = false },
	fuzzy = { implementation = "lua" },
	signature = { enabled = true },
})

