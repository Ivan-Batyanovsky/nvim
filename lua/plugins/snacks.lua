return {
    {
        "folke/snacks.nvim",
        keys = {
            { "<leader>fe", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
            { "<leader>fE", LazyVim.pick("files", { root = false }), desc = "Find Files (cwd)" },
        },
    },
}
