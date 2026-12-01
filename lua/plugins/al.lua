-- lua/plugins/al.lua
return {
    {
        "drs76/ALNvim",
        lazy = false, -- load at startup, like { load = true }
        config = function()
            require("al").setup({
                experimental_lsp = true, -- use `al launchlspserver`
                colorscheme = false,     -- keep your own theme
                auto_mcp = false,        -- don't write an MCP entry on attach
                organise_dirs = {},      -- intended to stop files moving on save
            })
        end,
    },
}
