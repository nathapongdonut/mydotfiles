# lua/custom/ — personal overrides & theme

Theme: `mizuki.lua` (Mizuki palette) + `init.lua` (`termguicolors`, loads theme, `glow.lua`).

General config lives in `lua/config/` and `lua/plugins/` (loaded from root `init.lua`).

Add a plugin (`vim.pack` pattern):

```lua
local gh = require("config.pack").gh
vim.pack.add({ gh("user/repo") })
require("repo").setup({})
```

Then inside nvim: `:lua vim.pack.update()` (`:write` applies),
then from the repo root `git add nvim/.config/nvim/nvim-pack-lock.json` and commit.

Verify with `nvim --headless '+checkhealth' +q`.
