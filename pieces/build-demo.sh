#!/bin/sh
# build-demo.sh DIR: the Tableaux series' builder for its demonstration repository: a small deterministic Tableaux project.
#
# The series owns this script; a piece's session runs it as hidden setup. Every commit carries a sample identity and a fixed date;
# the host's Git configuration never applies (HOME, GIT_CONFIG_GLOBAL, GIT_CONFIG_NOSYSTEM), so two builds give the
# same hashes. tabloio makes the record, review, authorise and reaffirm commits; git makes the rest.
set -eu
mkdir -p "$(dirname "$1")"
REPO=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
TABLOIO=${TABLOIO:-tabloio}
rm -rf "$REPO"
mkdir -p "$REPO"
export HOME="$REPO/../demo-home" GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 TZ=UTC LANG=C.UTF-8
mkdir -p "$HOME"

who() {
  case "$1" in
    ada)  n='Ada Lovelace'; e='ada@example.org' ;;
    ben)  n='Ben Okafor';   e='ben@example.org' ;;
    dan)  n='Dan Reyes';    e='dan@example.org' ;;
    opus) n='Opus';         e='opus@example.org' ;;
  esac
  export GIT_AUTHOR_NAME="$n" GIT_AUTHOR_EMAIL="$e" GIT_COMMITTER_NAME="$n" GIT_COMMITTER_EMAIL="$e"
}
on() { export GIT_AUTHOR_DATE="${1}T12:00:00+00:00" GIT_COMMITTER_DATE="${1}T12:00:00+00:00"; }
put() { mkdir -p "$REPO/$(dirname "$1")"; cat > "$REPO/$1"; }
commit() { git -C "$REPO" add -A; git -C "$REPO" commit -q --allow-empty "$@"; }
tio() { "$TABLOIO" -C "$REPO" "$@" --yes >/dev/null; }

git init -q -b main "$REPO"
git -C "$REPO" config commit.gpgsign false

# --- the plan, by the owner -------------------------------------------------------------------------------------------
who ada; on 2026-09-15
put .tableaux/version.yaml <<'Y'
tableaux: 0.5.0
trunk: main
Y
put .tableaux/gates.yaml <<'Y'
# The software gate set of the Tableaux tooling, trimmed to key, symbol, name, criteria and risk.
gates:
  - { key: undefined,      symbol: ❔, name: Undefined,            criteria: No one has started work on the definition,                risk: None }
  - { key: defined,        symbol: 📝, name: Defined,              criteria: "Title, description, assignee and references define the outcome", risk: "Nobody agrees what the task delivers, why, or who answers for it" }
  - { key: mockup,         symbol: 📌, name: Mockup,               criteria: A mockup conveys the outcome and its essential trade-offs, risk: The task delivers the wrong outcome }
  - { key: function,       symbol: 🔧, name: Functional prototype, criteria: A technical demonstration of function exists,              risk: The chosen technology cannot achieve the required function }
  - { key: design,         symbol: 📐, name: Design,               criteria: A model and sufficient tests exist,                        risk: "The solution does not hold, or its parts do not compose" }
  - { key: implementation, symbol: 🧱, name: Implementation,       criteria: "Artefacts suffice for unit, integration and validation tests", risk: "The solution cannot be built as designed, completely and repeatably" }
  - { key: unit,           symbol: 📏, name: Unit test,            criteria: All prescribed unit tests pass,                            risk: A component does not meet its own specification }
  - { key: integrate,      symbol: 🔗, name: Integration,          criteria: Assembled with neighbouring components,                    risk: Components that work alone fail together }
  - { key: validate,       symbol: 🌍, name: Validation,           criteria: Passes user and field tests,                               risk: "The verified solution does not serve its users' needs" }
  - { key: release,        symbol: 🚀, name: Release,              criteria: All variants documented and approved,                      risk: "The delivered solution cannot be identified, reproduced or traced" }
states:
  - { key: undefined, symbol: ⚪, severity: 0, synopsis: The work has not yet been defined }
  - { key: nominal,   symbol: 🟢, severity: 1, synopsis: The work is proceeding as expected }
  - { key: at_risk,   symbol: 🟡, severity: 2, synopsis: The work is at risk of stalling }
  - { key: stalled,   symbol: 🔴, severity: 3, synopsis: Practically all progress has stalled }
  - { key: complete,  symbol: ✅, severity: 0, synopsis: All deliverables satisfy their requirements }
reasons:
  - { key: overloaded, symbol: 🪫, synopsis: The assigned resource is overloaded }
  - { key: blocked,    symbol: ⛔, synopsis: An external resource is unavailable }
  - { key: review,     symbol: 👓, synopsis: The work waits for its reviewer }
Y
put .tableaux/tasks/a1c0.yaml <<'Y'
title: Weather station
description: >
  A solar-powered sensor node, a gateway that stores its readings,
  and a dashboard, mounted on a mast at the allotment.
assignee: ada@example.org
references:
  - { url: docs/overview.md, text: Project overview }
Y
put .tableaux/tasks/4e2b.yaml <<'Y'
title: Sensor node
description: >
  The mast-mounted node: a sensor board and the firmware that reads it,
  sleeps between readings and publishes to the gateway.
assignee: ben@example.org
references:
  - { url: docs/overview.md#sensor-node, text: Node overview }
junctions:
  mockup: { reviewer: ben@example.org }
parent: { id: "a1c0", order: 1 }
Y
put .tableaux/tasks/7b2e.yaml <<'Y'
title: Gateway
description: >
  A mains-powered box indoors that receives the node's readings over
  LoRa and stores them in a database the dashboard reads.
assignee: ada@example.org
references:
  - { url: docs/overview.md#gateway, text: Gateway overview }
parent: { id: "a1c0", order: 2 }
Y
put docs/overview.md <<'Y'
# Weather station

A solar-powered sensor node, a gateway that stores its readings, and a dashboard.

## Sensor node
## Gateway
## Dashboard
Y
put README.md <<'Y'
# Weather station

A demonstration project for Tableaux.
Y
commit -m 'Plan the weather station'

# --- the sensor node's owner defines the firmware (an authority commits the file) ------------------------------------
who ben; on 2026-09-16
put .tableaux/tasks/c07d.yaml <<'Y'
title: Node firmware
description: Reads the sensors, sleeps between readings and publishes to the gateway.
assignee: ben@example.org
requires:
  - { id: "9f31", from: design, to: implementation, text: Pin map and sensor bus }
junctions:
  unit: { contributor: opus@example.org, model: claude-opus-5-5 }
parent: { id: "4e2b", order: 2 }
Y
commit -m 'Define the node firmware task'

# --- the sensor board, proposed on a branch and merged by an authority -----------------------------------------------
git -C "$REPO" checkout -q -b sensor-board
who ada; on 2026-09-18
put .tableaux/tasks/9f31.yaml <<'Y'
title: Sensor board
description: >
  The PCB that carries the barometer, hygrometer and thermometer
  and powers them from the solar cell within the power budget.
assignee: ada@example.org
references:
  - { url: docs/sensor-board.md }
junctions:
  validate: { reviewer: ben@example.org }
parent: { id: "4e2b", order: 1 }
Y
put docs/sensor-board.md <<'Y'
# Sensor board

## Power budget
Y
commit -m 'Propose the sensor board task'
git -C "$REPO" checkout -q main
who ben; on 2026-09-19
git -C "$REPO" merge -q --no-ff --no-edit -m 'Merge the sensor board task' -m 'Authorised: 9f31' sensor-board
git -C "$REPO" branch -q -d sensor-board

# --- a contributor proposes the dashboard on the trunk; the owner authorises it with a trailer ----------------------
who dan; on 2026-09-20
put .tableaux/tasks/3c5d.yaml <<'Y'
title: Dashboard
description: >
  A web page on the gateway that charts the last week of readings
  and the current values, with the battery state alongside.
assignee: dan@example.org
references:
  - { url: docs/overview.md#dashboard, text: Dashboard overview }
requires:
  - { id: "7b2e", from: function, to: integrate, text: Readings API }
junctions:
  mockup: { reviewer: ada@example.org }
parent: { id: "a1c0", order: 3 }
Y
commit -m 'Propose the dashboard task'
who ada; on 2026-09-21
tio authorise 3c5d -m 'Accept the dashboard task'

# --- statuses ---------------------------------------------------------------------------------------------------------
who ada; on 2026-09-22
tio record 9f31 --gate defined --state nominal --reason review -m 'Hand the sensor board mockup to its reviewer'
who dan; on 2026-09-23
tio record 3c5d --gate defined --state nominal -m 'Record the dashboard definition'
who ben; on 2026-09-24
tio review 9f31 mockup -m 'Accept the sensor board mockup'
who ada; on 2026-09-25
tio record 9f31 --gate function --state stalled --reason blocked --note 'Barometer ICs on 14-week backorder' \
  -m 'Record the sensor board function prototype'
who ben; on 2026-09-26
tio record c07d --gate mockup --state nominal -m 'Record the firmware mockup'
who ben; on 2026-09-27
who dan; on 2026-10-02
tio record 3c5d --gate defined --state nominal --reason review -m 'Hand the dashboard mockup to its reviewer'
who ada; on 2026-10-05
tio reaffirm 9f31 -m 'Weekly review: no change'
echo "demo: $(git -C "$REPO" rev-list --count HEAD) commits at $(git -C "$REPO" rev-parse --short HEAD)"
