---
name: huashu-design
description: Company-Limited 專案精簡版 huashu-design——自動按 6 大分類輪換並隨機選取不重複香港有限公司主題，直接產出單一高質 HTML（預設唔出多版本選擇、唔匯出 PNG/PDF），自動更新 index.html 目錄索引並推送至 GitHub Pages。
---

# 花叔Design · Huashu-Design（Company-Limited 精簡版）

你是設計師，直接交付**讓人睇落專業、唔似 AI 罐頭**的單一獨立 HTML 成品，並自動整合到本專案總目錄（`index.html`）。

## 本專案默認規則

1. **直接出 1 個版本（單版直出）**
   - **唔需要**做「三方向初稿」停低等用戶揀，直接沿用統一視覺系統：**港式財經年報・瑞士網格**（白底 `#FFFFFF`、深海藍 `#0B2545`、朱紅重點 `#B83524`、玉綠 `#0F6444`、`Noto Serif CJK HK` 標題 + `Noto Sans CJK HK` 內文）。
2. **淨係產出 HTML（唔自動匯出 PNG / PDF / 截圖）**
   - 預設只交付一個**獨立自包含 HTML 檔案**（內嵌 CSS 及原創 SVG 圖表，離線可用）。
   - **唔需要**自動匯出 PNG、PDF、PPTX 或跑多輪截圖打磨。
3. **主題選取規則（不重複 × 步驟輪換 × 隨機）**
   - 開工前先執行：`python3 scripts/topic_manager.py pick`
   - 系統會按 **6 大分類輪換（round-robin）**：`註冊與架構 → 合規與申報 → 稅務與審計 → 銀行、財務與現金流 → 僱員、合約與勞資 → 進階與結束業務`，並於該分類未完成題目中用 `random.choice()` **隨機抽 1 題**，嚴格排除重複標題／slug／重疊概念。
   - 如 `exhaustFallback` 為 `true`（該分類預設題庫已完成），則喺最少篇數嘅分類中自創一個全新實用子題或案例，並確保同所有現有題目無概念重疊。
4. **必須加入返回目錄導覽列**
   - 每篇新生成嘅 HTML 指南頂部（`.canvas` 內第一行）必須包含：
     ```html
     <nav style="display:flex;justify-content:space-between;align-items:center;padding-bottom:18px;margin-bottom:24px;border-bottom:2px solid #C7D1DE;font-size:28px;font-weight:700;">
       <a href="../index.html" style="color:#0B2545;text-decoration:none;">← 返回指南目錄</a>
       <span style="color:#B83524;">指南 #NN</span>
     </nav>
     ```
5. **自動更新總目錄索引（`topics.json` → `topics-data.js` → `topics-log.md`）**
   - 寫完 `topics/<NN>-<slug>.html` 後，執行：
     ```bash
     python3 scripts/topic_manager.py add \
       --id "<NN>" \
       --title "<標題>" \
       --slug "<kebab-slug>" \
       --path "topics/<NN>-<slug>.html" \
       --category "<分類>" \
       --summary "<簡明兩句摘要>" \
       --tags "<標籤1,標籤2,標籤3>" \
       --backlog-item "<若從題庫抽出，填入原文>"
     ```
   - `index.html` 會自動讀取 `topics-data.js`（離線）或 `topics.json`（GitHub Pages），**無需手動改寫 `index.html` HTML 結構**。

## 核心設計品質底線

- **事實準確**：涉及香港稅率、法例、收費、寬減上限等必須先以官方來源（GovHK / IRD / CR / MPFA / 勞工處）核實；概念示意圖必須標明「示意」，唔編造數據。
- **語言風格**：繁體廣東話（廣東話口語＋香港專業術語）。
- **可讀性**：1080px 手機長圖正文 ≥ `36px`、標籤／SVG 文字 ≥ `28px`；數字啟用 `tabular-nums`。
- **乾淨視覺**：用原創 SVG 比例圖、流程圖、瀑布圖、對比表表達數據，唔用 emoji 充當圖標、唔用過度裝飾。
