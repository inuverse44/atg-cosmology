# 算術的テンソル幾何学と宇宙論

ATGを初めて学ぶ読者のための日本語教科書と Lean 4 による証明。各章の冒頭で前提を復習し、手計算と形式証明を対応させます。

**[教科書を読む（PDF）](output/main.pdf)** · [序章の原稿](tex/chapters/00-introduction.tex) · [設計書 PDF](output/design.pdf) · [執筆引き継ぎ](HANDOFF.md) · [出典と検証範囲](notes/source-map.md)

## 序章　なぜ算術的テンソル幾何学と宇宙論なのか

インフレーションによる波長の変化から、三点関数の選択則と共有添字へ進みます。[二点周期格子の Lean 証明](Parity.lean)では、三つのモード番号の和が偶数になる条件を積の和で表す恒等式を検証します。連続系のバイスペクトルへの下界は研究課題です。

## 第1章　三地点で一つの添字を共有する

[第1章の原稿](tex/chapters/01-shared-indices.tex)では二成分のベクトルから出発し、三地点の共有添字を二本のワイヤから作ります。正三角形で目標に付く値 3/2 と、一コピーを正確に作るのに必要な最小コスト 2 の違いを扱います。[Lean ファイル](SharedIndex.lean)には番号の照合と半周長に関する三定理を収録しています。

## 第2章　テンソルの変換と情報の共有

[第2章の原稿](tex/chapters/02-restrictions.tex)では、二つの番号を別々に調べて一致を判定できるかという問いから、制限・テンソル積・直和・縮約を導きます。章末では、ワイヤを追加して行列のトレースを計算します。[Lean ファイル](Restriction.lean)は二地点の制限の反射性・推移性と、独立に選んだ係数の積一つで一致判定を表せないことを証明します。

## 第3章　行列化が見抜くもの、見落とすもの

[第3章の原稿](tex/chapters/03-cut-rank.tex)では、全てのカットでランクが一致する二つのテンソルを比較します。3次元では切片の小行列式から、両方向の変換が不可能だと分かります。[Lean ファイル](CutRank.lean)で行列の制限に対するランクの単調性と、二つの行列化のランクを証明します。

## 第4章　漸近スペクトルと幾何学的コスト

[第4章の原稿](tex/chapters/04-spectrum.tex)では、二地点の行列ランクからスペクトル点を導入します。正三角形に置いたワイヤで配置間の整合性を確認し、直和と通常の和の上界を導きます。[Lean ファイル](Spectrum.lean)では正のスペクトル値の積、冪、有限和に対する対数の計算を検証します。

## 第5章　通常の小ささと合同式の小ささ

[第5章の原稿](tex/chapters/05-errors.tex)では二進小数の分母を払う計算から始め、小行列式の可除性と特異値を使って二種類の誤差のもとでのランク下界を導きます。[Lean ファイル](MinorBound.lean)では整数行列の行を選ぶ展開、ランク不足による項の消滅、行列式の可除性と絶対値の下界を証明します。

## 第16章に向けた形式証明

平坦な FLRW 宇宙の固定時刻で、共動配置から物理配置への変換を正の一様拡大と仮定します。[Lean の証明](AtgCosmology.lean)では実ノルム空間の三点の半周長と、その有限重み付き和が同じ倍率で拡大することを示します。各重みを共有添字の値の個数の二進対数とすると、平面上の三地点で共有される独立な添字のコストに対応します。

このモデルの仮定には、時刻と重みの固定が含まれます。一般の宇宙論的相関関数への算術的下界の適用は研究課題です。新たな接続を定理として掲載する際は、仮定を明記し Lean 証明を添えます。

## 参考文献

本文と設計書で [BibTeX の文献データ](tex/references.bib) を共有します。原稿では `\cite[第3.1節]{OpenAI2026ATG}` のように引用します。下記の latexmk コマンドで BibTeX も実行され、各 PDF の巻末には、その原稿で引用した文献が引用順に並びます。

PDF の濃紺の式番号（`\eqref`）、図表・節番号（`\ref`）、引用番号（`\cite`）から参照先に移動できます。[文献スタイル](tex/linked.bst) は各文献のタイトルを DOI にリンクします。文献を追加するときは `doi` に識別子だけを、DOI がない場合は `url` に公式の公開ページを記入します。arXiv 版も併記する場合は `archivePrefix = {arXiv}` と `eprint` を指定します。

## 再現手順

Elan と Python 3 を用意し、リポジトリ直下で実行します。Lean と Mathlib は v4.35.0 に固定しています。

```sh
lake exe cache get
bash check.sh
```

[公理の確認](Audit.lean)では22定理の依存先を表示します。検査スクリプトは propext、Classical.choice、Quot.sound 以外の公理を検出すると失敗します。

組版には LuaLaTeX、LuaTeX-ja、BibTeX、latexmk を使います。

```sh
mkdir -p tmp/tex-cache output
TEXMFVAR="$PWD/tmp/tex-cache" TEXMFCACHE="$PWD/tmp/tex-cache" \
  latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=output tex/main.tex tex/design.tex
```
