vim.pack.add({
	{ src = "https://github.com/ibhagwan/fzf-lua" },
})

local fzf = require("fzf-lua")

fzf.setup({
	winopts = {
		-- Same size as my telescope layout. Prompt on top + best match first is fzf-lua's default.
		width = 0.92,
		height = 0.88,
		preview = {
			layout = "horizontal",
			horizontal = "right:55%",
		},
		on_create = function()
			-- fzf runs in a terminal buffer: my global `jk` (exit terminal mode) would make
			-- every j typed in the prompt wait for a k
			vim.keymap.set("t", "j", "j", { buf = 0, nowait = true })
		end,
	},
	-- code actions, z=, :browse oldfiles... was telescope-ui-select
	ui_select = {},
	actions = {
		files = {
			true,
			-- Like telescope
			["ctrl-q"] = { fn = fzf.actions.file_sel_to_qf, prefix = "select-all" },
		},
	},
})
nmap("<leader><leader>", "<cmd>FzfLua files<cr>", { desc = "Find file" })
nmap("<leader>ff", "<cmd>FzfLua files no_ignore=true<cr>", { desc = "Find all files" })

nmap("<leader>,", "<cmd>FzfLua buffers<cr>", { desc = "Switch buffer" })
nmap("<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })

nmap("<leader>fg", "<cmd>FzfLua git_status<cr>", { desc = "Git files" })
nmap("<leader>gj", "<cmd>FzfLua git_branches<cr>", { desc = "Branches" })

nmap("<leader>hf", "<cmd>FzfLua helptags<cr>", { desc = "Help tags" })
nmap("<leader>hk", "<cmd>FzfLua keymaps<cr>", { desc = "Describe key" })

nmap("<leader>ss", "<cmd>FzfLua blines<cr>", { desc = "Search buffer" })

nmap("<leader>sp", "<cmd>FzfLua live_grep<cr>", { desc = "Ripgrep" })
-- To deal with AI slop documentations :(
nmap("<leader>sP", function()
	fzf.live_grep({ rg_opts = "--glob '!*.md' " .. fzf.defaults.grep.rg_opts })
end, { desc = "Ripgrep no markdown" })

nmap("<leader>sd", "<cmd>FzfLua diagnostics_workspace<cr>", { desc = "Search diagnostics" })
nmap("<leader>si", "<cmd>FzfLua lsp_document_symbols<cr>", { desc = "Document symbols" })
nmap("<leader>sI", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", { desc = "Workspace symbols" })
