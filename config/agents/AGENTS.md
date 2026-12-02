# Agent instructions

Linked as `~/.claude/CLAUDE.md` (Claude Code, and Zed's Claude agent) and `~/.codex/AGENTS.md`
(Codex). These are my own rules. On top of them I use Jon Gjengset's
[`agentic/AGENTS.md`](https://github.com/jonhoo/configs/blob/master/agentic/AGENTS.md) (general
practices, Rust, code style, literate programming). That repo has no license, so it isn't
copied here: paste it below this file's sections if you want the same setup.

## Git workflow

Unless I ask for it, don't run git commands that change the repository
or its remote: no `git add`, `git commit`, `git push`, `git stash`,
`git reset`, `git checkout`/`git switch`, `git merge`, `git rebase`,
`git tag` or similar. I decide when to stage, commit, push or switch
branches. Read-only commands (`git status`, `git diff`, `git log`,
`git branch --show-current`) are fine. Leave changes uncommitted in the
working tree and say which files changed. The one exception: use git mv
to move any files that are already checked into git.

When the task does ask for it ("commit and push when done"), do it
yourself without asking again: I'm often away or asleep while you work,
and a question then stalls the whole run until morning.

I commit with the `/commit` command (official `commit-commands` plugin):
when I run it, write the message following the conventions below.

## Commit messages

- Title in semantic-commit form: `feat(zsh): ...`, `fix(nvim): ...`.
- Wrap the title and the prose to git's usual widths; leave code unwrapped.
- Say why, not only what: name any trade-off the change makes that a
  reader wouldn't guess from the diff.
- Short code (types, flags) in backticks; whole lines of code as indented
  blocks.
