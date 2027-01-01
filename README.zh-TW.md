# related-fields

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [한국어](README.ko.md)

這是一個幫你向其他領域借用解決方案的代理技能（agent skill）：查找遠近不同的領域如何解決類似的問題，並檢查每個點子在你的情況下是否真的可行。它主要提供給用 AI 進行開發的人，也適用於其他各類工作。

## 功能

1. 不用專業術語重新描述問題，並列出無法改變的條件。
2. 選出近、中、遠三個領域，用各領域自己的說法進行搜尋。
3. 列出每個方案發揮作用所需的條件，並逐項標明在你的情況下是成立、不成立還是未知。
4. 用大約一頁的篇幅回答：最值得借用的點子、**無法**照搬的點子、沒有調查的內容，以及第一個小測試。

每個來源都會標明實際讀了多少，從 [full text]（全文）到 [from memory]（憑記憶）不等。

## 提問範例

- 「其他領域解決過類似的問題嗎？」
- 「航空業的這個做法，能用在我們的客服團隊嗎？」
- 「我的代理每次交接都會遺漏細節，有什麼可以從別處借用的？」

## 安裝

在 Claude Code 中執行：

```
/plugin marketplace add matthew-pot/related-fields
/plugin install related-fields@related-fields
```

也可以把 `plugin/skills/related-fields` 複製到 `~/.claude/skills/`。這個資料夾遵循 [Agent Skills](https://agentskills.io) 格式，但尚未在 Claude Code 以外的工具中測試。建議在可以搜尋和讀取網頁的環境中使用。

## 測試結果

我們在空資料夾中使用 Claude Sonnet 5.6，比較同一個請求在使用與不使用這個技能時的回答。樣本數不多。

| 測試 | 不使用 | 使用 |
|---|---|---|
| 逐項檢查各方案所需的條件 | 3 次中 0 次 | 11 次中 11 次 |
| 遇到無關的請求時不啟動 | - | 5 個中 5 個 |

不使用這個技能的三次回答中，一次完全沒有搜尋，另一次引用了沒有開啟過的網頁。這些測試只說明回答遵循了方法，無法證明借用來的點子在實際專案中有效。

## 限制

- 英文回答經常超過 500 字的目標，最多約 620 字。
- 有些來源只在搜尋結果中看過，會標為 [snippet]（搜尋摘要），請只當作線索。
- 這些標籤由模型填寫，引用前請查核來源。
- 一次回答大約需要一分鐘，搜尋和讀取網頁合計 10 至 20 次。
- 這個技能使用 Claude 的網頁搜尋和網頁讀取功能，因此根據你的問題產生的搜尋字詞會傳送給這些服務。它沒有自己的伺服器，也不儲存任何內容。請不要寫入姓名或機密資訊。

## 開發

```bash
evals/run.sh skill R1 1              # 使用技能執行一則測試請求（會呼叫 Claude 並消耗用量額度）
evals/run.sh base R1 1               # 不使用技能執行同一則請求
```

執行用的腳本沒有放在這個儲存庫中，因為外掛目錄不接受腳本。請先把 [lean-trials](https://github.com/matthew-pot/lean-trials) 的 `evals/run.sh` 複製到 `evals/`。

## 相關專案

[lean-trials](https://github.com/matthew-pot/lean-trials) 用來決定何時停止試驗。這個技能提出的「第一個小測試」可以直接作為它的起始卡片。

所有內容皆為全新撰寫，並參考了以下專案的想法：[cross-domain-synthesis](https://github.com/Sandeeprdy1729/skills)（運作機制及其失效條件）和 [pov-expansion](https://github.com/dangeles/claude)（近、中、遠領域）。

## 授權條款

MIT
