## Engineering principles

### When a subagent returns output mismatched to your prompt, re-spawn fresh — don't continue or retry-in-place.
Subagents sometimes return resumed-context artifacts that look coherent but don't answer what you asked. Trusting that output corrupts everything downstream.
- Explore agent returned "I'm ready to continue. What would you like to work on next..." instead of reading `unhinged.md`. Re-spawning with `general-purpose` produced the real answer.

### Before proposing structure for a deliverable, read the artifact defining its audience — not just the source material it derives from.
The shape of the output is set by who reads it, not by who wrote the source. Skipping this step produces well-crafted work aimed at the wrong reader.
- The source doc (`unhinged.md`) was a senior-dev hackathon ruleset; the AI Weekender event page described a beginner/no-code audience. The resource directory needed to serve the latter, not the former. Would have shipped the wrong thing without reading the event description the user pasted.

### Audience skill level ≠ audience goal. Check the program's philosophy before recommending tools.
Matching tools to skill level ("beginners → no-code") can directly violate what the program is trying to teach. The "easier" choice is wrong when learning the hard thing is the point.
- Proposed Lovable/Bolt/Replit Agent as build surfaces for AI Weekender beginners. User corrected: stack is Claude Code / Codex / Vercel / GH / Convex, "we want them to learn how to code". Skill-appropriate was philosophy-inappropriate.

### When the user asks for a reference doc they'll @-mention across chats, it's distinct from auto-memory — produce both.
Reference docs are user-facing, portable, and citable via file path. Auto-memory is internal and auto-loaded per-project. They serve different lifecycles; one does not replace the other.
- User asked for `style.md` "so we can use it across multiple chat". Wrote the user-facing doc AND seeded per-project auto-memory files pointing back to it, so both new-project chats (via @style.md) and this-project chats (via auto-loaded memory) are covered.

### For large files that exceed a single Read, delegate the full-document read to a subagent instead of chunking in the main context.
Protects the main context window and forces the subagent to synthesize rather than return raw text.
- 77k-token `unhinged.md` — delegated with explicit instruction to use offset/limit chunks and return a <1500-word structured summary with verbatim quotes.

### When the user hands you prior art ("here's what I did last time"), that artifact is the style spec — mirror it before inventing.
Re-inventing conventions the user already has makes the new thing feel foreign to their workflow, and silently invites "why does this look different" edits later.
- User linked `pranav-growthx/buildathon-24th-jan/setup.sh` as the reference. Matched its exact shape: `[n/N]` step counters, ANSI color constants, `INSTALLED_X=false` tracker vars, idempotent command-v checks, summary block + next-steps footer. Only extended the count (5→9 steps) and the list of tools — didn't touch the skeleton.

### Cross-platform setup scripts need an asymmetry doc, not just parallel scripts.
The traps that bite users are almost entirely in the mismatch between platforms (admin vs non-admin, PATH-refresh timing, package manager availability, per-arch paths). Parallel scripts without a shared doc explaining the diffs leave users stuck when one platform fails in a way the other can't.
- macOS: Apple Silicon vs Intel brew prefix paths, Xcode CLT popup blocks execution. Windows: winget must exist (Microsoft Store fallback), `npm i -g` must NOT run as admin (wrong prefix), new PATH entries invisible in current session. All of these silently produce "command not found" 30 mins later if you don't surface them up front. `setup.md` troubleshooting section was written specifically around these asymmetries, not around generic install errors.

### State globally-installed vs per-project explicitly in setup docs.
"Install these tools" is ambiguous: users default to `npm i -g` everywhere, which produces phantom version mismatches between dev and prod. Being explicit prevents a class of confusion before it happens.
- Convex is listed as a required tool but installed per-project via `npm i convex` + `npx convex dev`, not globally. Called out in the "what we're installing" table with a dedicated line so users don't try `npm i -g convex`.

### Scripts distributed via `curl | bash` (or `irm | iex`) can't use interactive `read` without redirecting from `/dev/tty`.
When a script is piped from curl, stdin is the pipe itself — not the terminal. `read` will consume the remaining script bytes or hang silently instead of waiting for the user. This is a silent failure, not a loud one.
- `setup-mac.sh` originally used `read -r` and `read -p "..." VAR` for the Xcode-CLT wait prompt and git-config prompts. Worked fine under `./setup-mac.sh`; would hang under `curl … | bash`. Fix: `read -r < /dev/tty` and `read -r -p "..." VAR < /dev/tty`. PowerShell's `Read-Host` is unaffected — it always hits the console directly.

### "Dumb it down" usually means structural rewrite, not word substitution. Keep the expert version as a sibling doc.
A doc written for a skill level has implicit assumptions baked into its *shape*, not just its vocabulary — sections that exist, things that go unsaid, what's in a table vs prose, what "troubleshooting" looks like. Rewriting for a lower skill level often means different structure, and the original is still valuable as a cheatsheet for higher-skill readers. Keeping both avoids picking a loser.
- `setup.md` (intermediate: table of tools, `EACCES` troubleshooting, SSH mentioned once) was renamed to `cheatsheet.md`. New beginner `setup.md` opens with "what is a terminal", explicit keystrokes, password-is-invisible-as-you-type reassurance, jargon defined at first use, failure-state framing ("if red text scrolls, screenshot and post"). Same facts, totally different shape.

### For beginner-facing setup docs, describe expected output and re-run safety up front.
Beginners in a failure state assume they've broken something permanent. Two defaults short-circuit most panic: (1) tell them what success looks like before each command ("you'll see SETUP COMPLETE in blue"), so they can self-verify; (2) tell them upfront that the script is idempotent and safe to re-run.
- Beginner `setup.md` includes "password won't show characters as you type — that's normal", "close and reopen powershell, new tools won't show up in the current window", and "the script is safe to re-run — it skips anything already installed" as first-class content, not buried in troubleshooting.

### When splitting a linear walkthrough into multiple docs, give each a standalone skeleton: prereq + time + next-doc at top, verify checklist + next-doc at bottom.
A user landing on doc 3 via a direct link needs to know what doc 1 and 2 covered. A user finishing doc 3 needs an unambiguous "go here next" — otherwise they stop. Bookending every doc with the same scaffolding turns a split into a sequence instead of a pile.
- Split the beginner setup from one 10KB file into four ~4KB files under `resources/setup/`. Each doc opens with "**prereq:** [link to previous], **time:** N mins, **next:** [link to next]" and closes with a verification checklist + next-doc link + scoped "if something broke" section. Cross-links all point forward.

### End setup with a real artifact, not a throwaway.
If setup forces the user to create something (a project folder, a config, a test deployment), consider making it the *real* thing they'll use day one. Same work, higher payoff, one fewer context switch at kickoff.
- Original convex login flow had users `mkdir weekender-scratch && cd weekender-scratch && ... && rm -rf weekender-scratch` — purely to authenticate. Rewrote as "create `~/weekender`, run `npx convex dev`, you now have a working project skeleton for Wednesday 8pm". Login is a side effect of the real task.

### After any rename, grep for references before considering it done.
Rename operations leave dangling pointers that compile/run fine but are wrong. This is a silent-failure class; the old string still "works," it just doesn't mean what it used to.
- Scripts had footers echoing `Open setup.md and follow the 'Link your accounts' section.` After renaming `setup.md` → `cheatsheet.md`, the string still ran without error but pointed to a file where that section no longer existed. Caught only on explicit post-rename re-check.

### Inspect third-party installers before wrapping them — check platform coverage AND install location.
When you adopt `curl … | bash` from an upstream tool into your own automation, two things bite if you skip reading the script: (a) the installer may be platform-specific even if the URL looks generic, so "use X" silently drops half your users; (b) the installer's output location is almost always outside the current shell's PATH, so your script's next step ("run claude --version") fails on a fresh install even though install itself succeeded.
- User said "use `curl -fsSL https://claude.ai/install.sh | bash`." Pulled the script — bash-only. Checked for `install.ps1` at the same host — it existed, so I used it for Windows instead of silently breaking that path. Read the installer tail, found install target `~/.claude/local/bin` (mac) / `%USERPROFILE%\.claude\local\bin` (win), added in-session PATH export after invoking the installer so the verification step later in the same script actually finds `claude`.

### User-opened IDE files right before a task are spec, not context.
When the user opens review/feedback/notes files in the IDE immediately before giving you a prompt, those files are the *constraint* on the work you're about to do — read them before starting, not after. Treating them as optional context produces generic output that misses the reason the user dropped them in front of you.
- User opened `feedback.md` and `resources-review.md` via IDE signals before asking me to build `working-with-ai.md`. Both contained the exact shape-spec for the doc (field manual, not prompt guide; specific section list; tone warnings). Had I skipped them and worked from the prompt alone, I'd have produced a neutral how-to-use-AI doc instead of an opinionated weekender-flavored field manual.

### When extracting a pattern from prior art, ask the subagent for verbatim templates — not summaries.
"Describe this pattern" yields prose that can't be transplanted. "Quote section headers verbatim, paste the full template block, read at least two examples and extract the skeleton" yields a template you can copy into the new doc. Transplantable > summarizable.
- Delegated to Explore agent to pull the iteration-based doc structure from `~/Projects/junior/` and `~/Projects/hiring-platform/`. Explicit instructions: "quote section headers verbatim", "paste the iteration template", "read at least 2 full iteration docs per project so you can tell me the template accurately, not paraphrase." Got back the exact skeleton (Problem / Full Vision / Dependencies / Iterations / Shortcuts / Cut List, plus the `### Iteration N: Title (~time)` + What-it-adds + Test + Defers inner shape) in a form I could transplant into `working-with-ai.md` without re-inventing.

### AI-generation prompts should include a "mark uncertainties as questions" escape hatch.
Without it, models fill scaffolding slots (project rules, architecture decisions, conventions) with plausible-sounding specifics the user never said. With it, the model flags the gap for the user to fill. This pattern is generalizable to any "generate X scaffold for my project" prompt, not just CLAUDE.md.
- The CLAUDE.md generation prompt in `working-with-ai.md` includes: "do not invent rules about things i haven't written down. if a rule should probably exist but you can't infer my preference, write a QUESTION marker and ask me at the end." This shifts the failure mode from confident-invented-rules to flagged-unknowns.

### Review docs against the project's established patterns, not against absolute quality.
When a project has conventions (skeleton, casing, voice, structure), the review's job is to surface *drift* from those conventions — not to grade the file as if it stood alone. A file can be technically fine and still read as off-pattern alongside its siblings. Leading with drift > leading with taste lets the user fix the highest-leverage inconsistencies first.
- `codex-setup.md` review surfaced pattern drift as the top issues: missing prereq/time/troubleshooting skeleton that every other setup doc uses, capitalization inconsistent with the rest of `resources/` ("Codex" vs "claude code"), dangling "skip the Claude login step" instruction that doesn't map to how `01-tools-and-claude.md` is structured. Absolute-quality issues (OpenAI link labels, vague "logged in" verify) were ranked minor. Structurally lining up with siblings was the 80% fix.

### Setup docs that install tools but don't wire them together leave dead weight — the wiring step is part of setup, not follow-up.
"Install X" is half the job. If X never appears in the build/deploy/day-to-day flow, it was configured for no reason. Whenever a setup doc adds a tool, the same doc (or the next one) needs to show the wiring: what connects it to the rest of the stack, which command uses it, what it replaces. Otherwise users finish setup with a correctly-installed tool they never touch.
- User asked "are we using vercel directly or linking via github?" — it surfaced that the setup docs install & auth GitHub CLI + SSH in guide 2, install & log into Vercel CLI in guide 3, but never wire them together for deploy. The CLAUDE.md example in `working-with-ai.md` used `vercel --prod` (direct), which makes the entire GitHub auth step functionally unused for the deploy path. Classic dead-weight: GH was set up, never used, and users wouldn't have noticed until after the sprint.

### Optional paths should include an explicit rollback section — make opt-in a two-way door.
Users treat opt-in decisions as high-stakes unless you show them how to reverse. Without a rollback section, many will skip an optional path even when it's clearly better, because committing feels irreversible. Documenting the undo turns "should I do this?" into "why not, I can back out in one step" — which is the reality anyway, but only if it's written down.
- `deploy-on-push.md` is an optional alternative to `vercel --prod` direct. Added an explicit "rollback to vercel-direct" section with the exact disconnect steps on the vercel dashboard. Same pattern used by `codex-setup.md` implicitly (stay on your claude track if codex breaks), made explicit here.

### When an optional doc overrides values in another doc, include a "what this replaces in X" footer.
Layered docs drift silently: users follow the optional path but keep the default-path commands in their generated artifacts (CLAUDE.md, README, scripts). A footer on the optional doc — "if you followed this, swap line Y in doc X" — closes the loop before the drift happens. Cheaper than a cross-cutting edit pass later.
- `deploy-on-push.md` ends with a `## what this replaces in the CLAUDE.md` block that shows the exact commands-section swap for anyone who used the default template in `working-with-ai.md`. Without it, a user would follow deploy-on-push, then generate a CLAUDE.md from the default template, and wonder why the commands list says `vercel --prod` instead of `git push`.

### Beginner docs can pass "can they complete the steps" and still fail "do they know what they just made".
Operational completeness (paste command → see expected output → next step) is one axis of beginner-friendliness. Conceptual completeness (do they know what a *repo*, *backend*, *deployment*, *env var* is when the doc uses those words?) is a separate axis — and the one that makes users quietly feel lost even when they're executing correctly. Review beginner docs on both.
- User flagged `04-convex-project.md` as "still too complicated." Operationally the doc is fine — every command has expected output and troubleshooting. But four consecutive steps drop "backend", "live deployment", "env var", "backend functions" with no definitions. A true beginner completes the guide and still can't answer "what just got made on my laptop?" Fix direction: separate `concepts.md` primer (1–2 line definitions with concrete examples) linked from setup guides at first-use moments, keeping the guides themselves about doing.

### Major structural pivots ("rewrite X into Y") deserve explicit scope confirmation before implementing, even when the user is being terse.
"Rewrite this" is ambiguous about blast radius: does the sibling content stay, get deleted, become a fallback? Shipping a wrong-scope rewrite wastes a turn and the user's patience. Two to four numbered scope questions at the start of the pivot turn is cheaper than one pass of wrong work.
- User said "we are rewriting this into a prompt that claude will get. claude/codex does the setup." Could have meant (a) just `start-here.md`, (b) `start-here.md` + the 4 `setup/` guides become obsolete, (c) one prompt per tool vs shared. Asked four compact confirmations (which file, fallback or not, prompt shared across claude/codex, whether to strip the manual path entirely) instead of guessing. Cost: one turn. Savings if the guess was wrong: a full rewrite discarded.

### Archive before deleting on "scrap and start over" pivots — default to moving into `old/`, not `rm`.
"Start fresh" is an instruction about the new direction, not about the prior work. The prior work is still useful as fallback (manual path when AI fails), as reference (what the v1 shape tried to solve), and sometimes as salvage (lift a paragraph, a troubleshooting line, a pattern). Deleting is irreversible in the user's mental model — moving is cheap and recoverable. Default to archive-not-delete unless the user explicitly says delete.
- User said "move everything into old/ and then write a new doc for this." The instruction was explicitly move-based, but the pattern generalizes: for any "rewrite from scratch" pivot, move the existing files under an `old/` (or `_archive/`, `v1/`) subfolder rather than deleting. The new prompt-driven `start-here.md` then references `old/` as the manual fallback path, so the archive is load-bearing, not dead weight.

### For AI-driven procedure prompts, the "how to work" contract matters more than the section list.
A 10-step installation recipe is easy to write; an AI can follow it. What makes the flow actually survive a beginner user is the meta-rules: do one section at a time, skip what's already installed, pause when the human needs to act, stop and ask on failure (don't improvise). Put these rules above the section list. Without them, the AI blasts through, confuses the user, and produces a flow that works in theory but falls apart in a real session.
- New `start-here.md` prompt opens with a `**how to work:**` block (6 bullets of meta-rules) before any numbered section. During the run this is what prevents Claude from batching steps, silently retrying failed commands, or installing extras "while it's at it." The section list by itself (install brew, node, python, git, gh, vercel, configure git, auth, create project) is 5 minutes of writing; the contract is the thing that makes the prompt reliable for a beginner.

### When the build agent is part of the stack, re-draw the setup/build boundary. Project scaffolding becomes first-iteration work, not setup.
Historically "setup" included everything up to a runnable dev server — `npm init`, install libs, start the framework. When the build tool is itself an AI agent the user will use on day one, the boundary moves: setup is tools + accounts + auth only; scaffolding (project folder, framework install, first convex dev run) is the agent's first task on kickoff day. Doing it as setup teaches the wrong mental model (project-is-pre-made), leaves a half-built state users might trash, and steals a natural first-iteration demo.
- User flagged: "if claude is doing things, we don't need project + convex" as a setup step. Removed section 7 of the setup prompt (npm init + install convex + `npx convex dev`). Setup now ends at tools + auth + verify. On kickoff night, Claude scaffolds `~/buildathon` + convex as the first iteration — which is also the first thing the attendee sees Claude build.

## Known gaps

- Current layout after user renames: `start-here.md` (index), `quick-setup.md` (advanced one-pager, was `cheatsheet.md`), `codex-setup.md` (new, codex alternative), `working-with-ai.md` (new, this session), `setup/01-tools-and-claude.md` (was `01-brew-and-tools.md`), `setup/02-github.md`, `setup/03-vercel.md`, `setup/04-convex-project.md`, plus one-shot scripts.
- `working-with-ai.md` teaches the iteration-based doc pattern (feature doc template + iteration template) and CLAUDE.md generation in one file. Forward-references `./starters/` which doesn't yet exist.
- `<your-org>/ai-weekender` placeholder raw-url still in `quick-setup.md` — needs swapping to the real repo path before publishing.
- Two buckets remain: starters (3 strong templates per resources-review), ship+demo.
- `connectors.md` is no longer called out as a required bucket — subsumed by the iteration-based feature-doc workflow (you list real apis in "dependencies"). Retire unless explicit list is still wanted.
- PowerShell script still not run on a real Windows box. Bash script passes `bash -n` and is `curl | bash`-safe.
- `start-here.md` (index) has not been updated to link to `working-with-ai.md` — would be a one-line edit.
- `codex-setup.md` reviewed but not fixed. Top drift: missing prereq/time/troubleshooting skeleton, inconsistent lowercase casing, dangling "skip Claude login" instruction, sandbox-modes section too heavy for setup day.
- Deploy strategy debate still open. `deploy-on-push.md` now exists as opt-in parallel track (git init → gh repo create → vercel dashboard import → push-to-deploy → PR previews), with rollback section + "what this replaces in CLAUDE.md" footer. Default setup sequence still uses `vercel --prod`. Pending decisions if deploy-on-push wins: (a) promote it from optional to required guide 5, (b) swap `working-with-ai.md` CLAUDE.md commands example to `git push`, (c) add it to `start-here.md` index alongside codex-setup.
- Concepts primer proposed (`concepts.md`) but not built. Would define repo, commit, branch, cli, ssh, backend, deployment, env var, package manager, function in 1–2 lines each with examples, linked from setup guides at first-use moments. Pending user choice between (A) separate primer + cross-links or (B) inline in each guide. If (A) wins, also pending: tighten `04-convex-project.md` by collapsing the "check the files" step to one line and deferring env-var content to `deploy-on-push.md`.
- In ai-weekender project changed ~/weekender to ~/buildathon naming in some files (deploy-on-push.md uses `~/buildathon`, `04-convex-project.md` still uses `~/weekender`, `working-with-ai.md` still uses `~/weekender`). Consistent naming pass needed.
- `start-here.md` rewrite shipped as prompt-driven flow. `resources/` now contains only `start-here.md` + `old/` (archive of all prior setup content, including the 4 manual guides as fallback). New shape: ~5 min manual bootstrap (open terminal, install claude code via native installer, log in) → paste one prompt into claude → claude executes 7 sections (tools → accounts → auth → verify) with 3 expected human-pause moments (mac password, account signups, github+vercel OAuth). Project scaffolding (folder, convex init, `npx convex dev`) was intentionally removed from setup — it's Claude's first iteration on kickoff day, not setup.
- Codex parity at bootstrap is lopsided: codex currently installs via `npm i -g @openai/codex`, which requires node already installed. For a true beginner, claude code wins by default. `start-here.md` calls this out honestly. If codex has a native installer equivalent to `install.ps1`/`install.sh`, that would resolve the asymmetry — worth checking next.
- `wispr-flow-setup.md` was archived to `old/` during the "move everything" pass. If it's meant to be a first-class optional extra (voice dictation for prompts), it should be pulled back to `resources/` and linked from `start-here.md`.
