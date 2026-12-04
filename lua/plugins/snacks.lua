return {
    "folke/snacks.nvim",
    keys = {
        { "<leader>e", "<leader>fE", desc = "Explorer Snacks (cwd)", remap = true },
    },
    opts = function(_, opts)
        local preset = opts.dashboard.preset
        for _, item in ipairs(preset.keys) do
            if item.key == "c" then
                item.action = function()
                    local config_dir = vim.fn.stdpath("config")
                    vim.cmd.tcd(config_dir)
                    Snacks.dashboard.pick("files", { cwd = config_dir })
                end
                break
            end
        end

        preset.header = [[
    █████   ██████████████████                    █████ █████
  ░░███   ███░░░░░░███░░░░░███                  ░░███ ░░███
   ░███  ███  ████░███    ░███   ██████  ████████░░███ ███
  ░███████  ░░███░██████████   ███░░███░░███░░███░░█████
 ░███░░███  ░███░███░░░░░███ ░███ ░███ ░███ ░░░  ░░███
 ░███ ░░███ ░███░███    ░███ ░███ ░███ ░███       ░███
 █████ ░░████████████   █████░░██████  █████      █████
░░░░░   ░░░░░░░░░░░░   ░░░░░  ░░░░░░  ░░░░░      ░░░░░
]]
        return vim.tbl_deep_extend("force", opts, {
            terminal = {
                win = {
                    position = "float",
                    border = "rounded",
                },
            },
            explorer = {
                trash = true,
            },
        })
    end,
}
