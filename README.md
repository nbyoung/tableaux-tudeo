# tableaux-tudeo

The production repository for the Tableaux video programme, made with [Tudeo](https://github.com/nbyoung/tudeo). It
holds the programme's YAML: the programme itself, its brand and themes in `motifs/`, its series and its pieces. Tudeo
cuts the pieces into video.

Cuts stay in `cuts/`, which Git ignores, and recorded takes live outside Git in a backed-up media directory that each
machine's Tudeo configuration names.

Each piece becomes a task of this repository's Tableaux project, which forms the subproject of the Tableaux series
task in Tudeo's plan. The pieces cite their subjects, [Tableaux](https://github.com/nbyoung/tableaux) and its tools,
by URL and commit.

The owner's rulings on the series live in [`docs/RULINGS.md`](docs/RULINGS.md).

The repository carries the MIT licence; see [`LICENSE`](LICENSE).
