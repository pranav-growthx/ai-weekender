# feedback

read: `style.md`, `unhinged.md`, `learnings.md`, and everything under `resources/`.

small note: you said `unhinge.md`; the repo has `unhinged.md`, so i used that.

## how you think

you are not optimizing for "good ideas". you're optimizing for ideas that survive a very specific smell test:

1. does it connect to real systems?
2. does it produce an experience instead of a report?
3. would someone share it because it is funny, sharp, personal, or slightly too true?
4. can it demo in 2 mins?
5. is it impossible to dismiss as "just one prompt"?

the strongest pattern is that you like ideas where the machine quietly watches real behavior, then turns it into a creative artifact. not a dashboard. not a score. not a summary. a thing.

examples that hit:

- your week as a genre
- terminal wrapped
- commit soundtrack
- ai music producer for coding sessions
- productivity betting / procrastination odds
- localhost fight club
- meeting roi with actual rupee cost

the common shape:

> passive data exhaust -> agent interpretation -> creative/social artifact -> useful insight hidden inside the fun

that is the real idea template.

## how you write

your style is compressed. you use rejection as a steering mechanism, not as commentary.

you rarely explain the full reasoning upfront. instead, you give enough signal to collapse the search space:

- "nope. these are not fun"
- "liked 1 & 5. give more. rest were bad"
- "dont you think the last one is just one prompt?"
- "more rabbit"

this works because the feedback is not vague emotionally. it is harsh but directionally useful. the assistant has to infer the filter, not just obey the sentence.

your best feedback usually has one of three forms:

- **hard rejection:** "nope", "terrible", "these are lame"
- **specific survival signal:** "liked 8", "liked 1 & 5"
- **rule extraction:** "let's build a ruleset first using this entire chat"

the thing to watch: when the collaborator is weak, this style can make them generate more volume instead of better taste. the fix is already in `style.md`: stop ideating and force a ruleset.

## what you like

you like ideas that feel like someone had a cursed but accurate thought at 2:17am and then made it real with APIs.

strong ingredients:

- real behavioral data: github, slack, calendar, spotify, terminal history, meetings, tickets
- india-coded specificity: rupees, bangalore, RTO, BESCOM, apartment hunt, actual local pain
- multi-agent theater: distinct voices arguing, roasting, judging, narrating
- artifacts people can post: cards, wrapped pages, roast battles, documentaries, share links
- embarrassing truth: "94% of your commits are css", "₹47,000/month standup", "asdf commits at 3am"
- useful output hiding under entertainment: the user laughs first, then realizes it helped

you also like names that feel like places or objects, not descriptions. `tinker`, `tinkertown`, `tinkerbox` beats `AI Buildathon For Developers`.

## what you dislike

you reject four buckets very consistently:

1. enterprise dashboard energy
2. productivity guilt tools
3. single-prompt wrappers
4. generic global startup sludge

bad idea smell:

- "agents analyze and generate a report"
- "dashboard shows your score"
- "copilot for X"
- "AI-powered productivity assistant"
- "one place to manage..."
- "get insights into..."
- "helps teams collaborate better"

if the idea sounds like it belongs on a SaaS landing page, it's probably dead.

## resources review

the current `resources/` folder is doing one thing well: setup has been made beginner-safe without violating the program philosophy.

the important call was not "beginners need no-code". the important call was "beginners need precise scaffolding around real tools". that matches GrowthX better.

what is strong:

- the beginner setup is split into four sane guides
- every guide has prereq, time, next step, verify, and failure section
- the tone is calm without becoming corporate
- the docs explain scary terminal behavior before the user panics
- the convex flow now creates a real `~/weekender` project instead of a disposable auth folder
- mac/windows asymmetry is called out instead of hidden
- the one-shot scripts are idempotent and mostly aligned with the cheatsheet

the resource system now has two useful tracks:

- beginner path: `resources/setup.md` -> four setup guides
- advanced path: `resources/cheatsheet.md` + setup scripts

that split is correct.

## problems / gaps

the biggest issue: the resources currently prepare people to install tools, but not yet to think/build in your preferred way.

`learnings.md` already says four buckets are missing:

- connectors
- working-with-ai
- starters
- ship + demo

those are not nice-to-have. without them, participants will arrive with tools installed but still default to generic prompt-wrapper ideas.

second issue: `cheatsheet.md` still has `<your-org>/ai-weekender` in the raw GitHub URL. that needs the real repo path before this goes public.

third issue: Codex is mentioned as an alternative, but the setup path is Claude-first. that is fine if intentional, but the docs should make the fork explicit:

- default: Claude Code
- alternative: Codex
- do not try to support both equally unless the event actually needs both

fourth issue: the beginner docs are operationally strong but not very "weekender flavored" yet. setup docs should stay boring, but the next docs should not. `working-with-ai.md`, starters, and demo docs should carry the actual taste of the event.

## what i would build next

### 1. `resources/working-with-ai.md`

not a generic prompt guide. make it a field manual for driving Claude Code / Codex.

sections:

- how to ask for changes without losing control
- how to make it inspect files before editing
- how to ask for screenshots / tests / verification
- how to stop it from making dashboards
- how to say "this is one prompt, kill it"
- how to use agents without accepting AI sludge

include bad vs good prompts in your voice.

### 2. `resources/idea-filter.md`

this should be the public version of your ruleset.

title could be something like:

> kill your idea before we do

the checklist:

- uses 2+ real systems
- produces a shareable artifact
- has a 2-minute demo moment
- fun first, useful second
- personal data beats generic data
- india-coded beats global-generic
- not possible in one ChatGPT tab

also include a graveyard section:

- dashboards
- journaling
- productivity assistants
- meeting summarizers
- "AI copilot for X"

### 3. starter templates

do not make too many. 3 strong ones beats 12 weak ones.

good starter shapes:

- **wrapped generator:** connect one data source, generate a shareable recap page
- **roast arena:** connect repo/social/calendar data, generate multi-agent reactions
- **agent pipeline:** one agent fetches, one interprets, one writes, one packages the artifact

each starter should include:

- repo scaffold
- env vars
- convex schema
- vercel deployment path
- demo script
- one "make it weirder" extension

### 4. `resources/ship-and-demo.md`

participants need a demo format that rewards the right behavior.

suggested demo rule:

> show the real input, show the system doing work, show the artifact, share the link

bad demo:

> "here is our dashboard and these are the features"

good demo:

> "we connected my github + spotify, found my 3am bugfix commits, generated a breakup album for my repo, and this is the share page"

## final read

the core event taste is clear now:

> not no-code. not enterprise. not prompt toys. real tools, real APIs, real personal data, turned into funny artifacts people want to send to friends.

the setup resources are on track. the next layer needs to protect the taste. otherwise people will install the right stack and still build the wrong things.

