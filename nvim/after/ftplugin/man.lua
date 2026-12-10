-- Sections start at column 0, so ^ is enough. Names differ between linux and
-- macOS (RETURN VALUE vs VALUES, EXAMPLE vs EXAMPLES), hence the prefixes
local function goto_section(pat, flags)
	return function()
		vim.fn.search("^" .. pat, flags or "w")
		vim.cmd("normal! zt")
	end
end

local map = function(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { buf = 0, desc = desc })
end
map("<localleader>r", goto_section("RETURN"), "Return values")
map("<localleader>e", goto_section("EXAMPLE"), "Examples")
map("]]", goto_section([[\S]], "W"), "Next section")
map("[[", goto_section([[\S]], "bW"), "Prev section")

-- Same page, other man section (printf(1) <-> printf(3)). 3,, jumps straight to
-- section 3. Goes through :tag so <C-t> brings you back, like K does
map("<localleader><localleader>", function()
	-- <leader>pm without a count opens man://printf, no section in the name
	local bufname = vim.api.nvim_buf_get_name(0)
	local name, cur = bufname:match("^man://(.-)%((.-)%)$")
	name = name or bufname:match("^man://(.+)$")
	if not name then
		return vim.notify("Not a man:// buffer", vim.log.levels.WARN)
	end
	if vim.v.count > 0 then
		return vim.cmd.tag(("%s(%d)"):format(name, vim.v.count))
	end
	local sects = {}
	for _, ref in ipairs(vim.fn.getcompletion("Man " .. name .. "(", "cmdline")) do
		local sect = ref:match("^" .. vim.pesc(name) .. "%((.-)%)$")
		if sect and sect ~= cur then
			table.insert(sects, sect)
		end
	end
	if #sects == 0 then
		return vim.notify("No other section for " .. name)
	end
	vim.ui.select(sects, { prompt = name .. "(" .. (cur or "?") .. ") ->" }, function(sect)
		if sect then
			vim.cmd.tag(("%s(%s)"):format(name, sect))
		end
	end)
end, "Other man section")
