# hikari

Ubuntu / Debian のパッケージ更新をまとめて行う `hikari` コマンドと、その配布用サイト <https://hikari.itotsum.com> のコードです。

## インストール

```bash
curl -fsSL https://hikari.itotsum.com | bash
source ~/.bashrc
```

必ず `https://` を付けてください。実行前に中身を確認したい場合は、<https://hikari.itotsum.com> をブラウザで開くとそのまま読めます。

## 使い方

```bash
hikari
```

次のコマンドを順に実行します。

```bash
sudo apt update
sudo apt -y upgrade
sudo apt -y dist-upgrade
sudo apt -y autoremove
sudo apt -y autoclean
```

> [!WARNING]
> 確認なし（`-y`）で実行します。`dist-upgrade` と `autoremove` はパッケージを削除することがあります。

## インストーラーの動作

- `~/.bashrc` の末尾に `hikari` 関数を追記します。既存の行は変更しません。
- 同じ定義がすでにあれば何もしません。何度実行しても結果は同じです。
- `apt-get` がない環境では、何も変更せずに終了します。
- インストール時に `sudo` や `apt` は実行しません。
- `hikari` の中身が変わった後に再実行すると、古い定義を残したまま新しい定義を末尾に追記します。有効になるのは新しい方です。

## アンインストール

`~/.bashrc` から次の範囲を削除し、ターミナルを開き直します。

```bash
# >>> hikari >>>
...
# <<< hikari <<<
```

## 構成

Cloudflare Workers の静的アセットとして配信しています。公開されるのは `public/` の中だけです。

| ファイル | 役割 |
|---|---|
| `public/install.sh` | 配布するインストーラー本体 |
| `public/_redirects` | `/` で `install.sh` の内容を返す |
| `public/_headers` | ブラウザでもテキストとして表示させる |
| `cloudflare.config.ts` | Worker 名と独自ドメインの定義 |

## 変更と公開

[Cloudflare CLI（`cf`）](https://developers.cloudflare.com/cf/) が必要です。初回だけ `cf auth login` でログインします。

```bash
bash -n public/install.sh        # 構文チェック
cf deploy ./public --dry-run     # アップロードせずに検証
cf deploy ./public               # 公開
```

`hikari.itotsum.com` の DNS レコードと証明書は、公開時に自動で作成されます。

公開をやめる場合は、次のコマンドで Worker と DNS レコードを削除します。`cf deploy ./public` でいつでも作り直せます。

```bash
cf workers delete hikari
```
