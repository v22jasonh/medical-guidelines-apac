# Medical Guidelines APAC — 中美英欧日韩港台+WHO 医疗指南 Skill

检索、核验并对比中国大陆、美国、英国、欧盟、WHO、日本、韩国、香港、台湾的
医疗指南与药品信息，并现查中国仿制药质量和疗效一致性评价通过情况
（《中国上市药品目录集》/CDE/NMPA）。

**设计原则**（与 [Starry-sky](https://github.com/v22jasonh/Starry-sky) 同源）：
官方原文优先，第三方只作线索；指南身份与现行版本分开核验；
静态清单只规定最低检索面。本仓库不内置指南全文与一致性评价名录——
两者高频更新，必须每次现查官方源。

> ⚠️ 本项目仅供信息检索与研究参考，不构成医疗建议，不能替代医生诊断与治疗。

## 覆盖范围

| 法域/组织 | 指南源 | 药品源 |
|---|---|---|
| 中国大陆 | CSCO、中华医学会、国家卫健委 | NMPA、CDE、《中国上市药品目录集》 |
| 美国 | NCCN、AHA/ACC、ADA、USPSTF、IDSA | FDA label/DailyMed、Orange Book |
| 英国 | NICE、SIGN、NHS、皇家学院 | MHRA SmPC、BNF |
| 欧盟 | ESC、ESMO、EASL、ECCO 等专科协会 | EMA EPAR/SmPC |
| WHO | WHO 指南、基本药物清单、ICD | — |
| 日本 | Mindsガイドラインライブラリ、各学会 | PMDA 添付文書 |
| 韩国 | KoMGI、KAMS、各专科协会 | MFDS 의약품안전나라 |
| 香港 | 医管局、卫生署 | 卫生署药械监管中心（CMPR） |
| 台湾 | 卫福部、各医学会 | TFDA 药品许可证 |

影像专项：ACR Appropriateness Criteria、RCR iRefer、ESR、K-CIG、
日本画像診断ガイドライン。

## 在各 AI 中使用

核心文件是 `skills/medical-guidelines-apac/SKILL.md`（Agent Skills 格式）
与 `references/SOURCE_MATRIX.md`（官方来源矩阵）。各平台适配见 `adapters/`：

- **Codex / Muse / 支持 Agent Skills 的工具**：用仓库自带安装脚本，
  不要手动拼路径（手动 Copy-Item 容易因目标目录不存在或重名报
  `os error 267 目录名称无效`）：
  - Windows PowerShell：`powershell -ExecutionPolicy Bypass -File install.ps1`
    （默认同时装到 `%USERPROFILE%\.codex\skills`（Codex 实际发现目录）和 `%USERPROFILE%\.agents\skills`；
    加 `-Target Muse` 装到 `%USERPROFILE%\.Muse\skills`）
  - macOS/Linux：`bash install.sh`（加参数 `Muse` 同理）
  - 脚本会克隆到唯一临时目录、校验 SKILL.md、覆盖旧版本、清理临时文件。
    装完重启 Codex/Muse 即可加载。
- **ChatGPT / Codex**：用 `adapters/AGENTS.md`（项目指令）或把
  `adapters/system-prompt.md` 贴进自定义 GPT / 项目说明。
- **Cursor / Windsurf / 通义灵码等 AI 编程工具**：`adapters/cursor-rules.mdc`
  放进 `.muse/rules/`（其它工具同理改名）。
- **DeepSeek / Kimi / 通义千问 / 豆包 / 文心一言等国产大模型**：把
  `adapters/system-prompt.md` 全文作为系统提示词或对话开场白发送；
  需联网检索时开启其联网搜索功能，一致性评价结论必须回 CDE/NMPA 核验。

## 目录结构

```
skills/medical-guidelines-apac/
  SKILL.md                  # 核心技能（方法、硬性规则、检索流程、输出模板）
  references/SOURCE_MATRIX.md  # 九地官方来源矩阵
adapters/
  system-prompt.md          # 通用系统提示词（国产大模型/任意聊天 AI）
  AGENTS.md                 # Codex/ChatGPT 项目指令
  cursor-rules.mdc          # Cursor 等 AI 编程工具规则
DISCLAIMER.md
```

## 版本

当前 v0.4.0（2027-01-01）。版本记录见 SKILL.md 文件头 metadata。
