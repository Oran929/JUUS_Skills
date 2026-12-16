# Juu Studio · Codex 技能

在 [skills/](skills/) 下按任务选择技能，每个目录的 `SKILL.md` 说明适用场景和具体流程。

| 技能 | 在 Codex 里这样说 |
| --- | --- |
| [共脑](skills/project-grill/SKILL.md) | `用 $project-grill 分批讨论导出流程，说明各选项的影响，记录我确认的决定。` |
| [共脑 · 开发协作](skills/project-grill/SKILL.md#按当前任务选择) | `用 $project-grill 和我分批定需求，再规划每阶段的范围、成果和验收标准。计划定好后你自主开发、测试，逐阶段交给我验收。` |
| [形象与风格提取](skills/design-reference-cards/SKILL.md) | 附上参考图后说 `用 $design-reference-cards 做一张形象卡，标出轮廓、比例和最能认出它的局部。` 或 `用我选定的图做风格卡，把要保留的和可以换的分开写。` |
| [产品配合与尺寸验证](skills/product-fit-validation/SKILL.md) | `用 $product-fit-validation 检查带膜卡夹能否放到底。先做四边试装框，保留袋角空间，注明哪些还要实测。` |
| [开合结构选型](skills/hinge-family-selection/SKILL.md) | `用 $hinge-family-selection 为可更换的盒盖选择铰链，说明备选失效的条件和最小验证办法。` |
| [水平孔的孔顶选择](skills/horizontal-bore-roof/SKILL.md) | `用 $horizontal-bore-roof 检查翻面打印后的铰耳孔顶，保留外观和轴心，给出同向试片。` |
| [卡轴装入时的弹性让位](skills/snap-pivot-travel/SKILL.md) | `用 $snap-pivot-travel 核对折叠支架卡轴的装入路径和回弹，列出试件需保留的部位。` |
| [原位转轴的净空与防脱](skills/print-in-place-clearance/SKILL.md) | `用 $print-in-place-clearance 检查收腰转轴放大间隙后的斜肩净空、首动和防脱。` |

## 安装

将本仓库克隆到固定目录，再把所需技能链接到 Codex 能发现的技能目录。每个安装入口都指向同一份仓库文件，修改和拉取更新只需在仓库内进行。若入口已有同名目录，先保留其中的项目配置与本地修改。

在 macOS 或 Linux 上，从本仓库根目录运行下例可为当前用户安装共脑。安装其他技能时，把首行改成它在 `skills/` 下的目录名。运行前确认目标目录下尚无同名入口。

```sh
skill_name=project-grill
mkdir -p "$HOME/.agents/skills"
ln -s "$PWD/skills/$skill_name" "$HOME/.agents/skills/$skill_name"
```

仅对某个项目启用时，可将链接放进该项目的 `.agents/skills/`。Windows 可以在 `%USERPROFILE%\.agents\skills\` 下为所选技能建立指向对应仓库目录的目录联接。[Codex 技能目录说明](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

在目标项目的新对话里发送上表的示例。日常也可以说「调用共脑」或「给这个形象做张卡」。若安装后暂时找不到技能，重新打开 Codex。

### 使用时更新

可在本仓库运行 `git config --local juusSkills.updateOnUse true` 开启更新。每个新请求首次使用本仓库技能时，从 `SKILL.md` 的真实目录向上两级找到仓库根目录。若仓库本地配置 `juusSkills.updateOnUse` 为 `true`，在根目录运行 `sh scripts/update-on-use.sh`。同一请求共用一次检查。拉到新提交后，重新读取本次用到的技能说明和资料，再处理请求。

[更新脚本](scripts/update-on-use.sh)检查 `Oran929/JUUS_Skills` 的 `origin/main`，在干净的 `main` 分支上只做快进更新。本地有改动、分支已分叉或更新失败时，说明原因，继续使用本地版本。可用 `git config --local juusSkills.updateOnUse false` 关闭。

## 维护与同步

- 工作室自有技能统一在本仓库的 `skills/<技能名>/` 下维护。新增技能时，在 `SKILL.md` 开头链接本页的「使用时更新」约定，并在上表添加入口和调用示例。项目专属地址与约定保存在对应工作区，通过该工作区的 `AGENTS.md` 及其链接的资料索引查找。
- 修改本仓库后，核对受影响的技能入口、相对链接和实际差异。只暂存本次任务的文件，在同一次任务中将相关改动一并提交到 `main`，推送到 `Oran929/JUUS_Skills` 的 `origin/main`。
- 若远端已有新提交，先整合并保留双方的改动，再推送。回读远端 `main` 确认其包含本次提交后，再报告同步完成。

## 项目资料

共脑可直接在聊天中讨论。需要跨聊天接续时，告诉它应更新哪份本地 Markdown 或哪篇飞书文档。使用飞书需要当前 Codex 环境已能访问该文档。

开发协作沿用共脑的同一个入口和议题。按当前步骤读取说明，支持从已有计划、返修意见或待验收版本接续。计划按交付成果和验收标准组织，不估工期。自测后交给主理人试用，确认通过再结束本阶段。

制卡见[形象与风格提取](skills/design-reference-cards/SKILL.md)，可直接填写[形象卡模板](skills/design-reference-cards/assets/形象卡模板.md)。已有飞书画册时，把画册或记录链接交给 Codex。[飞书画册流程](skills/design-reference-cards/references/feishu-album.md)
