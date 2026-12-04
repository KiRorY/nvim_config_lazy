return {
    "iamcco/markdown-preview.nvim",
    init = function()
        local launcher = vim.fn.stdpath("config") .. "/scripts/markdown-webview.sh"
        _G.MarkdownPreviewWebView = function(url)
            vim.system({ "/bin/sh", launcher, url }, { text = true }, function(result)
                if result.code ~= 0 then
                    vim.schedule(function()
                        vim.notify("Markdown WebView: " .. (result.stderr or "Failed to launch"), vim.log.levels.ERROR)
                    end)
                end
            end)
        end
        -- The preview server uses nvim_call_function, which needs a Vimscript wrapper.
        vim.cmd([[
            function! NvimMarkdownPreviewWebView(url) abort
                call v:lua.MarkdownPreviewWebView(a:url)
            endfunction
        ]])
        vim.g.mkdp_browserfunc = "NvimMarkdownPreviewWebView"
    end,
}
