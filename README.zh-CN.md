<div align="center">

# agent-sign

**每次改动一份执行记录：agent 动手前你先批准，做完对着同一份核对。**

要做成什么、哪些撤不回、哪些到时候验不了，动代码之前就看得到；<br>
交付之后，还是这份文件告诉你真正做到了哪一级。

[![Release](https://img.shields.io/github/v/release/xiatiandeairen/agent-sign?color=2b7bb9)](https://github.com/xiatiandeairen/agent-sign/releases)
[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](skill/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#许可证)

[English](README.md) · 简体中文

[快速开始](#快速开始) · [用法](#用法) · [原理](#原理) · [常见问题](#常见问题)

</div>

<br>

```markdown
# av end 的报告第一行写这次执行的耗时

类型: feature · 来源: 会话中确认的方案 · 状态: approved

## 单向门

1. 改报告 `report.txt` 的内容：契约面（`.agents/context/contracts.md` 报告一行），用户已确认可以加一行，不动其余行。

## 验收

- U1 正常执行一次验证后 `av end` → `report.txt` 第一行是"耗时 N 分钟"，N 与实际相符
- U2 有约束没登记时 `av end` → 仍然退出码 3、不出报告，行为和改动前一样
```

<sub>节选自样例记录 [`evals/files/records/close.md`](evals/files/records/close.md)。"单向门"是做了就难撤回、要你单独拍板的事；"验收"每条写成"情形 → 你会看到什么"。</sub>

## 目录

- [为什么用 agent-sign](#为什么用-agent-sign)
- [快速开始](#快速开始)
- [用法](#用法)
- [原理](#原理)
- [它会动什么](#它会动什么)
- [常见问题](#常见问题)
- [参与贡献](#参与贡献)
- [许可证](#许可证)

## 为什么用 agent-sign

你和 agent 来回二十条消息定下一个方案，说一句"去做吧"。它接下来照着自己对这些消息的理解去做，最后交回一句"做完了"。

| 问题 | agent-sign 怎么解决 |
| --- | --- |
| 方案散在对话里，换个会话接不上 | 仓库里一份 Markdown 写清意图、验收和范围，措辞和数字照搬你们定下的 |
| 批准时没注意到有的事撤不回 | 改对外命令、数据格式、项目规则的，单独列成"单向门"；和项目文档冲突的排最前，附原文和文件行号 |
| 做完才说某一条验不了 | 批准之前就写明哪几条要设备、账号或你亲眼看，以及能用什么代替 |
| "做完了"可以是编译通过，也可以是真的能用 | 结束检查给出四级之一，按最弱的一条算；有一条没在真实入口跑过，整份就是"未完成" |

边界：agent-sign 只写记录、核对记录。方案好不好、写代码、跑测试、取证据，都不归它。

## 快速开始

```bash
git clone https://github.com/xiatiandeairen/agent-sign
cd agent-sign
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/agent-sign
```

然后在 Claude Code 里定好方案，说"用 agent-sign 起草执行记录"。你会得到 `.agents/feature/` 下的一份文件，和一条写着要你定什么的短消息；你批准之前不会开始实施。

想停在某个发布版，而不是跟着最新提交走，在克隆的目录里执行 `git checkout v0.1.0`。skill 只有 Markdown，不依赖别的程序。

## 用法

直接跟 agent 说，没有命令要学。

| 你说 | 会发生什么 |
| --- | --- |
| "把这个方案起草成执行记录" | 写出 `.agents/feature/YYYY-MM-DD-<slug>.md`（修 bug 的在 `.agents/bugfix/`），检查一遍，停下等你批准 |
| "批准" | 状态改成 `approved`，其他都不动；实施由执行的一方来做 |
| "交付了，做结束检查" | 追加结果、和方案不一样的地方、证据在哪；告诉你还缺什么、谁能补 |
| "接受，收尾" | 把你接受了哪几条、原话和日期写进去；完成等级不变 |

记录只有三种状态：

| 状态 | 含义 |
| --- | --- |
| `draft` | 写好了，还没批准；批准后要改内容的也退回这里 |
| `approved` | 你批准了这份内容；做的过程中、还有缺口时都停在这里 |
| `done` | 结束检查可信且目标已达成，或你接受了剩下的缺口 |

结束检查给出四级之一：未完成、动作已执行、机制已生效、目标已达成。

## 原理

```mermaid
flowchart LR
    P["会话里确认过的<br/>方案或根因"] --> D["draft<br/>五维检查"]
    D --> Q{"你"}
    Q -- "要改" --> D
    Q -- "批准" --> A["approved"]
    A --> W["agent 实施<br/>（不归 agent-sign）"]
    W --> C["结束检查<br/>六维"]
    C -- "有缺口" --> W
    C -- "可信，目标已达成" --> F["done"]
    C -- "你接受剩下的缺口" --> F
```

- **批准之前**查五维：是否忠实于你们定的、和项目规则有没有冲突、范围、每条能不能验、有没有夹带不该有的指令。
- **交付之后**查六维：覆盖、证据、范围、agent 自己定的事、单向门、溯源。
- **项目规则**从 `AGENTS.md`、`CLAUDE.md` 或 README 顺着找，放在哪都行，不要求固定的目录结构。
- 模板见 [`skill/assets/record.md`](skill/assets/record.md)。

## 它会动什么

读你的仓库，每次改动在 `.agents/feature/` 或 `.agents/bugfix/` 下写一份 Markdown。不提交、不推送，不运行自带的程序，也不向外发送任何东西。

## 常见问题

<details>
<summary><b>改一行也要用它吗？</b></summary>

不用。事情难撤回、有别人依赖，或者要交给另一个会话做时，它才划算。
</details>

<details>
<summary><b>不用 Claude Code 能用吗？</b></summary>

skill 是 Markdown，能读文件的 agent 都可以照着做。不过它是为 Claude Code 写的，评测场景也只在那里跑过。
</details>

<details>
<summary><b>有英文版吗？</b></summary>

skill 和模板目前只有中文。
</details>

## 参与贡献

欢迎提 issue 和 pull request。改了 `skill/` 的，在 [`evals/evals.json`](evals/evals.json) 里受影响的场景上对比改前改后的行为，并在 pull request 里写明跑了哪几个。版本号怎么定、怎么发布见 [RELEASING.md](RELEASING.md)。

## 许可证

可任选 [Apache License, Version 2.0](LICENSE-APACHE) 或 [MIT license](LICENSE-MIT)。
