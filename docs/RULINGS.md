# Rulings

The owner's rulings on this repository's work. Each section records one review; a later ruling amends an earlier one
where it says so. Tudeo's own rulings, which bind every workspace, live in its
[description](https://github.com/nbyoung/tudeo/blob/main/docs/DESCRIPTION.md), § 16.

## Rulings at the Tableaux series' mockup

The owner ruled the trade-offs that the series' mockup ([`docs/mockups/b3e7/MOCKUP.md`](mockups/b3e7/MOCKUP.md))
raised, on 2026-12-21, each as recommended; M4, M8 and M9 meet Tudeo's designs as they were accepted the same day.

| # | Trade-off | Ruling |
|---|---|---|
| M1 | The series' list and order of pieces | Concepts first: `t01` a plan that lives in Git, `t02` one task passes its gates, `t03` roles and authority, the tools after. The series file lists a piece only when its task exists |
| M2 | The series' voice | One synthetic voice, the series' own, for every scene of every piece, the close included; a piece states no voice of its own. The owner's recorded takes replace it scene by scene at the implementation gate. `t01`'s close drops its voice when the piece next changes |
| M3 | The theme's ground | Dark (`sheet-paper-dark`) for the technical series, so the ground never flips between text, terminal and browser scenes. A later series may choose a light ground with its own theme |
| M4 | The mark on a dark ground | The brand's own dark lockup: `brand/logo-flat-dark.svg` is `brand/assets/logo-flat-dark.svg` of [Tableaux](https://github.com/nbyoung/tableaux) at commit `008baf6`, copied verbatim, and Tudeo draws it as it is |
| M5 | The builder and the tools it runs | `pieces/build-demo.sh` builds the demonstration repository with the `tabloio` on the `PATH`, and each piece's `sources` record the tools' commits. Pinning the tools waits until a change in one costs a re-recorded take |
| M6 | How a piece cites its subjects | `sources` pinned at one commit each, with paths; `cites` join every scene when the content audit first runs on a piece. Re-pinning is a deliberate edit when a piece's subject moves |
| M7 | How a piece's progress maps onto this repository's tasks | One task per piece under `b3e7`, created when its YAML first states scenes, passing the gates of Tudeo's description, § 15.3, with `b3e7`'s junctions inherited |
| M8 | Where a vector scene's images live | Where they belong: a drawing names `../brand/emoji/…` and no copy lies beside the pieces. Tudeo resolves an image anywhere inside the workspace; the mockup's staging retires with Tudeo's vector form |
| M9 | How a screen-capture scene starts its subject | As Tudeo's screen-capture design states: `serve` runs the builder through `$TUDEO_PIECE_DIR` in the shared session runner, and a browser scene carries no session block. The browser scenes take that form when the piece next changes; the mockup's `PATH` arrangement retires with Tudeo's screen-capture form |

## Rulings at the commercial piece's outline

The owner ruled on the commercial series' outline ([`COMMERCIAL.md`](COMMERCIAL.md)) on 2026-12-23.

| # | Question | Ruling |
|---|---|---|
| C1 | The commercial series' extent | One piece, "Boss your agents in Git", three to five minutes long, for the working developer who has lately taken agents into their work; every scene serves the emotional narrative, and the piece cites the technical series briefly as the next step |
| C2 | The narration's draft and its four departures from the owner's copy | Accepted generally, departures included. The owner edits the script while refining the scenes, in Tudeo's usual workflow |
| C3 | The commercial piece's place in the plan | `b3e7` covers both series, and its description says so |
| C4 | The technical series' name | `tableaux-technical` stays. The series' title may become more specific to its technical theme |
| C5 | The prompt in the call to act | It asks the agent to install the Tableaux tools. A trial of that installation, planned in the outline, passes before the commercial series' release |
| C6 | Model names in the demonstration | The demonstration repository names Claude models, in its junctions and its `Model:` trailers, and the piece shows them |
| C7 | The closing card | It reads "Boss your agents now!", while the narration ends "With Tableaux, boss your agents, not the other way around!" (the owner's revision of 2026-12-30) |
| C8 | The commercial series' look | Dark on light, the inverse of the technical series' theme |
| C9 | The piece's voice | The synthetic voice serves until the implementation gate, where the owner records the narration |
| C10 | When the install trial runs | After the owner refines `t01` and `t02` (ruled 2026-12-24). The trial stays a condition of the piece's `validate` gate, so that gate waits too |
| C11 | `t01`'s title | "A plan that lives in Git" stays (ruled 2026-12-24); the commercial piece shows its title card and its narration names it |
| C12 | `t01`'s account of a task id | The `task` scene says that an id is unique "within a project and among any subprojects", where the Tableaux README.md says within a project alone. The owner waives the discrepancy (2026-12-30) |
| C13 | The opening | Six scenes, one per sentence of the owner's new narration, replace `overwhelmed` and `lost` (ruled 2027-01-01): one red agent, then a drawn desktop that fills up cut by cut, then a backlog chart. The `who-is-boss` card reads "Who's the boss now?", centred across the subdued agent's forehead, under its unchanged narration, and the `turn` card carries the Tableaux mark. The takes of `overwhelmed` and `lost` retire, and the six new lines await the owner's takes |
