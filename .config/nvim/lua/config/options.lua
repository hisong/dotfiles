-- display
local is_wsl = vim.fn.exists('$WSL_DISTRO_NAME') == 1
local is_linux = vim.loop.os_uname().sysname == 'Linux'
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.ruler = true
vim.opt.wildmenu = true
vim.opt.wrap = true
vim.opt.laststatus = 3
vim.opt.showcmd = true
vim.opt.hidden = true
vim.opt.shortmess:append('I')
vim.opt.display = 'lastline'
vim.opt.pumheight = 10
vim.opt.showtabline = 2
vim.opt.guicursor = 'a:blinkon0'
vim.opt.background = 'light'
vim.opt.termguicolors = true

-- shell
if not is_linux then
    vim.opt.shell = 'pwsh'
end

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- help priority
vim.opt.helplang = 'ja,en'

-- edit
vim.opt.autoindent = true
vim.opt.smartindent = false
vim.opt.showmatch = true
vim.opt.matchpairs:append({'（:）', '「:」', '『:』', '【:】', '［:］', '＜:＞'})
vim.opt.startofline = true
vim.opt.mouse = ''
vim.opt.backspace = 'indent,eol,start'
if is_wsl then
    vim.g.clipboard = {
        name = "win32yank-wsl",
        copy = {
            ["+"] = "win32yank -i --crlf",
            ["*"] = "win32yank -i --crlf",
        },
        paste = {
            ["+"] = "win32yank -o --lf",
            ["*"] = "win32yank -o --lf",
        },
        cache_enabled = 0,
    }
else
    vim.opt.clipboard:append{'unnamedplus'}
end

-- fold
vim.opt.foldmethod = 'marker'
vim.opt.commentstring = '\"%s'

-- list
vim.opt.list = true
vim.opt.listchars = {
    eol = '↲',
    tab = '▸ ',
    trail = '-',
    nbsp = '%',
    extends = '»',
    precedes = '«',
}

-- tab
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 0

-- backup/swap/undo
vim.opt.backup = true
vim.opt.backupdir = vim.fn.expand('~/.config/nvim/backup')
vim.opt.swapfile = true
vim.opt.directory = vim.fn.expand('~/.config/nvim/swp')
vim.opt.undodir = vim.fn.expand('~/.config/nvim/undo')

-- ambiguous
vim.opt.ambiwidth = 'double'
vim.env.RUNEWIDTH_EASTASIAN = '1'

-- filetype
vim.filetype.add({
    extension = {
        asm = "nasm",
    },
})
