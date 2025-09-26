return {
  "vimwiki/vimwiki",
  init = function()
	vim.g.vimwiki_list = {
      {
        -- Here will be the path for your wiki
        path = "~/vimwiki/",
        -- The syntax for the wiki
        syntax = "markdown",
        ext = "md",
      }
    }
  end,
}
