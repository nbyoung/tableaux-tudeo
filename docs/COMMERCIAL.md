# The commercial piece: outline

The commercial series, `tableaux-commercial`, holds one piece, "Boss your agents in Git", of three to five minutes.
It speaks to a working developer who has lately taken coding agents into their work, by their own ambition or by
their employer's mandate, and it works through feeling: the piece names the viewer's overwhelm, asks who is in charge,
and shows Tableaux put the viewer back in charge. It ends on one act, that the viewer directs their own agent to try
Tableaux on a project already started, and it names the technical series once as the next step.

The owner accepts this outline and the narration's draft generally ([`RULINGS.md`](RULINGS.md), C1 and C2) and edits
the script while refining the scenes. The stub,
[`pieces/c01-boss-your-agents.yaml`](../pieces/c01-boss-your-agents.yaml), states the piece's aim, what a viewer
retains, what it must show and avoid, and its unsupported or invented content; this document holds the scenes and a
draft of the narration. `tudeo brief extract` carries the stub and the house style to the agent that writes the
scenes and does not carry this document, so whoever dispatches the extraction hands it over beside the brief.

- [The arc](#the-arc)
- [Narration](#narration)
- [The owner's copy in the narration](#the-owners-copy-in-the-narration)
- [The call to act](#the-call-to-act)
- [Towards five minutes](#towards-five-minutes)
- [Left to the technical series](#left-to-the-technical-series)
- [The demonstration repository](#the-demonstration-repository)

## The arc

Each scene moves the viewer one step, and a scene that only explains has no place. Two crowded terminal frames open
the piece, one question stands alone on a quiet card, and the table that follows is the first calm picture: the same
project, in order.

| # | Scene | The viewer moves from | to | Form | The viewer sees | Words | s |
|---|---|---|---|---|---|--:|--:|
| 1 | `overwhelmed` | Private strain | Being recognised | terminal-static | `git branch --all` in a project that agents work on without a plan: a frame full of branches | 40 | 18 |
| 2 | `lost` | Being recognised | Admitting the thread is lost | terminal-static | `git log --oneline --all` in the same project: a frame full of commits whose subjects say little | 35 | 16 |
| 3 | `who-is-boss` | Lostness | The uncomfortable question | text | One line on an empty card: "Who's the boss of your software development now?" | 8 | 5 |
| 4 | `turn` | The question | Relief: an answer exists | text | The title, "Boss your agents in Git", with the Tableaux lockup | 25 | 11 |
| 5 | `table` | Relief | Orientation: everything in one view | screen-capture | `tableaud serve`, the tableau of the same project: tasks down, gates from left to right with their emoji, 🧑 and 🤖 in the cells | 51 | 22 |
| 6 | `next` | Orientation | Focus: one thing to do now | terminal-interactive | `tabloio queue --text`: a review owed, work ready, work that waits and its cause | 45 | 20 |
| 7 | `brief` | Focus | Command: the developer directs the agent | terminal-static | An excerpt of `tabloio queue --brief`: the task, the gate, its conditions, the contributor and the reviewer | 46 | 20 |
| 8 | `oversight` | Command | Confidence: nothing that matters passes unseen | screen-capture | `tableaud serve`, the tableau on one branch of the tree: 🤖 where an agent's work passes on its own, 🤖👀 where a person reviews | 43 | 19 |
| 9 | `accepted` | Confidence | Ownership: the decision is on record as the developer's | terminal-static | The Git log of one task: an agent's commits with their `Model:` trailer, then the developer's `Reviewed:` commit | 25 | 11 |
| 10 | `try` | Ownership | Resolve: a small, safe act today | terminal-static | The prompt the developer gives their agent, and the first lines of the tableau that comes back | 46 | 20 |
| 11 | `close` | Resolve | Rallied | text | "Boss your agents, not the other way around!", the lockup and `github.com/nbyoung/tableaux` | 22 | 11 |

386 words; 18 + 16 + 5 + 11 + 22 + 20 + 20 + 19 + 11 + 20 + 11 = 173 seconds. A scene's seconds take 140 spoken
words a minute and add its pad: 0.6 seconds, and 2 seconds after `who-is-boss` and `close`. The product appears at 50
seconds, and the viewer has seen the table, the queue and the brief by two minutes.

The scenes draw on these sources: `turn` on the `tableaux` README.md's opening and Project; `table` on its Gates,
Status and Junctions and on VIEWS.md's Global tableau; `next` on VIEWS.md's Contributor work queue; `brief` on
VIEWS.md's The brief and README.md's Roles; `oversight` on README.md's Junctions; `accepted` on README.md's Status
and SYNTAX.md's Commit trailers; `try` on README.md's Owners and SYNTAX.md's Layout. `overwhelmed` and `lost` state
the viewer's experience, which no source supports.

## Narration

A draft, which the owner edits while refining the scenes. Lines from the owner's copy stand in italics.

**1 `overwhelmed`**

> *Are you overwhelmed by the demand agents are now putting on your working life?* Perhaps you brought them in
> yourself, to get more done. Perhaps the decision came from above. Either way, the work did not get lighter. It
> multiplied.

**2 `lost`**

> *Are you getting lost in all of the prompts, projects and productivity gains AI now mandates?* Six sessions open. A
> dozen branches you did not name. Changes you approved faster than you could read them.

**3 `who-is-boss`**

> *Who's the boss of your software development now?*

**4 `turn`**

> *Tableaux puts you back in control.* It keeps one plan in your Git repository, beside the work, and you and your
> agents both read it.

**5 `table`**

> *A simple tabular format plans and tracks your project tasks across standard gates.* Your tasks run down the side.
> The gates run across, the same for every task, from defined to release. One look shows where each task stands, and
> who does the work at each gate: you, or an agent.

**6 `next`**

> So when six things want you at once, you ask one question: what do I do next? The answer comes from the plan and
> from Git's history. First the reviews you owe. Then the work that is ready. Then the work that waits, and why.

**7 `brief`**

> *Collaborate directly with agents through tools and workflows you're already using:* Git, your terminal, your
> agent's own session. Hand the agent one item as a brief. It names the task, the gate, and the conditions the work
> must meet. The agent commits under its own name.

**8 `oversight`**

> *Apply the precise oversight required to achieve speed with confidence.* The plan says, gate by gate, where an
> agent's work passes on its own and where a person must look. You decide which is which, so your attention goes
> where the risk is.

**9 `accepted`**

> And when the work is good, you say so, in one commit. The history shows what the agent did, and that the decision
> was yours.

**10 `try`**

> *Direct your agent to try Tableaux today, even on projects you've already started.* Ask it to read the Tableaux
> documents, set up a plan for your repository, and record your work at the gates it has reached. Your code and your
> history stay as they are.

**11 `close`**

> The technical series shows each step, starting with a plan that lives in Git. *Boss your agents, not the other way
> around!*

## The owner's copy in the narration

Every sentence of the copy is spoken. The narration departs from its wording in four places:

| The copy | The narration | Reason |
|---|---|---|
| "…and "productivity" gains AI now mandates?" | The same words, without the quotation marks | A voice cannot speak the marks, and a sneer in their place slights the viewer whose employer set the mandate |
| "Tableaux puts you back in control through a simple tabular format that plans and tracks your project tasks across across standard gates." | Two sentences, "Tableaux puts you back in control." over the title and "A simple tabular format plans and tracks your project tasks across standard gates." over the table, with one "across" | The promise lands on the title, and the description on the picture it describes |
| "…through tools and workflows you're already using." | The same, then "Git, your terminal, your agent's own session" | The list says which tools the line means; the Tableaux commands themselves are new to the viewer |
| The copy ends on its last line | "The technical series shows each step, starting with a plan that lives in Git." stands before it | The piece names the next step once, and the owner's line stays last |

## The call to act

The `try` scene shows one prompt, as the viewer's words to their own agent:

```
Read the README and SYNTAX at github.com/nbyoung/tableaux, and install the Tableaux tools.
Set up a Tableaux plan for this repository, with me as the owner.
Add a task for each piece of work in progress and record each at the gate it has reached.
Validate the plan and show me the tableau.
```

The piece gives no instruction beyond it. The prompt is true of the documents and tools at the stub's commits: the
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

The trial runs once the prompt's wording is final, and again if the wording or a tool's release changes before the
piece is published.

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
way with agents. The commercial series owes a builder of its own, in the manner of
[`pieces/build-demo.sh`](../pieces/build-demo.sh), with fixed dates, sample identities at `example.org` and the
released `tabloio`. It builds two states of one repository:

- before Tableaux, for `overwhelmed`, `lost` and `same-project`: about a dozen branches that agents made and a
  history whose subjects say little;
- after it adopts Tableaux, for every other scene: the software gate set with each gate's conditions; a developer
  with a review owed, work ready and work that waits for a stated cause; agents as contributors at several gates,
  with a person as reviewer at some and `reviewer: false` at others; and one task that carries an agent's commits
  with their `Model:` trailer and the developer's `Reviewed:` commit.
