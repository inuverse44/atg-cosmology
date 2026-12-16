# 出典・検証台帳

## 基準資料

- 基準ファイル：`paper.pdf`
- 題名：Arithmetic tensor geometry
- 表紙の著者：OpenAI
- 表紙日付：2026-12-09
- PDF：104頁、生成日時 2026-12-12
- SHA-256：`532b755b3da3966c6bcca40d8fc0ecbace19c87170c0ee0eb41456185f763a68`
- 公開版候補：https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026
- 公開版との同一性：未照合。

## 教材化の対象

| 対象 | 箇所 | 現在の確認 | 次の作業 |
|---|---|---|---|
| 共有添字と半周長 | §1.1 | 導入・定義確認、表紙図を目視 | §3–4と引用[32]の照合 |
| 二誤差下界 | 定理1.1、系1.2 | 記述・漸近化の説明確認 | §8の証明と全依存の検証 |
| 行列版 | 定理2.1 | 記述確認 | 小行列式による証明の再構成 |
| modular spectral flats | §5–15 | 構成と役割の概要確認 | 技術的証明を段階別に点検 |
| 算術的移送 | §16、定理16.4・16.7 | 導入と証明の一部のみ確認 | 完全な仮定・量化・定数を転記し照合 |
| 行列積の証明書 | §17 | 目次・導入のみ確認 | 具体例を選び計算を検証 |

## 物理への接続

- 固定時刻の平坦FLRWの平面内配置：三地点の半周長と有限和の一様拡大則は AtgCosmology.cost_scale を参照。固定時刻の物理配置を前提とする。時間発展の法則とは解釈しない。
- 宇宙論的三点関数の配列：有限体積・有限モード・基底・正規化を指定してから定義する。
- 数体上の近似と局所証明書：未構成。下界の直接適用を現段階では主張しない。
- 曲がった空間、ローレンツ的定式化、連続極限：研究課題。

## 比較資料

- Malik–Wands：https://arxiv.org/abs/0809.4944 （書誌・概要確認、式の照合は未実施）
- Milsted–Vidal：https://arxiv.org/abs/1807.02501 （書誌・概要確認、算術的下界への直接の根拠には使わない）

## 第15章と第17章の記号

David H. Lyth and Andrew R. Liddle, *The Primordial Density Perturbation: Cosmology, Inflation and the Origin of Structure*（Cambridge University Press、初版2009年）。[出版社の前付](https://assets.cambridge.org/97805218/28499/frontmatter/9780521828499_frontmatter.pdf)の記号表 p. xv で通常の P と花文字の P の併記を確認。参照先は同書 p. 89。§6.2 の Fourier 変換の係数は本文未照合。

[Malik & Wands, §§2, 7.5–7.6](https://arxiv.org/pdf/0809.4944) の一次の曲率摂動と符号を採用。式 (7.63) の共動密度摂動による補正を参照。単一の正準スカラー場に限定した表記は tex/notation.tex に集約した。非線形のゲージ変換は別途検証する。

## 序章の出典と検証範囲

- §§0.1–0.3 の背景は [Baumann](https://arxiv.org/abs/0907.5424)、[Malik–Wands](https://arxiv.org/abs/0809.4944)、[Maldacena](https://arxiv.org/abs/astro-ph/0210603) を参照。規格化は本書に合わせた。
- §§0.4–0.5 の二点格子は本書の計算例。Parity.lean の parity_identity は指示配列の成分恒等式を検証する。可逆性の議論は本文で示した。宇宙論の振幅を含む一般の三点関数への適用は未証明。
- §0.6 の下界は基準版の系1.2を単位正三角形に特殊化した。系そのものの Lean 証明は含まない。

## 第1章の出典と検証範囲

- §§1.1–1.2 は有限次元線形代数の復習。基底によるテンソル積の構成と普遍性を本文で示す。
- §§1.3–1.6 の共有添字、地点ごとの因子のまとめ方、ワイヤ、半周長は基準版 §§1.1–1.2 に対応。二本のワイヤによる構成と一コピーの最小コスト 2 は、単位正三角形の三地点だけを使い、一つのワイヤ積に局所線形写像を施す場合の本文での導出。
- §1.7 は接空間の基底変換と独立な局所写像の比較。平坦FLRWの例は固定した共動配置を仮定する。三角形の一様拡大の形式証明は AtgCosmology.cost_scale に対応する。
- §1.8 は SharedIndex.lean の match_diagonal（番号を照合する成分恒等式）、wire_le_triangle（半周長の不等式）、unit_triangle（三辺の長さを仮定した値）に対応。最小コストの証明および一般の二誤差下界は含まない。
