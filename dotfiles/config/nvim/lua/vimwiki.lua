return {
    'vimwiki/vimwiki',
    init = function()
        vim.g.vimwiki_global_ext = 0
        vim.g.vimwiki_list = {
            {
                auto_export =  1,
                path_html = '~/Documents/dotFiles/obsidian/',
                path = '~/Documents/dotFiles/obsidian/',
                syntax = 'markdown',
                ext = '.md',
            }
        }
    end
}
