# My-First-Project

`personal-visual-explainers` で進めていた図解・勤怠リマインド・スキル一式を、このリポジトリに統合しました。**今後の作業はこのフォルダ（`My-First-Project`）を使ってください。**

自分の仕事に特化した図解スキルを作るためのリポジトリです。

配布済みの図解ツールは、誰の仕事にも使える汎用ツールです。パーソナル図解スキルは、この汎用ツールに「読者は誰か」「どう伝えるか」を書き込んだものです。

## フォルダの中身

```
My-First-Project/
├── .claude/skills/
│   ├── creating-skills/                  ← スキルの作り方ガイド
│   ├── creating-visual-explainers/       ← 図解を生成するスキル（配布済みの図解ツールと同じもの）
│   └── diagram-souko/                    ← 倉庫作業向けのパーソナル図解スキル
├── sample/
│   └── majiai-diagram/                   ← 作成例（本気AIの図解スキル）
│       ├── .claude/skills/diagram-maji/  ← スキル本体
│       └── docs/charactor-images/        ← キャラクター画像
├── output/                               ← 図解の保存先（内容別に3フォルダ）
│   ├── warehouse/                        ← 倉庫作業の図解（missing-part 系など）
│   ├── personal/                         ← スキル設計・メタ系の図解
│   └── workflow-mocks/                   ← 勤怠・退勤など業務フローのモックHTML
├── notes/                                ← スキル制作メモ（任意）
├── scripts/                              ← 手元の図解を URL 公開する補助スクリプト（例: workflow-mock → Surge）
├── ops/                                  ← 運用スクリプト（例: 勤怠リマインダー）
├── .github/workflows/                    ← GitHub Actions（定期リマインドなど）
├── .gitignore
└── README.md                             ← この説明書
```

リポジトリは大きく **4つのパーツ** に分かれています。

| パーツ | 置き場所 | 説明 |
|--------|----------|------|
| ① スキル一式 | `.claude/skills/` | スキルの作り方（creating-skills）、汎用図解（creating-visual-explainers）、倉庫向け（diagram-souko） |
| ② 作成例 | `sample/majiai-diagram/` | 図解スキルの構造サンプル（diagram-maji） |
| ③ 図解の成果物 | `output/` | `warehouse/`・`personal/`・`workflow-mocks/` の3フォルダに種別ごとに整理 |
| ④ 制作メモ | `notes/` | スキル設計の振り返りなど（任意） |

| フォルダ | 説明 |
|---------|------|
| `.claude/skills/creating-skills/` | スキルの作り方ガイド。設計原則・パターン集・チェックリストが入っています |
| `.claude/skills/creating-visual-explainers/` | 図解HTMLを生成するスキル。配布済みの図解ツールと同じものです |
| `.claude/skills/diagram-souko/` | 倉庫作業の手順・判断フローを図解するパーソナルスキルです |
| `sample/majiai-diagram/` | 図解の作成例。本気AIが実際に使っている図解スキルの構造がわかります |
| `output/warehouse/` | 倉庫向けに生成した図解（サブフォルダごとにデプロイしやすい構成） |
| `output/personal/` | スキル設計やメタ話題の図解ページ |
| `output/workflow-mocks/` | 勤怠・退勤チェックなど、業務フローの完成イメージ用HTML |
| `notes/` | スキル制作時のメモ（任意） |

## まず作成例を見てみる

`sample/majiai-diagram/.claude/skills/diagram-maji/` の中にある SKILL.md と references/ フォルダを開いて読んでみてください。

- **SKILL.md** — スキルの全体設計（どんな順番で何をするかのワークフロー）
- **references/** — デザインガイド、用語辞書、キャラクター設定など
- **docs/charactor-images/** — 図解に使うキャラクター画像

「スキルの中身はこうなっているんだ」と全体像をつかんでおくと、この後の作業がスムーズです。

## パーソナル図解スキルの作り方

詳しい手順はポータルの課題ページに書かれています。ざっくりした流れは以下の通りです。

```
  ① ヒアリングシートを埋める
     「誰のどんな問題を解決するか」を言語化する
              ↓
  ② AIにスキルを作ってもらう
     ヒアリングシートをCursorに貼り付けて依頼する
              ↓
  ③ 生成されたスキルを確認・修正する
     作成例と見比べて、足りない部分を追加する
              ↓
  ④ 図解を作って試す
     「○○を図解して」と依頼して、出力を確認する
```

## 図解を作る

パーソナル図解スキルが完成したら、チャット欄で「○○を図解して」と依頼するだけです。

生成された図解は `output/` 以下に保存します。倉庫向けの図解は `output/warehouse/`、スキル設計まわりは `output/personal/`、勤怠・退勤などのモックは `output/workflow-mocks/` を使います（`diagram-souko` スキルの手順に沿ってください）。

## 図解を共有する

PDF での共有方法や URL での公開方法は、配布済みの図解ツールと同じです。
図解ツールの README を参照してください。

### `output/workflow-mocks/` の HTML を URL で公開する（Surge.sh）

勤怠モックなど **1ファイルの HTML** をそのまま URL にしたいときの例です（無料枠・要 Node.js）。

1. **Node.js** を入れておく（未導入なら `.claude/skills/creating-visual-explainers/references/node-install-guide.md` を参照）。
2. 初回だけ Surge にログインする: `npx surge login`（ブラウザで認証）。
3. リポジトリのルートで次を実行する（`-Slug` は URL の一部 `diagram-{Slug}.surge.sh` になるので、英小文字・数字・ハイフン推奨）。

```powershell
.\scripts\deploy-workflow-mock.ps1 -HtmlPath output\workflow-mocks\kintai-kinrou-completion-mockup.html -Slug kintai-kinrou-mock
```

成功すると `https://diagram-kintai-kinrou-mock.surge.sh/` のように表示されます。`robots.txt` で検索クローラ向けに `Disallow` を置いているので、**リンクを知っている人向けの公開**になります。

倉庫向けの図解（フォルダ単位）や Bash からの手順は、`.claude/skills/creating-visual-explainers/scripts/deploy-diagram.sh` と `diagram-souko` の SKILL.md を参照してください。

## 勤怠リマインダーを運用する（GitHub Actions）

**平日 JST 19 時前後**の入力促しと **21 時前後**の入力確認メールを、このリポの **GitHub Actions + Resend** で送ります（**schedule** は混雑時にずれることがあります）。

- ワークフロー: `.github/workflows/kintai-reminder.yml`（**平日 UTC 10:00 ≒ JST 19:00** と **UTC 12:00 ≒ JST 21:00** の 2 本。スロットごとに **同一 UTC 日は最大 1 通**）
- 送信スクリプト: `ops/kintai-reminder/send-resend.sh`（`REMINDER_KIND=morning` / `evening`）
- 手元テスト: `ops/kintai-reminder/run-local.ps1`（`.env` は `ops/kintai-reminder/.env.example` をコピー）
- **Secrets・Variables**（**別案で 19 時を端末のみにする** メモ含む）は **`ops/kintai-reminder/README.md`** にまとめてあります。

保存連動の「完了メール」は組みにくいので、**定期メールでセルフチェック**する前提です（詳細は同 README）。体験図: `output/kintai-kinrou-experience.html`（[diagram-kintai-kinrou-experience.surge.sh](https://diagram-kintai-kinrou-experience.surge.sh/)）。

## GitHub を初めて使う（このリポジトリ）

**GitHub**は、コードや設定をインターネット上の「置き場（リポジトリ）」に保存し、**履歴・共有・自動実行（Actions）**に使うサービスです。公式の全体像は [GitHub とは](https://docs.github.com/ja/get-started/start-your-journey/hello-world) を参照してください。

### 1. アカウントを作る

1. [GitHub にサインアップ](https://github.com/signup) からメールアドレスで登録する。  
2. 表示される**ユーザー名**は URL に使われるので、公開してよい名前にする。

### 2. パソコンに Git を入れる（Windows）

1. [Git for Windows](https://git-scm.com/download/win) をインストールする。  
2. インストール後、**「Git Bash」**または **PowerShell** で次が動けば OK です。

```powershell
git --version
```

### 3. 手元のフォルダを GitHub に載せる（いちばん短い道）

1. GitHub の Web で **New repository** を押し、名前（例: `My-First-Project`）を決めて作成する（README は空でよい）。  
2. 画面上に出る **「…or push an existing repository from the command line」** のコマンドを、このフォルダで実行する（`YOUR_USER` とリポ名は自分のものに変える）。

```powershell
cd c:\Users\musou\src\My-First-Project
git remote -v
```

`origin` がまだ無ければ、GitHub に表示された `git remote add origin https://github.com/YOUR_USER/My-First-Project.git` を実行する。

```powershell
git branch -M main
git push -u origin main
```

初回はブラウザで GitHub にログインするよう求められることがあります（**Git Credential Manager** が案内します）。

### 4. いまのリポジトリでよく使う操作

| やりたいこと | コマンド例 |
|--------------|------------|
| 状態を見る | `git status` |
| 変更をコミットに載せる | `git add -A` または `git add ファイル名` |
| 保存（コミット） | `git commit -m "説明文"` |
| GitHub に上げる | `git push` |
| 最新を取り込む | `git pull` |

### 5. 勤怠リマインダー用に Web で触る場所

1. ブラウザでリポジトリを開く。  
2. **Settings** → **Secrets and variables** → **Actions** → **New repository secret** で、`ops/kintai-reminder/README.md` に書いた名前のシークレットを登録する。  
3. **Actions** タブで **kintai-reminder** を選び、**Run workflow** で **slot**（morning / evening）を選んで手動テストできる。

### 6. つまずいたら

- [GitHub の日本語ドキュメント](https://docs.github.com/ja) の「はじめに」  
- 認証エラーが出る場合は [HTTPS でクローンする](https://docs.github.com/ja/get-started/git-basics/about-remote-repositories) と Personal Access Token の説明を読む。

## 困ったとき

何が起きても、まずはチャット欄で AI に状況を伝えてください。
AI がエラーの内容を読み取り、次にやるべきことを教えてくれます。

解決しない場合は、ポータルの課題ページにあるトラブルシューティングを確認してください。
