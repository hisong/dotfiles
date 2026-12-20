return {
    {
        'hisong/memo.nvim',
        dependencies = { 'ibhagwan/fzf-lua' },
        cmd = {
            'Memo',
            'MemoNew',
            'MemoEdit',
            'MemoList',
            'MemoGrep',
            'MemoRename',
            'MemoDelete',
            'MemoConfig'
        },
        opts = {
            directory = '~/memo',
            template = {
                directory = '~/memo/templates',
            },
        },
    },
}
