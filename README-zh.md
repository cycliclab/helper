<div align="center">

# 🧭 helper

面向 AI Coding Agent 的全局能力导航、热度动态排序 JIT 路由与工作区技能动态装载中心。

[![License: MIT](https://img.shields.io/badge/license-MIT-yellow.svg)](LICENSE)
[![Python 3](https://img.shields.io/badge/python-3.9%2B-blue.svg)](bin/helper)
[![Skills](https://skills.sh/b/cycliclab/helper)](https://skills.sh/cycliclab/helper/helper)

**[English](README.md) · [简体中文](README-zh.md)**

</div>

`helper` 在保持常驻核心基线极简、不浪费上下文 Token 的前提下，统一收敛数十项领域能力与多级 JIT 路由器。支持 **单次 JIT 查阅**、**二级路由展开** 与 **工作区动态挂载 (`MOUNT`)**，并提供一键重置回原生基线的生命周期管理。

## 核心亮点

- **极简常驻与冷备按需加载**：仅核心基线技能常驻系统提示词，其余领域与冷备技能通过 JIT 路径按需调阅，零闲置 Token 开销。
- **Python 三段式参数解析**：`bin/helper` 自动拆解 `<参数1> [参数2] [参数3...]`，区分路由 JIT 与单点 JIT，智能匹配二级子技能并将后续空格分隔文本拼接为完整 Prompt 透传给 Agent 同轮执行。
- **工作区动态挂载 (`MOUNT`)**：调用交互/视觉/逆向等连续工作流技能时自动创建软链并更新 `skills.json` 白名单（面向 Antigravity / `gemini-multi` 的 20 项 `CORE_SKILLS_BASELINE` 基线）；任务完成后通过 `helper reset` 一键卸载。
- **综合热度自动排序**：按 `60% 调用频次 + 40% 时间衰减` 动态计算能力热度评分。

## 环境要求

- Python 3.9+
- 支持 `SKILL.md` 技能目录的 Agent 运行时（如 Antigravity CLI、Gemini CLI、Claude Code；其中 `skills.json` 白名单联动与 `reset` 基线针对 Antigravity / `gemini-multi`）

## 安装方式

```bash
# 1. 安装 Skill 定义
mkdir -p ~/.agents/skills
cp -r skills/helper ~/.agents/skills/

# 2. 安装 CLI 工具
mkdir -p ~/.local/bin
install -m 755 bin/helper ~/.local/bin/helper

# 3. 初始化能力索引配置（示例配置中的 ~/ 路径会在运行时自动展开）
mkdir -p ~/.gemini/config
cp skills/helper/references/hub_stats.example.json ~/.gemini/config/hub_stats.json

# 4. （可选，Antigravity / gemini-multi）如需 MOUNT / reset 联动，确保存在 skills.json：
# 结构示例：{"entries": [{"path": "<绝对路径-skills-dir>", "include_only": [...]}]}
```

支持通过环境变量自定义路径：`GEMINI_CONFIG_DIR`、`AGENTS_HOME`、`HELPER_HUB_STATS`、`HELPER_SKILLS_JSON`。

## 使用方法

```bash
# 查看 CLI 帮助（支持 -h / --help / help）
~/.local/bin/helper --help

# 查看按热度排序的全局能力目录
~/.local/bin/helper

# 按编号、标识或路由别名（matt / gstack / reverse-router）调取能力
~/.local/bin/helper 1
~/.local/bin/helper idea-refine

# 展开二级 JIT 路由（支持 expand / show / inspect）或直达子技能并透传 Prompt
~/.local/bin/helper ask-matt
~/.local/bin/helper expand ask-matt tdd 给登录接口补单元测试

# 一键卸载所有动态挂载的扩展技能，恢复 20 强核心基线
~/.local/bin/helper reset
```

## 仓库结构

```text
helper/
├── README.md
├── README-zh.md
├── LICENSE
├── .gitignore
├── bin/
│   └── helper                         # 可移植 Python CLI 路由与挂载总控
├── skills/
│   └── helper/
│       ├── SKILL.md                   # Skill 规程与同轮接续契约
│       └── references/
│           └── hub_stats.example.json # 能力索引示例模板
└── evals/
    ├── trigger-eval-set.json          # 触发词正反例评测集
    └── run_self_test.sh               # 一键自检与三段式参数解析测试
```

## 质量验证

运行内置回归自检脚本：

```bash
bash evals/run_self_test.sh
```

## 开源协议

[MIT](LICENSE)
