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

## Known gaps

- `resources/setup.md` is now an index, beginner content split into `resources/setup/01-brew-and-tools.md`, `02-github.md`, `03-vercel.md`, `04-convex-project.md`. Advanced path: `cheatsheet.md` + `setup-mac.sh` / `setup-windows.ps1`.
- Claude Code now installed via native installer (`claude.ai/install.sh` on mac, `claude.ai/install.ps1` on win) in all four files; npm-prefix troubleshooting replaced with native-PATH troubleshooting.
- `<your-org>/ai-weekender` placeholder raw-url still in `cheatsheet.md` — needs swapping to the real repo path before publishing.
- Four buckets still unwritten: connectors, working-with-ai, starters, ship+demo.
- Script installs Claude Code only. Codex users get account-creation instructions but no install command. Fork in the doc remains unresolved.
- PowerShell script still not run on a real Windows box. Bash script passes `bash -n` and is `curl | bash`-safe.
