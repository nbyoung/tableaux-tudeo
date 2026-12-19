# Tableaux series (b3e7): mockup

The mockup shows what the series' root delivers: a production workspace in this repository from which `tudeo` cuts the
first piece, "A plan that lives in Git", with every scene drawn in its own form. It puts the series' own choices, and
the places where the series meets `tudeo`'s seams, before the owner for deliberation. It is scaffolding: the project
does not maintain it after the gate, it claims nothing about feasibility, and the decisions it provokes live in the
design and in the [description](https://github.com/nbyoung/tudeo/blob/main/docs/DESCRIPTION.md).

## What it holds

The workspace sits at the repository's root; the mockup adds only `docs/mockups/b3e7/`.

- [`programme.yaml`](../../../programme.yaml): the Tableaux programme, naming four sources (`tableaux`, `tabloio`,
  `tablotui`, `tableaud`) and one series.
- [`motifs/tableaux.brand.yaml`](../../../motifs/tableaux.brand.yaml): the brand, from the palette in
  [`nbyoung/tableaux`](https://github.com/nbyoung/tableaux) (commit `1cabc00`), with its lockup in
  [`brand/`](../../../brand/README.md). [`motifs/tableaux-technical.theme.yaml`](../../../motifs/tableaux-technical.theme.yaml)
  is the second composite cut's theme under the slots `a214` now defines.
- [`series/tableaux-technical.yaml`](../../../series/tableaux-technical.yaml): the series' audience, thread, voice
  and house style (`style: STYLE.md`).
- [`pieces/t01-plan-in-git.yaml`](../../../pieces/t01-plan-in-git.yaml): the piece, in eleven scenes across five
  forms, each at `fidelity: rendered`, with [`pieces/diagrams/`](../../../pieces/diagrams) (the gates row and the
  authority tree as DOT) and [`pieces/build-demo.sh`](../../../pieces/build-demo.sh), the series' builder for its
  demonstration repository (fixed dates, `@example.org` identities, `tabloio` and `git` making the commits).
- [`cut.sh`](cut.sh): the one script that cuts the piece, on a staged copy of the workspace (see M8 and M9).

## Running it

```sh
cat > "$TUDEO_CONFIG" <<'EOF'      # not kept in Git: the machine's own synthesiser and browser
synth: <piper command with {voices_dir}, {voice}, {out}>
browser: <path of a Chromium-family browser>
EOF
git clone https://github.com/nbyoung/tudeo && (cd tudeo && go build -o ../tudeo-bin ./cmd/tudeo)
tudeo-bin check                                  # the workspace
docs/mockups/b3e7/cut.sh tudeo-bin cuts          # cuts/t01-plan-in-git.mp4
```

`tabloio`, `tableaud`, `dot`, `vhs`, `ffmpeg` and Piper stand on the `PATH`. `cuts/` stays out of Git. No media enters
the repository.

## What it shows

The cut came from `tudeo` at `origin/main` `8aa3476`. It runs 148.4 s in eleven scenes at 1920×1080 and 30 fps (H.264
and AAC), with no caption, cue marker or narration text on any frame. Against the second composite cut, which the
owner accepted for mockup purposes, it matches scene for scene: the same words, the same gates row (ten gates, Flat
emoji, left to right), the same three-line task tree, the same terminal listings and the same browser stills. `tudeo`
now draws what `make.py` drew by hand. Rendering takes about 35 s.

`tudeo check` reads the workspace and exits 0 with three warnings. They name `session` (on the interactive terminal
scene) and `serve` (on both browser scenes), fields the visual schemas do not yet list; the forms read them. The forms
still read their theme from stand-ins inside `tudeo` until `a214`'s theme reaches them, and the text form reads its
lockup from the `TUDEO_TEXT_LOCKUP` variable, which `cut.sh` sets. The theme file in this workspace therefore does not
yet drive the cut: the colours, margins and mark come out right because the stand-ins agree with the file.

Three things the cut shows that the composite hid:

- The upstream lockup draws its bars in dark ink and relies on a media query for the dark scheme. `ffmpeg`'s SVG
  decoder ignores the query, so the mark vanished against the dark ground until the workspace carried a dark file (M4).
- `tabloio`'s own output carries the two oddities the composite found, `*What do I do next?*` and "0 days"; the series
  shows the subject as it draws itself.
- The close card shows the subject's public address, as the rulings allow.

## Trade-offs for review

Each trade-off states a recommendation. The owner settles or defers each one.

| # | Trade-off | Options | Recommendation |
|---|---|---|---|
| M1 | The series' list and order of pieces | (a) concepts first: `t01` the plan in Git, `t02` one task passes its gates, `t03` roles and authority, the tools after; (b) a tool tour, one piece per front end; (c) one long piece | (a): `8f24`'s extraction already drafted `t02` and `t03` in that order, and a viewer needs the plan's model before any tool; the series file lists a piece only when its task exists |
| M2 | The series' voice | (a) one synthetic voice for every piece, the close included; (b) a series voice with a different voice on a piece's close, as this cut has; (c) the owner's own voice from the first piece | (a): a second voice reads as another speaker, not a sign-off; (c) waits for the implementation gate, where the owner contributes a take |
| M3 | The theme's ground | (a) dark (`sheet-paper-dark`), as the cut has; (b) light (`sheet-paper`) | (a) for the technical series: the terminal, the browser stills and the gate emoji all sit on dark, so the ground never flips between scenes; a later commercial series may choose light, with its own theme |
| M4 | The mark on a dark ground | (a) a derived `logo-flat-dark.svg` in `brand/`, as the cut has; (b) the brand ships its own dark lockup in `nbyoung/tableaux`, which this workspace copies; (c) the theme recolours the lockup | (b), then drop the derived file: the mark belongs to the brand, and the project already ships dark variants of its other logos; keep (a) until it lands. (c) lets a theme alter a mark and the rulings forbid altering a colour |
| M5 | The builder and the tools it runs | (a) a shell script in the workspace that builds the demonstration repository with the `tabloio` on the `PATH`; (b) the same script, with the tool versions pinned and checked by `tudeo check`; (c) a checked-in fixture repository | (a) now, noting the tools' commits in the piece's sources; a different `tabloio` can change a scene's text, so pinning waits until a change costs a re-record. (c) hides how the history arises, which is the piece's subject |
| M6 | How a piece cites its subjects | (a) `sources` pinned at one commit each, with paths, and `cites` on every scene; (b) sources that track each trunk, with drift reported; (c) no citation until the audit asks | (a) with `cites` added when the audit task (`3fac`) is used on a piece: the cut pins `tableaux` at `1cabc00`, `tabloio` and `tableaud` at their tips today; re-pinning is a deliberate edit when a piece's subject moves |
| M7 | How a piece's progress maps onto this repository's tasks | (a) one task per piece under `b3e7`, from the moment its YAML states scenes, passing the gates of § 15.3 with `b3e7`'s junctions inherited; (b) one task per gate across all pieces; (c) pieces live outside the plan until released | (a): the cut here already meets `mockup` (a scratch cut exists) and nearly `function` and `design` (every scene renders), so a piece's first gates pass in one session; the owner's voice take gates `implementation` and the owner reviews at `validate` and `release`, as the root's junctions say |
| M8 | Where a vector scene's images live | (a) inside the piece's directory (`tudeo` today: `pieces/`), so `cut.sh` copies `brand/emoji/` there; (b) the brand's directory too, so the gates source names `../brand/emoji/`, as the ruling's "beside the piece or the brand" says | (b): the emoji belong to the brand, and a copy beside the pieces doubles the files. This is `0ed2`'s design to amend; the source here names the brand's files and `cut.sh` stages around the check |
| M9 | How a screen-capture scene starts its subject | (a) a `serve` command alone, as `tudeo` reads it today: it sees no piece directory and no session, so `cut.sh` puts `pieces/` on the `PATH` and the command runs `build-demo.sh`; (b) the same session block as a terminal scene (`setup`, `env`, `TUDEO_PIECE_DIR`) | (b): one session shared by the queue and the two browser scenes keeps the sample identity in one place, and (a) forces a path trick that a clone cannot reproduce by reading the piece. This is `6ad6`'s design to amend |

The piece's words are the owner's earlier script: the review judges the series' choices and the seams, not the
narration.
