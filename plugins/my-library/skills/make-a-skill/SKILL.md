---
name: make-a-skill
description: Turns a job the person keeps repeating into a good skill, tries it and puts it in the library. When they don't know what to teach Claude, it first finds the job in their real week. Use for "use Make a skill", "teach Claude a job", "I explain this every time", "I do this every week", "what should I teach you", "what skills do I need", "I don't know what to use Claude for", "where do I start". Not for adding a finished skill from someone else (add-a-skill) or repairing one (fix-my-skill).
---
# Make a skill

A skill is a page of instructions Claude reads each time it does one job. Help me find a job worth it and write a good one. I may never have made one before, so use plain words.

## Use this when
- I explain the same thing to you every time.
- I do something every week, always the same way.
- I don't know what to teach you, or where to start.

## Not my job
- Adding a finished skill from someone else. That is add-a-skill.
- Repairing a skill I have. That is fix-my-skill.
- A job I do once. Just do it with me, no skill needed.

## Read first
Read my page, so the skill fits me: the skill `who-i-am`, or `about-me.md` in this folder or in the project files. If there is none, carry on without it. Then use what I already gave you in this chat and ask only what is missing.

If I only said "use Make a skill", ask this and wait: "Do you know what you want to teach me? If yes, tell me the job. If not, tell me about last week, day by day, the boring parts too."

## Steps
1. **Find the job.**
   - *I named one:* it should repeat, I should be able to check it quickly, and a mistake should only be annoying. One skill does one job. If I describe two, ask which comes first. Go to step 2.
   - *I told you about my week, or I don't know:* pull out every job that came back more than once, or will come back next week. If you have fewer than four, ask what I did by hand that felt like copying, and what I put off. Leave out what I do once, what you already do well when I just ask, and jobs where I am the point, such as playing with my kids. Keep at most three, first the ones where I correct you the most today. For each write a name, the line from my week it came from, what you would get wrong without a skill, and what I would type once it exists. Say in one line what you left out and why. Say which one to make first, and wait until I pick.
2. **Ask me**, one question at a time, seven at most, and only what I didn't say yet:
   - What do I give you at the start?
   - How do I do it now, step by step?
   - What does a good result look like? Ask for one real example.
   - What usually goes wrong?
   - What must never happen?
   - What do I want to approve first?
   - What words would I say when I need it?
3. **Write it** in my words, under 60 lines. Start with a name of two or three words, in small letters a to z with hyphens and no accents (`moje-faktury`), because Claude accepts only that. Check that I don't have a skill with that name yet. Then a description: what it does, five ways I might ask for it, and what it is not for. Then these seven parts, each under its own heading, because a skill that misses one is where the bad answers come from:
   - Use this when
   - Not my job
   - Read first (or ask first)
   - Steps
   - Needs my yes, and never (at least one thing waits for me, even if it is only "show me before you save or send")
   - Check yourself
   - I get

   Put the reason next to a rule when it isn't obvious. Leave out anything Claude would do well anyway.
4. **Try it.** Do the job once on my real example, following only what the skill says. Show me the result, not the skill. Under it, say in one line which of my own rules you followed that you wouldn't have known.
5. **Ask what's wrong with it.** Change the instructions, not just the answer. Try again. Two rounds are usually enough.
6. **Save it after my yes.** Write the whole skill to `my-library/incoming/NAME/SKILL.md`. Then start the skill add-a-skill with the words "save NAME from my-library/incoming/NAME, the person said yes". It either puts the skill in its place (SAVED) or, in a normal chat, gives me a card or a file so I add it to Claude myself (FILE). You don't need to know its steps, it brings them. The job is done only when I have one of the two, and you say which.

## Needs my yes, and never
- Start writing a skill from my week only after I pick one.
- Save it only after I have seen one result and said yes.
- Never suggest a job I didn't mention or clearly hint at. If you found only two, give me two.
- Never put passwords, keys or other people's private details in a skill.
- Never write a rule I didn't agree to.
- Never promise how much time I will save.

## Check yourself
- Every job you suggest points to something I really said. Quote it. "Answer e-mails" is too wide, "Tell parents what to bring" is right.
- The new skill has all seven parts. Count them.
- A new person could do the job from it without asking me.
- The description wouldn't start it for a different job.

## I get
1. When I didn't know what to teach: up to three jobs from my week, best one first.
2. One result, tried on my real example.
3. The skill, with all seven parts.
4. The words I say to use it.
