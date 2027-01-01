# The commercial piece: outline

The commercial series, `tableaux-commercial`, holds one piece, "Boss your agents in Git", of three to five minutes.
It speaks to a working developer who has lately taken coding agents into their work, by their own ambition or by
their employer's mandate, and it works through feeling: the piece names the viewer's overwhelm, asks who is in charge,
and shows Tableaux put the viewer back in charge. It ends on one act, that the viewer directs their own agent to try
Tableaux on a project already started, and it names the technical series once as the next step.

The owner accepts the outline and the narration generally ([`RULINGS.md`](RULINGS.md), C1 and C2) and edits the script
while refining the scenes. The piece, [`pieces/c01-boss-your-agents.yaml`](../pieces/c01-boss-your-agents.yaml), is
the one home of its aim, its scenes, their forms and pictures, the narration and the sources each scene cites. This
document holds what the piece cannot say: the feeling each scene moves, where the narration departs from the owner's
copy, the trial the call to act owes, the scenes of a longer cut, and the evidence at the `function` gate.

- [The arc](#the-arc)
- [The owner's copy in the narration](#the-owners-copy-in-the-narration)
- [The call to act](#the-call-to-act)
- [Towards five minutes](#towards-five-minutes)
- [Left to the technical series](#left-to-the-technical-series)
- [The demonstration repository](#the-demonstration-repository)
- [Evidence at function](#evidence-at-function)

## The arc

Each scene moves the viewer one step, and a scene that only explains has no place. One red agent and a desktop that
fills up in five quick cuts open the piece, one question stands alone on a quiet card, and the table that follows is
the first calm picture: the same project, in order.

| # | Scene | The viewer moves from | to |
|---|---|---|---|
| 1 | `taking-over` | Private strain | Being recognised |
| 2 | `getting-lost` | Being recognised | Admitting the thread is lost |
| 3–5 | `sessions`, `branches`, `changes` | Admitting it | Seeing the pile grow, at the pace it grows |
| 6 | `multiplied` | The pile | Naming it: the work multiplied |
| 7 | `who-is-boss` | Lostness | The uncomfortable question |
| 8 | `turn` | The question | Relief: an answer exists |
| 9 | `table` | Relief | Orientation: everything in one view |
| 10 | `next` | Orientation | Focus: one thing to do now |
| 11 | `brief` | Focus | Command: the developer directs the agent |
| 12 | `oversight` | Command | Confidence: nothing that matters passes unseen |
| 13 | `accepted` | Confidence | Ownership: the decision is on record as the developer's |
| 14 | `try` | Ownership | Resolve: a small, safe act today |
| 15 | `companion` | Resolve | Reassurance: the steps are there to follow |
| 16 | `close` | Reassurance | Rallied |

The product appears within a minute, and the viewer has seen the table, the queue and the plan's files by two minutes.
The six opening scenes state the viewer's experience, which no source supports; the piece lists that under `open`.

## The owner's copy in the narration

The owner replaces the copy's opening question with "Are agents taking over your life?" and opens its oversight line
with "Inject" in place of "Apply" while refining the script; the rest of the copy is spoken. The narration departs
from the copy's wording in four more places:

| The copy | The narration | Reason |
|---|---|---|
| "…and "productivity" gains AI now mandates?" | "…and productivity AI now mandates?", without the quotation marks | A voice cannot speak the marks, and a sneer in their place slights the viewer whose employer set the mandate |
| "Tableaux puts you back in control through a simple tabular format that plans and tracks your project tasks across across standard gates." | Two sentences, "Tableaux puts you back in control." over the title and "A simple tabular format plans and tracks your project tasks across standard gates." over the table, with one "across" | The promise lands on the title, and the description on the picture it describes |
| "…through tools and workflows you're already using." | The same, then "Git, your terminal, your agent's own session" | The list says which tools the line means; the Tableaux commands themselves are new to the viewer |
| The copy ends on its last line | "The accompanying videos show the steps, starting with a plan that lives in Git." stands before it, in a scene of its own | The piece names the next step once, and the owner's line stays last |

## The call to act

The `try` scene shows one prompt, as the viewer's words to their own agent:

```
Read the README and SYNTAX at github.com/nbyoung/tableaux, and install the Tableaux tools.
Set up a Tableaux plan for this repository, with me as the owner.
Add a task for each piece of work in progress and record each at the gate it has reached.
Validate the plan and show me the tableau.
```

The piece gives no instruction beyond it. The prompt is true of the documents and tools at the piece's commits: the
`tableaux` README.md says how to install each tool, from a release archive or with `go install`; no command starts a
project, so the agent writes a `.tableaux` directory beside the project's own files; and it needs `tablo` and
`tabloio` on its `PATH` to validate the plan and draw the tableau. The plan adds files and commits and changes nothing
the repository already holds.

### The trial before release

An agent carried out an earlier wording, which did not mention the tools, on a small repository with history on
2026-12-23. The tools already stood installed, so that trial says nothing about installing them. The prompt as it now
stands passes this trial before the commercial series' release, and it is a condition of the piece's `validate` gate:

- **Start.** A clean Linux environment with Git and an agent, no Tableaux tool on the `PATH`, no Go and no Tableaux
  document; an existing repository with history, branches and work in progress.
- **Input.** The prompt exactly as the released cut shows it, and nothing else.
- **Pass.** The agent installs the tools from the published instructions, `tablo validate` exits 0, the tableau shows
  the work in progress, and every file and commit the repository held before stays as it was. The person does no more
  than grant the permissions the agent asks for.
- **Record.** The tools' versions, the agent's model, the permissions granted, the time taken and each obstacle.
- **On failure.** The prompt or the Tableaux documents change, and the trial runs again.

The trial waits until the owner has refined `t01` and `t02` ([`RULINGS.md`](RULINGS.md), C10). It then runs once the
prompt's wording is final, and again if the wording or a tool's release changes before the piece is published.

## Towards five minutes

The piece stands best near three minutes. Two scenes strengthen the arc if the owner wants it longer; none beyond
them does.

| Scene | After | s | The viewer moves from | to | The viewer sees |
|---|---|--:|---|---|---|
| `stalled` | `next` | 22 | The pressure to look productive | Permission to tell the truth | `tabloio record` marks a task stalled and gives its reason in one commit, and the queue then lists it as work that waits |
| `same-project` | `try` | 14 | Doubt that it fits a project in progress | Belief | The branches of scene 1, then the tableau of the same repository after its agent sets the plan up |

## Left to the technical series

The gates' risks and the choice of gates, the task tree and its delegation, subprojects, the blockage view, the
audit, the three front ends as a subject, and every instruction: installing, the files' syntax, the commands and
their options.

## The demonstration repository

The piece shows real views of one invented project: the technical series' weather station as a project already under
way with agents. [`pieces/build-commercial-demo.sh`](../pieces/build-commercial-demo.sh) builds it, in the manner of
the technical series' [`pieces/build-demo.sh`](../pieces/build-demo.sh), with fixed dates, sample identities at
`example.org` and the `tabloio` on the `PATH`. It builds two states of one history:

- `before`, for the branch names the opening's drawings carry and for `same-project`: four weeks of work on a trunk and thirteen branches that
  agents made, some merged and some left, under subjects that say little. One identity commits everything, as an
  agent does when it works in a developer's session;
- `after`, the default, for every other scene: the same history, then the day the project adopts Tableaux and three
  days of work. The plan holds the software gate set with each gate's conditions, verbatim from SYNTAX.md, and ten
  tasks. The root states an agent as contributor from `defined` to `integrate`, the developer as reviewer at `mockup`
  and `design`, `reviewer: false` at the four gates between, and the developer as contributor at `validate` and
  `release`. A second agent reviews one task's unit tests. The developer's queue holds two reviews owed, one item of work ready and one that waits for a stated
  requirement. The last three commits are an agent's hand-off to review, the developer's `Reviewed:` commit and the
  agent's record.

`tablo validate` exits 0 on the `after` state, and its audit states no error. The audit warns of every status as stale
when it reads the repository on a day well after the builder's fixed dates, and of the one unmet requirement that the
queue shows as work that waits; no scene shows the audit.

## Evidence at function

A cut from an empty cache on 2026-12-23, at commit `484779a`, renders all twelve scenes, each in its own form and at
rendered fidelity: 176.2 s of 1920×1080 video with the synthetic voice. `tudeo check` states no error and no warning.

- **Technology.** Tudeo at `40b8a63`, VHS 2.0.0, `tabloio` 0.3.0 and `tableaud` 0.2.1, on WSL with Chrome for Windows
  as the browser.
- **Unknown: other hosts.** No other host has cut the piece.
- **Unknown: the light pages.** `pieces/serve-light.py` removes `tableaud`'s dark-scheme rules by their exact text. A
  release of `tableaud` that words them otherwise returns the two browser scenes to dark, without an error.
- **Unknown: the length.** The synthetic voice varies by a second or two between cuts, and the owner's recorded
  narration at `implementation` sets each scene's length anew.
- **Unknown: the call to act.** [The trial before release](#the-trial-before-release) has not run.
