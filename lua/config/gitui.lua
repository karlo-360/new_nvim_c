local M = {}

local terminal
local parent_win
local handling = false
local autocmd_created = false

local function setup_autocmd()
  if autocmd_created then
    return
  end
  autocmd_created = true

  vim.api.nvim_create_autocmd("BufEnter", {
    callback = function(event)
      if handling or not terminal then
        return
      end

      local term_win = terminal.win
      if not term_win
        or not vim.api.nvim_win_is_valid(term_win)
        or vim.api.nvim_get_current_win() ~= term_win
        or event.buf == terminal.buf
        or vim.bo[event.buf].buftype == "terminal"
      then
        return
      end

      local target_buf = event.buf
      local target_win = parent_win
      handling = true

      vim.schedule(function()
        terminal:hide()

        if vim.api.nvim_buf_is_valid(target_buf)
          and target_win
          and vim.api.nvim_win_is_valid(target_win)
        then
          vim.api.nvim_win_set_buf(target_win, target_buf)
          vim.api.nvim_set_current_win(target_win)
        end

        terminal = nil
        parent_win = nil
        handling = false
      end)
    end,
  })
end

function M.open(opts)
  setup_autocmd()

  parent_win = vim.api.nvim_get_current_win()
  terminal = Snacks.terminal.get({ "gitui" }, opts)
  terminal:show():focus()
end

return M
