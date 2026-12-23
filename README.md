# tableaux-tudeo

The production repository for the Tableaux video programme, made with [Tudeo](https://github.com/nbyoung/tudeo). It
holds the programme's YAML: the programme itself, its brand and themes in `motifs/`, its series and its pieces. Tudeo
cuts the pieces into video.

Cuts stay in `cuts/`, which Git ignores, and recorded takes live outside Git in a backed-up media directory that each
machine's Tudeo configuration names.

Each piece becomes a task of this repository's Tableaux project, which forms the subproject of the Tableaux series
task in Tudeo's plan. The pieces cite their subjects, [Tableaux](https://github.com/nbyoung/tableaux) and its tools,
by URL and commit.

## Tools

A cut needs [Tudeo](https://github.com/nbyoung/tudeo), installed as its README's "Installing" section states. The pieces'
terminal and browser scenes also run two Tableaux tools: `tabloio`, which `pieces/build-demo.sh` uses to build the
demonstration repository, and `tableaud`, which serves it to the browser. With Go 1.27 or later:

```sh
go install github.com/nbyoung/tabloio/cmd/tabloio@latest
go install github.com/nbyoung/tableaud/cmd/tableaud@latest
```

Each tool's release page also offers a prebuilt binary
([tabloio](https://github.com/nbyoung/tabloio/releases), [tableaud](https://github.com/nbyoung/tableaud/releases)).
Both need `git` on the `PATH`.

The owner's rulings on the series live in [`docs/RULINGS.md`](docs/RULINGS.md).

The repository carries the MIT licence; see [`LICENSE`](LICENSE).
