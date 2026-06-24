return {
  {
    -- Use Neovim 0.12's built-in treesitter install (requires git + cc, not tree-sitter CLI)
    name = "treesitter-parsers",
    dir = vim.fn.stdpath("config"),
    lazy = false,
    build = function()
      vim.treesitter.install.install({
        "arduino", "awk", "bash", "cpp", "css", "csv", "diff", "dockerfile",
        "fish", "git_config", "git_rebase", "gitattributes", "gitcommit",
        "gitignore", "go", "gomod", "gosum", "gowork", "graphql", "hcl",
        "html", "http", "ini", "javascript", "typescript", "tsx", "jq",
        "json", "lua", "make", "markdown", "markdown_inline", "mermaid",
        "python", "query", "regex", "ruby", "scss", "sql", "ssh_config",
        "templ", "terraform", "toml", "vhs", "vim", "vimdoc", "yaml", "zig",
      })
    end,
  },

  {
    "wansmer/treesj",
    opts = {},
    keys = {
      {
        "<leader>gS",
        function()
          require("treesj").toggle()
        end,
        desc = "Toggle split/join",
      },
    },
  },

  {
    "windwp/nvim-autopairs",
    opts = {
      check_ts = true,
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "│" },
      exclude = { filetypes = { "help" } },
      scope = { enabled = false },
    },
  },

  {
    "windwp/nvim-ts-autotag",
    opts = {},
  },

  {
    "kylechui/nvim-surround",
    opts = {},
  },

  {
    "folke/todo-comments.nvim",
    opts = {},
  },

  {
    "folke/ts-comments.nvim",
    opts = {
      lang = {
        gomod = "// %s",
        gowork = "// %s",
      },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter-context",
    enabled = false, -- crashes on Neovim 0.12 (nvim-treesitter issues #8618/#8636)
    opts = {
      multiline_threshold = 1,
    },
  },

  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    keys = {
      { "<c-space>", desc = "Increment Selection" },
      { "<bs>",      desc = "Decrement Selection", mode = "x" },
    },
    config = function()
      -- Incremental selection via native Neovim 0.12 treesitter
      vim.keymap.set("n", "<C-space>", function()
        vim.treesitter.incremental_selection.init_selection()
      end)
      vim.keymap.set("x", "<C-space>", function()
        vim.treesitter.incremental_selection.node_incremental()
      end)
      vim.keymap.set("x", "<bs>", function()
        vim.treesitter.incremental_selection.node_decremental()
      end)

      require("nvim-treesitter-textobjects").setup({
        textobjects = {
          lookahead = true,
          swap = {
            enable = true,
            swap_next = {
              ["<leader>a"] = "@parameter.inner",
            },
            swap_previous = {
              ["<leader>A"] = "@parameter.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = "@function.inner",
              ["]c"] = "@class.inner",
              ["]a"] = "@parameter.inner",
            },
            goto_next_end = {
              ["]F"] = "@function.inner",
              ["]C"] = "@class.inner",
              ["]A"] = "@parameter.inner",
            },
            goto_previous_start = {
              ["[f"] = "@function.inner",
              ["[c"] = "@class.inner",
              ["[a"] = "@parameter.inner",
            },
            goto_previous_end = {
              ["[F"] = "@function.inner",
              ["[C"] = "@class.inner",
              ["[A"] = "@parameter.inner",
            },
          },
          select = {
            enable = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",

              ["ac"] = "@conditional.outer",
              ["ic"] = "@conditional.inner",

              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",

              ["av"] = "@variable.outer",
              ["iv"] = "@variable.inner",
            },
          },
        },
      })
    end,
  },
}
