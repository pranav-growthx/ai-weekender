# resources review

reviewed:

- `resources/setup.md`
- `resources/cheatsheet.md`
- `resources/setup/01-brew-and-tools.md`
- `resources/setup/02-github.md`
- `resources/setup/03-vercel.md`
- `resources/setup/04-convex-project.md`
- `resources/setup-mac.sh`
- `resources/setup-windows.ps1`

context files like `style.md`, `unhinged.md`, and `learnings.md` were used only to understand the standard these resources should meet.

## overall read

the resources are strongest when they behave like setup day material for beginners: explicit, calm, sequential, and safe to re-run.

the split between `setup.md` and `cheatsheet.md` is correct. beginners get a guided path. faster users get the one-page path. the setup scripts support both.

the main weakness is consistency. the beginner path and cheatsheet do not always describe the same flow, and a few references point to things that do not exist yet. this matters because setup docs are trust docs. once one instruction is stale, beginners start second-guessing the rest.

## what works

the four-guide beginner sequence is good. `setup.md` is short enough to be an index, and each guide has the right shape: prereq, time, next step, verification, and troubleshooting.

`01-brew-and-tools.md` is the strongest beginner doc. it explains what a terminal is, how to paste, what invisible password input means, why PATH changes need a new terminal, and what success output looks like. that is the right level for the audience.

`02-github.md` is also strong. the ssh auth flow is broken down into exact prompt answers, including the confusing "GitHub does not provide shell access" message. that will prevent a lot of unnecessary panic.

`04-convex-project.md` makes the right product decision: setup ends with a real `~/weekender` project, not a disposable scratch folder. that matches the event philosophy better because participants finish setup with an artifact they will actually reuse.

the scripts are readable and mostly aligned with the docs. `setup-mac.sh` passes `bash -n`, uses `/dev/tty` for interactive reads, and is safe for `curl | bash`. good catch.

## high-priority issues

### 1. `cheatsheet.md` still has a placeholder raw URL

`resources/cheatsheet.md:25`

```bash
https://raw.githubusercontent.com/<your-org>/ai-weekender/main/resources/setup-mac.sh
```

this cannot ship. it is the first command in the advanced path, so if it fails, the doc loses trust immediately.

### 2. `cheatsheet.md` points to `working-with-ai.md`, which does not exist

`resources/cheatsheet.md:197`

```md
open `resources/` and skim `working-with-ai.md`
```

there is no `resources/working-with-ai.md`. either remove the line for now or create the file before publishing. dangling "what's next" links are worse than no next step.

### 3. cheatsheet Convex flow conflicts with beginner Convex flow

`resources/cheatsheet.md:132-139` creates `weekender-scratch` and says it can be deleted.

`resources/setup/04-convex-project.md` creates `~/weekender` and frames it as the real project for Wednesday.

the beginner version is better. the cheatsheet should match it. otherwise advanced users will authenticate in a throwaway folder while beginners end with the real project. same event, two different mental models.

### 4. Claude/Codex positioning is muddy

`resources/cheatsheet.md` says "claude code or codex", then immediately says the doc assumes Claude. the beginner docs only install Claude.

that is fine if Claude is the default. but then Codex should be framed as an exception, not as an equal path. right now a participant could reasonably ask, "am i supposed to install Codex too?"

the resource set should pick one default and be blunt about it.

### 5. Windows Claude PATH handling in the script looks suspect

in `resources/setup-windows.ps1`, after installing Claude:

```powershell
$env:Path += ";$env:USERPROFILE\.claude\local\bin"
Refresh-Path
```

`Refresh-Path` resets `$env:Path` from Machine + User PATH after appending the Claude path. if the installer has not persisted that path yet, the manual append gets wiped.

the docs tell users to reopen PowerShell, so this may still be okay in practice, but the in-session verification/summary may be unreliable.

### 6. Windows script prints Claude/Vercel as "installed" without checking versions

`resources/setup-windows.ps1` summary has:

```powershell
try { Write-Host "  claude:   installed" } catch {}
try { Write-Host "  vercel:   installed" } catch {}
```

these `try` blocks do not actually test the commands. they always print if the script reaches them.

for setup docs, fake verification is dangerous. either run `claude --version` / `vercel --version`, or label it as "attempted install" instead of "installed".

## medium-priority issues

### 1. `setup.md` says guide 1 logs into Claude

`resources/setup.md:9` says guide 1 installs tools and logs in to Claude.

that is technically true, but guide 1 is already long and most of the account-linking is in later docs / cheatsheet. the index would be clearer if it said "install Claude Code and verify it" instead of "log in to Claude."

### 2. `01-brew-and-tools.md` title says brew, but it also covers Windows

the guide title is "brew + tools", but half the guide is Windows/winget.

not a blocker, but "package manager + tools" is more accurate. beginners on Windows may read "brew" and assume the guide is not for them.

### 3. Wednesday 8pm appears without a date/timezone

multiple docs say "wednesday 8pm".

inside a live cohort this may be fine, but as a resource it gets stale quickly. use an exact date or move event timing out of setup docs.

### 4. `cheatsheet.md` troubleshooting still assumes npm-based Claude install in places

`resources/cheatsheet.md:161-180` groups `claude` and `vercel` together under npm/PATH troubleshooting.

Claude is now installed through the native installer, while Vercel is npm global. the beginner guide has the cleaner Claude-specific PATH fix. the cheatsheet should copy that structure.

### 5. no repo-clone step exists after setup

the setup ends with tools and a Convex project, but there is no clear "get the event repo / starter" step in the resources.

this may be intentional if starters are not ready yet. but from a participant point of view, after setup they have a blank `weekender` folder and no next artifact to open in Claude.

## tone review

the tone is mostly right: lowercase, direct, no corporate filler. it sounds like a human host wrote it, not docs generated by a vendor.

best lines:

- "no dumb questions on setup day"
- "does not provide shell access sounds like an error. it's not."
- "full stop. close the terminal and go outside."
- "buildathon is not worth debugging your work IT."

the docs should keep that voice. it gives beginners permission to stop spiraling without becoming babyish.

the only place the tone gets slightly too generic is `cheatsheet.md`. it is useful, but it has less personality than the beginner docs and more stale technical residue.

## audience fit

for beginners, the setup guides are good. they explain the exact action, expected output, and recovery path.

for advanced users, the cheatsheet is close but needs cleanup before it can be trusted. advanced users will tolerate less explanation, but they will not tolerate broken links, placeholder URLs, or contradictory project setup.

for the event philosophy, the setup resources pass. they teach real tools instead of hiding the work behind no-code shortcuts.

what they do not yet do is protect idea quality. that is fine for setup docs, but it means setup should not pretend to be the complete resource system.

## verdict

keep the structure. fix the inconsistencies.

the beginner path is publishable after small edits. the cheatsheet is not publishable until the placeholder URL, missing `working-with-ai.md` reference, Convex scratch flow, and Claude/Codex ambiguity are cleaned up.

the scripts are directionally good, but the Windows summary should not claim verified installs without actually verifying the commands.

