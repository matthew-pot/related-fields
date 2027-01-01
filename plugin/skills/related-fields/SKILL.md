---
name: related-fields
description: Use when someone is stuck on a problem and asks whether other fields, disciplines or industries have already solved something like it, what could be borrowed from them, or whether an approach from field X would work in field Y. Works for AI building and for any other kind of work. Not for code review, a survey of papers within one field, or a plain web lookup.
---

# Related Fields

Find solutions that near and distant fields have already worked out, and check whether they transfer.

**Core principle:** an idea transfers when the conditions that make it work at home also hold here. Looking similar is not enough.

## Steps

1. **Restate the problem without its own jargon.** One sentence: what must be achieved, and what stands in the way. Then list 2-4 constraints that cannot change (time, money, people, physics, what can be observed).
2. **Pick three fields: one near, one middle, one far.** Near shares your materials or tools. Far shares only the structure of the problem. Add fields only if the user asks for a deep search.
3. **Search each field in its own vocabulary.** Translate the problem into the words that field uses, then search. Open the best source for each field. Note how the solution works and what it needs in order to work.
4. **Check each need against the constraints.** Mark each one: holds, fails, or unknown. Then take the verdict from the table below.
5. **Write the one-page answer below.**

| Needs | Verdict |
|---|---|
| All hold | **transfers** |
| Some unknown, or one fails but can be worked around | **conditional**, and name the condition or the workaround |
| One fails with no workaround | **does not transfer** |

If search tools are missing, still do the steps, mark every source "from memory", and say that nothing was looked up.

## Answer format

Write these parts, in this order, and nothing after the last one except one closing question if you need an answer. Aim for 500 words.

```
**Problem, restated:** ...
**Fixed constraints:** ...

**Best idea to borrow:** one or two sentences.

| Field (near/middle/far) | How it works there | What it needs, and whether it holds here | Verdict | Source |
|---|---|---|---|---|
| ... | ... | need 1: holds; need 2: unknown | conditional: ... | link [extract] |

**Does not transfer:** the tempting idea that fails, and the need it fails on.
**Not searched:** fields or questions left out.
**First small test:** question, predicted result, how to measure it, cost limit, when to stop.
```

Label every source with how much of it was read:

| Label | Meaning |
|---|---|
| [full text] | The document's own words were read, start to end |
| [extract] | Parts of it were read, or a fetch tool returned a summary or excerpt of the page |
| [abstract] | Only the abstract was read |
| [snippet] | Only a search result was seen |
| [from memory] | Not looked up |

Many web-fetch tools return a short digest written by another model, not the page itself. That is [extract], however complete it looks.

How an idea works in its home field is a finding and needs a source. How it would work here is your inference: say so.

## Example of a condition check

A chatbot must answer before it knows whether a slow fact-check will pass. The idea to borrow is optimistic execution from databases, which proceeds now and rolls back on conflict. It has two needs. Conflicts must be rare, which holds. The action must be undone before anyone relies on it, which fails, because the user has already read the answer. A workaround is to show the answer as provisional until the check finishes. The verdict is conditional on users noticing the provisional mark.

## Common mistakes

| Mistake | Fix |
|---|---|
| Answering from general knowledge because the analogies come easily | Search first. Familiar analogies are the ones the user already has |
| Citing a page seen only in search results as if it had been read | Label it [snippet] or open it |
| A long list of fields with one line each | Three fields, each checked need by need |
| Only good news | Fill in "Does not transfer" with an idea that looked promising |
