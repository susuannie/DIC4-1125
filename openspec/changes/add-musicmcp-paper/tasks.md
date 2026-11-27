# Tasks

## 1. 專案結構

- [x] 1.1 建立 `paper/`、`scripts/`、`dist/` 目錄與 `.gitignore`（忽略 LaTeX 中間檔），確認目錄存在

## 2. 論文本文

- [x] 2.1 撰寫 `paper/main.tex` 前言：IEEEtran conference class、套件、標題、作者佔位區塊，確認 `\documentclass[conference]{IEEEtran}` 存在
- [x] 2.2 撰寫 Abstract、Index Terms、Introduction（動機、貢獻條列），確認各段非空
- [x] 2.3 撰寫 Related Work（LLM／神經網路音樂生成、符號音樂表示、LLM 工具使用與 MCP），確認每段至少有一個引用
- [x] 2.4 撰寫 System Design：TikZ 架構圖、工具表（四類工具含輸入輸出）、JSON tool-call 範例、創作互動流程，確認符合 `paper-manuscript` 的 System description 需求
- [x] 2.5 撰寫 Implementation 章節（MCP SDK、music21、MIDI 輸出設計），確認不宣稱未完成的成果
- [x] 2.6 撰寫 Evaluation Plan（指標、baseline、流程）與 `TBD` 結果表，確認表中沒有任何捏造數值
- [x] 2.7 撰寫 Discussion and Limitations、Conclusion，確認章節順序符合 spec

## 3. 參考文獻

- [x] 3.1 撰寫 `paper/refs.bib`，只收錄真實文獻，確認正文所有 `\cite` 鍵都在 bib 中有對應條目（以腳本比對）

## 4. Overleaf 打包

- [x] 4.1 撰寫 `scripts/build-overleaf-zip.ps1` 並執行，確認 `dist/musicmcp-overleaf.zip` 根目錄含 `main.tex` 與 `refs.bib`
- [x] 4.2 撰寫 `README.md` 說明專案、OpenSpec 結構與 Overleaf 上傳步驟，確認文件中的指令可照做

## 5. 整合驗證

- [x] 5.1 執行 `openspec validate add-musicmcp-paper`，確認通過
- [ ] 5.2 git commit，並在使用者同意後 push 到 GitHub，確認遠端 repo 出現 `openspec/` 與 `paper/`

## Workflow follow-up

- 使用者在 Overleaf 上傳 zip 並確認編譯成功後，archive 此 change。
