return {
    {
        "zbirenbaum/copilot.lua",
        cond = false, -- LazyVim's native Copilot LSP now serves inline completion and NES.
        cmd = "Copilot",
        event = "InsertEnter",
        opts = {
            suggestion = {
                enabled = true,
                auto_trigger = true,
                hide_during_completion = true,
                keymap = {
                    accept = "<M-l>",
                    accept_word = "<M-w>",
                    accept_line = "<M-j>",
                    next = "<M-]>",
                    prev = "<M-[>",
                    dismiss = "<C-]>",
                },
            },
            panel = { enabled = false },
            filetypes = {
                markdown = false,
                help = true,
                Avante = false,
                AvanteInput = false,
                AvanteSelectedFiles = false,
                AvanteSelectedCode = false,
                AvanteTodos = false,
                codecompanion = false,
            },
            -- Use the server's default completion model; chat model names may be invalid here.
            copilot_model = "",
        },
        init = function()
            local group = vim.api.nvim_create_augroup("copilot_blink_visibility", { clear = true })
            vim.api.nvim_create_autocmd("User", {
                group = group,
                pattern = "BlinkCmpMenuOpen",
                callback = function()
                    vim.b.copilot_suggestion_hidden = true
                end,
            })
            vim.api.nvim_create_autocmd("User", {
                group = group,
                pattern = "BlinkCmpMenuClose",
                callback = function()
                    vim.b.copilot_suggestion_hidden = false
                end,
            })
        end,
    },
}
