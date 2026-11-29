-- fyler.nvim: バッファを編集する感覚でファイル操作ができるツリー型のファイラ (oil.nvim 系)。
require("config.pack").add({ "FylerOrg/fyler.nvim" })
require("fyler").setup({
  -- :e でディレクトリを開いたとき (nvim . を含む) の表示形式。<leader>e は keymaps.lua で左端の split を指定している
  kind = "floating",
  -- git の状態表示と、外部でのファイル変更の自動反映を有効にする
  extensions = {
    git = { enabled = true },
    watcher = { enabled = true },
  },
  integrations = { icon = "mini_icons" },
})
