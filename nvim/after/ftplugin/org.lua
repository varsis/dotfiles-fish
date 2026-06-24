-- Ensure orgmode is loaded for .org files
vim.bo.filetype = "org"

vim.opt_local.foldlevel = 99

-- autopairs overrides <CR> and breaks orgmode's list item continuation;
-- schedule so this runs after all plugin ftplugins have set their mappings
vim.schedule(function()
  vim.keymap.set("i", "<CR>", function()
    local line = vim.api.nvim_get_current_line()
    if line:match("^%s*%- $") then
      -- empty list item: exit the list by clearing the line
      return "\21"  -- <C-u>
    end
    local prefix = line:match("^(%s*%- )")
    if prefix then
      -- clear any auto-indent neovim adds, then write the list prefix
      return "\n\21" .. prefix  -- \21 = <C-u>
    end
    return "\n"
  end, { buffer = true, expr = true, noremap = true, silent = true })
end)

vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.org",
  callback = function()
    -- Change to your org directory
    local org_dir = "~/orgfiles"
    local date = os.date("%Y-%m-%d %H:%M:%S")

    -- Run git commands directly
    vim.fn.jobstart({
      "bash",
      "-c",
      string.format("cd %s && git add -A && git commit -m 'Auto-sync: %s' && git push origin main", org_dir, date),
    }, { detach = true })
  end,
})
