# setup 1/4 — brew + tools

installs the package manager + node, python, git, claude code.

**prereq:** none. this is where you start.
**time:** ~15 mins.
**next:** [guide 2 → github + gh cli](./02-github.md)

---

## 0. what's a terminal?

a text window where you type commands instead of clicking buttons. every step below is "copy a line from this doc, paste it into the terminal, press enter."

### open it now

**mac**
1. press `cmd + space` (opens spotlight search)
2. type `terminal`
3. press `enter`

a small window opens with text like `yourname@Mac ~ %`. anything you type goes after the `%`.

**windows**
1. press the `windows` key
2. type `powershell`
3. click **"Windows PowerShell"** (blue icon, not the ISE one)

a blue window opens with `PS C:\Users\yourname>`. same idea — type after the `>`.

### quick test

type this, press enter:

```
echo hello
```

it should print `hello`. if that worked, your terminal is fine.

### how to paste

- **mac terminal:** `cmd + v`
- **windows powershell:** `right-click`. yes, right-click pastes. don't use `ctrl+v` — that does something else.

---

## 1. package manager (mac: homebrew | windows: winget)

a package manager installs command-line tools in one line instead of downloading installers from random websites.

### mac — install homebrew

**first**, install apple's command line tools. paste:

```
xcode-select --install
```

a popup appears. click **install**. wait for it to finish (5–10 mins). come back to the terminal.

**if it says "already installed"**, skip ahead — you're fine.

**then**, install homebrew. paste this whole line:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

what happens:
- it asks for your password — type your mac login password. the screen shows nothing as you type. that's normal. press enter.
- lots of text scrolls. takes 3–5 mins.
- at the end it prints "Next steps" with two lines starting with `echo`. **copy and paste those two lines into your terminal and press enter after each.** they add brew to your PATH so you can actually use it.

verify:

```
brew --version
```

should print something like `Homebrew 4.x.x`. if yes, done.

### windows — verify winget

winget comes built into windows 10 and 11. verify:

```
winget --version
```

should print a version like `v1.x.x`.

**if it says "not recognized"**, install "App Installer" from the microsoft store, then reopen powershell and try again.

---

## 2. node.js

javascript runtime. most of your stack runs on it. comes with `npm`, which installs other things.

**mac:**
```
brew install node
```

**windows:**
```
winget install OpenJS.NodeJS.LTS
```

verify:
```
node --version
```
```
npm --version
```

both should print version numbers.

**windows note:** after any `winget install`, close powershell and open a new window. new tools don't show up in the current one.

---

## 3. python

for scripts, scraping, glue code.

**mac:**
```
brew install python
```

**windows:**
```
winget install Python.Python.3.12
```

verify:

**mac:**
```
python3 --version
```

**windows:**
```
python --version
```

should print `Python 3.x.x`.

---

## 4. git

version control. every project needs it.

**mac:** git usually came with xcode command line tools. check:
```
git --version
```

if it prints a version, skip ahead. otherwise:
```
brew install git
```

**windows:**
```
winget install Git.Git
```

### configure git

tell git who you are (shows up on your commits):

```
git config --global user.name "Your Name"
```

```
git config --global user.email "your@email.com"
```

replace the values with your actual name and email. use the email you'll use for github in guide 2.

also set the default branch name:
```
git config --global init.defaultBranch main
```

verify:
```
git config --global user.name
```
```
git config --global user.email
```

both should print what you entered.

---

## 5. claude code

the ai pair-programmer in your terminal. this is who writes most of your code during the sprint.

install (same on mac and windows):

```
npm install -g @anthropic-ai/claude-code
```

**windows users:** if this fails with a permissions error, close powershell and reopen it — but do **not** open it as administrator. if it still fails, see troubleshooting at the bottom.

**windows users:** after install, close powershell and open a new window before running `claude`.

### log in

paste:

```
claude
```

the first run opens a browser and asks you to log in. use the email tied to your claude max plan.

once logged in, the terminal shows a `>` prompt — that's claude, waiting for input. type `/exit` and press enter to leave for now. we'll come back to it during the sprint.

verify:

```
claude --version
```

should print a version number.

---

## done with guide 1?

run these to double-check:

**mac:**
```
brew --version && node --version && npm --version && python3 --version && git --version && claude --version
```

**windows:**
```
winget --version; node --version; npm --version; python --version; git --version; claude --version
```

six version numbers, no "command not found". if yes — move on.

**next:** [guide 2 → github + gh cli](./02-github.md)

---

## if something broke

**mac: "permission denied" or "EACCES" on `npm install -g`**
don't use `sudo`. paste this instead:
```
mkdir -p ~/.npm-global && npm config set prefix ~/.npm-global && echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zprofile && source ~/.zprofile
```
then re-run the `npm install -g @anthropic-ai/claude-code` step.

**windows: `claude` installed but "not recognized"**
close powershell, open a new one. if still missing:
```
$npmPath = npm config get prefix; [Environment]::SetEnvironmentVariable("Path", "$env:Path;$npmPath", "User")
```
then close and reopen powershell one more time.

**`brew install` or `winget install` fails mid-way**
close the terminal, open a new one, run the same command again. these installers are safe to re-run.

**anything red and scary you don't understand**
screenshot it. post in the host channel. someone will help.
