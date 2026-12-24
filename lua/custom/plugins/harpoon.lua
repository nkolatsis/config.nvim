return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },

    -- Harpoon2 options (menu width + autosave on menu toggle)
    opts = {
      menu = {
        width = vim.api.nvim_win_get_width(0) - 4,
      },
      settings = {
        save_on_toggle = true,
      },
    },

    config = function(_, opts)
      local harpoon = require("harpoon")
      harpoon:setup(opts)

      -- Keymaps (picked to avoid your existing <leader>h group in which-key)
      vim.keymap.set("n", "<leader>ma", function() harpoon:list():add() end, { desc = "Harpoon: add file" })
      vim.keymap.set("n", "<leader>mm", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
        { desc = "Harpoon: menu" })

      vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end, { desc = "Harpoon: file 1" })
      vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end, { desc = "Harpoon: file 2" })
      vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end, { desc = "Harpoon: file 3" })
      vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end, { desc = "Harpoon: file 4" })
      vim.keymap.set("n", "<leader>5", function() harpoon:list():select(5) end, { desc = "Harpoon: file 5" })
      vim.keymap.set("n", "<leader>6", function() harpoon:list():select(6) end, { desc = "Harpoon: file 6" })
      vim.keymap.set("n", "<leader>7", function() harpoon:list():select(7) end, { desc = "Harpoon: file 7" })
      vim.keymap.set("n", "<leader>8", function() harpoon:list():select(8) end, { desc = "Harpoon: file 8" })

      -- Optional: cycle like tabs
      vim.keymap.set("n", "<C-n>", function() harpoon:list():next() end, { desc = "Harpoon: next" })
      vim.keymap.set("n", "<C-p>", function() harpoon:list():prev() end, { desc = "Harpoon: prev" })

      -- Optional: Telescope integration (if you want it)
      pcall(function()
        require("telescope").load_extension("harpoon")
      end)
    end,
  },
}
