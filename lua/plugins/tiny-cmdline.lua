local function enable_ui2()
	require("vim._core.ui2").enable({})
end

return {
	"rachartier/tiny-cmdline.nvim",
	init = function()
		vim.o.cmdheight = 0

		if #vim.api.nvim_list_uis() > 0 then
			enable_ui2()
		else
			vim.api.nvim_create_autocmd("UIEnter", {
				once = true,
				callback = enable_ui2,
			})
		end
	end,
	config = function()
		local tiny_cmdline = require("tiny-cmdline")
		tiny_cmdline.setup({
			width = { value = "70%" },
			on_reposition = tiny_cmdline.adapters.blink,
		})
	end,
}
