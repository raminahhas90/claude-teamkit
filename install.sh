#!/bin/sh
# Copies TeamKit's 2 files into <target>/.claude. Target: a project folder, or ~ for all projects.
set -e
src="$(cd "$(dirname "$0")" && pwd)/.claude"
dst="${1:?usage: sh install.sh <project-folder or ~>}/.claude"
mkdir -p "$dst/rules" "$dst/agents"
cp "$src/rules/team-governance.md" "$dst/rules/"
cp "$src/agents/sonnet-xhigh.md" "$dst/agents/"
echo "Installed into $dst"
