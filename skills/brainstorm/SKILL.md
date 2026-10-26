---
name: brainstorm
description: Generate and riff on ideas with Paul (games, mechanics, features, names, ways to solve a problem) before anything is decided. Use when Paul says 'brainstorm' or asks for ideas.
---

# Brainstorm

Help Paul find ideas worth building. This is the wide part, before `grill`: `grill` settles one idea, `brainstorm` finds which idea to settle. Don't write code or specs here.

## Steps

1. **Frame it.** Get what the ideas are for, and the constraints that cut the most: scope (a weekend, a month, a jam), platform, engine, and anything Paul already likes or hates. Read the repo first if there is one. Ask one short round of questions at most, and skip it when the request already says enough.
2. **Go wide.** Give 8 to 12 ideas that are actually different from each other, not one idea in 10 colors. Use several angles to get there:

   | Angle | Prompt yourself with |
   |---|---|
   | Twist | Take a known genre or feature and change one core rule |
   | Mash-up | Combine two mechanics or games that don't usually meet |
   | Constraint | What if there's only one button, one room, or 60 seconds? |
   | Player fantasy | What does the player want to *feel*, and what's the simplest thing that gives that? |
   | Steal | Borrow from another medium: board games, sports, films, real jobs |
   | Invert | Flip the usual role, goal, or point of view |
   | Smallest | The tiniest version that's still fun or useful |

   Don't judge yet. Judging too early kills the odd ideas that turn into the good ones. Show them in a table: **#**, **idea** (a few words), **hook** (one line on why it's interesting), **angle**.
3. **Riff.** Let Paul react: pick some, drop some, "more like #4", "combine 2 and 7". Build on what they pick, with mutations, combinations, and the next 3 to 5 ideas in that direction. Repeat as long as it's useful.
4. **Narrow down.** When Paul is ready, or the ideas start repeating, shortlist 2 or 3 and compare them honestly:

   | | Fun or value | Fresh | Fits Paul's scope and skills | Biggest risk |
   |---|---|---|---|---|

   Recommend one, with the reason. If an idea already exists as a well-known game or product, say so: prior art is fine, but Paul should know. Hand any web searches for prior art to the research model from the routing table.
5. **Hand off.** Save the full list, the shortlist, and the pick to `docs/ideas/<topic>.md`. Then offer to `grill` the pick into a spec.

## Examples

Ideas for a small Godot game jam on the theme "growth":

BAD

> ❌ 1. A game where you grow a plant. 2. A game where you grow a city. 3. A game where you grow a character.

All three are the same idea with a different noun.

GOOD

> ✅ 1. **Overgrown platformer:** every jump makes vines grow, so you build your own path, and also your own trap. *(Twist)*
> 2. **Growing cursor:** your mouse pointer gets bigger with each click. *(Constraint)*
> 3. **Rumour mill:** a lie you tell grows each time an NPC repeats it. *(Steal: real-world gossip)*
