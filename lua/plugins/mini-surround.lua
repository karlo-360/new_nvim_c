return {
	"nvim-mini/mini.surround",
	version = "*",
	config = function()
		require("mini.surround").setup({
			mappings = {
				add = "<leader>sa", -- Agregar alrededor
				delete = "<leader>sd", -- Eliminar alrededor
				replace = "<leader>sr", -- Reemplazar alrededor
				find = "<leader>sf", -- Buscar alrededor hacia adelante
				find_left = "<leader>sF", -- Buscar alrededor hacia atrás
				highlight = "<leader>sh", -- Resaltar alrededor
				update_n_lines = "<leader>sn",
			},
		})
	end,
}
