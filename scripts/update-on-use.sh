#!/bin/sh
# Run from the skill repository, even when Codex was opened in another project.
set -eu
cd -P "$(dirname "$0")/.."
[ "$(git rev-parse --show-toplevel 2>/dev/null)" = "$(pwd -P)" ] || exit 0
[ "$(git config --local --bool --get juusSkills.updateOnUse)" = true ] || exit 0

case "$(git config --local --get remote.origin.url)" in
    https://github.com/Oran929/JUUS_Skills|https://github.com/Oran929/JUUS_Skills.git|git@github.com:Oran929/JUUS_Skills|git@github.com:Oran929/JUUS_Skills.git|ssh://git@github.com/Oran929/JUUS_Skills|ssh://git@github.com/Oran929/JUUS_Skills.git) ;;
    *) echo "跳过更新：origin 已改变，沿用本地技能。"; exit 0 ;;
esac

check_worktree() {
    if [ "$(git symbolic-ref --quiet --short HEAD)" != main ] ||
       [ "$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null)" != origin/main ]; then
        echo "跳过更新：当前没有在跟踪 origin/main 的 main 分支上。"
        exit 0
    fi
    changes=$(git status --porcelain --untracked-files=normal --ignore-submodules=none)
    if [ -n "$changes" ]; then
        echo "跳过更新：技能仓库有未提交的改动，沿用本地技能。"
        exit 0
    fi
}

check_worktree
export GIT_TERMINAL_PROMPT=0
git fetch --quiet --no-tags --no-recurse-submodules origin refs/heads/main:refs/remotes/origin/main
check_worktree
local_tip=$(git rev-parse HEAD)
remote_tip=$(git rev-parse refs/remotes/origin/main)
if [ "$local_tip" = "$remote_tip" ]; then
    echo "已是最新版本。"
elif git merge-base --is-ancestor "$local_tip" "$remote_tip"; then
    git merge --quiet --ff-only --no-autostash --no-overwrite-ignore "$remote_tip"
    echo "已更新到 $(git rev-parse --short HEAD)，请重新读取本次使用的技能说明。"
else
    echo "跳过更新：本地有远端未包含的提交，沿用本地技能。"
fi
