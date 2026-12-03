# nvim

lazy.nvim config. Kanagawa wave, fzf-lua, blink.cmp, mason LSPs.

## Install

1. Prereqs: Neovim 0.11+, git, a C compiler (tree-sitter parsers), Node (JS-based LSPs), a Nerd Font.
   macOS: `brew install neovim fzf ripgrep fd`
2. Link: `ln -s <dotfiles>/nvim ~/.config/nvim`
3. Run `nvim`. Plugins, parsers, LSPs and formatters install on first launch (`:Lazy`, `:Mason` to watch).
   `:Lazy restore` pins plugins to `lazy-lock.json`.

## Optional toolchains

- Rust: `rustup` (rust-analyzer needs `cargo`)
- Zig: `zig` (zls needs it)
- Ruby: Ruby 3+ and `gem install ruby-lsp` (auto-enabled when on PATH)
- PHP: `php` + `composer` (pint formatter)
- Intelephense premium: set `INTELEPHENSE_LICENCE` env var

## Keys

Leader is space. `<leader>e` tree, `<leader><space>` files, `<leader>/` grep, `gd` definition,
`<leader>ca` code action, `<leader>cr` rename, `<leader>cf` format, `<leader>uf` toggle format on save,
`<leader>uh` inlay hints, `S-h`/`S-l` buffers, `C-/` terminal, `za`/`zR`/`zM` folds. `which-key` shows the rest.
