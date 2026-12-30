---
standard: "https://hypercontext.wiki/standards/soul/v4"
kind: product
parent: none
owners: [Gary Sheng]
approval: "one owner"
status: approved
id_prefix: peon
---

# PeonPing's product soul

**Owners:** Gary Sheng. A change needs his approval.

## The main idea

**Give each agent a voice. Let me look away.**

I send two agents to work and go back to writing. A familiar voice asks a question. I know which agent is waiting, so I go straight to it. The other finishes while I type. I hear the difference and finish my sentence.

## Who it is for

PeonPing is for people who want to leave a coding agent at work without wondering if they should check on it. When an agent has something to say and I have a thought to finish, my thought wins. An unanswered question matters more than a progress report.

## How it feels

Like sending a unit off to work in a game I love. The first time, the voice makes me grin. By the hundredth time I know what happened by ear. If I poke the peon three times, I hope he gets annoyed with me.

## The promises

1. **Let me finish my thought.** Left alone, PeonPing speaks when I have a decision to make, a result to inspect or a problem only I can fix. Routine progress, retries and work passed between agents stay quiet. One reason to come back earns one cue on the channels I chose.
2. **Teach my ear who and why.** Keep a distinct voice for each conversation I assign one to. If the tool cannot tell two conversations apart, use a shared voice and say which tool called. Never invent an identity. A question and a result must be easy to tell apart. When a reply is ready, announce the reply. Never infer that the code works.
3. **Keep the character mine.** I can audition a question and a result, pick a voice or a sound, and take that choice between tools. People can invent a thousand characters without changing when any of them speaks.
4. **Get me back to the right place.** A click on the question takes me to the conversation that asked it. If the tool can only name the window, tell me that much and stop there. Never guess between tabs.
5. **Respect the room.** On a call, I can read the question in silence. On a shared screen, I can hear it without showing anyone my work. A change of voice or tool never undoes my choice.

## The refusals

- It does not let a joke, a cooldown or another agent's completion swallow a question I chose to hear.
- It does not let an agent choose its own reason to interrupt me. I can invite the joke. The joke cannot invite itself.
- It does not ship unrelated jobs in the core, even behind a switch. A fitness log, a pet and a second inbox belong elsewhere.
- It does not maintain a gallery of banner designs. One accessible visual cue carries the same meaning as the sound.
- It does not make an agent wait for playback, write into its answer or require a network connection to play an installed pack.

## How to use this file

Show what changes for someone who has looked away. Name the promise served, play the moment before and after, then repeat it with two agents in one folder and with sound off. If a change serves no promise and protects no refusal, decline it even if every test passes.

## The ids

| Id | Line | Broken when | Enforced by |
| --- | --- | --- | --- |
| peon:turn | 1. Let me finish my thought. | A recovered tool error or a child finishing summons me. | nothing yet (#567) |
| peon:meaning | 2. Teach my ear who and why. | Two conversations swap voices or one clip means both waiting and ready. | nothing yet (#641) |
| peon:choice | 3. Keep the character mine. | I must wait for a real permission prompt to hear its cue. | committed: category preview in peon.sh and tests/peon.bats |
| peon:return | 4. Get me back to the right place. | Clicking a banner loses a known destination or opens the wrong one. | nothing yet (#625) |
| peon:room | 5. Respect the room. | Turning off one channel silences the other or a new tool ignores mute. | nothing yet (#635) |
| peon:priority | A question survives other sounds. | A completion hides an approval request from another conversation. | nothing yet (#340) |
| peon:play | The person invites the joke. | Three ordinary prompts trigger a scolding. | nothing yet |
| peon:scope | No unrelated jobs in core. | The agent event handler tracks exercise goals. | nothing yet |
| peon:visual | One accessible visual cue. | A second visual style ships in the core, even if it shares click code. | nothing yet (#625) |
| peon:host | Let the agent work independently. | A stuck banner blocks the agent or inserts bytes into its answer. | nothing yet (#623) |

## History

- 2026-12-27. Written for Gary Sheng, who asked for "a product soul that you've thought a lot about". Approved by Gary Sheng on 2026-12-30. The defaults still announce starts, some child events and rapid prompts. The Peon pack reuses a question as a result. The core includes exercise tracking and several overlay implementations. The tests cover parts of these promises.
