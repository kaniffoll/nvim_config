local function enable_ui2()
	require("vim._core.ui2").enable({})
end

return {
	"rachartier/tiny-cmdline.nvim",
	init = function()
		vim.o.cmdheight = 0
		vim.g.tiny_cmdline = {
			width = { value = "70%" },
		}

		if #vim.api.nvim_list_uis() > 0 then
			enable_ui2()
		else
			vim.api.nvim_create_autocmd("UIEnter", {
				once = true,
				callback = enable_ui2,
			})
		end
	end,
}
