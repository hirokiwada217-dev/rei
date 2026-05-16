# 勤怠リマインダー（GitHub Actions）

**平日 JST 19 時前後**の入力促しと **21 時前後**の入力確認メールを、このリポジトリの **GitHub Actions** が **Resend** で送ります（**既定はどちらも GitHub**。体験の図解は `output/kintai-kinrou-experience.html`）。

GitHub の **schedule** は混雑時に数十分ずれることがあります。きっちり 19:00 に届けたい場合は端末通知と併用してください。

## 前提

- [Resend](https://resend.com/) の API キー（無料枠から開始可）
- 送信元・送信先は Resend のポリシーに沿ったアドレス（検証ドメインやテスト用制限に注意）
- リポジトリが **GitHub 上**にあり、Actions が有効なこと

## セットアップ（このリポ）

### 1. Repository secrets（Settings → Secrets and variables → Actions）

| Name | 例 | 説明 |
|------|-----|------|
| `RESEND_API_KEY` | `re_...` | Resend の API Key |
| `KINTAI_MAIL_TO` | `you@example.com` | 届け先（自分） |
| `KINTAI_MAIL_FROM` | `勤怠リマインド <onboarding@resend.dev>` | 送信元（Resend の案内に従う） |
| `KINTAI_URL` | `https://勤怠.example/...` | 本文に入れる勤怠 URL |

### 2.（任意）件名の Repository variables

| Name | 既定 |
|------|------|
| `KINTAI_MAIL_SUBJECT_MORNING` | 未設定なら `【勤怠】本日の勤怠入力`（**平日 JST 19 時前後**の入力促し） |
| `KINTAI_MAIL_SUBJECT_EVENING` | 未設定なら `【勤怠】本日の入力確認（21時）`（**平日 JST 21 時前後**のセルフチェック用） |

**21 時**の本文は「入力済みか」「実態と一致しているか」の再確認で、**勤怠システムと連携せず入力の有無は自動検知しない**旨を含みます。文面を変える場合は `send-resend.sh` の `REMINDER_KIND=evening` ブロックを編集してください。**19 時**側は `REMINDER_KIND=morning` ブロックです。

### 3. 動作確認（手動実行）

GitHub の **Actions** → **kintai-reminder** → **Run workflow** で、**slot** に **morning** または **evening** を選んで実行すると、該当文面が 1 通送られます（そのスロットについてキャッシュ済みの UTC 日はスキップされます）。

### 3b. 手元で 1 通だけ試す（オプション）

リポジトリを GitHub に載せる前に **Resend が届くか**だけ確認したい場合:

1. [Resend](https://resend.com/) で API キーを用意し、送信元・送信先がポリシーに沿っていることを確認する。
2. このフォルダで `.env.example` をコピーして `.env` にし、値を埋める（`.env` は `.gitignore` 済み）。
3. **bash・Python 3・curl** が使える環境で（Windows なら **Git for Windows** の Git Bash が PATH に入っている状態）、PowerShell から:

```powershell
cd ops\kintai-reminder
.\run-local.ps1 -Slot morning
# または夜の文面
.\run-local.ps1 -Slot evening
```

成功するとターミナルに `Resend API: OK` が表示され、メールが届きます（GitHub Actions の「同日 1 通」キャッシュは関係しません）。

### 4. 時刻の合わせ方（cron）

`.github/workflows/kintai-reminder.yml` の `cron` は **UTC** です。

| 役割 | 送りたい JST | UTC | cron（既定） |
|------|--------------|-----|----------------|
| 入力促し | 平日 19:00 | 10:00 | `0 10 * * 1-5` |
| 夜のセルフ確認 | 平日 21:00 | 12:00 | `0 12 * * 1-5` |

必要なら YAML の該当 `cron` 行だけ編集してコミットしてください。**複数スケジュール**があるため、時刻を変えるときはジョブの `if:` 内の `github.event.schedule == '...'` も同じ式に揃えてください。

## 同日に何通送られるか（GitHub 部分）

- **昼スロット（morning）**: `kintai-reminder-morning-<UTC日付>` … その UTC 日につき **最大 1 通**
- **夜スロット（evening）**: `kintai-reminder-evening-<UTC日付>` … その UTC 日につき **最大 1 通**

## 保存連動の「完了メール」について

勤怠の保存イベントに連動したメールは、**会社のセキュリティや SaaS 側の仕様**で個人の自動化からは組めないことがあります。**定期メール**でセルフチェックする割り切りです（システムは入力済みかどうかを知りません）。

## トラブルシュート

- **403 / ドメイン未検証**: Resend 側で From ドメイン・受信先の制約を確認
- **Actions が走らない**: 既定ブランチの YAML か、fork の Actions 有効化を確認
- **キャッシュのせいで送れない**: 日付をまたぐか、`kintai-reminder-morning-*` / `kintai-reminder-evening-*` をキャッシュ一覧から削除して再実行
- **スケジュール実行で期待したジョブだけが動かない**: `github.event.schedule` と YAML の cron が一致しているか確認（空白や曜日の typo に注意）

## 別案: 19 時を端末通知のみにする

既定どおりなら **19 時・21 時とも** `.github/workflows/kintai-reminder.yml` の **schedule** で自動送信します。**19 時だけ** GitHub に載せたくない場合は、YAML の朝側 **cron**（`remind-morning`）を外し、ショートカットの時刻オートメーションなどで通知だけ出す構成も可能です。そのときの文面のたたき台は `send-resend.sh` の **morning** ブロックを参照してください。
