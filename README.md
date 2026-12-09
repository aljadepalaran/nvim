# NeoVim Configuration Files
All of my NeoVim configuration files.
There are multiple languages separated by branch.

## Supported Languages
- Ruby
- C#

## Troubleshooting

### Treesitter error / "tree-sitter CLI not found" on startup

`markview.nvim` needs tree-sitter parsers to render markdown, and
`nvim-treesitter` (main branch) needs the `tree-sitter` CLI to install them.

Fix:

1. Install the `tree-sitter` CLI:
   - `npm install -g tree-sitter-cli`, or
   - if npm global installs fail (permissions / proxy cert errors), download the
     binary from the
     [releases page](https://github.com/tree-sitter/tree-sitter/releases/latest)
     (`tree-sitter-linux-x64.gz`), decompress it into `~/.local/bin/tree-sitter`,
     and `chmod +x` it.
2. In nvim, run `:TSInstall markdown markdown_inline` (add other languages as
   needed).
3. Verify with `:checkhealth`.
