# xQc Swarm Mode

![Goblin xQc hunched over his keyboard in black-and-white ink](assets/xqc-goblin-hero.png)

xQc kept yelling “swarm it” at his coding agents while making a Roblox game. Now you can say it to yours.

It's a little add-on for Codex or Claude Code. You say what you want to make. Your AI figures out what can happen at the same time, keeps its helpers from editing the same thing, and shows you what it actually tested. No coding experience needed to try the example.

## Try it in a fresh folder

1. Open [Codex](https://developers.openai.com/codex/) or [Claude Code](https://code.claude.com/docs/en/overview) in a new, empty project folder. You can call it `coin-game`.
2. [Download the ZIP](https://github.com/Dewie3/xqc-swarm-mode/archive/refs/heads/main.zip) and unzip it. Inside it, open `skills` and copy the **whole `swarm-mode` folder** into the matching spot in your project. Create the folders if they're missing:
   - **Codex:** `.agents/skills/swarm-mode/`
   - **Claude Code:** `.claude/skills/swarm-mode/`
   - Folders starting with a dot may be hidden in your file browser.
3. Start a new chat in that project. In Codex, select **`$swarm-mode`**. In Claude Code, start your message with **`/swarm-mode`**. Then give it this:

> Create Mode. Make a tiny game I can open in my browser. I want to click a coin and see my score go up. Keep it local and show me how to play.

**Create Mode** makes a small playable version first. When you've tried it, give it another prompt:

> Swarm it. Add a reset button and a dark mode. Keep the coin working. Show me what you tested.

## What to yell at it

| Say | What you're asking for |
|---|---|
| **Swarm it** | Split the job into pieces helpers can do at the same time. If the job is tiny, just do it. |
| **Swarm it harder** | Do more in parallel within the limits you've already set. |
| **Zerg it** | Go wider for this batch. Show the plan and agree on a limit before starting. |
| **Pause** | Stop starting new work. Say what's still running. |
| **Show proof** | Show what was tested and what still isn't verified. |

Try **“Zerg it. Show me the batch and suggest a limit first. No paid tools.”** Your setup might only run a couple of helpers at once. It'll tell you what's running instead of pretending it spawned an army. You can type all of this. If your app already takes dictation, yelling also works.

The skill doesn't change your AI plan, permissions, or usage limits. Start in a throwaway folder if you're just messing with it.

[Where the phrases came from](SOURCES.md) · [Source notes](SOURCE-AUDIT.md) · [Engineering credits](ENGINEERING-PROVENANCE.md) · [Checks](CHECKS.md) · [What we verified](VALIDATION.md)

Unofficial fan project. Not affiliated with or endorsed by xQc or the tool makers. Original fan art riffing on the [goblin posture meme](https://www.reddit.com/r/xqcow/comments/15nswj7/nahhh_what_is_this_posture_lmao/). Create Mode is our shorthand, not an xQc quote.
