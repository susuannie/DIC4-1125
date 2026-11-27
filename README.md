# DIC4 — MusicMCP: IEEE Conference Paper Draft (MCP + OpenSpec)

IEEE 研討會論文草稿 **"MusicMCP: An LLM-Driven Music Composition Assistant via the Model Context Protocol"**，以 [OpenSpec](https://github.com/Fission-AI/OpenSpec) 進行 spec-driven 規劃，並由 Claude Code 產出 LaTeX。

## 專案結構

```
openspec/                       OpenSpec 規格
  config.yaml
  specs/                        正式規格（archive 後合併而來）
    paper-manuscript/spec.md    論文內容需求（章節、工具、不捏造數據、真實引用）
    overleaf-export/spec.md     Overleaf 打包需求
  changes/archive/2026-11-27-add-musicmcp-paper/
    proposal.md                 為什麼、要做什麼
    specs/                      本次變更的 delta specs
    design.md                   技術決策
    tasks.md                    實作任務清單（13/13 完成）
paper/
  main.tex                      論文本文（IEEEtran conference）
  refs.bib                      參考文獻
scripts/build-overleaf-zip.ps1  打包腳本
dist/musicmcp-overleaf.zip      上傳 Overleaf 用的壓縮檔
```

## 上傳到 Overleaf

1. 登入 [Overleaf](https://www.overleaf.com)，點 **New Project → Upload Project**。
2. 選擇 `dist/musicmcp-overleaf.zip`。
3. Overleaf 會自動以 `main.tex` 為主檔，用 pdfLaTeX 編譯。

## 修改後重新打包

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build-overleaf-zip.ps1
```

## OpenSpec 流程

```bash
npm install -g @fission-ai/openspec
openspec list --specs            # 列出正式規格
openspec validate --specs --strict  # 驗證規格
```

## 注意

- 論文的實驗結果尚未完成，表格中以紅色 `TBD` 標示，沒有任何捏造的數據。
- 作者資料在 `main.tex` 的 `\author{...}` 區塊中修改。
