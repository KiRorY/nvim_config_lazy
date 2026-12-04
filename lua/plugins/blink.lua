return {
    {
        "Saghen/blink.cmp",
        dependencies = {
            {
                "Kaiser-Yang/blink-cmp-avante",
                cond = function() return vim.g.avante_enabled == true end,
            },
        },
        opts = {
            sources = {
                default = function()
                    local sources = { "lsp", "path", "buffer" }
                    if vim.g.avante_enabled == true then
                        table.insert(sources, 1, "avante")
                    end
                    return sources
                end,
                providers = vim.g.avante_enabled == true and {
                    avante = {
                        module = "blink-cmp-avante",
                        name = "Avante",
                    },
                } or nil,
            },
            keymap = {
                ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
            },
            completion = {
                list = {
                    selection = {
                        auto_insert = true,
                    },
                },
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 200,
                    window = {
                        border = "rounded",
                    },
                },
                menu = {
                    border = "rounded",
                    draw = { gap = 2 },
                },
            },
        },
    },
}
