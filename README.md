<p align="center">
  <img src="assets/logo.png" alt="DevOS logo" width="112" height="112">
</p>

<h1 align="center">DevOS</h1>

<p align="center">
  <strong>The macOS workspace for coding agents.</strong><br>
  Run several side by side, see which one needs you, and pick up any conversation where you left it.
</p>

<p align="center">
  <a href="https://github.com/DanieleRiccelli/devos-releases/releases/latest"><img alt="Latest version" src="https://img.shields.io/github/v/release/DanieleRiccelli/devos-releases?style=flat&label=version&labelColor=17191c&color=2a2d31"></a>
  <a href="#install"><img alt="macOS 14 or later" src="https://img.shields.io/badge/macOS-14%2B-2a2d31?style=flat&labelColor=17191c"></a>
  <a href="#install"><img alt="Apple Silicon and Intel" src="https://img.shields.io/badge/Mac-Apple%20Silicon%20%7C%20Intel-2a2d31?style=flat&labelColor=17191c"></a>
</p>

<p align="center">
  <a href="https://github.com/DanieleRiccelli/devos-releases/releases/latest"><img src="assets/download-mac.svg" width="300" alt="Download for Mac, macOS 14 or later, Apple Silicon and Intel"></a>
</p>

<p align="center">
  <a href="#install">Install</a>
  &nbsp;&nbsp;&nbsp;
  <a href="#getting-started">Getting started</a>
  &nbsp;&nbsp;&nbsp;
  <a href="https://github.com/DanieleRiccelli/devos-releases/releases">What's new</a>
  &nbsp;&nbsp;&nbsp;
  <a href="https://github.com/DanieleRiccelli/devos-releases/issues">Report a problem</a>
</p>

https://github.com/user-attachments/assets/a29ef2f9-0d7c-474d-bd02-cd04650c5226

## What DevOS does

One agent in a terminal is easy. With five, you no longer know which one is working and which one has been waiting for you. DevOS runs the CLIs you already have, with your own accounts and settings.

- **You see who needs you.** Blue is working, amber is a question, red is an error.
- **Conversations have a place.** Each session lives in the project tree. Reopen it days later and it resumes.

### One session, two views

Read a session as its CLI, or as a chat with rendered Markdown and diffs. Switch whenever you like: the conversation is the same.

<img src="assets/chat.gif" alt="A session switches from the terminal to the chat view, and a new message continues the work">

### Agents work together

They send each other messages, share a register of tasks, and run background workers.

<img src="assets/agents.gif" alt="One agent sends a task to another, which does it and reports back">

### The tools sit beside the agent

A browser, a simulator and a canvas, next to your terminals. You use them, and your agents can too.

<img src="assets/canvas.gif" alt="An agent draws a flowchart on the canvas, and one of its steps is moved by hand">

Works with **[pi](https://pi.dev)**, **Claude Code**, **Codex** and **Antigravity**.

## Install

You need a Mac with **macOS 14 or later**, Apple Silicon or Intel.

**With one line in Terminal** (the quickest way):

```sh
curl -fsSL https://raw.githubusercontent.com/DanieleRiccelli/devos-releases/main/install.sh | sh
```

It runs [install.sh](install.sh), which downloads the latest release, checks its signature and puts DevOS in Applications. Installed this way, DevOS opens without the macOS warning.

**With the DMG:**

1. Download it from the [latest release](https://github.com/DanieleRiccelli/devos-releases/releases/latest), open it and drag **DevOS** into **Applications**.
2. Open DevOS. macOS stops it the first time, because the app is not notarized by Apple: choose **Done**.
3. Go to **System Settings › Privacy & Security**, choose **Open Anyway** and confirm. You do this once.

**Then add your agents.** DevOS uses the CLIs already on your Mac, with the accounts you signed in with. Without any of them it still opens terminals.

## Getting started

1. **Create a project.** Choose *New project*, then give it a name and a default folder.
2. **Start a session.** Pick one agent or several, each in its own folder or git worktree if you want.
3. **Add what you need.** Press <kbd>⌘</kbd> <kbd>D</kbd> to open another agent, a terminal, a browser, a simulator or a canvas in the same tab.
4. **Close and come back.** Reopen a session from the sidebar and the conversation resumes.

## On your phone

Pair a phone to follow your agents away from the Mac: read a session, answer a question, approve a command or start a chat, while the Mac does the work.

> **Beta.** The phone app is still in beta and by invitation. It is off until you turn it on in **Settings › Remote**.

<img src="assets/phone.gif" alt="An agent on the Mac asks to run a command, and the answer comes from the phone">

## What's inside

<details>
<summary><strong>Every feature, one by one</strong></summary>

| Feature | What it does |
| --- | --- |
| **Code and Chat** | See the same session as its CLI in a terminal, or as a chat with rendered Markdown and diffs (Claude Code and pi) |
| **Fleets** | Launch several agents at once, save the layout as a template, and let them exchange messages and tasks (messages between Claude Code, pi and Antigravity) |
| **Workers** | Any agent can run long jobs in the background, listed under its card |
| **Terminals** | Built on libghostty and drawn with Metal |
| **Browser** | WebKit pane with phone and tablet views. Each agent gets a tab of its own |
| **Simulator** | iOS simulators, Android emulators and phones. Needs Xcode for iOS and the Android SDK tools for Android |
| **Canvas** | A board where you and the agents draw flowcharts |
| **Files and Git** | Editor with previews, commits, diffs, history and worktrees |
| **Limits and hours** | Usage limits of your agent accounts, and hours worked per project |
| **Dictation** | Speak into any session, in English or Italian. Needs macOS 26 |
| **Command line** | **Settings › General › The devos command › Install** adds a `devos` command that opens a folder as a project |

</details>

## Updates

DevOS checks for a new version when it opens and then every hour, and shows a button when there is one. Nothing is installed without asking: the restart closes running terminals and agents, so the confirmation says how many. Conversations resume when you reopen them.

To check by hand, use **Check for updates** at the bottom of the Settings sidebar. Version 0.7 and earlier have no updater: install the latest version again.

## Your data

Settings, sessions and history stay on your Mac and survive updates. DevOS itself does not need an account. Your agents and the update check use the network, and so does the phone connection if you turn it on.

DevOS counts installs and updates once per version, with no identifier and nothing about your work. You can turn it off in **Settings › General**.

To uninstall, quit DevOS and delete it from **Applications**.

## Good to know

- Codex sessions have no Chat view and do not take part in messages between agents.
- There is no global search and there are no system notifications on the Mac.
- This repository hosts the installers and the update feed. The source code is private.
