return {
  'xeluxee/competitest.nvim',
  dependencies = 'MunifTanjim/nui.nvim',
  keys = {
    { '<leader>cc', '<cmd>CompetiTest receive contest<CR>', desc = '[C]ompetiTest [C]ontest' },
    { '<leader>cp', '<cmd>CompetiTest receive problem<CR>', desc = '[C]ompetiTest [P]roblem' },
    { '<leader>ca', '<cmd>CompetiTest add_testcase<CR>', desc = '[C]ompetiTest [A]dd Testcase' },
    { '<leader>ce', '<cmd>CompetiTest edit_testcase<CR>', desc = '[C]ompetiTest [E]dit Testcase' },
    { '<leader>cr', '<cmd>CompetiTest run<CR>', desc = '[C]ompetiTest [R]un' },
    { '<leader>cd', '<cmd>CompetiTest delete_testcase<CR>', desc = '[C]ompetiTest [D]elete Testcase' },
    { '<leader>cs', '<cmd>CompetiTest receive stop<CR>', desc = '[C]ompetiTest [S]top' },
  },
  init = function()
    vim.api.nvim_create_autocmd('SessionLoadPost', {
      callback = function()
        local cwd = vim.fn.getcwd()
        if vim.startswith(cwd, vim.fn.expand '~/Programming/cp') then require('lazy').load { plugins = { 'competitest.nvim' } } end
      end,
    })
  end,
  config = function()
    local cp = require 'competitest'
    cp.setup {
      compile_command = {
        cpp = {
          exec = 'g++',
          args = {
            '-std=c++17',
            '-O2',
            '-Wall',
            '-I',
            vim.fn.expand '~/pch',
            '$(FNAME)',
            '-o',
            '$(FNOEXT)',
          },
        },
        sh = { exec = 'bash', args = { '$(FNAME)' } },
        -- sh = { exec = 'chmod', args = { '+x', '$(FNAME)' } },
      },
      run_command = {
        sh = { exec = 'bash', args = { '$(FNAME)' } },
        -- sh = {
        --   exec = 'sh',
        --   args = { '-c', '"./$(FNAME)"' },
        -- },
      },
      received_problems_path = '$(HOME)/Programming/cp/$(JUDGE)/$(CONTEST)/$(PROBLEM)/main.$(FEXT)',
      received_contests_directory = '$(HOME)/Programming/cp/$(JUDGE)/$(CONTEST)',
      received_contests_problems_path = '$(PROBLEM)/main.$(FEXT)',
      received_contests_prompt_extension = false,
      received_contests_prompt_directory = false,
      received_problems_prompt_path = false,
      evaluate_template_modifiers = true,
      testcases_use_single_file = true,
      save_current_file = false,
      save_all_files = false,
      start_receiving_persistently_on_setup = true,
      maximum_time = 2000,
      template_file = '~/.config/nvim/templates/template.$(FEXT)',
      runner_ui = {
        interface = 'split',
        show_nu = false,
        viewer = {
          width = 0.8,
          height = 0.8,
        },
      },
      split_ui = {
        total_width = 0.45,
      },
    }

    local function update_competitest_winbars()
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)

        local ok, title = pcall(vim.api.nvim_buf_get_var, buf, 'competitest_title')

        local config = vim.api.nvim_win_get_config(win)

        if ok and config.relative == '' then vim.api.nvim_set_option_value('winbar', title, { scope = 'local', win = win }) end
      end
    end

    vim.api.nvim_create_autocmd({ 'BufWinEnter', 'WinNew', 'BufEnter' }, {
      callback = update_competitest_winbars,
    })
  end,
}
