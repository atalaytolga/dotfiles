return {
	-- 1. Main Treesitter Plugin
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			-- Safety check to prevent crashing if the plugin isn't fully installed
			local status_ok, configs = pcall(require, "nvim-treesitter.configs")
			if not status_ok then
				return
			end

			configs.setup({
				-- Added "python" here just in case, plus your other languages
				ensure_installed = {
					"vimdoc", "javascript", "typescript", "c", "lua", 
					"rust", "jsdoc", "bash", "go", "python", "templ"
				},
				sync_install = false,
				auto_install = true,
				indent = { enable = true },
				highlight = {
					enable = true,
					disable = function(lang, buf)
						if lang == "html" then return true end
						local max_filesize = 100 * 1024 -- 100 KB
						local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
						if ok and stats and stats.size > max_filesize then return true end
					end,
					additional_vim_regex_highlighting = { "markdown" },
				},
			})

			-- Register custom templ parser
			local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
			parser_config.templ = {
				install_info = {
					url = "https://github.com/vrischmann/tree-sitter-templ.git",
					files = { "src/parser.c", "src/scanner.c" },
					branch = "master",
				},
			}
			vim.treesitter.language.register("templ", "templ")
		end,
	},

	-- 2. Treesitter Context (Sticky Headers)
	{
		"nvim-treesitter/nvim-treesitter-context",
		after = "nvim-treesitter",
        config = function()
			require("treesitter-context").setup({
				enable = true,
				max_lines = 0,
				min_window_height = 0,
				line_numbers = true,
				multiline_threshold = 20,
				trim_scope = "outer",
				mode = "cursor",
				zindex = 20,
			})
		end,
	},
}
