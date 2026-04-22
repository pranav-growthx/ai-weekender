# codex setup — ai weekender

use this if your track uses Codex instead of Claude Code.

do the base setup first:

- [`start-here.md`](./start-here.md) if you're new to terminal setup
- [`quick-setup.md`](./quick-setup.md) if you've shipped code before

you still need node, git, github cli, vercel, and convex. Codex only replaces the `claude` coding agent. if you do not have Claude access, skip the Claude login step in the main setup.

## 1. install Codex CLI

Codex installs through npm, so node must already be installed.

```bash
npm install -g @openai/codex
```

verify:

```bash
codex --version
```

if that prints a version, the CLI is installed.

## 2. sign in

```bash
codex login
```

choose **Sign in with ChatGPT** in the browser flow. this links your ChatGPT account to Codex CLI and stores credentials locally.

verify:

```bash
codex login status
```

it should say you're logged in.

## 3. test it inside your project

go to your sprint folder:

```bash
cd ~/weekender
```

start Codex:

```bash
codex
```

try:

```text
explain this folder. don't edit files yet.
```

Codex should read the project and respond in the terminal.

## 4. use the right mode

start conservative.

```bash
codex --sandbox read-only
```

use this when you're exploring a repo or asking for a review. Codex can read files, but it cannot write files.

when you're comfortable:

```bash
codex --sandbox workspace-write
```

use this when file changes are okay inside the project folder.

for lower-friction building:

```bash
codex --full-auto
```

this is a convenience mode for sandboxed automatic work in the current workspace. avoid it during setup day unless a host tells you to use it.

## 5. windows note

OpenAI says macOS and Linux are officially supported for Codex CLI. Windows support is experimental and may require WSL.

if native PowerShell install fails:

1. install WSL
2. open Ubuntu / WSL terminal
3. install node there
4. run `npm install -g @openai/codex`
5. run `codex login`

do not spend 45 mins fighting native Windows Codex during setup. switch to WSL and move.

## 6. verify before kickoff

these should all work:

```bash
node --version
npm --version
git --version
gh auth status
vercel whoami
codex --version
```

inside `~/weekender`, this should start the agent:

```bash
codex
```

## sources

- OpenAI Help Center: https://help.openai.com/en/articles/11096431-openai-codex-ci-getting-started
- OpenAI Help Center: https://help.openai.com/en/articles/11381614
