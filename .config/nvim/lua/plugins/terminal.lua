return {
    -- Prevent nested Neovim instances from :terminal
    {
        'willothy/flatten.nvim',
        lazy = false,
        priority = 1001,
        opts = {
            window = {
                open = 'tab',
            },
        },
    },
}
