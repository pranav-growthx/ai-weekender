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

## Known gaps

- `resources/` has setup scripts + `setup.md` only. Four buckets still unwritten: connectors, working-with-ai (referenced from `setup.md`'s "what's next"), starters, ship+demo.
- `setup.md` contains a `<your-org>/ai-weekender` placeholder raw-url that needs swapping to the real repo path before publishing.
- Script installs Claude Code only. Codex users get account-creation instructions but no install command. Leaves a fork in the doc to resolve if Codex is meant to be equally supported.
- PowerShell script wasn't linted locally (no `pwsh` on this machine); bash script passes `bash -n`. First Windows user to run it is the real test.
