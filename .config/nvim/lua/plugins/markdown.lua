return {
	-- {
	-- 	"obsidian-nvim/obsidian.nvim",
	-- 	version = "*", -- recommended, use latest release instead of latest commit
	-- 	lazy = true,
	-- 	ft = "markdown",
	-- 	dependencies = {
	-- 		"nvim-lua/plenary.nvim",
	-- 	},
	-- 	---@module 'obsidian'
	-- 	---@type obsidian.config
	-- 	opts = {
	-- 		legacy_commands = false, -- this will be removed in the next major release
	-- 		workspaces = {
	-- 			{
	-- 				name = "vault",
	-- 				path = "~/muistiinpanot/zettelkasten-md/",
	-- 			},
	-- 			{
	-- 				name = "todo",
	-- 				path = "~/muistiinpanot/gtd",
	-- 			},
	-- 		},
	-- 		note_path_func = function(spec)
	-- 			local date = os.date("%Y-%m-%d--%H-%M")
	-- 			local name = date .. ".md"
	-- 			return name
	-- 		end,
	-- 		templates = {
	-- 			folder = "assets/obs-templates/",
	-- 			date_format = "%Y-%m-%dT%H:%M:%S%z",
	-- 			time_format = "%H:%M",
	-- 		},
	-- 		note = {
	-- 			template = "note-template.md",
	-- 		},
	-- 		checkbox = {
	-- 			enabled = true,
	-- 			create_new = true,
	-- 			order = { " ", "x", ">", "~", "!" },
	-- 		},
	-- 	},
	-- 	keys = {
	-- 		{
	-- 			"<localleader>ou",
	-- 			function()
	-- 				local note = require("obsidian.api").current_note(0)
	-- 				if note and note.metadata and note.metadata.updated then
	-- 					--
	-- 					local date = os.date("%Y-%m-%dT%H:%M:%S%z")
	-- 					note.metadata.updated = date
	-- 					note:update_frontmatter(note.bufnr)
	-- 					-- Save changes
	-- 					-- vim.api.nvim_buf_call(note.bufnr, function() vim.cmd("write") end)
	-- 				else
	-- 					vim.print("Current buffer does not contain obsidian note.")
	-- 				end
	-- 			end,
	-- 			desc = "Update obsidian note timestamp",
	-- 		},
	-- 		{
	-- 			"<localleader>on",
	-- 			function()
	-- 				vim.ui.input({ prompt = "Enter note name: " }, function(user_input)
	-- 					-- Cancelled input
	-- 					if not user_input or user_input == "" then
	-- 						return
	-- 					end
	--
	-- 					local template = "note-template.md"
	-- 					require("obsidian.actions").new_from_template(user_input, template, function(note)
	-- 						note:open({ sync = true })
	-- 					end)
	--
	-- 					-- Set cursor to after metadata
	-- 					vim.api.nvim_win_set_cursor(0, { 17, 0 })
	-- 				end)
	-- 			end,
	-- 			desc = "Create new note from template",
	-- 		},
	-- 		{
	-- 			"<localleader>os",
	-- 			":Obsidian search<cr>",
	-- 			desc = "Search for notes",
	-- 		},
	-- 		{
	-- 			"<localleader><Tab>",
	-- 			function()
	-- 				require("obsidian.actions").nav_link("next")
	-- 			end,
	-- 			desc = "Go to next link",
	-- 		},
	-- 		{
	-- 			"<localleader><S-Tab>",
	-- 			function()
	-- 				require("obsidian.actions").nav_link("prev")
	-- 			end,
	-- 			desc = "Go to previous link",
	-- 		},
	-- 		{
	-- 			"<localleader>ot",
	-- 			":Obsidian tags<cr>",
	-- 			desc = "Obsidian tags",
	-- 		},
	-- 		-- {
	-- 		-- 	"<localleader>os",
	-- 		-- 	":Telescope live_grep<cr>title: ",
	-- 		-- 	desc = "Search for files"
	-- 		-- },
	-- 	},
	-- },
	{
		dir = "~/git/omat/zk-tool",
		-- url = "git@github.com:nuhakala/zk-tool.git",
		dependencies = { "nvim-telescope/telescope.nvim" },
		build = "cargo install --path .", -- Warning: installs the binary into path
		-- Only load when nvim is opened inside the notes directory
		cond = function()
			local notes_dir = vim.fn.expand("~/muistiinpanot/zettelkasten-md")
			local cwd = vim.fn.getcwd()
			return cwd == notes_dir or cwd:find(notes_dir, 1, true) == 1
		end,
		keys = {
			{ "<leader>zs", "<cmd>ZkSearchTitle<cr>", desc = "Search notes" },
			{ "<leader>zt", "<cmd>ZkSearchTags<cr>", desc = "Search tags" },
			{ "<leader>zu", "<cmd>ZkUpdateTimestamp<cr>", desc = "Update timestamp" },
			{ "<leader>zn", "<cmd>ZkNewNote<cr>", desc = "Create new note" },
		},
		config = function()
			require("zk-notes").setup({
				notes_dir = "~/muistiinpanot/zettelkasten-md",
			})
		end,
	},
}
