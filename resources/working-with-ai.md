# working with ai

how to actually drive claude code (or codex) across the sprint without getting "one-prompt'd" into the wrong thing. this is the working pattern for the weekender.

**prereq:** you finished [setup](./setup/01-tools-and-claude.md) and you have a `~/weekender` folder with convex running.

**time to read:** 10 mins. it will save you 3 hours.

**using codex?** most of this applies — iterations, feature docs, the scope discipline. where claude code uses `CLAUDE.md`, codex uses `AGENTS.md` (same format, different filename — codex reads `AGENTS.md` from the project root). `/clear` becomes exit + restart. these equivalents are noted inline. see [codex setup](./codex-setup.md) for full tool differences.

---

## why this way

left to itself, an llm will happily write 800 lines of plausible code for the vague idea you gave it. it will add abstractions, make up features, invent "let me also add..." scope, and at the end you'll stare at a demo that doesn't quite hit and a codebase you didn't design.

the fix isn't a better prompt. it's a different unit of work.

- work in **iterations**, not in features.
- each iteration is 20 minutes to 2 hours, does one thing, and explicitly defers everything else.
- plan iterations in a **feature doc** before you touch code.
- between iterations: **commit**.
- the model follows the plan. you control scope. the plan is in a file, not in your head.

that's the whole pattern.

it's copied from how pranav's teams ship internal projects (`junior`, `hiring-platform`). it scales from a 4-hour sprint to a 4-week build.

---

## the 5 beats

each time you sit down to build:

1. **ideate** — write (or update) the feature doc. what's the problem, what's the vision, what are the iterations.
2. **pick** — choose the next iteration. state out loud what it adds, how you'll test it, what it defers.
3. **plan** — ask claude to propose the plan for that iteration *before* it writes code.
4. **build** — small chunks. claude codes, you verify.
5. **commit** — one iteration, one commit. update the feature doc if the plan shifted. then pick the next one.

repeat until you have a demo.

---

## if you don't have an idea yet

don't skip the ideation step. if you show up wednesday without a locked idea, start here before you touch code:

```
let's do ideation. i'll answer four questions:
1. who has this problem? (a real person, not "users")
2. what do they do today?
3. what's the painful part?
4. what's the "finally" moment when this works?
```

answer each one out loud. if you can't name a real person for #1, the idea isn't there yet. try a different angle or pick a different problem.

the feature doc's `## problem` section is where these answers land. once that's filled out, the iterations write themselves.

---

## your project layout

inside your `~/weekender` folder, add this:

```
weekender/
├── CLAUDE.md                 # rules for claude code in this project (see section below)
├── docs/
│   └── features/
│       └── <your-feature>.md # your iteration plan — one per feature domain
├── convex/                   # backend (already there)
├── app/ or pages/            # frontend (you'll add this)
├── package.json
└── .env.local
```

you only need one feature doc at the start. add more as the project grows. most weekender projects ship with 1–2 feature docs total.

the feature docs are **not** throwaway. they are the thing that keeps the sprint on rails. open them in your editor next to the terminal.

---

## the feature doc template

create `docs/features/<name>.md` before you start coding. copy this template verbatim, fill it in. name the file after the thing it's about — not "mvp.md", not "plan.md". `commit-soundtrack.md`, `roast-card.md`, `meeting-roi.md`. whatever your project actually is.

```md
# <feature name>

## problem

- who has this problem?
- what do they do today?
- what's the painful part?
- what's the "finally" moment when this works?

## full vision

- bullet list of capabilities if this were 100% done
- 8–15 items. go wide. cut later.
- include the creative/artifact piece, not just the utility.

## dependencies

- external apis, sdks, convex tables, other features this needs
- anything you'd block on if it were missing

## iterations

<!-- fill in as you go. start with iteration 0 = proof of concept -->

## shortcuts

| shortcut | replaced in |
|---|---|
| (e.g. hardcoded user id) | iteration N or post-mvp |

## cut list (true v2)

- things that are explicitly not in scope
- if you catch yourself building one, stop.
```

**problem** — this is where the review-file pattern lives: _who, what they do today, painful part, "finally" moment._ fill it out even if it feels obvious. if you can't name a real person for "who", the idea isn't there yet.

**full vision** — this is the wide swing. don't constrain yourself. you'll cut 80% of it into the cut list in ten minutes.

**dependencies** — naming them up front prevents "oh, i need a github token" at 11pm on saturday.

**cut list** — explicit v2 scope. the reason this section exists is that half the things the model will suggest adding belong here. when it does, you say "cut list" and move on.

---

## the iteration template

each iteration under `## iterations` follows this exact shape:

```md
### iteration N: <title> (~time)

<one sentence: prove X works, add Y, or unblock Z.>

**what it adds:**
- bullet
- bullet

**test:**
how you'll know it worked. concrete, runnable, 30 seconds to check.

**defers:**
everything this iteration is not. list the specific things you're *not* doing.
```

examples, tuned for a weekender-shaped project:

### good iteration 0

```md
### iteration 0: pull my last 30 github commits into a .json file (~30 min)

prove github api works with my token. no ui, no styling, no storage.

**what it adds:**
- a node script at `scripts/fetch-commits.ts`
- env var `GITHUB_TOKEN` loaded from `.env.local`
- outputs `commits.json` in project root

**test:**
run `npx tsx scripts/fetch-commits.ts`. `commits.json` exists and contains 30 commit objects. log count to stdout.

**defers:**
convex storage, ui, filtering by repo, commit-to-text enrichment, auth for other users. one user (you), one repo, raw dump.
```

### good iteration 1

```md
### iteration 1: send the commits to claude and get back a "week in one sentence" (~45 min)

prove the llm interpretation step works end-to-end.

**what it adds:**
- `scripts/summarize-week.ts` — takes `commits.json`, calls claude api, prints the sentence
- hardcoded claude model + prompt for now

**test:**
run the script. terminal prints one sentence like "you spent tuesday nuking css and friday debugging auth." works three times in a row without error.

**defers:**
prompt engineering, tone tuning, multi-week comparison, caching, rate limits, storage. just: commits in, sentence out.
```

### good frontend iteration

```md
### iteration 2: render the week-summary on a page (~45 min)

show the sentence from iteration 1 on a real page. no styling beyond readable.

**what it adds:**
- `app/page.tsx` — calls the convex query, renders the summary sentence
- `convex/summaries.ts` — query that returns the latest summary from the table

**test:**
open localhost:3000. the page shows the sentence from iteration 1. refresh — still there.
hard-refresh with cache clear — still there.

**defers:**
styling, layout, multiple weeks, loading states, error states. one page, one sentence, from the database.
```

frontend iterations test differently than scripts. "open localhost, see X, refresh, still X" is a valid test line. "it looks good" is not — save polish for a later iteration.

### bad iteration (don't do this)

```md
### iteration 1: build a dashboard that shows your weekly github activity

<-- no. "a dashboard" is a vision, not an iteration. if you see "dashboard"
    anywhere in your iterations, delete it.
```

---

## the 3 sections that save you

every feature doc has three sections that seem optional but aren't:

**defers** (on every iteration) — keeps claude from helpfully adding things. when it suggests an extra feature mid-iteration, you paste the `defers:` line back at it.

**shortcuts** (one table at the doc's end) — records the sins you consciously committed. "hardcoded my user id", "no error handling", "single-repo only". without this, shortcuts become invisible tech debt. with this, they have a retirement date.

**cut list** (true v2) — the place where "nice idea, wrong weekend" goes to rest. a healthy cut list is longer than your iteration list.

---

## driving claude code through this

the shape of every session:

### 1. start the session with the feature doc

inside your project folder:

```
claude
```

first message you type:

```
read docs/features/<name>.md. tell me which iteration is next and summarize
its defers. don't write any code yet.
```

this forces the model to load scope before producing anything. if it hallucinates an iteration number, the plan is wrong or the doc isn't clear — fix that first.

### 2. ask for the plan before the code

```
propose the plan for iteration N in 3–5 bullets. what files, what functions,
what's the order. still no code.
```

if the plan is wrong, you see it now instead of after 300 lines of code.

### 3. build in chunks

```
build the first bullet. stop after writing the file. do not continue to bullet 2.
```

it will try to power through all 5 bullets. don't let it. chunk-at-a-time lets you catch drift early.

### 3.5. read what it wrote

after each chunk, open the file and read it. you don't need to understand every line, but you should be able to explain what the file does in one sentence. if you can't:

```
explain what this file does in 3 sentences. what's the input, what's the output,
what's the main function?
```

this is how you learn. the weekender isn't about shipping a black box — it's about building something you understand well enough to change on your own next week.

### 4. verify against the `test:` line

after each chunk, run the test from the iteration doc. if it passes, commit. if it doesn't, **before** you ask claude to fix, re-read the iteration: is the test still the right bar? half of "bugs" are scope creep hiding as errors.

### 5. commit between iterations, not inside them

one iteration, one commit, one-line message: `iteration 1: week-summary script works end-to-end`. this becomes your demo narrative on sunday.

---

## when the test fails

the test will fail. here's how to not lose 45 minutes on it.

**give claude the error, not a description of the error.**

- ❌ "it's not working"
- ❌ *screenshot of the terminal*
- ✅ copy-paste the full error message and stack trace into the chat

```
the test for iteration 1 failed. here's the error:

<paste the full error + stack trace here>

the relevant file is scripts/summarize-week.ts. fix this specific error.
do not refactor or change anything else.
```

the "do not refactor or change anything else" line matters. without it, claude will "fix" the error by rewriting half the file.

**for frontend bugs — describe what you see vs. what you expected:**

```
iteration 2 test: open localhost:3000, see the summary sentence.
what i see: blank white page, no errors in terminal.
check the browser console (cmd+option+j) and tell me what's wrong.
```

if you can drag a screenshot into the chat, do that instead of describing. claude code can read images.

**if the same error comes back twice:** the model is guessing. give it more context:

```
same error again. read convex/summaries.ts and app/page.tsx together.
what's the mismatch?
```

**if you're stuck for 15+ minutes on one error:** commit what works, skip the broken part, move to the next iteration. you can come back. a stuck sprint is worse than a skipped step.

---

## session management

**start a fresh session for each iteration.** in claude code, type `/clear`. in codex, exit the session (`ctrl+c`) and run `codex` again from your project folder — codex reads your files fresh each time, so a new session picks up all your committed changes automatically.

**don't run marathon sessions.** after 30-40 back-and-forth messages, the model starts losing track of which files exist and what state the code is in. if things feel off — it's suggesting changes to files it already changed, or forgetting what it just built — restart and hand it the feature doc again.

**the restart pattern:**

claude code:
```
/clear
```

codex:
```
ctrl+c
codex
```

then (same in both):

```
read docs/features/<name>.md. we just finished iteration N.
the code is committed and working. propose the plan for iteration N+1.
```

this is cheap. context is free. your time isn't.

---

## generating a good claude.md

`CLAUDE.md` at the project root is a permanent instruction file. claude code reads it every session. it's how you stop repeating yourself ("don't add dashboards", "use convex not a rest api", "never install a router library").

**codex users:** the equivalent file is `AGENTS.md`. same content, same format, different filename. codex reads `AGENTS.md` from the project root. everywhere below that says `CLAUDE.md`, create `AGENTS.md` instead.

### what goes in

six sections. keep each tight.

```md
# <project name>

## project overview
<3 sentences: what this is, who it's for, what the core artifact is>

## critical rules
1. <rule> — <one line why>
2. <rule> — <one line why>
   (6–12 rules. things you've already corrected claude on, or will.)

## where to look
| question | file |
|---|---|
| what are we building? | docs/features/<name>.md |
| how do i deploy? | (this file, commands section) |
| what's the data shape? | convex/schema.ts |

## architecture
<2–5 lines or a tiny ascii diagram>
<example: github api → node script → claude api → convex mutation → next.js page>

## build order
derived from feature docs. list the iterations that must be done before others.

## commands
- dev:    `npx convex dev` (in one terminal), `npm run dev` (in another)
- deploy: `vercel --prod`
- test:   `npx tsx scripts/<name>.ts`
```

### the critical rules section is the real work

this is where taste goes. examples of rules worth writing, in pranav's voice:

- **no dashboards.** the output is the artifact, not a metrics wall.
- **one call site = inline.** don't extract helpers for a single caller. extract on the second caller.
- **convex for all data.** no rest endpoints, no next.js api routes for anything stateful.
- **defers are defers.** if an iteration says defers X, do not add X. do not suggest adding X.
- **specific data > generic copy.** "₹47,000 standup cost" beats "expensive meetings". always.
- **no new dependencies without approval.** every `npm install` must be called out first.
- **convex schema first.** define the table in `convex/schema.ts` before writing mutations or queries against it. no ad-hoc `db.insert()` calls into undefined tables.
- **no REST endpoints.** convex queries and mutations replace `fetch("/api/...")`. if claude creates a next.js api route for data, delete it and use a convex function instead.

write the rules *after* you've been frustrated by the model once. "claude keeps adding a dashboard" → rule #1 is now "no dashboards".

### prompt to generate v0 of your CLAUDE.md

paste this into claude code at the root of your project, once `docs/features/<name>.md` exists:

```
read docs/features/ and the convex/ folder. then draft a CLAUDE.md for this
project root using these sections: project overview, critical rules,
where to look, architecture, build order, commands.

rules:
- project overview: exactly 3 sentences.
- critical rules: 6–10 rules, each 1–2 lines. derive them from:
  (a) what the feature doc's problem/vision say the project is about,
  (b) what the cut list explicitly rejects,
  (c) the convex schema (data conventions).
  do not invent rules about things i haven't written down. if a rule
  should probably exist but you can't infer my preference, write a
  QUESTION marker and ask me at the end.
- where to look: a small table.
- architecture: <=5 lines, ascii if it helps.
- commands: only ones that actually work for this project.

show me the draft first. do not write the file until i say yes.
```

the "QUESTION marker" line is the important one. it stops the model from guessing rules and lets you fill the real taste in.

---

## bad prompts → good prompts

these show up constantly in weekender-shaped sprints. the "bad" version is what you'll type at 10pm when you're tired. the "good" version is what actually moves the needle.

**starting a feature**
- ❌ "build me a note-taking app that connects to my calendar"
- ✅ "read docs/features/notes.md. propose iteration 0 in 3 bullets. no code."

**asking for visual polish**
- ❌ "make the ui look nicer"
- ✅ "iteration 2 defers styling. keep the ui bare. move to iteration 3 instead."

**asking for reliability**
- ❌ "add error handling"
- ✅ "iteration 1's test is 'script runs end-to-end once without error'. that's the bar. no try/catch unless the test fails."

**asking for structure**
- ❌ "refactor this into a service class"
- ✅ "don't. one call site = inline. if iteration 4 adds a second caller, extract then."

**when it proposes a dashboard**
- ❌ "ok cool, add it"
- ✅ "cut list. no dashboards. the output is the artifact — what does the user walk away with and post?"

**when it invents "i'll also add..."**
- ❌ <silent approval>
- ✅ "stop. what iteration is this? is that in defers? if yes, close loop on the current one first."

**when it writes 400 lines**
- ❌ "thanks!"
- ✅ "too much. show me the test line from iteration N. does every file you just wrote serve that test? delete what doesn't."

**when stuck at the prompt**
- ❌ "idk what to build next"
- ✅ "let's do ideation. problem: who, what they do today, painful part, finally moment. i'll answer each."

**when you want a tweak that's in the cut list**
- ❌ "actually let's also do auth"
- ✅ "auth is in the cut list. keeping focus. iteration N next."

**when the model disagrees with a rule**
- ❌ "fine, do it your way"
- ✅ "CLAUDE.md rule 3 says no. if that rule is wrong, tell me why in one line. otherwise, follow it."

---

## when it goes sideways

watch for these. they are the weekender-killers.

**the sludge signs:**
- "let me also add a summary / dashboard / settings page"
- 400-line files on iteration 0
- new dependencies you didn't ask for (`npm install framer-motion`, `lodash`, `zod`, an orm)
- mock data or placeholder text shipped as real
- code written before a plan was proposed
- abstractions justified by "for future extension"
- a markdown file it wrote that wasn't in the plan
- a next.js api route or REST endpoint for something convex already handles
- `fetch("/api/...")` anywhere — convex queries and mutations replace this entirely
- forgetting that `npx convex dev` needs to be running in a separate terminal

**what to say back:**

```
stop. re-read docs/features/<name>.md iteration N. restate its defers.
what of the last turn violated that?
```

this works because the model *can* restate the defers and compare — it's only in trouble when you let it forget they exist.

**the hard reset:**

if it keeps drifting across multiple turns:

```
/clear
```

start a fresh claude session. hand it the feature doc again. it was probably holding onto context from a different branch of your thinking.

---

## deploying

don't wait until sunday to deploy. deploy early, deploy after every iteration that touches the frontend.

**first deploy (do this once, after your first frontend iteration works on localhost):**

step 1 — deploy convex to production:

```bash
npx convex deploy
```

this creates a production deployment separate from your `npx convex dev` instance. it will give you a `CONVEX_DEPLOY_KEY` and a production URL. save both.

step 2 — set env vars in vercel *before* your first frontend deploy:

```bash
# the production convex URL (so your frontend talks to prod, not dev)
vercel env add NEXT_PUBLIC_CONVEX_URL
# paste the production URL from step 1

# the deploy key (so convex deploys automatically with your frontend)
vercel env add CONVEX_DEPLOY_KEY
# paste the deploy key from step 1
```

or set both in the vercel dashboard under your project's environment variables. do this before running `vercel --prod` — env var changes only apply to new deployments.

step 3 — deploy the frontend:

```bash
vercel --prod
```

**after that, every deploy is:**

```bash
npx convex deploy && vercel --prod
```

one command. run it after each iteration that changes something visible. your demo link should always be live and current — not something you scramble to deploy sunday morning.

---

## the short version

pin this somewhere visible:

1. write the feature doc. problem, vision, iterations, cut list.
2. pick next iteration. state its defers.
3. ask claude for the plan. no code yet.
4. build one bullet at a time.
5. test against the iteration's test line.
6. commit. one iteration, one commit.
7. if it drifts, paste the defers back.
8. CLAUDE.md is where the rules live. update it when you correct claude twice.

---

## where this came from

the iteration-based structure is lifted from internal growthx projects (`junior`, `hiring-platform`). it scales from a 4-hour hack to a 4-week product build.

the taste — no dashboards, no sludge, artifact-first — is in [`style.md`](../style.md). if a session starts slipping, open that file and re-read the "what he rejects" section. it's a fast recalibration.

---

## next

- starter templates are coming soon — for now, write your own feature doc from scratch using the template above.
- wednesday 8pm kickoff. you lock your idea. that's when the first `docs/features/<name>.md` gets written.
