return {
  'kawre/leetcode.nvim',
  build = ':TSUpdate html',
  dependencies = {
    'nvim-telescope/telescope.nvim',
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',

    -- optional but recommended
    'nvim-treesitter/nvim-treesitter',
    'rcarriga/nvim-notify',
    'nvim-tree/nvim-web-devicons',
  },
  opts = {
    -- === Required ===
    lang = 'python3', -- your preferred language -- auto rotate (or randomise) this by day of the week: python, bash, perl, java, c?, lua

    -- === Optional (defaults shown) ===
    --cn = false,                  -- use leetcode.cn instead of .com
    directory = vim.fn.stdpath 'data' .. '/leetcode/',

    -- Logging in
    injector = {}, -- inject code before/after submissions

    -- Cache
    cache = {
      update_interval = 60 * 60 * 24 * 7, -- 7 days
    },

    -- Console / test running
    console = {
      open_on_runcode = true,
      dir = 'row', -- "row" or "col"
      size = { width = '90%', height = '75%' },
      result = { size = '60%' },
      testcase = { virt_text = true, size = '40%' },
    },

    -- Description panel
    description = {
      position = 'left', -- "left" or "right"
      width = '40%',
      show_stats = true,
    },

    -- Hooks
    hooks = {
      ['enter'] = {},
      ['question_enter'] = {},
      ['leave'] = {},
    },

    -- Keys
    keys = {
      toggle = { 'q' },
      confirm = { '<CR>' },
      reset_testcases = 'r',
      use_testcase = 'U',
      focus_testcases = 'H',
      focus_result = 'L',
    },

    -- Image support (requires 3rd/image.nvim)
    image_support = false,
  },
}
