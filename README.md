# tableaux-tudeo

The production repository for the Tableaux video programme, made with [Tudeo](https://github.com/nbyoung/tudeo). It
holds the programme's YAML: the programme itself, its brand and themes in `motifs/`, its series and its pieces. Tudeo
cuts the pieces into video.

## Series

The programme holds two series, side by side under one brand and one house style, [`STYLE.md`](STYLE.md); each has its
theme in `motifs/`, light for the commercial series and dark for the technical:

| Series | Purpose | Series file | Pieces |
|---|---|---|---|
| `tableaux-commercial`, *Why Tableaux* | One piece that gives a developer who works with agents a reason to try Tableaux; it instructs in nothing | [`series/tableaux-commercial.yaml`](series/tableaux-commercial.yaml) | `pieces/c01-…` |
| `tableaux-technical`, *Tableaux, for practitioners* | Instructs practitioners in the method and its tools | [`series/tableaux-technical.yaml`](series/tableaux-technical.yaml) | `pieces/t01-…` onwards |

A piece's name begins with its series' letter and its number in that series, and every piece lies in `pieces/`, where
the series share the drawings in `pieces/diagrams/`. `pieces/build-demo.sh` builds the technical series' demonstration
repository, and `pieces/build-commercial-demo.sh` the commercial series'. [`docs/COMMERCIAL.md`](docs/COMMERCIAL.md)
holds what the commercial piece's file cannot say: the feeling each scene moves, the trial its call to act owes and
the scenes of a longer cut.

Cuts stay in `cuts/`, which Git ignores, and recorded takes live outside Git in a backed-up media directory that each
machine's Tudeo configuration names.

Each piece becomes a task of this repository's Tableaux project, which forms the subproject of the Tableaux series
task in Tudeo's plan. The pieces cite their subjects, [Tableaux](https://github.com/nbyoung/tableaux) and its tools,
by URL and commit.

## Tools

A cut needs [Tudeo](https://github.com/nbyoung/tudeo), installed as its README's "Installing" section states. The pieces'
terminal and browser scenes also run two Tableaux tools (and the commercial piece's browser scenes Python 3, for
`pieces/serve-light.py`): `tabloio`, which the two builders use to build the
demonstration repositories, and `tableaud`, which serves each to the browser. With Go 1.27 or later:

```sh
go install github.com/nbyoung/tabloio/cmd/tabloio@latest
go install github.com/nbyoung/tableaud/cmd/tableaud@latest
```

Each tool's release page also offers a prebuilt binary
([tabloio](https://github.com/nbyoung/tabloio/releases), [tableaud](https://github.com/nbyoung/tableaud/releases)).
Both need `git` on the `PATH`.

The owner's rulings on both series live in [`docs/RULINGS.md`](docs/RULINGS.md).

The repository carries the MIT licence; see [`LICENSE`](LICENSE).
