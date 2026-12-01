-- Root config files that mark a project as using oxlint / oxfmt
-- https://oxc.rs/docs/guide/usage/linter/config.html
-- https://oxc.rs/docs/guide/usage/formatter/config.html
local M = {}

M.oxlint_config_files = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts", "oxlint.config.mts" }
M.oxfmt_config_files = { ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts", "oxfmt.config.mts" }

function M.uses_oxlint(bufnr)
	return vim.fs.root(bufnr, M.oxlint_config_files) ~= nil
end

function M.uses_oxfmt(bufnr)
	return vim.fs.root(bufnr, M.oxfmt_config_files) ~= nil
end

-- node_modules/.bin/<name> in dir or the nearest ancestor (monorepos hoist it), else PATH
function M.find_bin(dir, name)
	local dirs = vim.fs.find("node_modules", { path = dir, upward = true, type = "directory", limit = math.huge })
	for _, node_modules in ipairs(dirs) do
		local bin = vim.fs.joinpath(node_modules, ".bin", name)
		if vim.fn.executable(bin) == 1 then
			return bin
		end
	end
	if vim.fn.executable(name) == 1 then
		return name
	end
end

return M
