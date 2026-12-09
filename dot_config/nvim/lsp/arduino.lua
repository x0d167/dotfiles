---@type vim.lsp.Config
return {
	cmd = {
		"arduino-language-server",
		"-cli-config",
		vim.fs.normalize("~/.config/arduino/arduino-cli.yaml"),
		"-clangd",
		"clangd",
		"-cli",
		"arduino-cli",
	},
	filetypes = { "arduino" },
	root_markers = {
		"sketch.yaml",
		"*.ino",
		".git",
	},
	capabilities = {
		textDocument = {
			---@diagnostic disable-next-line: assign-type-mismatch
			semanticTokens = vim.NIL,
		},
		workspace = {
			---@diagnostic disable-next-line: assign-type-mismatch
			semanticTokens = vim.NIL,
		},
	},
}
