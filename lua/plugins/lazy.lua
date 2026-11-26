local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    require("plugins.treesitter"),
    require("plugins.fff"),
    require("plugins.mason"),
    require("plugins.lspconfig"),
    require("plugins.oil"),
    require("plugins.snacks"),
    require("plugins.tiny_diagnotic"),
    require("plugins.nvim_cmp"),
    require("plugins.trouble"),
    require("plugins.toggleterm"),
    require("plugins.smart_split"),
    { "rose-pine/neovim", name = "rose-pine" },
    {
        'm4xshen/autoclose.nvim',
        config = function()
            require("autoclose").setup()
        end
    },
    {
        'nyoom-engineering/oxocarbon.nvim',
    },
    {
        "dgox16/oldworld.nvim",
        lazy = false,
    },
    {
        "HiPhish/rainbow-delimiters.nvim",
        event = "BufNew",
        lazy = true,
    },
    {
        'alexghergh/nvim-tmux-navigation',
        config = function()
            require 'nvim-tmux-navigation'.setup({})
        end
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
    },
})
