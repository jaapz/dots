local function wide()
  return vim.fn.winwidth(0) > 80
end

require('lualine').setup({
  options = {
    theme = 'sonokai',
    section_separators = '',
    component_separators = '',
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = {
      { 'filetype', icon_only = true, padding = { left = 1, right = 0 } },
      'filename',
      'filesize',
    },
    lualine_c = {
      'branch',
      { 'diff', cond = wide },
      { 'diagnostics', sections = { 'error', 'warn', 'info' } },
    },
    lualine_x = {},
    lualine_y = { { 'filetype', icons_enabled = false } },
    lualine_z = { 'location' },
  },
})
