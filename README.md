# vscode-settings.nvim

```lua
local vscode_settings = require("vscode-settings")
local settings = vscode_settings.get_settings()

require("luau-lsp").setup(vim.tbl_deep_extend("force", {
    ...
}, settings["luau-lsp"] or {}))

```

