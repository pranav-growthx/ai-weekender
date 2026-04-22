# quick setup — buildathon

everything you need installed and logged into before kickoff. budget: 30–45 mins.

## what we're installing

| tool | what it does | why |
|---|---|---|
| homebrew (mac) / winget (win) | package manager | install everything else from one place |
| node.js (LTS) | javascript runtime + npm | most of your stack runs on node |
| python 3 | scripting, scraping, glue | for anything node can't do cleanly |
| git | version control | nothing ships without it |
| github cli (`gh`) | github from the terminal | clone, push, PRs, issues without leaving the shell |
| claude code (`claude`) | ai pair-programmer in your terminal | this is who actually writes most of the code |
| vercel cli (`vercel`) | deploy web apps | your frontend/backend go live here |
| convex | realtime backend + database | no-sql + functions + auth without writing your own backend |

**not installed globally:** convex is pulled in per-project via `npm i convex`. one cli per project, not a system-wide binary.

using Codex instead of Claude Code? use this for node, git, github, vercel, and convex, then follow [`codex-setup.md`](./codex-setup.md) for the coding agent.

want to speak instead of type? follow [`wispr-flow-setup.md`](./wispr-flow-setup.md) after this.

## step 1 — run the setup script

### macos

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/YOUR_REPO/main/resources/setup-mac.sh -o setup-mac.sh
chmod +x setup-mac.sh
./setup-mac.sh
```

or clone the repo and run `./resources/setup-mac.sh`.

what happens:
- xcode command line tools (prompts a popup — click install, wait)
- homebrew
- node, python, git
- github cli
- claude code (via native installer at `claude.ai/install.sh`)
- vercel cli (via npm global)
- asks for your name + email for git config

takes 5–15 mins depending on what's already installed.

### windows

```powershell
Invoke-WebRequest https://raw.githubusercontent.com/YOUR_ORG/YOUR_REPO/main/resources/setup-windows.ps1 -OutFile setup-windows.ps1
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup-windows.ps1
```

or clone the repo and run `.\resources\setup-windows.ps1`.

run in regular powershell — the script uses `winget`, which handles admin elevation on its own. do **not** run powershell-as-admin; npm global installs there go to the wrong place.

if `winget` is missing: install "app installer" from the microsoft store, then re-run.

after the script finishes, **close and reopen powershell** once so `claude` and `vercel` appear on your PATH.

## step 2 — make accounts

### github
- signup: https://github.com/signup
- use the email you'll put in git config
- pick a username you'll live with; it's your public handle

### vercel
- go to https://vercel.com/signup
- click **continue with github** — do not make a separate email/password account. vercel's github integration is the whole point; you want one identity.

### convex
- go to https://dashboard.convex.dev
- click **sign in with github** — same reason as above.

### anthropic
- **claude code:** you'll log in inside the cli in step 3. if you already have a claude max plan, that account works — no separate anthropic console setup needed.

Codex users: skip the Claude login if you do not have Claude access. use [`codex-setup.md`](./codex-setup.md) for the coding agent.

## step 3 — link your accounts

### github cli (ssh, not https)

ssh is faster at auth, doesn't prompt for tokens, and plays cleaner with `gh` for the whole weekend.

```bash
gh auth login
```

answer the prompts:
1. **what account?** → `github.com`
2. **protocol?** → `SSH`
3. **upload your ssh public key?** → `Yes` (if it asks you to generate a key, say yes; leave the passphrase empty for speed, or add one and use `ssh-agent`)
4. **how to authenticate?** → `Login with a web browser`
5. copy the one-time code, press enter, paste it in the browser, authorize

verify:
```bash
gh auth status
ssh -T git@github.com
```

`ssh -T git@github.com` should say "Hi `<username>`! You've successfully authenticated".

### claude code

```bash
claude
```

first run opens a browser for login. use your anthropic max account. once logged in, you can `/exit` and re-enter any directory to start coding.

sanity check:
```bash
claude --version
```

### vercel

```bash
vercel login
```

choose **continue with github** — matches the account you made in step 2.

verify:
```bash
vercel whoami
```

### convex

convex is per-project, so you'll log in the first time you run it inside a project:

```bash
mkdir buildathon && cd buildathon
npm init -y
npm install convex
npx convex dev
```

first run opens a browser — sign in with github. convex creates a dev deployment and wires a `.env.local` for you. this is your real sprint folder, same as guide 4 in the beginner setup.

## step 4 — verify the whole chain

paste this into your terminal. every line should print a version, not an error:

```bash
node --version
npm --version
python3 --version      # windows: python --version
git --version
gh --version
claude --version
vercel --version
gh auth status
vercel whoami
```

if all nine return clean, you're done.

## troubleshooting

**`command not found: claude` (or `vercel`) right after install**
open a new terminal window. new PATH entries only appear in shells started after the install.

**mac: `claude` still not found after reopening terminal**
```bash
echo 'export PATH="$HOME/.claude/local/bin:$PATH"' >> ~/.zprofile
source ~/.zprofile
```
then run `claude --version`.

**`npm install -g` fails with EACCES on mac**
don't `sudo`. fix npm's prefix:
```bash
mkdir -p ~/.npm-global
npm config set prefix ~/.npm-global
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zprofile
source ~/.zprofile
```
then re-run the install.

**windows: `claude` installed but not found**
```powershell
[Environment]::SetEnvironmentVariable("Path", "$env:Path;$env:USERPROFILE\.claude\local\bin", "User")
```
then restart powershell.

**`gh auth login` hangs on ssh step**
cancel it, then generate an ssh key manually:
```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```
press enter through the prompts. then re-run `gh auth login` and choose "upload existing key".

**`npx convex dev` says "not logged in"**
run `npx convex login` explicitly, then re-run `npx convex dev`.

**corporate laptop / MDM blocking installs**
brew, winget, or npm will fail with permission errors. use a personal machine. buildathon is not worth debugging your work IT.

## what's next

once all nine checks pass in step 4, you're ready for kickoff.

optional but useful: set up [wispr flow](./wispr-flow-setup.md) so you can dictate prompts instead of typing everything.
