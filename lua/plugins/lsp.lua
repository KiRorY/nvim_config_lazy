return {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
        opts.autoformat = false
        opts.dignostics = { float = { border = "rounded" } }
        local copilot = opts.servers and opts.servers.copilot
        if copilot then
            copilot.keys = copilot.keys or {}
            table.insert(copilot.keys, {
                "<C-l>",
                function() vim.lsp.inline_completion.get() end,
                mode = "i",
                desc = "Accept Copilot Inline Suggestion",
            })
        end
    end,
}
