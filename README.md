# Juu Studio · Codex 技能

两项技能可独立使用。共脑帮助你一次讨论一个会影响方案的问题。「形象与风格提取」把参考图整理成形象卡或风格卡，也可以从画册取卡，继续完成产品或画面设计。

| 技能 | 在 Codex 里这样说 |
| --- | --- |
| [共脑](skills/project-grill/SKILL.md) | `用 $project-grill 讨论项目的导出流程。先看现有实现，然后跟我逐项确认。` |
| [形象与风格提取](skills/design-reference-cards/SKILL.md) | 附上参考图后说 `用 $design-reference-cards 做一张形象卡，标出轮廓、比例和最能认出它的局部。` 或 `用我选定的图做风格卡，把要保留的和可以换的分开写。` |

## 安装

打开本目录的 `skills/`，将想使用的技能文件夹完整复制到目标项目的 `.agents/skills/`。以共脑为例，复制后应能打开 `.agents/skills/project-grill/SKILL.md`。保留每项技能内的 `agents/` 和随附资源。

如果希望个人所有项目都能用，可以把选定的技能复制到用户目录下的 `.agents/skills/`，即 macOS 的 `~/.agents/skills/` 或 Windows 的 `%USERPROFILE%\.agents\skills\`。若目标已有同名技能，先核对自己的修改，再决定是否替换。[Codex 技能目录说明](https://learn.chatgpt.com/docs/build-skills)

在目标项目的新对话里发送上表的示例。日常也可以说「调用共脑」或「给这个形象做张卡」。若安装后暂时找不到技能，重新打开 Codex。

## 项目资料

共脑可直接在聊天中讨论。需要跨聊天接续时，告诉它应更新哪份本地 Markdown 或哪篇飞书文档。使用飞书需要当前 Codex 环境已能访问该文档。

形象卡可以按随包的模板填写。风格卡以选定的参考图为封面，正文按要点分段，先写要保留的，再写可以换的，最后给出一句可直接用的描述。[形象卡模板](skills/design-reference-cards/assets/形象卡模板.md)

已有飞书画册时，把画册或记录链接交给 Codex，并说明这次是查卡做设计、制卡入册，还是更新已有卡。人按封面挑选，Agent 按卡名和类型定位记录。正文、图版和来源保存在同一条记录里。[飞书画册流程](skills/design-reference-cards/references/feishu-album.md)
