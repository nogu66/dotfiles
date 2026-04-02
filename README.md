# dotfiles

`chezmoi` で管理する前提の dotfiles です。

## 管理対象

- `~/.config/nvim`
- `~/.config/starship.toml`
- `~/.config/wezterm`
- `~/.config/ghostty/config`
- `~/.zprofile`
- `~/.zshrc`

`~/.zshrc.local` は各PCごとのローカル上書き用です。API key、個人用パス、端末固有の補助設定はここに置きます。

## 初回セットアップ

### このPCを基準機として使う場合

```bash
brew install chezmoi
chezmoi init --source="$HOME/workspace/dotfiles"
chezmoi diff
chezmoi apply
```

適用前に `~/.zshrc.local` を作って、マシン固有の `PATH` や API key を逃がしておく前提です。

### このリポジトリを GitHub に置いたあと

```bash
brew bundle --file=./Brewfile
chezmoi init --apply <YOUR_GIT_REMOTE>
```

### ローカルのこのディレクトリをそのまま試す場合

```bash
mkdir -p ~/.local/share/chezmoi
rsync -a ./ ~/.local/share/chezmoi/
chezmoi apply
```

## 運用

- 変更を取り込む: `chezmoi update`
- 差分確認: `chezmoi diff`
- 適用: `chezmoi apply`
- 問題確認: `chezmoi doctor`

## Neovim

`lazy-lock.json` を含めているので、複数PCでプラグインのバージョンを揃えられます。

初回起動後に必要なら以下を実行します。

```vim
:Lazy restore
```

## 補足

- `Ghostty` の設定ファイルは含めていますが、インストール方法は環境差があるため `Brewfile` には入れていません。
- `~/.zshrc.local` は `chezmoi` 管理対象にしていません。必要なら各PCで個別に作成してください。
