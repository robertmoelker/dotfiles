return {
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local harpoon = require("harpoon")

			local function repo_root()
				local path = vim.api.nvim_buf_get_name(0)
				local dir = path ~= "" and vim.fs.dirname(path) or vim.loop.cwd()
				local git = vim.fs.find(".git", { path = dir, upward = true })[1]

				return git and vim.fs.dirname(git) or vim.loop.cwd()
			end

			local function is_absolute(path)
				return path:sub(1, 1) == "/" or path:match("^%a:[/\\]") ~= nil
			end

			local function absolute_path(path)
				if path == "" then
					return path
				end

				if is_absolute(path) or path:sub(1, 1) == "~" then
					return vim.fs.normalize(vim.fn.fnamemodify(path, ":p"))
				end

				return vim.fs.normalize(repo_root() .. "/" .. path)
			end

			local function display_path(path)
				local root = vim.fs.normalize(repo_root())
				local normalized = vim.fs.normalize(path)
				local prefix = root .. "/"

				if normalized:sub(1, #prefix) == prefix then
					return normalized:sub(#prefix + 1)
				end

				return vim.fn.fnamemodify(normalized, ":~")
			end

			harpoon:setup({
				settings = {
					key = repo_root,
				},
				default = {
					display = function(list_item)
						return display_path(list_item.value)
					end,
					create_list_item = function(_, item)
						local path = absolute_path(item or vim.api.nvim_buf_get_name(0))
						local bufnr = vim.fn.bufnr(path, false)
						local pos = { 1, 0 }

						if bufnr ~= -1 then
							pos = vim.api.nvim_win_get_cursor(0)
						end

						return {
							value = path,
							context = {
								row = pos[1],
								col = pos[2],
							},
						}
					end,
					BufLeave = function(arg, list)
						local path = absolute_path(vim.api.nvim_buf_get_name(arg.buf))
						local item = list:get_by_value(path)

						if item then
							local pos = vim.api.nvim_win_get_cursor(0)

							item.context.row = pos[1]
							item.context.col = pos[2]
						end
					end,
				},
			})

			vim.keymap.set("n", "<leader>ht", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end, { desc = "Toggle Harpoon" })

			vim.keymap.set("n", "<leader>ha", function()
				harpoon:list():add()
			end, { desc = "Add to Harpoon" })

			vim.keymap.set("n", "<C-h>", function()
				harpoon:list():select(1)
			end)

			vim.keymap.set("n", "<C-j>", function()
				harpoon:list():select(2)
			end)

			vim.keymap.set("n", "<C-k>", function()
				harpoon:list():select(3)
			end)

			vim.keymap.set("n", "<C-l>", function()
				harpoon:list():select(4)
			end)
		end,
	},
}
