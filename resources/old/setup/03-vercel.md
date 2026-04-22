# setup 3/4 — vercel + vercel cli

creates a vercel account, installs the cli, logs you in. vercel is where your web app goes live later in the sprint.

**prereq:** [guide 1](./01-tools-and-claude.md) done (you have npm) + [guide 2](./02-github.md) done (you have a github account).
**time:** ~5 mins.
**next:** [guide 4 → project + convex](./04-convex-project.md)

---

## 1. make a vercel account (browser)

1. go to https://vercel.com/signup
2. click **"continue with github"** (button with the github logo)
3. github asks "authorize vercel?" — click **authorize**
4. vercel asks for a team/workspace name — your first name or `<yourname>-personal` is fine

do **not** sign up with an email and password. use the github login. it keeps your github and vercel identities linked, which every deployment needs later.

---

## 2. install the vercel cli

paste:

```
npm install -g vercel
```

this uses npm, which you installed with node in guide 1.

**windows users:** close powershell and open a new window after the install.

verify:

```
vercel --version
```

should print a version like `Vercel CLI 32.x.x`.

---

## 3. log in

paste:

```
vercel login
```

it shows a list like:

```
? Log in to Vercel
  Continue with GitHub
  Continue with GitLab
  Continue with Bitbucket
  Continue with Email
  Continue with SAML Single Sign-On
```

use arrow keys, select **`Continue with GitHub`**, press `enter`.

a browser opens. click **authorize**. come back to the terminal. you should see:

```
> Success! GitHub authentication complete for <your-email>
```

---

## 4. verify

```
vercel whoami
```

prints your vercel username. if it matches what you just created, you're done.

---

## done with guide 3?

- `vercel --version` prints a version
- `vercel whoami` prints your username

if both — move on.

**next:** [guide 4 → project + convex](./04-convex-project.md)

---

## if something broke

**`npm install -g vercel` fails with EACCES (mac)**
don't use sudo. see the npm-prefix fix in [guide 1 troubleshooting](./01-tools-and-claude.md#if-something-broke). then re-run.

**`vercel` command not found right after install**
close the terminal, open a new one.

**`vercel login` hangs after clicking authorize**
cancel with `ctrl+c`, re-run `vercel login`. safe to re-run.

**the login lands in a different vercel account than you expected**
run `vercel logout` and then `vercel login` again — make sure you pick the right github account when the browser opens.
