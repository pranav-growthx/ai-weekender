# setup 2/4 — github + gh cli

creates a github account, installs the github cli, and sets up ssh auth so you can push code without typing passwords all week.

**prereq:** [guide 1](./01-tools-and-claude.md) done (you have brew/winget + git).
**time:** ~10 mins.
**next:** [guide 3 → vercel + vercel cli](./03-vercel.md)

---

## 1. make a github account (browser)

1. go to https://github.com/signup
2. enter the same email you used for git config in guide 1
3. pick a username you'll live with — it's public, shows up on every repo you create
4. verify your email when github sends the confirmation link

skip if you already have a github account.

---

## 2. install the github cli

`gh` lets you use github from the terminal — clone repos, create pull requests, authenticate — without touching the browser much.

**mac:**
```
brew install gh
```

**windows:**
```
winget install GitHub.cli
```

verify:
```
gh --version
```

should print `gh version 2.x.x`.

**windows users:** close powershell and open a new window if `gh` isn't recognized.

---

## 3. log in with ssh

ssh is how your laptop proves to github that it's you, without typing a password every time. `gh auth login` walks you through setting it all up.

paste:

```
gh auth login
```

it asks a series of questions. here's exactly what to pick:

### q1: "What account do you want to log into?"
press `enter`. defaults to `GitHub.com`.

### q2: "What is your preferred protocol for Git operations on this host?"
use arrow keys to select **`SSH`**, press `enter`.

### q3: "Generate a new SSH key to add to your GitHub account?"
press `enter`. defaults to yes.

### q4: "Enter a passphrase for your new SSH key"
press `enter` to leave it empty. (empty is fine for the buildathon — you can add a passphrase later if you want.)

press `enter` again to confirm the empty passphrase.

### q5: "Title for your SSH key"
press `enter` to use the default (`GitHub CLI`).

### q6: "How would you like to authenticate GitHub CLI?"
select **`Login with a web browser`**, press `enter`.

### q7: one-time code

the terminal shows something like:

```
! First copy your one-time code: ABCD-1234
Press Enter to open github.com in your browser...
```

**copy the code** (select it with your mouse, `cmd+c` on mac, `ctrl+c` on windows).

press `enter`. a browser opens.

### q8: in the browser

1. paste the code in the text box
2. click **continue**
3. click **authorize github**

come back to the terminal. you should see:

```
✓ Authentication complete.
✓ Configured git protocol
✓ Uploaded the SSH key to your GitHub account
✓ Logged in as <your-username>
```

if you see those four green checks, you're done.

---

## 4. verify

check your auth status:

```
gh auth status
```

should show your username and `Active account: true`.

test the ssh connection:

```
ssh -T git@github.com
```

it may say "Are you sure you want to continue connecting?" — type `yes` and press enter.

then you should see:

```
Hi <your-username>! You've successfully authenticated, but GitHub does not provide shell access.
```

"does not provide shell access" sounds like an error. it's not. that message means ssh works perfectly.

---

## done with guide 2?

- `gh auth status` shows your username
- `ssh -T git@github.com` says "Hi username! You've successfully authenticated"

if both — move on.

**next:** [guide 3 → vercel + vercel cli](./03-vercel.md)

---

## if something broke

**q6 shows a "Paste an authentication token" option and no web browser option**
your gh cli version is old. run `brew upgrade gh` (mac) or `winget upgrade GitHub.cli` (windows), then re-run `gh auth login`.

**`gh auth login` hung after the browser step**
cancel with `ctrl+c`, run `gh auth login` again. the script is safe to re-run.

**`ssh -T git@github.com` says "Permission denied (publickey)"**
the ssh key didn't get uploaded. re-run `gh auth login` and pick ssh again; when it asks about uploading the key, make sure you say yes.

**red text and you're lost**
screenshot, post in host channel.
