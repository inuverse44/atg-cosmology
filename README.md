# 算術的テンソル幾何学と宇宙論

ATGを初めて学ぶ読者のための日本語教科書と Lean 4 による証明。各章の冒頭で前提を復習し、手計算と形式証明を対応させます。

**[教科書を読む（PDF）](output/main.pdf)** · [序章の原稿](tex/chapters/00-introduction.tex) · [設計書 PDF](output/design.pdf) · [出典と検証範囲](notes/source-map.md)

## 序章　なぜ算術的テンソル幾何学と宇宙論なのか

インフレーションによる波長の変化から、三点関数の選択則と共有添字へ進みます。[二点周期格子の Lean 証明](Parity.lean)では、三つのモード番号の和が偶数になる条件を積の和で表す恒等式を検証します。連続系のバイスペクトルへの下界は研究課題です。

## 第1章　三地点で一つの添字を共有する

[第1章の原稿](tex/chapters/01-shared-indices.tex)では二成分のベクトルから出発し、三地点の共有添字を二本のワイヤから作ります。正三角形で目標に付く値 3/2 と、一コピーを正確に作るのに必要な最小コスト 2 の違いを扱います。[Lean ファイル](SharedIndex.lean)には番号の照合と半周長に関する三定理を収録しています。

## 第16章に向けた形式証明

平坦な FLRW 宇宙の固定時刻で、共動配置から物理配置への変換を正の一様拡大と仮定します。[Lean の証明](AtgCosmology.lean)では実ノルム空間の三点の半周長と、その有限重み付き和が同じ倍率で拡大することを示します。各重みを共有添字の値の個数の二進対数とすると、平面上の三地点で共有される独立な添字のコストに対応します。

このモデルの仮定には、時刻と重みの固定が含まれます。一般の宇宙論的相関関数への算術的下界の適用は研究課題です。新たな接続を定理として掲載する際は、仮定を明記し Lean 証明を添えます。

## 再現手順

Elan と Python 3 を用意し、リポジトリ直下で実行します。Lean と Mathlib は v4.35.0 に固定しています。

```sh
lake exe cache get
bash check.sh
```

[公理の確認](Audit.lean)では九定理の依存先を表示します。検査スクリプトは propext、Classical.choice、Quot.sound 以外の公理を検出すると失敗します。

日本語の組版には LuaLaTeX、LuaTeX-ja、latexmk を使います。

```sh
mkdir -p tmp/tex-cache output
TEXMFVAR="$PWD/tmp/tex-cache" TEXMFCACHE="$PWD/tmp/tex-cache" \
  latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=output tex/main.tex tex/design.tex
```
