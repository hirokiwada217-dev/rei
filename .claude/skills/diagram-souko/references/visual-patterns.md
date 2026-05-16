# ビジュアルパターン 選択ガイド

倉庫作業の図解に使うパターンを、「何を伝えたいか」で選ぶ。

---

## パターン一覧

### パターン1: 判断フロー
**使う場面**: 「〜のとき、どうする？」という分岐を伝えたいとき

倉庫作業では一番よく使うパターン。「〜がない」「〜が違う」など、その場で判断が必要な場面を整理するのに向いている。

**構成要素**:
- 出発点（状況の説明）
- 分岐条件（YES / NOで分ける）
- 各分岐の行動（具体的に「何をするか」）
- 終着点（最終的にどこへ報告・連絡するか）

**倉庫での例**:
- 部品がWINCSの登録場所にない → 3段階確認（①同日入荷品に紛れていないかWINCSで確認、②自動ラックに登録されていないか確認〈約3分〉、③現場にすでに出されていないか確認）→ それでもなければ即事務所へ
- フォークリフトで運ぶ前のチェック → 問題あり / なし → 次の行動
- 現場に出す部品が足りない → どこに確認する？

**「3段階確認」の補足**:
3段階確認の終わりが「事務所に連絡するタイミング」になる。「しばらく探す」だと人によって時間がバラバラになるため、「3段階の確認が終わったら即連絡」という明確な終わり条件にする。

**HTMLパターンのヒント**:

```html
<!-- 分岐ボックス（YES/NOラベル付き） -->
<div class="bg-slate-100 border border-ads-border rounded-xl p-4 text-center">
  <div class="flex items-center justify-center gap-2">
    <i data-lucide="help-circle" class="w-4 h-4 text-slate-500"></i>
    <span class="font-bold text-slate-700 text-sm">条件の問いかけ文</span>
  </div>
</div>

<!-- YES側 -->
<div class="text-xs font-bold text-emerald-600 bg-emerald-500/10 rounded-full px-3 py-1">YES</div>

<!-- NO側 -->
<div class="text-xs font-bold text-red-600 bg-red-500/10 rounded-full px-3 py-1">NO</div>
```

---

### パターン2: ステップ図
**使う場面**: 「〜の手順」を番号付きで伝えたいとき

「毎回同じ手順で作業する」ものの整理に向いている。手順を間違えると困る作業を可視化するのに使う。

**構成要素**:
- 番号付きステップ（STEP 1, STEP 2...）
- 各ステップの「何をするか」（1文で）
- 各ステップの「確認ポイント」（必要なら）

**倉庫での例**:
- ピッキング作業の手順（WINCSで確認 → 場所へ行く → 部品を集める → パレットへ）
- フォークリフトで運ぶ前のチェック手順
- 入荷時の登録手順

**HTMLパターンのヒント**:

```html
<!-- ステップカード（横並び） -->
<div class="flex flex-col md:flex-row items-stretch justify-center gap-3">
  <div class="flex-1 bg-blue-500/10 border border-blue-500/20 rounded-xl p-4 text-center">
    <div class="w-8 h-8 rounded-full bg-blue-500 text-white text-sm font-bold 
                flex items-center justify-center mx-auto mb-3">1</div>
    <i data-lucide="scan-barcode" class="w-6 h-6 text-blue-600 mx-auto mb-2"></i>
    <div class="font-bold text-blue-700 text-sm mb-1">STEP名</div>
    <div class="text-xs text-ads-muted">何をするかを1文で</div>
  </div>
  <!-- ↓ 矢印 -->
  <div class="flex items-center justify-center md:w-10 py-1 md:py-0">
    <i data-lucide="chevron-right" class="w-5 h-5 text-ads-dim hidden md:block"></i>
    <i data-lucide="chevron-down" class="w-5 h-5 text-ads-dim md:hidden"></i>
  </div>
  <!-- 次のステップを繰り返す -->
</div>
```

---

### パターン3: Before/After比較
**使う場面**: 「今まで」と「これから（正しい動き）」を並べて見せたいとき

「あの日こう動いて2時間かかった」→「こう動けば20分で済む」のように、改善前後を対比するのに使う。

**構成要素**:
- 左: 今まで（赤系・問題点）
- 右: これから（緑系・改善後）
- 時系列の動き（0分→5分→...）
- 結果の対比

**倉庫での例**:
- 部品が見つからないときの動き方（手あたり次第 vs 手順通り）
- 報告の仕方（あいまい vs 4点セット）

**HTMLパターンのヒント**:

```html
<div class="grid grid-cols-1 md:grid-cols-2 gap-4">
  <!-- Before -->
  <div class="bg-red-500/5 border border-red-500/20 rounded-xl p-6">
    <div class="inline-flex items-center gap-1.5 bg-red-500/10 text-red-600 
                px-3 py-1 rounded-full text-xs font-bold mb-5">
      <i data-lucide="x-circle" class="w-3.5 h-3.5"></i>
      BEFORE — 問題のある動き
    </div>
    <!-- タイムライン形式の項目 -->
    <div class="space-y-3">
      <div class="flex items-start gap-2.5">
        <div class="w-14 text-[11px] text-red-400 font-medium flex-shrink-0">0分〜</div>
        <div class="text-sm text-slate-700">何をしていたか</div>
      </div>
    </div>
  </div>

  <!-- After -->
  <div class="bg-emerald-500/5 border border-emerald-500/20 rounded-xl p-6">
    <div class="inline-flex items-center gap-1.5 bg-emerald-500/10 text-emerald-600 
                px-3 py-1 rounded-full text-xs font-bold mb-5">
      <i data-lucide="check-circle" class="w-3.5 h-3.5"></i>
      AFTER — 正しい動き
    </div>
    <!-- タイムライン形式の項目 -->
  </div>
</div>
```

---

### パターン4: 原因→結果フロー
**使う場面**: 「なぜそうなるのか」「どこで何が起きているのか」を説明したいとき

「WINCSに登録してあるのに部品がない、なぜ？」のように、仕組みや原因を分かりやすく見せる場面で使う。

**構成要素**:
- 左: 登場するもの（システム・人・場所）
- 中央: 何が起きているか
- 右: どうなるか

**HTMLパターンのヒント**:

横並びのフローを使う（ヒーローセクションの「登録場所にない → 3段階確認 → 事務所へ」のようなパターン）

```html
<div class="flex flex-col md:flex-row items-center justify-center gap-2 md:gap-0">
  <!-- 左: 起点 -->
  <div class="flex flex-col items-center w-32 p-3">
    <div class="w-14 h-14 rounded-xl bg-blue-500/10 border border-blue-500/20 
                flex items-center justify-center mb-2.5">
      <i data-lucide="package" class="w-7 h-7 text-blue-600"></i>
    </div>
    <div class="font-bold text-slate-900 text-sm text-center">起点のラベル</div>
    <div class="text-[11px] text-blue-600/70 mt-0.5 text-center">補足説明</div>
  </div>

  <!-- 矢印 -->
  <div class="flex items-center justify-center md:w-10 py-1 md:py-0">
    <i data-lucide="arrow-right" class="w-5 h-5 text-ads-accent hidden md:block"></i>
    <i data-lucide="arrow-down" class="w-5 h-5 text-ads-accent md:hidden"></i>
  </div>

  <!-- 中央・右も同様に繰り返す -->
</div>
```

---

### パターン5: チェックリスト
**使う場面**: 「確認すべき項目」を一覧で見せたいとき

「事務所に報告するときに伝える4点」「フォークを使う前のチェック」など、抜け漏れを防ぐリストを作る。

**倉庫での例**:
- 事務所への確認時に伝える情報（部品名・登録場所・必要時間・確認済み範囲・**入ってきた経緯**）
  ※「入ってきた経緯」は再発防止のために必須。上司がなぜ正しい場所になかったかを特定できる
- 現場出しの前に確認する項目

**HTMLパターンのヒント**:

```html
<div class="space-y-4">
  <div class="flex gap-4 bg-white border border-ads-border rounded-xl p-5">
    <div class="w-10 h-10 rounded-lg bg-blue-500/10 flex items-center justify-center flex-shrink-0">
      <span class="text-sm font-black text-blue-600">1</span>
    </div>
    <div>
      <h4 class="font-bold text-slate-900 text-sm mb-1 flex items-center gap-1.5">
        <i data-lucide="package" class="w-3.5 h-3.5 text-blue-500"></i>
        確認項目のタイトル
      </h4>
      <p class="text-sm text-ads-muted">具体的に何を確認するか</p>
    </div>
  </div>
  <!-- 2〜4項目繰り返す -->
</div>
```

---

## パターン組み合わせ例

実際の図解では複数のパターンを組み合わせることが多い。

| 依頼内容の例 | 推奨構成 |
|------------|--------|
| 「部品が見つからないときの動き方」 | ヒーロー(原因→結果フロー) + 判断フロー + Before/After + チェックリスト |
| 「ピッキング作業の手順」 | ヒーロー(ステップ図) + ステップ図（詳細） + チェックリスト |
| 「WINCSの使い方」 | ヒーロー(原因→結果フロー) + ステップ図 + 判断フロー(トラブル時) |

---

## ヒーローセクションの作り方

どのパターンを選んでも、ヒーローセクションは共通の構成にする。

```
① バッジ（カテゴリ）: 倉庫作業 / 部品管理 / 運搬作業 など
② タイトル: 「〜の判断フロー」「〜の手順」など、内容を一言で
③ サブタイトル: 読んだ後にできることを一言で
④ 一枚絵サマリー: 全体像を1枚の図で見せる
⑤ 橋渡し文: 「ここからひとつずつ解説していきます」
```
