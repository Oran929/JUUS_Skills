# Juu Studio · Codex 技能

两项技能可独立使用。共脑帮助你一次讨论一个会影响方案的问题。「形象与风格提取」把参考图整理成形象卡或风格卡，也可以从画册取卡，继续完成产品或画面设计。

| 技能 | 在 Codex 里这样说 |
| --- | --- |
| [共脑](skills/project-grill/SKILL.md) | `用 $project-grill 讨论项目的导出流程。先看现有实现，然后跟我逐项确认。` |
| [形象与风格提取](skills/design-reference-cards/SKILL.md) | 附上参考图后说 `用 $design-reference-cards 做一张形象卡，标出轮廓、比例和最能认出它的局部。` 或 `用我选定的图做风格卡，把要保留的和可以换的分开写。` |

## 安装

将本仓库克隆到固定目录，再把所需技能链接到 Codex 能发现的技能目录。每个安装入口都指向同一份仓库文件，修改和拉取更新只需在仓库内进行。若入口已有同名目录，先保留其中的项目配置与本地修改。

在 macOS 或 Linux 上，从本仓库根目录运行以下命令即可为当前用户安装两项技能：

```sh
mkdir -p "$HOME/.agents/skills"
ln -s "$PWD/skills/project-grill" "$PWD/skills/design-reference-cards" "$HOME/.agents/skills/"
```

以上命令适用于两个目标入口都不存在的情况。仅对某个项目启用时，可将链接放进该项目的 `.agents/skills/`。Windows 也可以在 `%USERPROFILE%\.agents\skills\` 下为两个技能分别建立指向仓库目录的目录联接。工作室专属的画册或讨论记录地址写入工作区的 `AGENTS.md` 或其链接的项目文档。[Codex 技能目录说明](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

在目标项目的新对话里发送上表的示例。日常也可以说「调用共脑」或「给这个形象做张卡」。若安装后暂时找不到技能，重新打开 Codex。

### 使用时更新

用目录链接安装后，可在本仓库运行 `git config --local juusSkills.updateOnUse true`。之后，每次新请求实际用到任一技能时，Codex 会先执行仓库的更新脚本。同一请求用到两项技能时共用一次检查。拉到新提交后，Codex 重新读取技能说明，再处理当前请求。

检查针对 `Oran929/JUUS_Skills` 的 `origin/main`。在干净的 `main` 分支上只做快进更新。本地有改动、分支已分叉或 GitHub 暂时不可达时，继续使用本地版本。可用 `git config --local juusSkills.updateOnUse false` 关闭。

## 项目资料

共脑可直接在聊天中讨论。需要跨聊天接续时，告诉它应更新哪份本地 Markdown 或哪篇飞书文档。使用飞书需要当前 Codex 环境已能访问该文档。

形象卡可以按随包的模板填写。风格卡以选定的参考图为封面，正文按要点分段，先写要保留的，再写可以换的，最后给出一句可直接用的描述。[形象卡模板](skills/design-reference-cards/assets/形象卡模板.md)

已有飞书画册时，把画册或记录链接交给 Codex，并说明这次是查卡做设计、制卡入册，还是更新已有卡。人按封面挑选，Agent 按卡名和类型定位记录。正文、图版和来源保存在同一条记录里。[飞书画册流程](skills/design-reference-cards/references/feishu-album.md)
