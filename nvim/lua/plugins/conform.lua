return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")
		local oxc = require("config.oxc")

		-- oxfmt in projects that configure it, prettierd elsewhere.
		-- No LSP fallback there: before `npm install`, skip instead of letting ts_ls/jsonls reformat.
		local function format_only(bufnr)
			if oxc.uses_oxfmt(bufnr) then
				return { "oxfmt", lsp_format = "never" }
			end
			return { "prettierd" }
		end

		-- oxlint projects: apply `oxlint --fix` before formatting
		local function fix_then_format(bufnr)
			local formatters = format_only(bufnr)
			if oxc.uses_oxlint(bufnr) then
				table.insert(formatters, 1, "oxlint")
			end
			return formatters
		end

		-- nearest directory with any of the files (util.root_file prefers files[1] at any depth)
		local function nearest_root(files)
			return function(_, ctx)
				return vim.fs.root(ctx.dirname, { files })
			end
		end

		conform.setup({
			formatters_by_ft = {
				javascript = fix_then_format,
				javascriptreact = fix_then_format,
				typescript = fix_then_format,
				typescriptreact = fix_then_format,
				vue = format_only,
				-- oxfmt needs the svelte package + option for .svelte
				svelte = { "prettierd" },
				css = format_only,
				scss = format_only,
				less = format_only,
				html = format_only,
				json = format_only,
				jsonc = format_only,
				yaml = format_only,
				markdown = format_only,
				["markdown.mdx"] = format_only,
				lua = { "stylua" },
				go = { "goimports" },
				rust = { "rustfmt" },
				sql = { "sql_formatter" },
				sh = { "shfmt" },
			},
			formatters = {
				-- built-in sets no cwd; oxlint looks up its root config from cwd
				oxlint = { cwd = nearest_root(oxc.oxlint_config_files) },
				-- built-in cwd markers also match any vite.config.ts/js
				oxfmt = { cwd = nearest_root(oxc.oxfmt_config_files) },
			},
			-- not in format_on_save, which would override the per-filetype lsp_format above
			default_format_opts = { lsp_format = "fallback" },
			format_on_save = {
				async = false,
				timeout_ms = 10000,
			},
		})
	end,
}
