-- Disable hard breaks at textwidth boundary
vim.opt.formatoptions:remove("t")
-- Show soft-wrapped text with extra indent of 2 spaces
vim.opt.breakindentopt = { "shift:2" }
vim.opt.showbreak = "->"

local word_wrap_opts_namespace = function(global)
	return global and vim.o or vim.wo
end

local set_word_wrap = function(enabled, global)
	local opts_namespace = word_wrap_opts_namespace(global)
	opts_namespace.breakindent = enabled
	opts_namespace.linebreak = enabled
	opts_namespace.wrap = enabled
end

local toggle_word_wrap = function(global)
	set_word_wrap(not word_wrap_opts_namespace(global).wrap, global)
end

set_word_wrap(false, true)
command("DisableWordWrap", bind_fuse(set_word_wrap, false), { nargs = 0 })
command("EnableWordWrap", bind_fuse(set_word_wrap, true), { nargs = 0 })
noremap("n", "<Leader><Tab>", bind_fuse(toggle_word_wrap, false))
noremap("n", "<Leader><S-Tab>", bind_fuse(toggle_word_wrap, true))

-- Default max document width

-- TODO: only do this once?
vim.opt.colorcolumn = "+1"
vim.opt.formatoptions:remove("l")
vim.opt.formatoptions:append("t")
vim.opt.textwidth = 100

local set_row_limit = function(textwidth)
	vim.bo.textwidth = textwidth
end

command("SetRowLimit", function(opts)
	set_row_limit(tonumber(opts.args))
end, { nargs = 1 })

return {}
