# 卒業論文 LaTeX テンプレート

日本語の卒業論文向け LaTeX テンプレートです．

## 必要な環境

- LaTeX 環境 (LuaLaTeX, pbiber対応)
- latexmk
- textlint (オプション：文章校正用)

### 環境構築

#### macOS / Linux の場合

1. TeX Live のインストール
   - macOS: [MacTeX](https://tug.org/mactex/) をインストール
   - Linux: ディストリビューションのパッケージマネージャーで TeX Live をインストール

2. latexmk が使えることを確認
   ```bash
   latexmk -version
   ```

3. textlint のインストール (オプション)
   ```bash
   npm install
   ```

## 使い方

### 1. 論文情報の設定

`thesis.tex` の以下の部分を編集して，あなたの情報に書き換えてください．

```latex
\title{論文タイトルをここに記入}
\newcommand{\etitle}{English Title Here}
\newcommand{\eauthor}{Your Name}
\newcommand{\jauthor}{あなたの名前}
\newcommand{\dept}{あなたの大学・学部}
\newcommand{\edept}{Your Faculty Name}
```

### 2. 要旨の記入

- `src/abstract_japanese.tex`: 日本語の要旨を記入
- `src/abstract_english.tex`: 英語の要旨を記入

### 3. 本文の執筆

`src/` ディレクトリ内の各章ファイルに内容を記入してください．

- `src/1_introduction.tex`: 序論
- `src/2_background.tex`: 背景
- `src/3_problem.tex`: 問題設定
- `src/4_proposal.tex`: 提案手法
- `src/5_implementation.tex`: 実装
- `src/6_evaluation.tex`: 評価
- `src/7_conclusion.tex`: 結論
- `src/acknowledgement.tex`: 謝辞

必要に応じて章を追加・削除してください．その場合は `thesis.tex` の `\input` 行も編集してください．

### 4. 参考文献の追加

`cites.bib` に BibTeX 形式で参考文献を追加してください．

```bibtex
@article{example-article,
  author  = {著者名1 and 著者名2},
  title   = {論文のタイトル},
  journal = {ジャーナル名},
  year    = {2024}
}
```

本文中では `\cite{example-article}` のように引用します．

### 5. 図の追加

図は `figs/` ディレクトリに配置してください．LaTeX で使用する場合:

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\linewidth]{figs/your-figure.pdf}
  \caption{図のキャプション}\label{fig:your-label}
\end{figure}
```

### 6. PDF の生成

以下のコマンドで PDF を生成します．

```bash
latexmk thesis.tex
```

生成された `thesis.pdf` が論文の PDF ファイルです．

### 7. クリーンアップ

中間ファイルを削除する場合:

```bash
latexmk -c
```

PDF も含めて全て削除する場合:

```bash
latexmk -C
```

## textlint による文章校正

textlint をインストールしている場合，以下のコマンドで文章をチェックできます．

```bash
npm run lint
```

エラーを自動修正する場合:

```bash
npm run lint:fix
```

## ディレクトリ構成

```
.
├── thesis.tex           # メインファイル
├── cites.bib           # 参考文献ファイル
├── src/                # 各章の LaTeX ファイル
│   ├── titlepage.tex
│   ├── abstract_japanese.tex
│   ├── abstract_english.tex
│   ├── 1_introduction.tex
│   ├── 2_background.tex
│   ├── 3_problem.tex
│   ├── 4_proposal.tex
│   ├── 5_implementation.tex
│   ├── 6_evaluation.tex
│   ├── 7_conclusion.tex
│   ├── acknowledgement.tex
│   └── appendix.tex
├── figs/               # 図を格納するディレクトリ
└── README.md           # このファイル
```

## 設定ファイル

- `.latexmkrc`: latexmk の設定
- `.textlintrc.json`: textlint の設定
- `.chktexrc`: chktex の設定

必要に応じてカスタマイズしてください．

## ライセンス

このテンプレートは自由に使用・改変できます．

## トラブルシューティング

### コンパイルエラーが出る場合

1. 中間ファイルをクリーンアップしてから再コンパイル
   ```bash
   latexmk -C
   latexmk thesis.tex
   ```

2. エラーメッセージを確認し，該当箇所を修正

### 参考文献が表示されない場合

1. `cites.bib` の書式が正しいか確認
2. 本文中で `\cite{...}` を使って引用しているか確認
3. latexmk は自動的に biber を実行しますが，手動で実行する場合:
   ```bash
   biber thesis
   latexmk thesis.tex
   ```

### 図が表示されない場合

1. 図のファイルパスが正しいか確認
2. 図のファイル形式が PDF, PNG, JPG などサポートされている形式か確認
