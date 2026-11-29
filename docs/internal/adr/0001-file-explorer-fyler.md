---
status: accepted
date: 2026-11-29
decision-makers: Akira Maruoka
---

# 0001. Neovim のファイラに neo-tree ではなく fyler.nvim を使う

## Context and Problem Statement

Neovim の設定を LazyVim から vim.pack と自前の Lua 設定に移したとき、ファイラは LazyVim の既定だった neo-tree をそのまま引き継いでいた。
ファイラを neo-tree / fyler.nvim / それ以外のどれにするかを、実際に使って決めることにした。
2 つのファイラを同時に有効にすると、`:e ディレクトリ` や `nvim .` でディレクトリを開いたときの表示を取り合う。
そのため、どれか 1 つに決める必要がある。

## Decision Drivers

* ファイルの作成・削除・名前変更・移動を、ファイラ専用のキーを覚えずに、普段のテキスト編集（`dd` / `p` / 行の書き換え）で行いたい
* ディレクトリの階層をツリーとして見渡せる表示を残したい

## Considered Options

1. neo-tree.nvim（LazyVim から引き継いだもの）
2. fyler.nvim
3. oil.nvim

選択肢は、操作方法（専用キーかテキスト編集か）と表示（ツリーか 1 階層ずつか）の 2 つの軸で分かれる。
実際に使って比べたのは 1 と 2 だけで、3 は試していない。

## Decision Outcome

選択: **2. fyler.nvim**（採用）。2 つの Decision Drivers を両方満たすのは fyler.nvim だけだったため。
neo-tree はツリー表示を持つがテキスト編集では操作できず、oil.nvim はテキスト編集で操作できるがツリー表示を持たない。

- neo-tree と、neo-tree だけが使っていた nui.nvim は、`vim.pack.del()` でディスクと `nvim/nvim-pack-lock.json` から削除する
- 設定は `nvim/lua/plugins/fyler.lua` に置く
  - `:e ディレクトリ` / `nvim .` は浮動ウィンドウで開く（`kind = "floating"`）
  - `<leader>e` / `<leader>fe` は左端の分割ウィンドウで開く／閉じる（`nvim/lua/config/keymaps.lua`）
- neo-tree にあって fyler にない機能は snacks のピッカーで代替する
  - バッファ一覧は `<leader>fb`
  - git の変更ファイル一覧は `<leader>gs`

### Consequences

* Good: ファイル操作が Neovim のテキスト編集と同じ操作で済み、`:w` の前に実行内容の一覧を確認できる
* Good: 依存プラグインが減った（nui.nvim が不要になった）
* Bad: neo-tree の「開いているバッファ」「git status」の表示がないため、snacks のピッカーに分散する
* Bad: fyler.nvim は neo-tree より利用者が少なく（2026-11-29 時点の GitHub のスター数は約 770。neo-tree は約 5,700）、不具合に当たったときの情報が少ない
* Neutral: fyler の既定（`follow_root_dir = true`）では、ツリーの根を移すとそのタブの作業ディレクトリも変わる。neo-tree では変わらない設定にしていた

### Confirmation

`test/test_nvim.sh` の Test 14 が次の 4 点を確かめる。このテストは CI（`.github/workflows/test.yml`）が Ubuntu 24.04 / 26.04 の両方で実行する。

- `:Fyler` コマンドが定義されている
- fyler がディレクトリを開く設定になっていて（`use_as_default_explorer == true`）、実際にディレクトリを開くと fyler の浮動ウィンドウになる
- `:Neotree` コマンドが存在しない
- `vim.pack.get()` に neo-tree.nvim と nui.nvim が含まれない

lockfile とインストール済みのプラグインが一致していることは、同じファイルの Test 5 が確かめる。

## Pros and Cons of the Options

### 1. neo-tree.nvim

* Good: ツリー表示があり、ファイル・バッファ・git status の 3 種類の表示を切り替えられる
* Good: 利用者が多く、LazyVim の既定として広く使われている
* Bad: ファイル操作は `a` / `d` / `r` / `m` などの専用キーで行うため、テキスト編集で操作できない
* Bad: nui.nvim と plenary.nvim に依存する

### 2. fyler.nvim（採用）

* Good: oil.nvim と同じく、ツリーのテキストを編集して `:w` するとファイル操作が反映される
* Good: ツリー表示があり、階層を見渡せる
* Good: git の状態表示（`git` 拡張）と外部でのファイル変更の反映（`watcher` 拡張）を内蔵している
* Bad: バッファ一覧や git status だけを表示する機能がない
* Bad: 利用者が少なく、v2.0.0（2025-11）以降も活発に変更されている

### 3. oil.nvim

* Good: テキスト編集でファイル操作をする方式の元になったプラグインで、利用者が最も多い（スター数約 7,000）
* Bad: 1 つのディレクトリの中身を 1 階層ずつ表示する方式で、ツリー表示がない
* Neutral: 実際には試していない。ツリー表示がないことは README と、fyler.nvim の README が oil.nvim との違いとしてツリー表示を挙げていることから判断した

## More Information

* fyler.nvim: <https://github.com/FylerOrg/fyler.nvim>
* neo-tree.nvim: <https://github.com/nvim-neo-tree/neo-tree.nvim>
* oil.nvim: <https://github.com/stevearc/oil.nvim>
* 試用時の PR: [#23](https://github.com/akmaru/dotfiles/pull/23)（neo-tree を外して fyler に一本化した）
* Neovim の設定全体の構成: [doc/nvim.md](../../../doc/nvim.md)
