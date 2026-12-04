return {
    {
        "idossha/matlab.nvim",
        ft = "matlab",
        opts = {
            -- Prefer PATH; otherwise use the MATLAB installation on this Mac.
            executable = vim.fn.executable("matlab") == 1 and "matlab"
                or "/Applications/MATLAB_R2025a.app/bin/matlab",
            auto_start = false, -- Start explicitly with :MatlabStartServer.
            panel_size = 35,
            panel_size_type = "percentage",
            tmux_pane_direction = "right",
            tmux_pane_focus = false,
            default_mappings = true,
            minimal_notifications = true,
            suppress_editor_on_breakpoint = true,
        },
        config = function(_, opts)
            local matlab = require("matlab")
            matlab.setup(opts)

            -- Upstream checks tmux before auto_start, even when it is disabled.
            if not opts.auto_start then
                vim.api.nvim_clear_autocmds({ group = "matlab_nvim", event = "FileType" })
            end
            -- Only stop a console that this Neovim instance actually started.
            vim.api.nvim_clear_autocmds({ group = "matlab_nvim", event = "VimLeave" })
            vim.api.nvim_create_autocmd("VimLeave", {
                group = "matlab_nvim",
                callback = function()
                    if matlab.tmux.server_pane then
                        matlab.tmux.stop_server()
                    end
                end,
            })
        end,
    },
    {
        "folke/which-key.nvim",
        init = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "matlab",
                callback = function(event)
                    require("which-key").add({
                        { "<leader>m", group = "MATLAB", buffer = event.buf },
                        { "<leader>md", group = "Debug", buffer = event.buf },
                    })
                end,
            })
        end,
    },
}
