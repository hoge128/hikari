# hikari

[日本語](#日本語)

A `hikari` command that runs all the usual package updates on Ubuntu / Debian, plus the code for the site that distributes it: <https://hikari.itotsum.com>.

## Install

```bash
curl -fsSL https://hikari.itotsum.com | bash
source ~/.bashrc
```

Always use `https://`. To read the script before running it, open <https://hikari.itotsum.com> in a browser.

## Usage

```bash
hikari
```

This runs the following commands in order and stops if one fails:

```bash
sudo apt update &&
sudo apt -y upgrade &&
sudo apt autoremove &&
sudo apt -y autoclean
```

`upgrade` never removes installed packages. Only `autoremove` removes packages, and it asks for confirmation first.

Packages that cannot be upgraded without removing something are left as they are. To upgrade those too, run `sudo apt full-upgrade` and check what it will remove.

## What the installer does

- Appends the `hikari` function to the end of `~/.bashrc`. Existing lines are never changed.
- Does nothing if the same definition is already there, so it is safe to run repeatedly.
- Exits without changing anything if `apt-get` is not available.
- Never runs `sudo` or `apt` during installation.
- If `hikari` itself has changed since the last install, the new definition is appended after the old one. The newer one takes effect.

## Uninstall

Delete this block from `~/.bashrc`, then open a new terminal:

```bash
# >>> hikari >>>
...
# <<< hikari <<<
```

## Project layout

The site is served as Cloudflare Workers static assets. Only the contents of `public/` are published.

| File | Purpose |
|---|---|
| `public/install.sh` | The installer |
| `public/_redirects` | Serves `install.sh` at `/` |
| `public/_headers` | Makes browsers display it as plain text |
| `cloudflare.config.ts` | Defines the Worker name and custom domain |

## Edit and deploy

Requires the [Cloudflare CLI (`cf`)](https://developers.cloudflare.com/cf/). Sign in once with `cf auth login`.

```bash
bash -n public/install.sh        # check syntax
cf deploy ./public --dry-run     # validate without uploading
cf deploy ./public               # publish
```

The DNS record and certificate for `hikari.itotsum.com` are created automatically on deploy.

To take the site down, delete the Worker and its DNS record with the command below. Run `cf deploy ./public` to recreate it at any time.

```bash
cf workers delete hikari
```

---

## 日本語

Ubuntu / Debian のパッケージ更新をまとめて行う `hikari` コマンドと、その配布用サイト <https://hikari.itotsum.com> のコードです。

### インストール

```bash
curl -fsSL https://hikari.itotsum.com | bash
source ~/.bashrc
```

必ず `https://` を付けてください。実行前に中身を確認したい場合は、<https://hikari.itotsum.com> をブラウザで開くとそのまま読めます。

### 使い方

```bash
hikari
```

次のコマンドを順に実行し、失敗したらそこで止まります。

```bash
sudo apt update &&
sudo apt -y upgrade &&
sudo apt autoremove &&
sudo apt -y autoclean
```

`upgrade` は既存のパッケージを削除しません。削除するのは `autoremove` だけで、その前に確認が出ます。

削除を伴わないと更新できないパッケージは、そのまま残ります。それも更新したい場合は、`sudo apt full-upgrade` を実行し、何が削除されるかを確認してください。

### インストーラーの動作

- `~/.bashrc` の末尾に `hikari` 関数を追記します。既存の行は変更しません。
- 同じ定義がすでにあれば何もしません。何度実行しても結果は同じです。
- `apt-get` がない環境では、何も変更せずに終了します。
- インストール時に `sudo` や `apt` は実行しません。
- `hikari` の中身が変わった後に再実行すると、古い定義を残したまま新しい定義を末尾に追記します。有効になるのは新しい方です。

### アンインストール

`~/.bashrc` から次の範囲を削除し、ターミナルを開き直します。

```bash
# >>> hikari >>>
...
# <<< hikari <<<
```

### 構成

Cloudflare Workers の静的アセットとして配信しています。公開されるのは `public/` の中だけです。

| ファイル | 役割 |
|---|---|
| `public/install.sh` | 配布するインストーラー本体 |
| `public/_redirects` | `/` で `install.sh` の内容を返す |
| `public/_headers` | ブラウザでもテキストとして表示させる |
| `cloudflare.config.ts` | Worker 名と独自ドメインの定義 |

### 変更と公開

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
