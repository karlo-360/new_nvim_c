local M = {}

local terminal
local parent_win
local handling = false
local opening = false
local autocmd_created = false

local function cleanup(target_buf)
  handling = true
  vim.schedule(function()
    if terminal then
      pcall(function() terminal:hide() end)
    end

    if parent_win and vim.api.nvim_win_is_valid(parent_win) then
      if target_buf and vim.api.nvim_buf_is_valid(target_buf)
        and vim.api.nvim_win_get_buf(parent_win) ~= target_buf
      then
        vim.api.nvim_win_set_buf(parent_win, target_buf)
      end
      vim.api.nvim_set_current_win(parent_win)
    end

    terminal = nil
    parent_win = nil
    handling = false
  end)
end

local function setup_autocmd()
  if autocmd_created then
    return
  end
  autocmd_created = true

  vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
    callback = function()
      if handling or opening or not terminal then
        return
      end

      local term_win = terminal.win
      if not term_win or not vim.api.nvim_win_is_valid(term_win) then
        terminal = nil
        parent_win = nil
        return
      end

      local cur_win = vim.api.nvim_get_current_win()
      local cur_buf = vim.api.nvim_get_current_buf()

      if cur_win == term_win then
        -- Caso 1: se cargó un archivo dentro de la ventana de la terminal
        if vim.bo[cur_buf].buftype ~= "terminal" then
          cleanup(cur_buf)
        end
      else
        -- Caso 2: el foco saltó a otra ventana (mismo archivo, :drop)
        cleanup(nil)
      end
    end,
  })
end

function M.open(opts)
  setup_autocmd()

  parent_win = vim.api.nvim_get_current_win()
  terminal = Snacks.terminal.get({ "gitui" }, opts)

  opening = true
  terminal:show():focus()
  vim.schedule(function()
    opening = false
  end)
end

return M
