-- GNU Smalltalk (*.st, filetype "st" from the bundled runtime).
-- No LSP/treesitter support exists for Smalltalk; this wires up the
-- native "gst" compiler: comments, indentation and quickfix errors.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "st",
	callback = function()
		-- Smalltalk comments are quoted: "like this"
		vim.bo.commentstring = '"%s"'

		-- kernel sources indent method bodies with tabs
		vim.bo.tabstop = 4
		vim.bo.shiftwidth = 4
		vim.bo.expandtab = false

		-- :make compiles/runs the file; gst prints "file.st:line: message"
		vim.bo.makeprg = "gst -q %"
		vim.bo.errorformat = "%f:%l: %m"

		-- run the file in a terminal split
		vim.keymap.set("n", "<leader>rr", function()
			vim.cmd("split | terminal gst %")
		end, { buffer = true, desc = "run with gst" })

		-- interactive gst REPL in a terminal split
		vim.keymap.set("n", "<leader>rt", function()
			vim.cmd("split | terminal gst")
		end, { buffer = true, desc = "gst REPL" })
	end,
})
