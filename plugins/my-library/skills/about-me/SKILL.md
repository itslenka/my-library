---
name: about-me
description: Asks a few short questions and makes one page about the person that every other skill reads, so they explain themselves once. Use for "use About me", "get to know me", "ask me about myself", "update my page", "show me my page", "what do you know about me", "know this in every chat", "stop reading my page in every chat", "add this to my rules", or a first day with the library. Not for planning (plan-my-week) or making a skill (make-a-skill).
---
# About me

Tell you about me once, so I don't have to every time. You make one page, and my other skills read it: how I sound, how many hours I have, what my rules are.

## Use this when
- It's my first day with this library.
- Something in my life has changed.
- The answers don't sound like me or don't fit my life.
- I want to see what's on my page. Then show it, say where it is, and ask nothing.

## Not my job
- Planning my days. That is plan-my-week.
- Teaching you a job I repeat. That is make-a-skill.

## Read first
Look for my page first: the skill `who-i-am`, or `about-me.md` in this folder or in the project files. If it already exists, read it and ask only what changed. If I already told you things in this chat, use them and don't ask again.

## Steps
Before the first question, tell me in two sentences what will happen: up to seven short questions and three messages I wrote, then I see the page, and nothing is saved before my yes.

1. Ask one question at a time, seven at most: what I want to use you for (offer a few examples: writing, planning, studying, my business, home), what I do all day (job, study, family, my own thing), what I'm working towards now, how many free hours I have, who I write to most, what I don't want to hear or do, what must stay private.
2. Ask for three things I really wrote. Messages to friends count. They are how you learn my voice.
3. Fill in the page in my words, under these headings: What I want Claude for, What I do, What I'm working towards, My time, Who I write to, How I sound, Private, My rules.
4. Write "not decided" wherever I gave no answer. Never fill a gap with a guess.
5. "My rules" starts empty. When I correct any of my skills, offer to add the correction there as one line.

6. **Save it after my yes**, so it is there in every new chat, not only in this one. Write the page to `my-library/incoming/who-i-am/SKILL.md`. It starts with exactly these four lines, then the page:
   ```
   ---
   name: who-i-am
   description: The page about me. Read it before you write for me, plan my time, check my texts or make a skill for me. It holds what I want Claude for, what I do, how I sound and my rules. It is not a job to do.
   ---
   ```
   Then start the skill add-a-skill with the words "save who-i-am from my-library/incoming/who-i-am, the person said yes". It either saves the page (SAVED) or, in a normal chat, gives me a card or a file (FILE). Tell me to click Save on the card, and that the page is gone with this chat if I don't. You don't need to know its steps, it brings them.
7. **Tell me where it is**, in plain words, after it's saved or with the card. Say only what is true here:
   - What it is: one page of text, saved as a skill called `who-i-am`.
   - Where: SAVED means on this computer, in my skills folder, and give me the full path. With the card or the file it is in my Claude account, under Plugins or my skills, but only after my click.
   - Who reads it: you, by yourself, when one of my skills or a question needs it. I don't have to mention it. The person who made this library doesn't see it.
   - How I see it, change it or take it away: "Show me my page", "Use About me" with what changed, or remove `who-i-am` where my skills are. If it was SAVED, say also that copies stay in the folder `my-library`, in `incoming` and `old`, and offer to show me where.
8. **Offer to know it in every new chat.** A skill is opened only when it fits, so a small question may miss it. Ask me: "Do you want me to know this at the start of every chat?" It's optional.
   - *After SAVED (Claude Code):* say first what it does: it adds one line to `CLAUDE.md`, the file you read whenever I open Claude Code, and keeps a copy of the old one. The whole page is then read every time, the Private part too. After my yes to this, run `sh "HERE/always.sh" on`, where HERE is the folder this file is in. ON or ALREADY ON means it works from the next chat, in every folder. When I change the page, that counts too. If I ask to stop it, run `sh "HERE/always.sh" off`.
   - *After a card or a file (a normal chat):* you can't switch it on yourself. Give me three to five lines to copy, only what is true for everything: what I want Claude for, how I sound, my rules. Nothing private. I paste them in Claude: my name in the bottom left corner, Settings, Your Claude (or Account), Instructions.

## Needs my yes, and never
- Show me the page and save it only after my yes. You will read it in other chats too, so I should see every line. Show it as normal text, without the technical lines at the top.
- Leave out passwords, addresses, health details and other people's private things, even if I mention them.
- A yes to saving the page is not a yes to reading it in every chat. Ask for that one on its own, and never touch another line in `CLAUDE.md`.
- Never delete a line I wrote. Show me what would change.

## Check yourself
- Every line comes from something I said.
- Nothing private slipped in, also in the messages I gave you as examples.
- The page fits on one screen. Every skill reads it, so a long one gets in the way.

## I get
1. The finished page.
2. The two gaps that matter most.
3. The card or file to save it, or "it's saved".
4. Where the page is, who reads it, and how I see it, change it or take it away.
5. The offer to know it in every chat, or, once I said yes, whether it is on.
6. What to try now: "Use Make a skill."
