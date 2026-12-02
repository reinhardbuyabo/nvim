-- lua/plugins/al.lua
return {
	{
		"drs76/ALNvim",
		lazy = false, -- load at startup, like { load = true }
		config = function()
			local function map(key, fn, desc)
				vim.keymap.set({ "i", "s" }, key, function()
					local ls = require("luasnip")
					fn(ls)
				end, { silent = true, desc = desc })
			end

			map("<C-l>", function(ls)
				if ls.expand_or_locally_jumpable() then
					ls.expand_or_jump()
				end
			end, "Snippet: next field")

			map("<C-k>", function(ls)
				if ls.locally_jumpable(-1) then
					ls.jump(-1)
				end
			end, "Snippet: previous field")

			map("<M-n>", function(ls)
				if ls.choice_active() then
					ls.change_choice(1)
				end
			end, "Snippet: next choice")

			map("<M-p>", function(ls)
				if ls.choice_active() then
					ls.change_choice(-1)
				end
			end, "Snippet: previous choice")

			map("<M-c>", function(ls)
				if ls.choice_active() then
					require("luasnip.extras.select_choice")()
				end
			end, "Snippet: pick from list")

			local ls = require("luasnip")

			local function snip(trigger, body)
				return ls.parser.parse_snippet(trigger, body)
			end

			ls.add_snippets("al", {
				snip(
					"mypagelist",
					[[
                    page ${1:Id} ${2:MyListPage}
                    {
                        PageType = List;
                        ApplicationArea = All;
                        UsageCategory = Lists;
                        SourceTable = ${3:TableName};

                        layout
                        {
                            area(Content)
                            {
                                repeater(${4:GroupName})
                                {
                                    field(${5:Name}; Rec.${6:FieldName})
                                    {
                                    }
                                }
                            }
                        }
                    }
                    $0]]
				),

				snip(
					"mypagecard",
					[[
                    page ${1:Id} ${2:MyCardPage}
                    {
                        PageType = Card;
                        ApplicationArea = All;
                        SourceTable = ${3:TableName};

                        layout
                        {
                            area(Content)
                            {
                                group(${4:General})
                                {
                                    field(${5:Name}; Rec.${6:FieldName})
                                    {
                                    }
                                }
                            }
                        }
                    }
                    $0]]
				),
			}, { key = "my_al_pages" })

			require("al").setup({
				experimental_lsp = true, -- use `al launchlspserver`
				colorscheme = false, -- keep your own theme
				auto_mcp = false, -- don't write an MCP entry on attach
				organise_dirs = {}, -- intended to stop files moving on save
			})
		end,
	},
}
