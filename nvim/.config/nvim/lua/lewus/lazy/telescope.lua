return {
	"nvim-telescope/telescope.nvim", version = '0.2.*',
	dependencies = { "nvim-lua/plenary.nvim" },
   	config = function()
        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader><leader>', builtin.find_files, {})
        vim.keymap.set('n', '<leader>g', builtin.live_grep, {})
    end
}
