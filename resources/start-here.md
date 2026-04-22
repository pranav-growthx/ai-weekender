# start here

one prompt does your setup. ~5 mins of manual work, then claude drives the rest.

**time:** ~30 mins total. most of it is claude waiting for downloads.

---

## the shape

1. open terminal + install claude code — manual, ~5 mins
2. paste one prompt — claude installs everything else, walks you through signups, sets up your project

accounts are still your job (claude can't sign up for you). everything else is automated.

---

## step 1 — open your terminal

**mac**
1. press `cmd + space`
2. type `terminal`
3. press `enter`

a window opens with `yourname@Mac ~ %`. type after the `%`.

**windows**
1. press the `windows` key
2. type `powershell`
3. click **"Windows PowerShell"** (the blue one, not the ISE)

a window opens with `PS C:\Users\yourname>`. type after the `>`.

### how to paste

- **mac terminal:** `cmd + v`
- **windows powershell:** `right-click` (yes, really — not `ctrl + v`)

---

## step 2 — install claude code

**mac:**

```
curl -fsSL https://claude.ai/install.sh | bash
```

**windows** (paste each line separately, press enter after each):

```
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
```

```
irm https://claude.ai/install.ps1 | iex
```

takes ~30–60 seconds. when it finishes, **close the terminal and open a new one.** the installer adds `claude` to your PATH; only new terminals see it.

> **on codex instead?** install codex via `npm install -g @openai/codex` (node must already be installed — if it isn't, skip ahead to step 4, paste the prompt, and claude… wait, you don't have claude either. in that case: use claude code. codex support requires node first, which is a chicken-and-egg for a true beginner.) if you already have node, codex works and the prompt below runs identically — just start the session with `codex` instead of `claude` in step 3.

---

## step 3 — log in

in your new terminal:

```
claude
```

first run opens a browser. log in with your claude max account.

once the browser says you're logged in, come back to the terminal. you'll see a `>` prompt. claude is ready.

---

## step 4 — paste the prompt

copy everything inside the code block below (all of it — it's long). paste it into claude at the `>` prompt. press enter.

````
you are helping me set up my laptop for the ai weekender buildathon. i am a beginner — treat me as someone with ~zero terminal experience. be patient, explain what each command does in one short sentence before running it, and pause whenever i need to click a browser, enter a password, or type input.

**how to work:**
- do one numbered section at a time. don't batch.
- if a check shows something is already installed (e.g. brew, node), skip the install step and tell me it's already done.
- if any command fails, stop and ask me what's on screen. don't silently retry or improvise.
- don't install anything i didn't list below.
- when i need to interact (password, browser auth, make an account), pause and wait for me to say "done" before continuing.
- no bonus tools, no "while we're at it". stick to the list.

**first:** detect my OS (`uname -a` on mac/linux, or note you're in powershell on windows). tell me which OS you detected and which package manager you'll use (homebrew for mac, winget for windows). then begin section 1.

**sections, in order:**

1. **package manager.**
   - mac: install homebrew if missing. warn me i'll need to enter my mac login password once when it asks — and that the screen won't show characters as i type (that's normal).
   - windows: verify `winget` exists. if missing, stop and tell me to install "app installer" from the microsoft store.

2. **core tools.** install if missing, skip if present, verify each with `--version`, in this order:
   - node.js LTS
   - python 3
   - git
   - github cli (`gh`)

3. **git config.** ask me for my name and email, then run:
   - `git config --global user.name "<name>"`
   - `git config --global user.email "<email>"`
   - `git config --global init.defaultBranch main`

4. **accounts — pause and wait for me.** tell me to make these three accounts in order, using the same email across all three:
   - github: https://github.com/signup
   - vercel: https://vercel.com/signup — click "continue with github"
   - convex: https://dashboard.convex.dev — click "sign in with github"
   wait until i say "done" before continuing.

5. **github auth over ssh.** run `gh auth login` and walk me through each prompt:
   - github.com
   - SSH protocol
   - generate a new key, empty passphrase
   - "Login with a web browser"
   show me the one-time code before i open the browser, then wait for me to return. verify with `gh auth status` (should show my username) and `ssh -T git@github.com` (the "does not provide shell access" message is expected — it means ssh worked).

6. **vercel cli + login.**
   - install: `npm install -g vercel`
   - login: `vercel login`, i'll pick "continue with github", wait for browser auth
   - verify: `vercel whoami`

7. **project + convex.**
   - create `~/buildathon` if missing, `cd` into it
   - `npm init -y`
   - `npm install convex`
   - `npx convex dev` — interactive. walk me through the prompts: pick "a new project", suggest name `buildathon-app`, use my personal team. once you see "✔ Provisioned a dev deployment" and "Convex functions ready!", stop the process with `ctrl+c`. the one-time setup is done — we'll restart convex when we actually build.

8. **final verify.** run this block:
   - mac: `node --version && npm --version && python3 --version && git --version && gh --version && vercel --version && gh auth status && vercel whoami`
   - windows: same commands, separated with `;`, and use `python` instead of `python3`
   if every line prints a version or auth status with no errors, say "setup complete" and remind me:
   - my project lives in `~/buildathon`
   - when i start building, i'll run `npx convex dev` in one terminal and my frontend dev server in another
   - `.env.local` has my convex secrets — never commit that file

let's go. tell me which OS you detected, then start section 1.
````

---

## while claude is working

claude will pause roughly 3 times. each is expected:

1. **mac password for homebrew** (section 1). type your mac login password. the screen won't show anything as you type — that's normal, not broken.
2. **account creation** (section 4). claude can't sign up for you. it hands you back to the browser for ~3 mins, then you say "done" and it resumes.
3. **browser auth for github/vercel/convex** (sections 5, 6, 7). claude will give you a code or a link, you authorize in the browser, come back, say "done".

between pauses, claude keeps moving. read what it says before each command — you don't have to approve every line, but you should understand what's happening.

---

## when setup is complete

you'll have:
- `~/buildathon` — your working project folder
- github logged in with ssh
- vercel logged in
- convex deployment provisioned and ready to restart
- every tool verified with `--version`

close that terminal window. wednesday 8pm is the kickoff. you'll open a fresh terminal, `cd ~/buildathon`, and start building.

---

## if claude gets stuck

the manual setup docs still exist in [`old/`](./old/) — they walk through every step by hand. switch to those if claude crashes or keeps erroring out.

ping the host channel for anything weird. no dumb questions on setup day. everyone's laptop is differently cursed.
