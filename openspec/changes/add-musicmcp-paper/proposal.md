# Proposal

## Why

DIC4 作業要求以 MCP 與 OpenSpec 產出一份 IEEE 研討會論文的 Overleaf 草稿。本變更以「MusicMCP：透過 Model Context Protocol 讓 LLM 進行音樂創作的輔助系統」為題，用 spec-driven 方式先定義論文應滿足的需求，再產出可直接上傳 Overleaf 的 LaTeX 草稿，確保內容結構完整、引用真實、不捏造實驗數據。

## What Changes

- 新增 IEEE 研討會格式（IEEEtran, conference）的論文草稿 `paper/main.tex`，題目為 *MusicMCP: An LLM-Driven Music Composition Assistant via the Model Context Protocol*。
- 論文包含：Abstract、Index Terms、Introduction、Related Work、System Design、Implementation、Evaluation Plan、Discussion & Limitations、Conclusion、References。
- 論文提出的系統：一個 MCP server，對 LLM 暴露音樂工具（MIDI 產生／編輯、和弦進行查詢、樂理檢查、ABC／MusicXML 樂譜匯出）。
- 新增 BibTeX 參考文獻 `paper/refs.bib`，僅收錄真實存在的文獻。
- 新增 Overleaf 上傳用壓縮檔 `dist/musicmcp-overleaf.zip` 及打包腳本。
- 尚未實作的實驗結果一律以 `TBD` 標記，不捏造數據。

## Capabilities

### New Capabilities
- `paper-manuscript`: 論文本文的結構、內容與學術誠信要求（章節、系統描述、評估計畫、引用規範）。
- `overleaf-export`: 將論文來源打包成可在 Overleaf 直接編譯的壓縮檔。

### Modified Capabilities
（無）

## Impact

- 新增 `paper/`（main.tex、refs.bib、figures）、`scripts/`（打包腳本）、`dist/`（輸出壓縮檔）。
- 編譯依賴：Overleaf 內建的 TeX Live 與 IEEEtran 類別，本機不要求安裝 LaTeX。
- 本變更不實作 MusicMCP server 程式本身；論文僅描述系統設計與評估計畫。
