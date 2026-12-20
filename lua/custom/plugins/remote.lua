return {
  {
    'willothy/flatten.nvim',
    config = function()
      local flatten = require 'flatten'

      local function get_tmux_scope()
        if not vim.env.TMUX then return nil end
        local out = vim.fn.system { 'tmux', 'display-message', '-p', '#{session_id}_#{window_id}' }
        if vim.v.shell_error == 0 and out ~= '' then return vim.trim(out) end
        return vim.env.TMUX_PANE
      end

      local config = {
        hooks = {
          pipe_path = function()
            local base = flatten.hooks.pipe_path()
            local scope = get_tmux_scope()
            if scope and base then return base .. '-' .. scope:gsub('[^%w_%-]', '_') end
            return base
          end,

          should_nest = flatten.hooks.should_nest,
          should_block = flatten.hooks.should_block,

          pre_open = flatten.hooks.pre_open,
          post_open = flatten.hooks.post_open,
          block_end = flatten.hooks.block_end,
          no_files = flatten.hooks.no_files,
          guest_data = flatten.hooks.guest_data,
        },
        block_for = {
          gitcommit = true,
          gitrebase = true,
        },
        disable_cmd_passthrough = false,
        nest_if_no_args = false,
        nest_if_cmds = false,
        window = {
          open = 'current',
          diff = 'tab_vsplit',
          focus = 'first',
        },
        integrations = {
          kitty = true,
          wezterm = false,
        },
      }
      flatten.setup(config)
    end,
    lazy = false,
    priority = 1001,
  },
}
