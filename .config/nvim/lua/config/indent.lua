local indent_rules = {
    -- 2スペース
    {
        filetypes = {
            'astro',
            'bash',
            'css',
            'html',
            'javascript',
            'javascriptreact',
            'json',
            'jsonc',
            'less',
            'lisp',
            'query',
            'scheme',
            'scss',
            'sh',
            'toml',
            'typescript',
            'typescriptreact',
            'vim',
            'yaml',
            'zsh',
        },
        opts = {
            expandtab = true,
            tabstop = 2,
            shiftwidth = 2,
            softtabstop = 0,
        },
    },
    -- 4スペース
    {
        filetypes = {
            'asm',
            'lua',
            'markdown',
            'nasm',
        },
        opts = {
            expandtab = true,
            tabstop = 4,
            shiftwidth = 4,
            softtabstop = 0,
        },
    },
    -- ハードタブ（幅4）
    {
        filetypes = {
            'go',
            'gomod',
            'gowork',
        },
        opts = {
            expandtab = false,
            tabstop = 4,
            shiftwidth = 4,
            softtabstop = 0,
        },
    },
    -- ハードタブ（幅8）
    {
        filetypes = {
            'help',
        },
        opts = {
            expandtab = false,
            tabstop = 8,
            shiftwidth = 8,
            softtabstop = 0,
        },
    },
}

local group = vim.api.nvim_create_augroup('CustomIndent', { clear = true })

for _, rule in ipairs(indent_rules) do
    vim.api.nvim_create_autocmd('FileType', {
        group = group,
        pattern = rule.filetypes,
        callback = function(args)
            for k, v in pairs(rule.opts) do
                vim.bo[args.buf][k] = v
            end
        end,
    })
end
