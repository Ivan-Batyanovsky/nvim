return {
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                win = {
                    input = {
                        keys = {
                            ["<a-c>"] = {
                                "toggle_cwd",
                                mode = { "n", "i" },
                            },
                            ["<a-n>"] = { "list_down", mode = { "i", "n" } },
                            ["<a-p>"] = { "list_up", mode = { "i", "n" } },
                            ["<a-d>"] = { "preview_scroll_down", mode = { "i", "n" } },
                            ["<a-u>"] = { "preview_scroll_up", mode = { "i", "n" } },
                            ["<a-t>"] = { "toggle_preview", mode = { "i", "n" } },
                        },
                    },
                },
                actions = {
                    ---@param p snacks.Picker
                    toggle_cwd = function(p)
                        local root = LazyVim.root({ buf = p.input.filter.current_buf, normalize = true })
                        local cwd = vim.fs.normalize((vim.uv or vim.loop).cwd() or ".")
                        local current = p:cwd()
                        p:set_cwd(current == root and cwd or root)
                        p:find()
                    end,
                },
            },
        },
        -- stylua: ignore
        keys = {
            { "<leader>ff", false },
            { "<leader>fF", false },
            { "<leader>fe", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
            { "<leader>fE", LazyVim.pick("files", { root = false }), desc = "Find Files (cwd)" },
            { "<leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
        },
    },
}
