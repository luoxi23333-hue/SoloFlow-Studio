# One-Person Creator Studio

> 把你的 AI Agent 变成一支 8 人内容团队。

一个开源的一人公司系统，利用 Hermes Agent 的 skills 架构，为个人 IP 创作者配备 8 个 AI 员工，覆盖从选题到变现的全流程。

## 架构概览

```
                    ┌─────────────┐
                    │    你 (CEO)  │
                    │  IP_PROFILE  │
                    └──────┬──────┘
                           │ 统帅所有
         ┌─────────────────┼─────────────────┐
         │                 │                 │
    ┌────┴────┐      ┌────┴────┐      ┌────┴────┐
    │ 研究组   │      │ 创作组   │      │ 运营组   │
    ├─────────┤      ├─────────┤      ├─────────┤
    │ 趋势研究员│      │ 内容策略官│      │ 增长运营 │
    │ 灵感管家 │      │ 编导/故事板│      │ 数据分析师│
    └─────────┘      │ 文案    │      └─────────┘
                      │ 剪辑师  │
                      └─────────┘
```

每个员工是一个 Hermes Agent skill，共享同一个 `IP_PROFILE.md` 作为风格锚点。

## 8 个 AI 员工

| # | 角色 | 职责 | 核心 Deliverable |
|---|------|------|-----------------|
| 1 | 📡 趋势研究员 | 热点追踪、竞品拆解、赛道研判 | 周趋势报告、选题建议 |
| 2 | 💡 灵感管家 | 灵感采集、Obsidian 打通、素材库 | 灵感数据库、内容关联图谱 |
| 3 | 📋 内容策略官 | 内容日历、主题规划、栏目设计 | 月度内容日历、栏目规划 |
| 4 | 🎬 编导/故事板 | 脚本分镜、镜头设计、节奏把控 | 分镜头脚本、拍摄大纲 |
| 5 | ✍️ 文案 | 标题、正文、口播稿、金句 | 成稿脚本、标题矩阵 |
| 6 | 🎞️ 剪辑师/后期 | 视频剪辑参数、字幕、动效、封面 | 剪辑脚本、特效建议、封面设计 |
| 7 | 📊 数据分析师 | 数据复盘、A/B 建议、增长归因 | 周报/月报、优化建议 |
| 8 | 🚀 增长运营 | 多平台发布、社群互动、变现 | 发布计划、社群 SOP |

## 快速开始

```bash
# 1. 克隆项目
git clone https://github.com/<your-username>/one-person-creator-studio.git
cd one-person-creator-studio

# 2. 填写你的 IP 档案
cp IP_PROFILE.template.md IP_PROFILE.md
# 用编辑器打开 IP_PROFILE.md，填得越详细越好

# 3. 复制进 Hermes skills 目录
cp -r roles/* ~/.hermes/skills/one-person-studio/

# 4. 与 Hermes 对话
hermes -s one-person-studio/content-strategist,one-person-studio/trend-researcher

# 或者加载所有员工
hermes -s one-person-studio/ceo-orchestrator
```

## 目录结构

```
one-person-creator-studio/
├── IP_PROFILE.template.md    ← 你要填的 IP 风格文档
├── README.md                 ← 本文件
├── roles/                    ← 8 个 AI 员工技能
│   ├── trend-researcher/     📡 趋势研究员
│   │   ├── SKILL.md
│   │   └── references/       # 模板、工具
│   ├── idea-board/           💡 灵感管家
│   │   ├── SKILL.md
│   │   └── scripts/
│   ├── content-strategist/   📋 内容策略官
│   │   ├── SKILL.md
│   │   └── templates/
│   ├── director-storyboard/  🎬 编导/故事板
│   │   └── SKILL.md
│   ├── copywriter/           ✍️ 文案
│   │   ├── SKILL.md
│   │   └── templates/
│   ├── editor-post/          🎞️ 剪辑师
│   │   └── SKILL.md
│   ├── data-analyst/         📊 数据分析师
│   │   └── SKILL.md
│   └── growth-operator/      🚀 增长运营
│       └── SKILL.md
├── scripts/                  ← 协调脚本
│   ├── content-pipeline.sh   # 完整内容生产管线
│   ├── daily-standup.sh      # 每日晨会
│   └── sync-to-obsidian.sh   # 灵感库同步
├── references/               ← 共享引用
│   └── multi-platform-specs.md  # 各平台规格
└── setup.sh                  # 一键安装
```

## 工作流示例

### 完整内容管线

```bash
# 一次对话完成从选题到发布
hermes -s one-person-studio/ceo-orchestrator
# ─> 用户说："帮我完成本周的内容生产"
# 系统自动：
#   1. 趋势研究员 → 出选题
#   2. 你审批选题
#   3. 编导 → 出脚本
#   4. 文案 → 写稿
#   5. 剪辑师 → 出剪辑参数和封面
#   6. 增长运营 → 排发布计划
```

### 日常运营

```bash
# 每天跑晨会
hermes chat -q "$(./scripts/daily-standup.sh)"
# ─> 数据分析师出昨日数据
# ─> 趋势研究员出新热点
# ─> 你决定今天做什么
```

## 哲学

一人公司不是"用 AI 替代人"，而是**让 AI 处理流程和草稿，你做决策和品质把控**。趋势研究员给你 10 个选题，你选 3 个；文案给你 5 个开头，你挑 1 个。AI 提速 10 倍，你把关保质量。

## 许可证

MIT
