# overleaf-export Specification

## Purpose
提供一個可直接上傳到 Overleaf 並成功編譯的論文壓縮檔，讓作者不需在本機安裝 LaTeX 即可繼續編輯。

## Requirements

### Requirement: Overleaf-ready archive
系統 SHALL 產生 `dist/musicmcp-overleaf.zip`，其根目錄直接包含 `main.tex`、`refs.bib` 及論文引用的所有圖檔。

#### Scenario: Upload to Overleaf
- **WHEN** 使用者在 Overleaf 選擇 New Project → Upload Project 並上傳該壓縮檔
- **THEN** Overleaf 以 `main.tex` 為主檔成功編譯出 PDF，沒有缺檔錯誤

### Requirement: Self-contained sources
壓縮檔 MUST NOT 依賴 Overleaf 預設 TeX Live 以外的自訂 class 或套件檔，圖形 SHALL 以 LaTeX 原生方式（如 TikZ）或隨附圖檔提供。

#### Scenario: No missing packages
- **WHEN** 在 Overleaf 預設編譯器（pdfLaTeX）下編譯
- **THEN** 不出現 `File not found` 或 `Undefined control sequence` 錯誤

### Requirement: Reproducible packaging
系統 SHALL 提供一個打包腳本，從 `paper/` 重新產生壓縮檔。

#### Scenario: Re-run packaging
- **WHEN** 使用者修改 `paper/main.tex` 後執行打包腳本
- **THEN** `dist/musicmcp-overleaf.zip` 被重新產生並包含最新內容
