
return {
    "stevearc/oil.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    lazy = false,

    opts = {
        -- Use Oil as the default file explorer
        default_file_explorer = true,

        -- Show file icons
        columns = {
            "icon",
        },

        -- Move deleted files and directories to trash
        delete_to_trash = true,

        -- Always confirm file operations
        skip_confirm_for_simple_edits = false,

        -- Show hidden files and directories
        view_options = {
            show_hidden = true,
        },

        keymaps = {
            -- Change the working directory
            ["<leader>cd"] = {
                "actions.cd",
                mode = "n",
            },

            -- Change the tab-local working directory
            ["<leader>ct"] = {
                "actions.cd",
                opts = { scope = "tab" },
                mode = "n",
            },

            -- Open a terminal in the current directory
            ["<leader>ot"] = "actions.open_terminal",

            -- Close Oil
            ["q"] = "actions.close",
        },

        -- Floating window settings
        float = {
            padding = 2,
            max_width = 90,
            max_height = 30,
            border = "rounded",
        },
    },

    keys = {
        -- Open the parent directory
        {
            "-",
            "<cmd>Oil<CR>",
            desc = "Open parent directory",
        },

        -- Open Oil in a floating window
        {
            "<leader>e",
            "<cmd>Oil --float<CR>",
            desc = "Open Oil (float)",
        },

        -- Open the current working directory
        {
            "<leader>oe",
            function()
                require("oil").open(vim.fn.getcwd())
            end,
            desc = "Open Oil at cwd",
        },
    },
}
