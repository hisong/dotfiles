return {
    -- ステータスライン
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                theme = 'auto',
                globalstatus = true,
                component_separators = { left = '', right = '' },
                section_separators = { left = '', right = '' },
            },
            sections = {
                lualine_a = { 'mode' },
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                lualine_c = {
                    {
                        'filename',
                        path = 1,
                        symbols = {
                            modified = ' ●',
                            readonly = ' 🔒',
                            unnamed = '[No Name]',
                        },
                    },
                },
                lualine_x = { 'encoding', 'fileformat', 'filetype' },
                lualine_y = { 'progress' },
                lualine_z = {
                    function()
                        return string.format('%d:%d-%d', vim.fn.line('.'), vim.fn.charcol('.'), vim.fn.virtcol('.'))
                    end,
                },
            },
        },
    },

    -- タブライン（バッファライン）
    {
        'akinsho/bufferline.nvim',
        version = '*',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                mode = 'buffers',
                separator_style = 'thick',
                diagnostics = 'nvim_lsp',
                show_buffer_close_icons = true,
                show_close_icon = false,
                always_show_bufferline = true,
                tab_size = 12,
                enforce_regular_tabs = true,
            },
        },
    },
}
