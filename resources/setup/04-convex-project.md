# setup 4/4 — project + convex

creates your first project folder, installs convex in it, logs in, and spins up a dev backend you can see in your browser. when you finish this guide, you have a real project ready for wednesday 8pm.

**prereq:** [guides 1](./01-tools-and-claude.md), [2](./02-github.md), [3](./03-vercel.md) all done.
**time:** ~10 mins.
**next:** the kickoff. wednesday 8pm.

---

## 1. make a convex account (browser)

1. go to https://dashboard.convex.dev
2. click **"sign in with github"**
3. click **authorize** on github's page

same pattern as vercel — github is your one identity across everything.

---

## 2. make a project folder

we'll put all your sprint code in a folder on your computer. pick a spot — desktop is fine, or your documents folder.

go to your home folder:

```
cd ~
```

on windows this is `C:\Users\yourname`. on mac it's `/Users/yourname`. same idea.

make a folder for the sprint:

```
mkdir weekender
```

```
cd weekender
```

you are now "inside" the weekender folder. commands you run from here will create files here.

verify where you are:

**mac:**
```
pwd
```

**windows:**
```
pwd
```

should print `/Users/yourname/weekender` (mac) or `C:\Users\yourname\weekender` (windows).

---

## 3. initialize a node project

this creates a `package.json` file — the thing that tracks what libraries your project uses.

```
npm init -y
```

the `-y` means "yes to all the default questions". you'll see some output and a new `package.json` appear in your folder.

---

## 4. install convex

```
npm install convex
```

downloads convex into your project. takes 30 seconds.

---

## 5. start convex (and log in)

```
npx convex dev
```

this is where the magic happens. on first run:

1. it asks "**What would you like to configure?**" → arrow keys, pick **`a new project`**, press enter.
2. a browser opens asking you to authorize convex. click **authorize**. come back to terminal.
3. it asks "**Project name**" → type something like `weekender-app` and press enter. (you can rename later.)
4. it asks "**Which team?**" → press enter to use your personal team.
5. convex creates a dev deployment. you'll see a bunch of output ending in:

```
✔ Provisioned a dev deployment and saved its name as CONVEX_DEPLOYMENT to .env.local
Convex functions ready! (...)
```

the terminal now sits there running. **that's intentional** — convex is watching your code for changes. leave it running for a bit.

open your convex dashboard in a browser: https://dashboard.convex.dev. you should see your new project listed. click into it — that's your live backend.

---

## 6. stop convex and check the files

back in the terminal, press `ctrl + c`. convex stops.

list what's in your folder:

**mac:**
```
ls -a
```

**windows:**
```
dir /a
```

you should see:
- `convex/` folder (contains your backend functions — empty for now)
- `node_modules/` folder (the libraries you installed)
- `package.json` (the project manifest)
- `package-lock.json` (the exact versions)
- `.env.local` (has your secret convex url — do not commit this)
- `.gitignore` (tells git what not to commit — convex added this for you)

---

## 7. verify

check that the convex env variable landed correctly:

**mac:**
```
cat .env.local
```

**windows:**
```
type .env.local
```

should show something like:

```
CONVEX_DEPLOYMENT=dev:your-project-name-123
```

if yes — you have a real working project.

---

## done with guide 4?

- folder exists at `~/weekender` with `package.json`, `convex/`, `.env.local`
- convex dashboard at https://dashboard.convex.dev shows your project
- `cat .env.local` (or `type .env.local` on windows) shows a `CONVEX_DEPLOYMENT` line

if yes — **you're done with setup. full stop. close the terminal and go outside.**

---

## what happens now

wednesday 8pm is the kickoff. you'll come back to this folder, run `npx convex dev` again (in one terminal window) and start building.

reopening the project later:

```
cd ~/weekender
```

```
npx convex dev
```

that's it. convex remembers everything from today.

---

## if something broke

**`npx convex dev` says "not logged in"**
run `npx convex login` explicitly, then re-run `npx convex dev`.

**browser opened but the page looks stuck**
close the tab. go back to the terminal, press `ctrl + c`, run `npx convex dev` again. safe to re-run.

**"cannot find module 'convex'"**
you skipped the install step. run `npm install convex` again in the same folder.

**`.env.local` doesn't exist**
convex didn't finish cleanly. run `npx convex dev` again and make sure you complete all the prompts.

**the folder isn't where i expected**
run `pwd` to see where you are. run `cd ~/weekender` to jump to the right place.
