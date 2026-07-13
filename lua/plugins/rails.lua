return {
  "tpope/vim-rails",
  event = { "BufReadPre", "BufNewFile" }, -- Load before editing
  ft = { "ruby", "erb", "haml" },        -- Trigger on relevant filetypes
}