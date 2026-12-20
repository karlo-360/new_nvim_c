local M = {}

local LAZYVIM = "LazyVim/LazyVim"

local function repo(spec)
	return spec[1] or spec.repo
end

local function is_lazyvim(spec)
	return (repo(spec) or ""):find(LAZYVIM, 1, true) ~= nil
end

local function module_name(spec)
	if spec.name then
		return spec.name
	end
	local last = (repo(spec) or ""):match("[^/]+$") or ""
	return (last:gsub("%.nvim$", ""):gsub("-nvim$", ""):gsub("_nvim$", ""))
end

function M.spec()
	-- Omarchy reescribe el archivo enlazado: leemos siempre la versión actual.
	package.loaded["plugins.theme"] = nil
	local ok, generated = pcall(require, "plugins.theme")
	if not ok or type(generated) ~= "table" then
		return {}
	end

	-- LazyVim no hacía nada más que vim.cmd.colorscheme(opts.colorscheme).
	local colorscheme
	for _, plugin in ipairs(generated) do
		if is_lazyvim(plugin) and type(plugin.opts) == "table" then
			colorscheme = plugin.opts.colorscheme
		end
	end

	if not colorscheme then
		return {}
	end

	local specs = {
		-- Desactivamos LazyVim: ni se instala ni se carga.
		{ LAZYVIM, enabled = false },
	}

	for _, plugin in ipairs(generated) do
		if not is_lazyvim(plugin) then
			local original_config = plugin.config
			local name = module_name(plugin)

			table.insert(specs, vim.tbl_deep_extend("force", plugin, {
				lazy = false,
				priority = 1000,
				config = function(_, opts)
					-- Igual que el config por defecto de lazy.nvim, o respeta un config propio del tema.
					if type(original_config) == "function" then
						original_config(plugin, opts)
					elseif original_config == true then
						local mod = require(name)
						if type(mod.setup) == "function" then
							mod.setup(opts or {})
						end
					else
						local has_mod, mod = pcall(require, name)
						if has_mod and type(mod.setup) == "function" then
							mod.setup(opts or {})
						end
					end

					-- Esto es lo que antes hacía el bloque de LazyVim.
					vim.cmd.colorscheme(colorscheme)
				end,
			}))
		end
	end

	return specs
end

return M
