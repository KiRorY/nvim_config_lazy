return {
    "folke/sidekick.nvim",
    cmd = "Sidekick",
    event = "VeryLazy",
    opts = {
        nes = { enabled = true },
        cli = {
            win = { keys = { hide_ctrl_dot = false } },
            tools = {
                antigravity = { cmd = { "agy" } },
            },
        },
    },
    keys = {
        {
            "<leader>aN",
            function() require("sidekick").nes_jump_or_apply() end,
            desc = "Sidekick: Jump to or apply next edit",
        },
        {
            "<C-.>",
            function() require("sidekick.cli").focus({ filter = { installed = true } }) end,
            mode = { "n", "t" },
            desc = "Sidekick: Switch focus",
        },
        {
            "<leader>aa",
            function() require("sidekick.cli").toggle({ filter = { installed = true } }) end,
            desc = "Sidekick: Toggle sidebar",
        },
        {
            "<leader>as",
            function() require("sidekick.cli").select({ filter = { installed = true } }) end,
            desc = "Sidekick: Choose agent",
        },
        {
            "<leader>at",
            function() require("sidekick.cli").send({ msg = "{this}", filter = { installed = true } }) end,
            mode = { "n", "x" },
            desc = "Sidekick: Add current location or selection to prompt",
        },
    },
}
