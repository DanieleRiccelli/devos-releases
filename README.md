<p align="center">
  <img src="assets/logo.png" alt="DevOS logo" width="128" height="128">
</p>

<h1 align="center">DevOS</h1>

<p align="center">
  <strong>The macOS workspace for coding agents.</strong><br>
  Run several side by side, see which one needs you, and pick up any conversation where you left it.
</p>

<p align="center">
  <a href="https://github.com/DanieleRiccelli/devos-releases/releases/latest"><strong>Download the latest release</strong></a>
</p>

<p align="center">
  <a href="https://github.com/DanieleRiccelli/devos-releases/blob/main/assets/devos-promo.mp4"><img src="assets/video-poster.png" alt="Watch the DevOS video (50 seconds)" width="800"></a><br>
  <sub>Watch the video, 50 seconds</sub>
</p>

---

This repository hosts DevOS's installers and its update feed. The source code is private.

## Why DevOS

One agent in a terminal is easy. With five, you no longer know which one is working and which one has been waiting for you. DevOS runs the CLIs you already have, with your own accounts and settings, and gives them a project to live in:

- **Conversations have a place.** Each session is a node in the project tree. Reopen it days later and the conversation resumes.
- **You see who needs you.** Blue is working, amber is a question, red is an error. The state comes from the agents themselves wherever they report it.
- **Agents work together.** They send each other messages, share a register of tasks, and an orchestrator can run background workers.
- **The tools sit beside the agent.** A browser, a simulator and a canvas that the agents in the tab can use too, next to terminals for your scripts.

```mermaid
flowchart TD
    P[Project] --> G1[Fleet: feature branch and worktree]
    P --> G2[Fleet: main]
    G1 --> S1[pi session]
    G1 --> S2[Claude Code session]
    G2 --> S3[Codex session]
    G2 --> S4[Terminal]
```

## Install

You need a Mac with macOS 14 or later, Apple Silicon or Intel. The same DMG works on both.

1. Download the DMG from the [latest release](https://github.com/DanieleRiccelli/devos-releases/releases/latest).
2. Open it and drag **DevOS** into **Applications**.
3. Open DevOS. macOS blocks the first launch, because the app is self-signed rather than signed with an Apple Developer ID.
4. Go to **System Settings → Privacy & Security → Open Anyway** and confirm.

Agents are installed separately. DevOS works with [pi](https://pi.dev), Claude Code, Codex and Antigravity, using the CLIs and accounts you already have. Without any of them, it still opens terminals.

## Getting started

1. **Create a project.** Choose *New project*, then give it a name and a default folder.
2. **Start a session.** Pick one agent or several. Sessions started together are a fleet, and each can have its own folder or git worktree.
3. **Add what you need.** Press ⌘D to open another agent, a terminal, a browser, a simulator or a canvas in the same tab.
4. **Close and come back.** Reopen a closed session from the sidebar and the conversation resumes.

## What's inside

| Feature | What it does |
| --- | --- |
| **Code and Chat** | See the same session as its CLI in a terminal, or as a chat with rendered Markdown and diffs (Claude Code and pi) |
| **Fleets** | Launch several agents at once, save the layout as a template, and let them exchange messages and tasks (messages between Claude Code, pi and Antigravity) |
| **Workers** | An orchestrator runs long jobs in the background, listed under its card |
| **Terminals** | Built on libghostty and drawn with Metal |
| **Browser** | WebKit pane with phone and tablet views. Each agent gets a tab of its own |
| **Simulator** | iOS simulators, Android emulators and phones. Needs Xcode for iOS and the Android SDK tools for Android |
| **Canvas** | A board where you and the agents draw flowcharts |
| **Files and Git** | Editor with previews, commits, diffs, history and worktrees |
| **Limits and hours** | Usage limits of your agent accounts, and hours worked per project |
| **Dictation** | Speak into any session, in English or Italian. Needs macOS 26 |
| **Phone** | Read, answer and start chats from a paired phone while the Mac does the work. By invitation for now |
| **Command line** | **Settings → General → The devos command → Install** adds a `devos` command that opens a folder as a project |

## Updates

DevOS checks for a new version when it opens and then every hour. A button appears when there is one. You can also check by hand: **Check for updates**, at the bottom of the Settings sidebar.

Nothing is installed without asking. Installing restarts DevOS, which ends running terminals and agents, so the confirmation says how many sessions will close. Agent conversations resume when you reopen them. Save open files first.

> 0.7 and earlier have no updater: install the latest DMG by hand.

## Your data

Settings, sessions and history stay on your Mac and survive updates. DevOS itself does not need an account. Your agents and the update check use the network, and so does the phone connection if you turn it on.

To uninstall, quit DevOS and delete it from **Applications**.

## Limitations

- The app is not notarized, so each new install needs the **Open Anyway** step.
- Codex sessions have no Chat view and do not take part in fleet messages.
- Not included: global search, system notifications on the Mac.
