vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

local base_opt = { noremap = true, silent = true }
vim.api.nvim_set_keymap('n', '<Up>', '<C-w>k', base_opt)
vim.api.nvim_set_keymap('n', '<Down>', '<C-w>j', base_opt)
vim.api.nvim_set_keymap('n', '<Left>', '<C-w>h', base_opt)
vim.api.nvim_set_keymap('n', '<Right>', '<C-w>l', base_opt)



vim.keymap.set('v', '<C-j>', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', '<C-k>', ":m '<-2<CR>gv=gv")

vim.keymap.set('v', '<C-\\>', ':ToggleTerm')



vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')


vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

vim.keymap.set('x', '<leader>p', '"_dP')

vim.keymap.set('n', '<leader>vy', 'ggyG', { desc = '[y] copy the whole buffer' })

vim.keymap.set('n', '<leader>S', [[:%s/\<<C-r><C-w>\>//gI<Left><Left><Left>]], { desc = 'Search and replace over keyword' })

vim.keymap.set('n', ';', ':', { noremap = true })



_G.generate_ctag = function() 
	
end

_G.etho = {
	binds = {
		neo_tree = {toggle = "<leader>e", close_tree = "\\"},
		telescope = {
			find_files = "<leader>sf",
			grep_string = "<leader>sw",
			live_grep = "<leader>sg",
			resume = "<leader>sr",
			old_files = "<leader>s.",
			buffers = "<leader><leader>",
			fuzzy_buffer = "<leader>/",
			search_open = "<leader>s/",
			search_neovim = "<leader>sn",

		},
		toggle_term = {toggle_term = "<c-\\>"}
	}
}
