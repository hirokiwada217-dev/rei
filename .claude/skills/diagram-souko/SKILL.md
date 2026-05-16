---
name: diagram-souko
description: 倉庫作業の手順・判断フロー・困りごとを図解するスキル。「図解して」「フローを作って」「手順を整理して」「図解してデプロイして」と依頼された際に使用します。自分・上司・未経験者が読んでも迷わず動ける図解HTMLを生成し、surge.shにデプロイします。
---

# Diagram Souko

倉庫作業（部品管理・運搬・フォークリフト）の現場で起きる**「手順・判断・困りごと」**を、自分・上司・作業未経験者が読んでもすぐ動ける図解HTMLに変換する。

## 依存

- `.claude/skills/creating-visual-explainers/references/base.html` — 図解テンプレート（額縁HTML）
- `references/glossary.md` — 倉庫作業の用語と平易な言葉の対応表
- `references/visual-patterns.md` — コンテンツの種類に合わせたビジュアルパターンの選び方
- `references/exemplar.md` — 模範解答と品質基準の実例

---

## ワークフロー

### Phase 0: 内容の整理

依頼内容から以下の3点を確認する。不明な点があれば聞く。

1. **どんな場面か** — いつ・何をしていて・何に困るのか
2. **誰が読むか** — 自分だけ / 上司も / 現場未経験の人も
3. **読んだ後どうなってほしいか** — どんな判断・行動ができるようになるか

### Phase 1: 用語の平易化

`references/glossary.md` を参照し、図解で使う現場用語をすべて平易な言葉（または括弧書き解説）に変換する。

- 登録されていない用語が出てきた場合は、その場で平易な言葉に変換してよい
- 初出の用語には必ず注釈を入れる（例：「自動ラック（ボタン操作で棚が自動的に動くシステム）」）

### Phase 2: ビジュアルパターンの選択

`references/visual-patterns.md` を参照し、内容の種類に合ったパターンを選ぶ。

| コンテンツの種類 | 選ぶパターン |
|----------------|------------|
| 「〜ときどうする？」という判断 | 判断フロー |
| 「〜の手順」というステップ | ステップ図 |
| 「今まで」と「これから」の対比 | Before/After比較 |
| 「なぜ〜になるのか」の説明 | 原因→結果フロー |
| 確認すべき項目 | チェックリスト |

### Phase 3: HTML生成

1. `.claude/skills/creating-visual-explainers/references/base.html` を額縁として使用する
2. Phase 2 で選んだパターンをもとにコンテンツを組み立てる
3. `references/exemplar.md` の模範解答を品質基準として参照する

**コンテンツの組み立て順**:

```
① ヒーロー（タイトル・一言サマリー・全体像を一枚図で）
② 各論（パターンごとの詳細図）
③ まとめ（覚えておく3つ以内に絞る）
```

**守ること**:
- 絵文字禁止 → Lucide Iconsを使う
- `<style>` `<script>` 追加禁止 → Tailwind CSSクラスのみ
- インタラクション禁止 → 静的HTMLのみ
- 読者のレベルをラベリングしない（「初心者向け」等の表現を使わない）
- 現場に来たばかりの人が読んでも迷わない明快さを目標にする

### Phase 4: ファイル出力

1. 倉庫向けの図解は **`output/warehouse/`** にスラッグ名で保存する（例: `output/warehouse/wincs-flow.html`）
2. スラッグは作業内容に関連する短い英単語（例: `missing-part`, `forklift-check`）

### Phase 5: デプロイ（Windows PowerShell）

```powershell
# ① デプロイ用ディレクトリを作成してHTMLをコピー
New-Item -ItemType Directory -Force -Path "output/warehouse/{スラッグ}" | Out-Null
Copy-Item "output/warehouse/{スラッグ}.html" "output/warehouse/{スラッグ}/index.html" -Force

# ② surge.shにデプロイ
npx --yes surge output/warehouse/{スラッグ} --domain diagram-{スラッグ}.surge.sh
```

---

## 品質チェックリスト

### 内容

- [ ] 「読んだ後にできる判断・行動」がはっきり伝わるか
- [ ] 現場未経験の人が読んでも理解できるか
- [ ] 判断フローの分岐が明確か（YES/NOが迷いなく選べるか）
- [ ] 「次にどうするか」が最後に必ず書いてあるか

### 用語

- [ ] 専門用語は初出で必ず注釈を入れているか（glossary.md参照）
- [ ] 「WINCS」「自動ラック」「パレット」などは平易な言葉で補足しているか

### デザイン

- [ ] Lucide Iconsのみ使用（絵文字なし）
- [ ] 絵文字を使っていないか
- [ ] `<style>` `<script>` タグを追加していないか
- [ ] スマホでも読みやすいレイアウトか

---

## 模範解答

具体的なHTMLの構造・品質水準 → [references/exemplar.md](references/exemplar.md)
