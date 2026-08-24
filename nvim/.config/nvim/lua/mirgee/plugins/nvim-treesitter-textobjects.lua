local select_maps = {
  { "a=", "@assignment.outer", "Select outer part of an assignment" },
  { "i=", "@assignment.inner", "Select inner part of an assignment" },
  { "l=", "@assignment.lhs", "Select left hand side of an assignment" },
  { "r=", "@assignment.rhs", "Select right hand side of an assignment" },
  { "aa", "@parameter.outer", "Select outer part of a parameter/argument" },
  { "ia", "@parameter.inner", "Select inner part of a parameter/argument" },
  { "ai", "@conditional.outer", "Select outer part of a conditional" },
  { "ii", "@conditional.inner", "Select inner part of a conditional" },
  { "al", "@loop.outer", "Select outer part of a loop" },
  { "il", "@loop.inner", "Select inner part of a loop" },
  { "af", "@call.outer", "Select outer part of a function call" },
  { "if", "@call.inner", "Select inner part of a function call" },
  { "am", "@function.outer", "Select outer part of a method/function definition" },
  { "im", "@function.inner", "Select inner part of a method/function definition" },
  { "ac", "@class.outer", "Select outer part of a class" },
  { "ic", "@class.inner", "Select inner part of a class" },
}

local move_maps = {
  { "f", "@call.outer", "function call" },
  { "m", "@function.outer", "method/function definition" },
  { "c", "@class.outer", "class" },
  { "i", "@conditional.outer", "conditional" },
  { "l", "@loop.outer", "loop" },
  { "a", "@parameter.outer", "parameter/argument" },
  { "s", "@scope", "scope", "locals" },
  { "z", "@fold", "fold", "folds" },
}

return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  dependencies = {
    "nvim-treesitter/nvim-treesitter"
  },
  branch = "main",
  config = function()
    require("nvim-treesitter-textobjects").setup({
      select = { lookahead = true },
      move = { set_jumps = true },
    })

    local select = require("nvim-treesitter-textobjects.select")
    local swap = require("nvim-treesitter-textobjects.swap")
    local move = require("nvim-treesitter-textobjects.move")

    for _, spec in ipairs(select_maps) do
      vim.keymap.set({ "x", "o" }, spec[1], function()
        select.select_textobject(spec[2])
      end, { desc = spec[3] })
    end

    for _, spec in ipairs(move_maps) do
      vim.keymap.set({ "n", "x", "o" }, "]" .. spec[1], function()
        move.goto_next_start(spec[2], spec[4])
      end, { desc = "Next " .. spec[3] .. " start" })
      vim.keymap.set({ "n", "x", "o" }, "]" .. spec[1]:upper(), function()
        move.goto_next_end(spec[2], spec[4])
      end, { desc = "Next " .. spec[3] .. " end" })
      vim.keymap.set({ "n", "x", "o" }, "[" .. spec[1], function()
        move.goto_previous_start(spec[2], spec[4])
      end, { desc = "Previous " .. spec[3] .. " start" })
      vim.keymap.set({ "n", "x", "o" }, "[" .. spec[1]:upper(), function()
        move.goto_previous_end(spec[2], spec[4])
      end, { desc = "Previous " .. spec[3] .. " end" })
    end

    vim.keymap.set("n", "<leader>na", function()
      swap.swap_next("@parameter.inner")
    end, { desc = "Swap parameters/argument with next" })
    vim.keymap.set("n", "<leader>nm", function()
      swap.swap_next("@function.outer")
    end, { desc = "Swap function with next" })
    vim.keymap.set("n", "<leader>pa", function()
      swap.swap_previous("@parameter.inner")
    end, { desc = "Swap parameters/argument with prev" })
    vim.keymap.set("n", "<leader>pm", function()
      swap.swap_previous("@function.outer")
    end, { desc = "Swap function with previous" })

    local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")

    vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move)
    vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite)

    vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
    vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
    vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
    vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })
  end,
}
