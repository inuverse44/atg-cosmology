# 『算術的テンソル幾何学と宇宙論』執筆引き継ぎ

**再開地点は第6章「二誤差下界の定理と使い方」**。第5章までの基準コミットは [6b671af](https://github.com/inuverse44/atg-cosmology/commit/6b671af)。この時点で[教科書](output/main.pdf)は序章と第1〜5章、参考文献を含む51ページ。Lean の検査対象は22定理。第6章は未着手。再開時は `git status -sb` と `git log -3 --oneline` で、その後の変更を確認する。

## 次のセッションに貼る文

> HANDOFF.md を読み、現状を確認して、第6章「二誤差下界の定理と使い方」を執筆してください。第5章の最後からつなぎ、原論文の定理1.1から系1.2への導出を省略せず、引用・紙上の証明・Leanで確認した範囲を区別してください。本文、演習と略解、Lean、出典台帳、README、PDFを更新し、検証後に公開リポジトリに反映してください。

## 最初に開く資料

1. [第5章](tex/chapters/05-errors.tex)の §§5.7–5.10 と[第4章](tex/chapters/04-spectrum.tex)の §§4.7–4.8。第5章末の問いは、全カットのランク下界から一般の幾何学的コストを評価できるか、というもの。[第3章](tex/chapters/03-cut-rank.tex) §3.7 の反例に戻る。
2. [設計書](output/design.pdf)と[五部十八章の構成案](tex/design.tex)。第II部は第4〜7章。記号の合意事項は [tex/notation.tex](tex/notation.tex) に集約している。設計書内の進捗と予定ページ数は計画時のもの。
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
| スペクトル | TeX マクロは ``\atgP`hi`、`\atgH`、`\atgP`。順にスペクトル点、尺度付き対数、平面全体で整合する系にわたる上限。共有添字の積 $Y$ では $\mathsf P(Y)=W(Y)$。原論文の $w$ を本書では $W$ とする。一般の積で上限の加法性は仮定しない。 |
| 誤差 | $Y=Z+E_{\mathrm{mod}}+E_{\mathrm F}$。原論文の定理1.1の $G,L$ に対応。第2節では原論文の記号は $G,E$。ATG の対数は底2。 |
| 背景 | 符号 $(-,+,+,+)$、$c=\hbar=1$。宇宙時刻 $t$ と共形時刻 $\eta$。用語は「ハッブルパラメータ」。$H=\dot a/a$、$\mathcal H=aH$。 |
| 摂動 | Malik–Wands 型。共動曲率 $\mathcal R$ と一様密度面の曲率 $\zeta$ を区別し、符号は notation.tex に従う。Mukhanov–Sasaki 変数は $v=z\mathcal R$。 |
| 膨張 | $N=\ln(a/a_{\rm ini})$ は増加し、$N_{\rm rem}=N_{\rm end}-N$ は減少する。Fourier 規格化、SVT 分解、数体の場所は notation.tex を参照。 |

## 第6章の作業案

以下は次章のための提案。原論文 pp. 2–3 の定理1.1、式 (1.1)、系1.2 を原本で再確認する。第8節の定理8.1とその証明への依存は台帳で追跡する。

1. 第4章の正確な構成の下界（`eq:spec-exact`）と第5章のカット別評価（`eq:rank-limit`）の違いを示す。第5章の定理だけで主定理を証明したことにはならない。
2. 主定理の有限サイズの評価を引用する。整数 $b\ge0,\ q\ge1$ に対して各成分は $Z_J\in2^{-b}\mathbb Z$、$(E_{\mathrm{mod}})_J\in2^q\mathbb Z$。$\alpha=\log_2(1+3\varepsilon_{\mathrm F})$、$\beta=b/(b+q)$ として $\alpha+\beta<1$ が必要。$D_Y$ は零を含む全成分数で、カットランクとは異なる。

$$
(1-\alpha-\beta)\mathsf P(Y)-\mathsf P(Z)
\le (\alpha+\beta)\operatorname{diam}(S)\log_2 D_Y+\Delta(S)\log_2 3 .
$$

3. 単位正三角形の二値共有添字なら $D_Y=8$、$\operatorname{diam}(S)=1$、$\Delta(S)=W(Y)=3/2$。一コピーで下界が弱くても、テンソル冪で定数項がどう消えるかを示す。
4. 固定した $Y$ の $n$ コピーで $\log_2 D_{Y^{\otimes n}}=n\log_2 D_Y$。相対誤差の分母は $\|Y\|_{\mathrm F}^n$。$b_n/q_n\to0$ と相対誤差の消失から、十分大きい $n$ で適用条件を満たすことを確認する。両辺を $n$ で割り、$\liminf_n\mathsf P(Z_n)/n\ge W(Y)$ を導く。
5. 第4章の和の上界（`eq:spec-final`）を使う。項数 $m_n=2^{o(n)}$ なら $\Delta(S)\log_2 m_n/n\to0$。ワイヤの積の制限のうち、少なくとも一項のコストに下界が付く。全項への下界とは異なる。
6. Lean の候補は有限不等式の整理、正のコピー数による除算、誤差項が消える条件からの下極限評価。主定理を仮定する場合は定理の引数にし、その仮定を証明済みと数えない。

## 検証と公開

- 新章を `tex/chapters/06-*.tex` に作成し、[tex/main.tex](tex/main.tex) の `\backmatter` の直前から読み込む。第5章までと同じく、本文で使った出典と検証範囲を台帳・README に反映する。
- Lean 4 と Mathlib は v4.35.0。新しいモジュールは [lakefile.toml](lakefile.toml) の roots、[Audit.lean](Audit.lean) の import と `#print axioms`、[check.sh](check.sh) の検査名に登録する。検査対象の依存は propext、Classical.choice、Quot.sound の範囲。sorry や新しい公理で補わない。
- 既存の Lean は [第1章](SharedIndex.lean)、[第2章](Restriction.lean)、[第3章](CutRank.lean)、[第4章](Spectrum.lean)、[第5章](MinorBound.lean)、[偶奇の恒等式](Parity.lean)、[第16章用](AtgCosmology.lean)。第5章は整数行列式の可除性を検証。第16章は正の一様拡大と固定重みを仮定した結果で、一般の相関関数に対する下界は研究課題。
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
