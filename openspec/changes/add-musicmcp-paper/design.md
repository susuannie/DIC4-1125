# Design

## Context

專案目前只有 OpenSpec 骨架，沒有任何程式或論文。本機未安裝 LaTeX，最終編譯在 Overleaf 上進行。作業期限為 2026-11-28，需在一天內完成草稿。動機見 proposal.md - Why；需求見 `specs/paper-manuscript` 與 `specs/overleaf-export`。

## Goals / Non-Goals

**Goals:**
- 產出結構完整、可在 Overleaf 一次編譯成功的 IEEE 研討會草稿（約 4–6 頁）
- 讓論文的 System Design 內容與本 OpenSpec change 互相對應，展示 spec-driven 寫作流程

**Non-Goals:**
- 實作並執行 MusicMCP server
- 進行使用者研究或取得真實實驗數據
- 投稿等級的文字潤飾

## Decisions

1. **單一 `main.tex`，不拆分章節檔**
   草稿篇幅短，單檔較容易在 Overleaf 檢視與給分；替代方案（`sections/*.tex` + `\input`）留待完稿時再拆。

2. **架構圖使用 TikZ 繪製，不使用外部圖檔**
   TikZ 在 Overleaf 預設 TeX Live 可用，避免遺漏圖檔，且可直接在 Overleaf 修改。替代方案（PNG/PDF 圖檔）需要額外繪圖工具與檔案管理。

3. **工具介面以表格呈現，並附一個 JSON tool-call 範例**
   符合 MCP 以 JSON Schema 描述工具的方式，讓審稿者理解 LLM 如何呼叫工具。工具定為：`generate_melody`／`edit_midi`（MIDI）、`suggest_progression`（和弦）、`check_theory`（樂理）、`export_score`（ABC/MusicXML）。

4. **評估章節寫成實驗計畫**
   指標包含：工具呼叫成功率、樂理違規率、與無工具 LLM baseline 的比較、主觀聆聽評分（MOS）。結果表全部為 `TBD`，以符合「不捏造數據」需求。

5. **參考文獻只用確定存在的文獻**
   例如 Music Transformer、MusicLM、MuseNet／Jukebox、ChatMusician、Toolformer、ReAct、Anthropic MCP 官方文件、music21、MIDI 1.0 規範、ABC notation、MusicXML、IEEEtran 等。只寫有把握的書目欄位，不確定的欄位（如頁碼）寧可省略。

6. **打包使用 PowerShell `Compress-Archive`**
   開發環境為 Windows，不需額外安裝工具；腳本為 `scripts/build-overleaf-zip.ps1`，把 `paper/` 內容放在 zip 根目錄。

## Risks / Trade-offs

- [本機無法編譯，可能存在 LaTeX 語法錯誤] → 只使用常見套件，撰寫後人工檢查括號與環境配對，並請使用者在 Overleaf 編譯回報錯誤。
- [引用書目欄位可能有誤] → 只收錄知名文獻，欄位保守填寫；作者完稿前應再核對。
- [未實作系統，論文說服力有限] → 在 Discussion 誠實說明為 work-in-progress，並列出 future work。
