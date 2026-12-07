# TeamKit

A minimal team-governance kit for Claude Code: one rules file and one subagent.

- The lead is the session's own model (Fable or Opus).
- The seat is one subagent, `sonnet-xhigh` (Sonnet, effort xhigh).

## The 3 rules

1. Study or planning, when the user asks for it: the lead and `sonnet-xhigh` do it.
2. Execution: the lead does sensitive, complex and simple work; `sonnet-xhigh` does medium and hard work.
3. Review, when the user asks for it: the lead and `sonnet-xhigh` do it.

The work classes are defined in `.claude/rules/team-governance.md`.

## Install

Get the kit with `git clone https://github.com/raminahhas90/claude-teamkit`, then run an installer from its folder.

From this folder, give the project folder, or `~` for all your projects. Quote a path that has spaces. A folder that does not exist is created.

```sh
sh install.sh /path/to/project
sh install.sh ~
```

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -Target C:\path\to\project
powershell -ExecutionPolicy Bypass -File install.ps1 -Target ~
```

Both create the 2 folders if missing, copy 2 files, and replace files of the same name:

- `.claude/rules/team-governance.md`
- `.claude/agents/sonnet-xhigh.md`

Start a new Claude Code session after installing: the rules load when a session starts.

For a team, install into the project folder and commit the 2 files: everyone who clones the project gets the same rules.

## License

MIT, see `LICENSE`.
