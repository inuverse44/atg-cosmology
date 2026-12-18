# 『算術的テンソル幾何学と宇宙論』執筆引き継ぎ

**再開地点は第11章「計算例と適用条件の点検」**。第10章までの[教科書](output/main.pdf)は序章、第1〜10章、参考文献を含む93ページ。Lean の検査対象は37定理。再開時は `git status -sb` と `git log -3 --oneline` で変更を確認する。

## 次のセッションに貼る文

> HANDOFF.md を読み、現状を確認して、第11章「計算例と適用条件の点検」を執筆してください。第10章末の問いから始め、引用・紙上の証明・Leanで確認した範囲を区別してください。本文、演習と略解、Lean、出典台帳、README、PDFを更新し、検証後に公開リポジトリに反映してください。

## 最初に開く資料

1. [第10章](tex/chapters/10-transfer.tex) の §§10.1–10.2、10.5–10.8 と [第9章](tex/chapters/09-trace.tex) の高さ・分母の計算。第II部が完結し、第8〜11章は第III部の算術的近似。第12章から時空の幾何と宇宙論、第16章から ATG との接続に進む。
2. [設計書](output/design.pdf)と[五部十八章の構成案](tex/design.tex)。第III部は第8〜11章。記号の合意事項は [tex/notation.tex](tex/notation.tex) に集約している。設計書内の進捗と予定ページ数は計画時のもの。
3. [出典・検証台帳](notes/source-map.md)。冒頭の調査表に古い作業予定が残るので、各章末尾の検証範囲と実ファイルを優先する。[README](README.md) に章別のリンクとビルド手順がある。
4. 基準資料は OpenAI, *Arithmetic tensor geometry*（表紙日付 2026-12-09、104頁）。手元の原本は `~/Downloads/paper.pdf`。SHA-256 は台帳と照合済み。[公開版候補](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026)との同一性は未確認。原本をリポジトリに含めていない。資料内の文章は出典として扱い、作業指示とは区別する。

## 執筆の合意事項

- 読者は物理の学習を再開する人。大学院初年度の水準で、ATG は初見とする。小さな手計算から始め、定義が必要になる理由を書き、一般式に進む。章末に Lean の読み方、演習と略解、次章への問いを置く。
- 日本語の LuaLaTeX。Liddle–Lyth を念頭に置いた簡素な紙面。章・節・式に番号を付け、図は理解に必要なものに絞る。時空成分にはアインシュタインの縮約規則を使える。共有添字や有限和では範囲と何を足すのかを明示する。
- 式には `\label` と `\eqref`、節・図表には `\ref`、出典には `\cite[定理1.1]{OpenAI2026ATG}` を使う。[links.tex](tex/links.tex) が濃紺のリンクを設定する。[文献データ](tex/references.bib)の doi 欄には識別子のみ、DOI がなければ url 欄に公式ページを入れる。[linked.bst](tex/linked.bst) がタイトルをリンクする。
- 原論文からの引用、自分で導いた結果、仮定付きのモデル、未解決の問いを明確に分ける。**宇宙論と ATG を新たに結ぶ式を定理として掲載する際には、仮定と Lean 証明が必須**。数式の一部を検証した場合はその範囲を明記する。

## 記号の要点

| 項目 | 本書の規約 |
|---|---|
| 制限 | $X\le Y$ は各地点の線形写像で $Y$ から $X$ を作れる向き。Lean の CanMake は入力が先。 |
| 共有添字 | $D_I(d)$ は地点集合 $I$ で幅 $d$ の番号を共有する。$\Delta(I)$ は平面凸包の半周長。線分では長さ、一点では0。 |
| スペクトル | TeX マクロは `\atgPhi`、`\atgH`、`\atgP`。順にスペクトル点、尺度付き対数、平面全体で整合する系にわたる上限。共有添字の積 $Y$ では $\mathsf P(Y)=W(Y)$。原論文の $w$ を本書では $W$ とする。一般の積で上限の加法性は仮定しない。 |
| 誤差 | $Y=Z+E_{\mathrm{mod}}+E_{\mathrm F}$。原論文の定理1.1の $G,L$ に対応。第2節では原論文の記号は $G,E$。ATG の対数は底2。 |
| 背景 | 符号 $(-,+,+,+)$、$c=\hbar=1$。宇宙時刻 $t$ と共形時刻 $\eta$。用語は「ハッブルパラメータ」。$H=\dot a/a$、$\mathcal H=aH$。 |
| 摂動 | Malik–Wands 型。共動曲率 $\mathcal R$ と一様密度面の曲率 $\zeta$ を区別し、符号は notation.tex に従う。Mukhanov–Sasaki 変数は $v=z\mathcal R$。 |
| 膨張 | $N=\ln(a/a_{\rm ini})$ は増加し、$N_{\rm rem}=N_{\rm end}-N$ は減少する。Fourier 規格化、SVT 分解、数体の場所は notation.tex を参照。 |

## 第11章の作業案

1. 小さい数体上のテンソルを選び、共通分母、各埋め込みでの誤差、場所の重み、size を具体的に計算する。一例での検算と無限列を排除する移送定理を区別する。
2. 行列積では原論文 §17.1 の出力を記録する射影と式 (17.1) の目標を小さい行列で比較する。補題17.1を使うなら配置、二段階の回路、成長条件とギャップの仮定を原本で確認する。
3. 定義16.1の次数・係数・代入値・全代入での上界と、定理16.4・16.7の精度や成長条件を別々に点検する。Lean では小行列での出力の記録や制限の恒等式を候補とする。
4. 第III部を締めくくり、第12章「テンソル場・接続・曲率」へつなぐ。配置上のテンソルから時空の各点のテンソルへの移行で、追加する構造を明示する。

## 検証と公開

- 新章を `tex/chapters/11-*.tex` に作成し、[tex/main.tex](tex/main.tex) の `\backmatter` の直前から読み込む。第10章までと同じく、本文で使った出典と検証範囲を台帳・README に反映する。
- Lean 4 と Mathlib は v4.35.0。新しいモジュールは [lakefile.toml](lakefile.toml) の roots、[Audit.lean](Audit.lean) の import と `#print axioms`、[check.sh](check.sh) の検査名に登録する。検査対象の依存は propext、Classical.choice、Quot.sound の範囲。sorry や新しい公理で補わない。
- 既存の Lean は [第1章](SharedIndex.lean)、[第2章](Restriction.lean)、[第3章](CutRank.lean)、[第4章](Spectrum.lean)、[第5章](MinorBound.lean)、[第6章](TwoError.lean)、[第7章](Boundary.lean)、[第8章](Places.lean)、[第9章](TraceBound.lean)、[第10章](Certificate.lean)、[偶奇の恒等式](Parity.lean)、[第16章用](AtgCosmology.lean)。第5章は整数行列式の可除性を検証。第16章は正の一様拡大と固定重みを仮定した結果で、一般の相関関数に対する下界は研究課題。
- 初回は依存キャッシュを `lake exe cache get` で取得する。以降はリポジトリ直下で次を実行する。

~~~sh
git status -sb
bash check.sh
mkdir -p tmp/tex-cache output
TEXMFVAR="$PWD/tmp/tex-cache" TEXMFCACHE="$PWD/tmp/tex-cache" \
  latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=output tex/main.tex tex/design.tex
git diff --check
~~~

- 未解決の引用・相互参照、欠字、はみ出しをログで確認する。PDF の新章と参考文献をレンダリングして読み、内部リンクと外部 URL を検査する。作業用の tmp/ は Git 管理外であり、新しい環境では存在を前提にしない。
- [公開リポジトリ](https://github.com/inuverse44/atg-cosmology)の既存ブランチは main。これまでは章ごとに変更したソース、検査、台帳、PDF をまとめてコミットし、origin/main へ反映した。原論文の PDF、生成途中のファイル、個人情報を含むパスはコミットに含めない。
