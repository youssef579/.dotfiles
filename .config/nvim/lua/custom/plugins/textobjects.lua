return {
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',

    init = function() vim.g.no_plugin_maps = true end,

    config = function()
      require('nvim-treesitter-textobjects').setup {
        select = {
          lookahead = false,

          selection_modes = {
            ['@function.outer'] = 'V',
            ['@class.outer'] = 'V',
            ['@loop.outer'] = 'V',
            ['@conditional.outer'] = 'V',
            ['@assignment.outer'] = 'V',
          },

          include_surrounding_whitespace = false,
        },

        move = {
          set_jumps = true,
        },
      }

      local select = require 'nvim-treesitter-textobjects.select'
      local move = require 'nvim-treesitter-textobjects.move'
      local swap = require 'nvim-treesitter-textobjects.swap'

      -- Selection
      local objects = {
        af = '@function.outer',
        ['if'] = '@function.inner',

        as = '@class.outer',
        is = '@class.inner',

        ac = '@conditional.outer',
        ic = '@conditional.inner',

        al = '@loop.outer',
        il = '@loop.inner',

        aa = '@parameter.outer',
        ia = '@parameter.inner',

        am = '@call.outer',
        im = '@call.inner',
      }

      for key, capture in pairs(objects) do
        vim.keymap.set({ 'x', 'o' }, key, function() select.select_textobject(capture, 'textobjects') end, { desc = 'Treesitter: ' .. key })
      end

      -- Assignment LHS / RHS
      vim.keymap.set({ 'x', 'o' }, 'iH', function() select.select_textobject('@assignment.lhs', 'textobjects') end, { desc = 'Select assignment LHS' })
      vim.keymap.set({ 'x', 'o' }, 'iL', function() select.select_textobject('@assignment.rhs', 'textobjects') end, { desc = 'Select assignment RHS' })

      -- Navigation
      local movements = {
        [']f'] = { '@function.outer', true, 'Next function' },
        ['[f'] = { '@function.outer', false, 'Previous function' },

        [']s'] = { '@class.outer', true, 'Next loop' },
        ['[s'] = { '@class.outer', false, 'Previous loop' },

        [']l'] = { '@loop.outer', true, 'Next loop' },
        ['[l'] = { '@loop.outer', false, 'Previous loop' },

        [']c'] = { '@conditional.outer', true, 'Next conditional' },
        ['[c'] = { '@conditional.outer', false, 'Previous conditional' },

        [']a'] = { '@parameter.inner', true, 'Next argument' },
        ['[a'] = { '@parameter.inner', false, 'Previous argument' },
      }

      for key, data in pairs(movements) do
        vim.keymap.set({ 'n', 'x', 'o' }, key, function()
          if data[2] then
            move.goto_next_start(data[1], 'textobjects')
          else
            move.goto_previous_start(data[1], 'textobjects')
          end
        end, { desc = 'Treesitter: ' .. data[3] })
      end

      -- Swap parameters
      vim.keymap.set('n', '<leader>an', function() swap.swap_next '@parameter.inner' end, { desc = 'Swap next argument' })
      vim.keymap.set('n', '<leader>ap', function() swap.swap_previous '@parameter.inner' end, { desc = 'Swap previous argument' })
    end,
  },
}
