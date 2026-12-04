-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- -----------------------------------------------------------------------------
-- Focus Explorer Window (<leader>ae)
-- Jumps focus to Snacks right-docked explorer (opens it if closed;
-- if already inside explorer, switches focus back to previous code window)
-- -----------------------------------------------------------------------------
vim.keymap.set("n", "<leader>ae", function()
  local Snacks = require("snacks")
  local explorer = Snacks.picker.get({ source = "explorer" })[1]

  if not explorer then
    Snacks.explorer()
  elseif explorer:is_focused() then
    vim.cmd("wincmd p")
  else
    if type(explorer.focus) == "function" then
      explorer:focus()
    elseif explorer.layout and explorer.layout.wins and explorer.layout.wins[1] then
      vim.api.nvim_set_current_win(explorer.layout.wins[1])
    else
      Snacks.explorer()
    end
  end
end, { desc = "Focus Explorer", silent = true })
