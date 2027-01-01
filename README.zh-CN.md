# related-fields

[English](README.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [한국어](README.ko.md)

这是一个帮你向其他领域借鉴解决方案的智能体技能（agent skill）：查找远近不同的领域如何解决类似的问题，并检查每个思路在你的情况下是否真的可行。它主要面向用 AI 做开发的人，也适用于其他各类工作。

## 功能

1. 不用专业术语重新描述问题，并列出无法改变的条件。
2. 选取近、中、远三个领域，用各领域自己的说法进行搜索。
3. 列出每个方案发挥作用所需的条件，并逐项标明在你的情况下是成立、不成立还是未知。
4. 用大约一页的篇幅作答：最值得借鉴的思路、**不能**照搬的思路、没有调查的内容，以及第一个小测试。

每个来源都会标明实际读了多少，从 [full text]（全文）到 [from memory]（凭记忆）不等。

## 提问示例

- “其他领域解决过类似的问题吗？”
- “航空业的这个做法，能用在我们的客服团队吗？”
- “我的智能体每次交接都会丢失细节，有什么可以从别处借鉴的？”

## 安装

在 Claude Code 中运行：

```
/plugin marketplace add matthew-pot/related-fields
/plugin install related-fields@related-fields
```

也可以把 `plugin/skills/related-fields` 复制到 `~/.claude/skills/`。该文件夹遵循 [Agent Skills](https://agentskills.io) 格式，但尚未在 Claude Code 以外的工具中测试。建议在可以搜索和读取网页的环境中使用。

## 测试结果

我们在空文件夹中使用 Claude Sonnet 5.6，对比了同一请求在使用和不使用该技能时的回答。样本量较小。

| 测试 | 不使用 | 使用 |
|---|---|---|
| 逐项检查各方案所需的条件 | 3 次中 0 次 | 11 次中 11 次 |
| 遇到无关请求时不启动 | - | 5 个中 5 个 |

不使用该技能的三次回答中，一次完全没有搜索，另一次引用了没有打开过的网页。这些测试只说明回答遵循了方法，并不能证明借鉴来的思路在实际项目中有效。

## 局限

- 英文回答经常超过 500 词的目标，最多约 620 词。
- 有些来源只在搜索结果中看到过，会标为 [snippet]（搜索摘要），请只当作线索。
- 这些标签由模型填写，引用前请核对来源。
- 一次回答大约需要一分钟，搜索和读取网页合计 10 至 20 次。
- 本技能使用 Claude 的网页搜索和网页读取功能，因此根据你的问题生成的搜索词会发送给这些服务。它没有自己的服务器，也不保存任何内容。请不要写入姓名或机密信息。

## 开发

```bash
evals/run.sh skill R1 1              # 使用技能运行一条测试请求（会调用 Claude 并消耗额度）
evals/run.sh base R1 1               # 不使用技能运行同一条请求
```

运行脚本没有放在本仓库中，因为插件目录不接受脚本。请先把 [lean-trials](https://github.com/matthew-pot/lean-trials) 的 `evals/run.sh` 复制到 `evals/`。

## 相关项目

[lean-trials](https://github.com/matthew-pot/lean-trials) 用于决定何时停止试验。本技能给出的“第一个小测试”可以直接作为它的起始卡片。

全部内容均为原创撰写，并参考了以下项目的思路：[cross-domain-synthesis](https://github.com/Sandeeprdy1729/skills)（机制及其失效条件）和 [pov-expansion](https://github.com/dangeles/claude)（近、中、远领域）。

## 许可证

MIT
