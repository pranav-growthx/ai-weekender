# wispr flow setup — speak to build

optional, but strongly recommended. typing slows people down. Flow lets you talk into Claude Code, Codex, docs, GitHub issues, and commit messages.

**prereq:** a working microphone and the main setup done far enough that you can open Claude Code or Codex.
**time:** ~5 mins.

---

## what this is for

use Flow when you need to:

- explain an idea out loud instead of compressing it into a bad prompt
- talk through bugs while looking at the code
- draft feature docs faster
- give Claude/Codex more context without typing paragraphs
- keep moving when your hands are busy switching files and running commands

the rule is simple: if the thing in your head is longer than two sentences, speak it.

---

## 1. install Flow

go to:

https://wisprflow.ai

download the app for your device.

Flow is available on Mac, Windows, iOS, and Android. for the buildathon, install the desktop app first — Mac or Windows — because that's where you'll use Claude Code / Codex.

### mac

1. download Flow from the site.
2. open the downloaded file.
3. drag Wispr Flow into Applications.
4. open Wispr Flow from Applications.

when Flow is running, its icon appears in the menu bar.

### windows

1. download Flow from the site.
2. open the installer.
3. follow the installer steps.
4. open Wispr Flow from the Start menu.

when Flow is running, its icon appears in the system tray.

---

## 2. sign in

click **Sign in via browser** inside Flow.

use one of:

- Google
- Apple
- Microsoft
- SSO
- email/password

after login, the browser sends you back to the desktop app automatically.

use the same email as the rest of your buildathon tools if possible. fewer account mysteries later.

---

## 3. allow permissions

### mac

Flow needs:

- **Microphone** — to hear you
- **Accessibility** — to type dictated text into other apps

when macOS asks, click **Allow**.

if you skipped or denied it:

1. open **System Settings**
2. go to **Privacy & Security**
3. open **Microphone** and turn on Wispr Flow
4. open **Accessibility** and turn on Wispr Flow

Flow may also ask for screen capture later when it needs app context. allow it only if you want that feature.

### windows

Windows usually handles permissions automatically. if prompted, allow microphone access.

if the mic does not work:

1. open **Settings**
2. go to **Privacy & Security**
3. open **Microphone**
4. turn on microphone access for Wispr Flow

---

## 4. finish the tutorial

Flow will walk you through:

1. microphone test
2. keyboard shortcut setup
3. language selection
4. a quick dictation practice
5. privacy preferences

do not skip the microphone test. speak out loud and check that the bars move.

on MacBooks, Flow may suggest `fn` as the shortcut. on other keyboards, use whatever feels easy to hold while talking. if the shortcut annoys you, change it now.

---

## 5. test it in Claude Code or Codex

open your project:

```bash
cd ~/buildathon
```

open Claude Code:

```bash
claude
```

or Codex:

```bash
codex
```

click into the prompt box, hold your Flow shortcut, and say:

```text
Read the project files and explain what exists so far. Do not edit anything yet.
```

release the shortcut. Flow should insert cleaned-up text into the prompt.

send it. if the agent responds correctly, Flow is ready.

---

## how to speak good prompts

bad spoken prompt:

```text
Make this better.
```

good spoken prompt:

```text
Read docs/features/commit-soundtrack.md. We are working on iteration 1 only.
First summarize the defers. Then propose a three-step plan. Do not write code yet.
```

good bug prompt:

```text
The iteration 1 test failed. I am going to paste the full error next.
Fix only this error. Do not refactor unrelated files.
```

good ideation prompt:

```text
I do not have the idea locked yet. Ask me one question at a time:
who has the problem, what they do today, what hurts, and what the finally moment is.
```

Flow makes it easy to ramble. don't ramble forever. speak in chunks:

1. context
2. exact task
3. constraint
4. stop condition

---

## done?

- Flow opens on startup or is easy to launch
- microphone test passes
- shortcut inserts text into Claude Code / Codex
- you can dictate a 3-sentence prompt without touching the keyboard

if yes, you're ready to speak your way through the build.

---

## if something broke

**Flow types into the wrong app**
click into the Claude/Codex prompt first, then hold the shortcut and speak.

**nothing appears after dictation**
check that Flow is running in the menu bar/system tray. then repeat the microphone permission steps.

**Flow hears you but text is bad**
switch microphones in Flow. laptop mics work, but wired earbuds or a decent external mic are often cleaner.

**using a MacBook closed with an external monitor**
use an external microphone. the built-in mic may not be available in clamshell mode.

**shortcut conflicts with another app**
open Flow settings and change the shortcut. pick something you can press without thinking.

**setup gets stuck**
quit Flow, reopen it, and continue setup. Flow saves setup progress.

## sources

- Wispr Flow setup guide: https://docs.wisprflow.ai/articles/3152211871-setup-guide
- Wispr Flow system requirements: https://docs.wisprflow.ai/articles/1036674442-supported-devices-and-system-requirements

