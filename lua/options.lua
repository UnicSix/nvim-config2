vim.api.nvim_set_hl(0, "Normal", {guibg=NONE, ctermbg=NONE})
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.cursorline = true
vim.opt.showmode = false
vim.opt.clipboard = 'unnamedplus'
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.timeoutlen = 250
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = '│ ', trail = '·', nbsp = '␣' }
vim.opt.inccommand = 'split'
vim.opt.hlsearch = true
-- Set tab width to 4 spaces
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 1
vim.opt.expandtab = true
vim.opt.swapfile = false
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "cpp", "c" },
  callback = function()
    vim.opt_local.autoindent = true
    vim.opt_local.smartindent = true
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
    vim.treesitter.start()
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "gdscript" },
  callback = function()
    vim.opt_local.autoindent = true
    vim.opt_local.smartindent = true
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = false
    vim.opt_local.softtabstop = 0
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "comp", "glsl", "hlsl", "frag", "vert", "gemo" },
  callback = function()
    vim.opt_local.autoindent = true
    vim.opt_local.smartindent = true
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
    vim.opt_local.softtabstop = 0
    vim.treesitter.start()
  end,
})
--fold nethod
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"

--edgy related opts
vim.opt.laststatus = 3
vim.opt.splitkeep = "screen"

--disable startup warnings
vim.diagnostic.config({virtual_text = false})

vim.cmd([[
    augroup glsl_filetype
        autocmd!
        autocmd BufNewFile,BufRead *.vert set filetype=glsl
        autocmd BufNewFile,BufRead *.frag set filetype=glsl
        autocmd BufNewFile,BufRead *.geom set filetype=glsl
        autocmd BufNewFile,BufRead *.tesc set filetype=glsl
        autocmd BufNewFile,BufRead *.tese set filetype=glsl
        autocmd BufNewFile,BufRead *.comp set filetype=glsl
    augroup END
]])
vim.cmd([[
    augroup hlsl_filetype
        autocmd!
        autocmd BufNewFile,BufRead *.vert.hlsl set filetype=hlsl
        autocmd BufNewFile,BufRead *.frag.hlsl set filetype=hlsl
        autocmd BufNewFile,BufRead *.geom.hlsl set filetype=hlsl
        autocmd BufNewFile,BufRead *.tesc.hlsl set filetype=hlsl
        autocmd BufNewFile,BufRead *.tese.hlsl set filetype=hlsl
        autocmd BufNewFile,BufRead *.comp.hlsl set filetype=hlsl
    augroup END
]])
vim.api.nvim_create_autocmd("FileType", {
  pattern = "odin",
  callback = function()
    vim.treesitter.start()
  end,
})

vim.api.nvim_create_autocmd("BufReadPre", {
  callback = function(ev)
    local f = vim.uv.fs_stat(ev.match)
    if f and f.size > 512 * 1024 then
      vim.opt_local.wrap = false
      vim.opt_local.list = false
      vim.opt_local.synmaxcol = 200
      vim.opt_local.foldmethod = "manual"
    end
  end,
})
