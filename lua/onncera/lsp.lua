
--** TODO
-- NIL
--**


-- LOAD AND REGISTER PER-SERVER LSP OVERRIDES
vim.lsp.config("clangd", require("onncera.lsp.clangd"))
vim.lsp.config("lua_ls", require("onncera.lsp.lua_ls"))

-- SOME LSP & DIAGNOSTIC SETTINGS
vim.diagnostic.config({ virtual_text = true , update_in_insert = false })


