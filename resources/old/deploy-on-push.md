# deploy on push — link github to vercel

optional. turns your project into: push to github → auto-deploys to vercel → you get a shareable url. every PR also gets a preview url, which is the thing you share or demo from.

**prereq:** finished [setup guides 1–4](./setup/01-tools-and-claude.md). you have `~/buildathon` with convex running, gh cli authed, vercel cli installed.

**time:** ~10 mins.

---

## who this is for

**do this** if you want:
- a shareable preview url for every version you ship
- demo narrative via commit history ("iteration 0 → 5" shows up as a real timeline)
- claude code ships just by running `git push` — no separate deploy command

**skip this** (use `vercel --prod` directly) if you want:
- zero deploy ceremony on day one
- to stay in cli-only flow without touching a dashboard

you can change your mind later. `vercel --prod` still works even after you link github. the rollback section at the bottom explains how to undo.

---

## what you'll do

1. turn `~/buildathon` into a git repo.
2. create a github repo (via `gh`) and push.
3. import the repo into vercel via the dashboard.
4. change a file, push, watch it auto-deploy.

---

## 1. initialize git in your project folder

```
cd ~/buildathon
```

if `ls -a` already shows a `.git/` folder, skip to step 2.

otherwise:

```
git init
```

check convex added a `.gitignore` for you earlier:

```
cat .gitignore
```

should list `node_modules`, `.env.local`. if not, create one:

```
printf "node_modules\n.env.local\n.convex\n" > .gitignore
```

**never commit `.env.local`.** it has your convex deployment secrets. the gitignore protects you; verify once.

stage everything except the gitignored files:

```
git add .
```

first commit:

```
git commit -m "iteration 0: scaffold"
```

---

## 2. create a github repo and push

`gh` does this in one step. from inside `~/buildathon`:

```
gh repo create buildathon-app --private --source=. --remote=origin --push
```

what each flag does:
- `buildathon-app` — the repo name. change it if your project already has a better name.
- `--private` — starts private. you can flip it public later via the repo's settings page.
- `--source=.` — use the current folder as the repo.
- `--remote=origin` — set the github remote as `origin` locally.
- `--push` — push your commits right now.

verify:

```
git remote -v
```

should print two lines, both pointing to `git@github.com:<your-username>/buildathon-app.git`.

open the repo page:

```
gh repo view --web
```

browser opens to your new repo on github. should show your files and the first commit.

---

## 3. import the repo on vercel

this is the one step that's easier in the browser than the cli.

1. go to https://vercel.com/new
2. under **"import git repository"**, find your `buildathon-app` repo. (first time only: click **"install"** next to the vercel github app — grant it access to the repo. vercel needs this to trigger deploys on push.)
3. click **import**.
4. vercel auto-detects the framework. for a convex + next.js project, it'll pick **next.js**. leave defaults.
5. (skip environment variables for now. we'll add them in step 5 if your code needs the convex url in prod.)
6. click **deploy**.

takes ~1–2 mins. at the end you'll see a live url like `buildathon-app-abc123.vercel.app`.

click the url. you should see your app.

**if you don't have any frontend code yet** (`~/buildathon` is just the convex scaffold), vercel will deploy a blank next.js welcome page or fail the build. that's expected — you'll push real code in the next iteration.

---

## 4. verify push-to-deploy works

back in the terminal, change something tiny:

```
echo "# buildathon app" > README.md
```

```
git add README.md
git commit -m "add readme"
git push
```

open https://vercel.com/dashboard. you'll see a new deployment spinning within ~5 seconds. it'll go through **building → ready** and give you a new url.

if the deployment appears in the dashboard on its own without you running `vercel --prod` — you're done. push-to-deploy works.

---

## 5. (if your app reads convex in prod) add the env var

for local dev, convex wrote `CONVEX_URL` into `.env.local`. vercel doesn't have that. in the vercel dashboard for your project:

1. **settings** → **environment variables**
2. add: `NEXT_PUBLIC_CONVEX_URL` = the value from your `.env.local`
3. select **production**, **preview**, and **development** scopes
4. save

trigger a redeploy so the new env var takes effect:

```
git commit --allow-empty -m "trigger redeploy with env"
git push
```

---

## 6. every PR gets a preview url (the good part)

when you start iterating with claude, do your work on branches:

```
git checkout -b iteration-1
# ... claude writes code ...
git add .
git commit -m "iteration 1: week-summary script"
```

then:

```
gh pr create --title "iteration 1" --body "adds the week-summary script"
```

vercel automatically comments on the PR with a preview url within ~1 minute. that url is your shareable artifact for this iteration.

merge when ready:

```
gh pr merge --squash --delete-branch
```

main branch redeploys to production. the preview url for the branch eventually retires.

---

## done?

- `git push` triggers a deploy visible in the vercel dashboard
- pr previews show up as a comment on every PR
- production url exists and serves your app (or a welcome page until you ship frontend code)

if yes — you're set for the sprint. claude code can now deploy by running `git push`, no `vercel` command needed.

---

## rollback to vercel-direct

if github linking gets in your way (slow builds, confusing preview flow, whatever):

1. on the vercel dashboard, project → **settings** → **git** → **disconnect**
2. from now on, `vercel --prod` deploys directly from your laptop, ignoring github

your github repo still exists, your code still pushes. just no auto-deploy.

---

## if something broke

**`gh repo create` fails with "repository already exists"**
you already made a repo with that name. either pick a different name (`gh repo create buildathon-app ...`) or delete the old one via https://github.com/settings/repositories.

**vercel dashboard says "no git repositories found"**
the vercel github app doesn't have access to your repo. click **install** next to it on the vercel import page, then select **all repositories** or pick your buildathon repo specifically.

**deploy fails with "no framework detected"**
your project doesn't have a next.js / vite / etc. entrypoint yet. that's fine for now — skip this doc until you've shipped a first frontend iteration, then come back.

**deploy succeeds but the page shows "application error"**
open the deployment's **logs** tab in the vercel dashboard. 90% of the time it's a missing env var — see step 5.

**i pushed but nothing is deploying**
check the vercel dashboard project → **settings** → **git** → confirm it's connected to your repo and watching the right branch (usually `main`). if not, disconnect and re-import from step 3.

**`git push` hangs or fails with "permission denied"**
your ssh key isn't set up with github. run `ssh -T git@github.com` — if it fails, redo [guide 2 → gh auth login](./setup/02-github.md).

---

## what this replaces in the CLAUDE.md

if you went through this doc, update your project's `CLAUDE.md` commands section:

```
## commands
- dev:    `npx convex dev` (in one terminal), `npm run dev` (in another)
- deploy: `git push` — vercel auto-deploys on push. preview url appears on PRs.
- pr:     `gh pr create --title "iteration N" --body "<summary>"`
```

instead of the `vercel --prod` line from the default template in `working-with-ai.md`.
