# paper-manuscript Specification

## Purpose
定義 MusicMCP 論文草稿的結構、內容範圍與學術誠信要求，使其符合 IEEE 研討會論文格式並可作為後續完稿的基礎。

## Requirements

### Requirement: IEEE conference format
論文 SHALL 使用 IEEEtran 文件類別的 conference 模式撰寫，並以英文撰寫正文。

#### Scenario: Document class check
- **WHEN** 檢查 `paper/main.tex` 的 `\documentclass` 宣告
- **THEN** 其類別為 `IEEEtran` 且帶有 `conference` 選項

### Requirement: Required sections
論文 SHALL 依序包含 Abstract、Index Terms、Introduction、Related Work、System Design、Implementation、Evaluation Plan、Discussion and Limitations、Conclusion 與 References。

#### Scenario: Section completeness
- **WHEN** 讀者瀏覽編譯後的 PDF
- **THEN** 上述每一個章節都存在且內容非空

### Requirement: System description of MusicMCP
System Design 章節 SHALL 描述 MusicMCP 的架構（LLM host、MCP client、MCP server、音樂工具層）以及至少四類工具：MIDI 產生／編輯、和弦進行查詢、樂理檢查、樂譜匯出（ABC 或 MusicXML）。

#### Scenario: Tool coverage
- **WHEN** 讀者查看 System Design 章節的工具表
- **THEN** 表中列出四類工具，每項皆有名稱、輸入與輸出說明

#### Scenario: Architecture figure
- **WHEN** 讀者查看 System Design 章節
- **THEN** 有一張架構圖呈現 LLM、MCP client、MCP server 與工具之間的資料流

### Requirement: No fabricated results
論文 MUST NOT 呈現未實際量測的實驗數值；尚未取得的結果 SHALL 以 `TBD` 標示，評估章節 SHALL 以實驗設計（指標、基準、流程）的形式撰寫。

#### Scenario: Placeholder results
- **WHEN** 評估章節出現結果表格
- **THEN** 所有未量測的數值欄位顯示為 `TBD`

### Requirement: Verifiable references
參考文獻 SHALL 只收錄真實存在、可查證的文獻或官方文件，且正文中每一個 `\cite` 鍵 SHALL 對應到 `refs.bib` 中的條目。

#### Scenario: Citation resolution
- **WHEN** 以 BibTeX 編譯論文
- **THEN** 不出現 undefined citation 警告

### Requirement: Author block placeholder
作者區塊 SHALL 以可替換的佔位文字呈現作者姓名、單位與 email，直到作者自行填寫。

#### Scenario: Author editing
- **WHEN** 作者打開 `main.tex`
- **THEN** 可在單一 `\author{...}` 區塊中找到並修改姓名、單位與 email
