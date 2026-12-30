---
name: helper
description: Antigravity 全局能力导航与动态装载中心，作为全域能力收敛总入口与工作区治理中枢，提供全域技能热度索引、JIT 矩阵中转调度、领域型扩展能力动态挂载 (Mount) 与极简基线一键重置。当需要查看系统能力目录、检索领域工具规程、按需挂载/卸载扩展能力、调用 /helper 指令或还原极简环境时触发。
license: MIT
metadata:
  author: cycliclab
  category: productivity
  tags: [Navigation, JIT, Mount, Skills]
---

# helper: Antigravity 全局能力导航与动态装载中心

`helper` 是全域能力的收敛总入口与工作区治理中枢：
1. **统一收敛领域与冷备工程能力**：集中索引前端交互、文档媒体、系统逆向与冷备工程规范。
2. **代理中转多级 JIT 路由体系**：收录并调度四大综合总控矩阵（`ask-matt`、`gstack-router`、`pstack-router`、`reverse-skill-router`）及三大专项路由（`code-review`、`code-audit`、`archify`）。
3. **双态执行引擎**：支持**单次 JIT 查阅态 (JIT Read)**（零常驻开销）与**动态常驻挂载态 (Workspace Mount)**（通过 `helper reset` 一键还原基线）。

## 使用流程与操作指南

### 1. 展示导航菜单
当需要查看能力目录或进行领域工具选型时，运行：
```bash
~/.local/bin/helper
```
以表格形式呈现当前基于热度动态排序的完整能力清单。

### 2. 调取、展开、挂载与三段式参数接续
输入编号、能力标识、快捷别名、`expand`/`show`/`inspect` 子命令或带尾随任务 `<prompt>`（例如 `/helper idea-refine 帮我评估这个方案` 或 `/helper expand ask-matt tdd 给登录接口补测试`）：
```bash
~/.local/bin/helper <参数1:编号|标识|别名> [参数2:子技能名|Prompt] [参数3:Prompt...]
~/.local/bin/helper expand <路由名> [子技能名] [Prompt...]   # 支持 expand / show / inspect
~/.local/bin/helper --help                                  # 支持 -h / --help / help
```
- **快捷别名与编号**：支持直接使用目录编号（如 `helper 1`），或使用路由别名 `matt`（`ask-matt`）、`gstack`（`gstack-router`）、`pstack`（`pstack-router`）、`reverse-router`（`reverse-skill-router`）。
- **Python 三段式自动解析**：`~/.local/bin/helper` 自动完成参数拆解与空格拼接：
  - 若**参数 1 为路由 JIT**（如 `ask-matt`）：取参数 2 匹配二级子技能；命中后将后续所有参数（含空格）拼接为**参数 3（Prompt）**并输出 `📝 透传任务 Prompt`；若参数 2 未命中，则回退展开全量清单并将参数 2 起完整文本作为意图 Prompt 供 Agent 推荐 2–4 个目标选项。
  - 若**参数 1 为单点 JIT 或 MOUNT**（如 `handoff`、`idea-refine`）：不存在二级子技能，直接将参数 2 起所有后续参数（含空格）拼接为完整 Prompt 并透传输出。
- **Shell 安全边界**：在对话 `/helper` 中用户无需为 `<prompt>` 加引号；若 `<prompt>` 含括号、反引号、`|`、`$` 等 Shell 元字符，Agent 须先对 `<prompt>` 做单引号安全转义（或仅传定位参数）后再调用 CLI。
- **同轮自动接续（JIT / MOUNT）**：当输出中包含 `📝 透传任务 Prompt` 或用户输入附带任务时，Agent 获取目标 `SKILL.md` 绝对路径后，**不得停下来仅汇报路径**，应在同一轮内立即 `read_file` 加载该规程并直接以此 Prompt 执行任务。
- **MOUNT 模式**：自动执行软链挂载并同步白名单，使其在当前及后续会话常驻生效。

### 3. 一键重置极简环境
当特定领域开发任务结束，需要卸载所有临时挂载的扩展技能时，运行：
```bash
~/.local/bin/helper reset
```
自动清理所有动态软链，安全恢复至 20 强原生核心基线。

## 能力索引事实源（零双源漂移）

完整能力清单、分类、模式（`JIT` / `MOUNT`）、当前动态常驻状态与实时热度排序，一律以本地 `~/.local/bin/helper` 输出为唯一事实源（数据源：`hub_stats.json`；入门模板见 `references/hub_stats.example.json`）。不在本文件重复维护全量能力表。

核心总控路由器速查（支持 `/helper <路由|别名> [子技能] [Prompt]`）：

| 路由标识 | 快捷别名 | 覆盖范围 |
| :--- | :--- | :--- |
| **`ask-matt`** | `matt` | Matt Pocock 软件工程矩阵（TDD / Review / 排错 / 架构） |
| **`gstack-router`** | `gstack` | gstack 创始人决策与发布矩阵（CEO 审查 / 护栏 / QA / 上线） |
| **`pstack-router`** | `pstack` | pstack 反 Slop 工程矩阵（60 Skills + 22 Playbooks + 24 原则） |
| **`reverse-skill-router`** | `reverse-router` | 通用逆向工程与协议分析矩阵（二进制 / 协议 / 安全） |
| **`code-review`** | — | Matt 体系双轴代码审查（Standards 与 Spec） |
| **`code-audit`** | — | 白盒代码安全与 SAST 审计 |
| **`archify`** | — | 架构拓扑与交互式 HTML 一页看板 |
| **`vue-antfu`** | — | Vue 生态最佳实践路由（`vue` / `nuxt` / `pinia` / `unocss`） |
