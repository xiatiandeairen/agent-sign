<div align="center">

# agent-sign

**One written record per change: you approve it before a coding agent starts, and check the result against it afterwards.**

You see what will be done, what cannot be undone and what cannot be tested, all before any code changes.<br>
When the work is back, the same file says how far it really got.

[![Release](https://img.shields.io/github/v/release/xiatiandeairen/agent-sign?color=2b7bb9)](https://github.com/xiatiandeairen/agent-sign/releases)
[![Claude Code skill](https://img.shields.io/badge/Claude%20Code-skill-d97757)](skill/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-blue)](#license)

English · [简体中文](README.zh-CN.md)

[Quick start](#quick-start) · [Usage](#usage) · [How it works](#how-it-works) · [FAQ](#faq)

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

<sub>Part of a sample record from [`evals/files/records/close.md`](evals/files/records/close.md). The skill and its records are in Chinese. The title says "put the run time on the first line of the report", the state is `approved`, 单向门 are the one-way doors (here: the report is something others read, so changing it needs your word), and 验收 lists the acceptance cases, each as "situation → what you will see".</sub>

## Contents

- [Why agent-sign](#why-agent-sign)
- [Quick start](#quick-start)
- [Usage](#usage)
- [How it works](#how-it-works)
- [What it touches](#what-it-touches)
- [FAQ](#faq)
- [Contributing](#contributing)
- [License](#license)

## Why agent-sign

You settle a plan with a coding agent over twenty messages and say "go ahead". What it then builds comes from its reading of those messages, and what you get back is "done".

| Problem | What agent-sign does |
| --- | --- |
| The plan is spread over a conversation, and another session cannot pick it up | One Markdown file in the repository holds the intent, the acceptance cases and the scope, in the words and numbers you agreed on |
| You approve without noticing that something cannot be undone | Changes to public commands, data formats and project rules are listed apart as one-way doors, conflicts with the project's own documents first, quoted with file and line |
| A case turns out to be untestable when the work is finished | Before you approve, the record says which cases need a device, an account or your own eyes, and what could stand in for them |
| "Done" covers everything from "it compiles" to "it works" | The closing check gives one of four levels, set by the weakest case. A case that never ran at its real entry point makes the whole record "not finished" |

Boundary: agent-sign writes and checks the record. It does not judge whether the plan is good, write the code, run the tests or collect evidence.

## Quick start

```bash
git clone https://github.com/xiatiandeairen/agent-sign
cd agent-sign
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/agent-sign
```

Then, in Claude Code, settle on a plan and say "use agent-sign to draft the record". You get a file in `.agents/feature/` and a short message with what is yours to decide; nothing is implemented until you approve.

To stay on a release instead of the latest commit, run `git checkout v0.1.0` in the clone. The skill is plain Markdown and needs no other program.

## Usage

Talk to the agent; there is no command to learn.

| You say | What happens |
| --- | --- |
| "Draft the record for this plan" | Writes `.agents/feature/YYYY-MM-DD-<slug>.md` (`.agents/bugfix/` for a bug), checks it, and stops for your approval |
| "Approved" | Sets the state to `approved` and changes nothing else. Implementing it is up to whoever carries it out |
| "It is delivered, do the closing check" | Appends the results, what differed from the plan and where the evidence is; tells you what is missing and who can supply it |
| "I accept what is missing, close it" | Writes down what you accepted, in your words and with the date. The level stays as it was |

The record is always in one of three states:

| State | Meaning |
| --- | --- |
| `draft` | Written, not approved. Also where it returns when the content has to change |
| `approved` | You approved this content. It stays here during the work and while anything is missing |
| `done` | The closing check found it trustworthy and the goal reached, or you accepted what was missing |

And the closing check reports one of four levels: not finished (未完成), actions carried out (动作已执行), mechanism in effect (机制已生效), goal reached (目标已达成).

## How it works

```mermaid
flowchart LR
    P["plan or root cause<br/>agreed in the session"] --> D["draft<br/>five checks"]
    D --> Q{"you"}
    Q -- "change it" --> D
    Q -- "approve" --> A["approved"]
    A --> W["an agent does the work<br/>(not agent-sign)"]
    W --> C["closing check<br/>six checks"]
    C -- "something is missing" --> W
    C -- "trustworthy, goal reached" --> F["done"]
    C -- "you accept what is missing" --> F
```

- **Before approval**, five checks: true to what you agreed, conflicts with the project's rules, scope, whether every case can be tested, and instructions that do not belong in a plan.
- **After delivery**, six checks: coverage, evidence, scope, decisions the agent made alone, one-way doors, and where the work came from.
- **The project's rules** are found from `AGENTS.md`, `CLAUDE.md` or the README, wherever the project keeps them. No particular layout is required.
- The template is [`skill/assets/record.md`](skill/assets/record.md).

## What it touches

It reads your repository and writes one Markdown file per change under `.agents/feature/` or `.agents/bugfix/`. It does not commit, does not push, runs no program of its own and sends nothing anywhere.

## FAQ

<details>
<summary><b>Is this worth it for a one-line fix?</b></summary>

No. It pays off when something is hard to undo, when others depend on it, or when the work goes to another session.
</details>

<details>
<summary><b>Can I use it without Claude Code?</b></summary>

The skill is Markdown that any agent able to read files can follow. It is written for Claude Code, and its scenarios have only been run there.
</details>

<details>
<summary><b>Why are the records in Chinese?</b></summary>

The skill and the template are written in Chinese. There is no English version yet.
</details>

## Contributing

Issues and pull requests are welcome. If you change `skill/`, compare the agent's behaviour before and after on the scenarios it affects in [`evals/evals.json`](evals/evals.json), and say in the pull request which ones you ran. How versions are numbered and released is in [RELEASING.md](RELEASING.md).

## License

Licensed under either of [Apache License, Version 2.0](LICENSE-APACHE) or [MIT license](LICENSE-MIT) at your option.
