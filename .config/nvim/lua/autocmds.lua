local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.hl.on_yank()
  end,
})

-- remove unwanted space
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd([[silent! keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end
})

-- replace tabs
vim.api.nvim_create_autocmd("BufWrite", {
  group = augroup,
  callback = function()
    vim.cmd([[silent! keeppatterns %s/\t/  /g]])
  end
})

-- wrap, linebreak and spellcheck on text files
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "markdown", "text", "gitcommit" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
  end,
})
