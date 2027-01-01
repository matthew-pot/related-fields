# related-fields

English | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [한국어](README.ko.md)

An agent skill for borrowing solutions from other fields. It finds how near and distant fields have solved problems like yours, and checks whether each idea would really work in your situation. It is made for people who build with AI, and works for any other kind of work.

## What it does

1. Restates your problem without jargon and lists what cannot change.
2. Searches one near, one middle and one far field, in the words each field uses.
3. Lists what each solution needs in order to work, and marks each need as holds, fails or unknown in your case.
4. Answers in about a page: the best idea to borrow, what does **not** transfer, what was not searched, and a first small test.

Every source is labelled with how much of it was read, from [full text] to [from memory].

## Ask for it like this

- "Have other fields solved something like this?"
- "Would this idea from aviation work for our support team?"
- "My agents lose details at every handoff. What could I borrow from elsewhere?"

## Install

In Claude Code:

```
/plugin marketplace add matthew-pot/related-fields
/plugin install related-fields@related-fields
```

Or copy `plugin/skills/related-fields` into `~/.claude/skills/`. The folder follows the [Agent Skills](https://agentskills.io) format; other tools that read it have not been tested. It works best with web search and page fetching available.

## What testing showed

The same prompts were run with and without the skill, in an empty folder, on Claude Sonnet 5.6. The samples are small.

| Test | Without | With |
|---|---|---|
| Ideas checked need by need | 0 of 3 | 11 of 11 |
| Skill stays quiet on unrelated requests | - | 5 of 5 |

Without the skill, one of the three answers did no search at all, and another cited pages it had not opened. The tests show that answers follow the method. They do not show that the borrowed ideas work in real projects.

## Limits

- Answers often run past the 500-word target, to about 620 words.
- Some sources are seen only as search results. They are labelled [snippet]; treat them as leads.
- The labels are written by the model. Check sources before you quote them.
- An answer takes about a minute and makes 10 to 20 searches and page fetches.
- The skill uses Claude's web search and page fetching, so search terms based on your problem are sent to those services. It has no server of its own and stores nothing. Leave out names and confidential details.

## Development

```bash
evals/run.sh skill R1 1              # one prompt with the skill (calls Claude, uses your quota)
evals/run.sh base R1 1               # the same prompt without it
```

The runner script is not kept in this repository, because the plugin directory does not accept scripts. Copy `evals/run.sh` from [lean-trials](https://github.com/matthew-pot/lean-trials) into `evals/` first.

## Related

[lean-trials](https://github.com/matthew-pot/lean-trials) decides when to stop a trial. The "first small test" from this skill can become its starting card.

Written from scratch. Ideas that helped: [cross-domain-synthesis](https://github.com/Sandeeprdy1729/skills) (mechanisms and where they break) and [pov-expansion](https://github.com/dangeles/claude) (near, middle and far fields).

## License

MIT
