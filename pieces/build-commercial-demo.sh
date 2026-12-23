#!/bin/sh
# build-commercial-demo.sh DIR [before|after]: the commercial series' builder for its demonstration repository: the
# weather station as a project already under way with agents, in two states of one history.
#
#   before  the project as agents leave it without a plan: a trunk, a dozen branches and subjects that say little
#   after   the same history, then the day the project adopts Tableaux and the days that follow (the default)
#
# The series owns this script; a piece's session runs it as hidden setup. Every commit carries a sample identity and a
# fixed date; the host's Git configuration never applies (HOME, GIT_CONFIG_GLOBAL, GIT_CONFIG_NOSYSTEM), so two builds
# give the same hashes. tabloio makes the record and review commits; git makes the rest.
set -eu
mkdir -p "$(dirname "$1")"
REPO=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
STATE=${2:-after}
TABLOIO=${TABLOIO:-tabloio}
rm -rf "$REPO"
mkdir -p "$REPO"
export HOME="$REPO/../demo-home" GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 TZ=UTC LANG=C.UTF-8
mkdir -p "$HOME"

who() {
  case "$1" in
    ada)   n='Ada Lovelace'; e='ada@example.org' ;;
    agent) n='Agent';        e='agent@example.org' ;;
  esac
  export GIT_AUTHOR_NAME="$n" GIT_AUTHOR_EMAIL="$e" GIT_COMMITTER_NAME="$n" GIT_COMMITTER_EMAIL="$e"
}
on() { export GIT_AUTHOR_DATE="${1}T${2:-12}:00:00+00:00" GIT_COMMITTER_DATE="${1}T${2:-12}:00:00+00:00"; }
put() { mkdir -p "$REPO/$(dirname "$1")"; cat > "$REPO/$1"; }
# add FILE LINE SUBJECT: one more line in a file, and the commit that brings it
add() { mkdir -p "$REPO/$(dirname "$1")"; echo "$2" >> "$REPO/$1"; git -C "$REPO" add -A; git -C "$REPO" commit -q -m "$3"; }
commit() { git -C "$REPO" add -A; git -C "$REPO" commit -q --allow-empty "$@"; }
branch() { git -C "$REPO" checkout -q -b "$1" "${2:-main}"; }
trunk() { git -C "$REPO" checkout -q main; }
merge() { git -C "$REPO" merge -q --no-ff --no-edit -m "$2" "$1"; }
tio() { "$TABLOIO" -C "$REPO" "$@" --yes >/dev/null; }

git init -q -b main "$REPO"
git -C "$REPO" config commit.gpgsign false

# --- before: four weeks of work with agents and no plan ----------------------------------------------------------------
# Ada commits everything here: the agents work in her sessions, under her identity.
who ada
on 2026-11-02; put README.md <<'Y'
# Weather station

A solar-powered sensor node, a gateway that stores its readings, and a dashboard.
Y
put docs/overview.md <<'Y'
# Weather station

## Sensor node
## Gateway
## Dashboard
Y
commit -m 'Start the weather station'
on 2026-11-03; add gateway/store.py 'import sqlite3' 'Add the readings store'
on 2026-11-04; add firmware/main.c '#include "lora.h"' 'Add the node firmware skeleton'

branch agent/store-migration
on 2026-11-05; add gateway/store.py 'SCHEMA = 2' 'Migrate the readings table'
on 2026-11-05 15; add gateway/store.py '# keep the old column for now' 'wip'
trunk; on 2026-11-06; merge agent/store-migration 'Merge the store migration'

branch agent/lora-retry
on 2026-11-09; add firmware/lora.c 'int retries = 3;' 'Retry the uplink'
on 2026-11-09 16; add firmware/lora.c 'int backoff_ms = 200;' 'fix tests'
trunk; on 2026-11-10; add gateway/receiver.py 'import lora' 'Add the LoRa receiver'

branch agent/lora-retry-2 agent/lora-retry
on 2026-11-11; add firmware/lora.c 'int backoff_ms = 800;' 'try a longer backoff'
on 2026-11-11 17; add firmware/lora.c '/* still drops one packet in ten */' 'more fixes'

branch agent/dashboard-charts
on 2026-11-12; add dashboard/charts.js 'const week = 7;' 'Chart the last week of readings'
on 2026-11-12 14; add dashboard/charts.js 'const palette = [];' 'update'
trunk; on 2026-11-13; merge agent/dashboard-charts 'Merge the dashboard charts'

branch agent/dashboard-charts-fix
on 2026-11-16; add dashboard/charts.js 'const gaps = true;' 'Address review comments'
branch agent/battery-curve main
on 2026-11-17; add firmware/battery.c 'float curve[8];' 'Add a battery curve'
on 2026-11-17 15; add firmware/battery.c '/* calibrated on one cell only */' 'wip'
branch agent/fix-flaky-uplink-test main
on 2026-11-18; add firmware/test_lora.c 'sleep(2);' 'Fix the flaky uplink test'
on 2026-11-18 16; add firmware/test_lora.c 'sleep(5);' 'Fix the flaky uplink test again'
trunk; on 2026-11-19; add gateway/receiver.py 'CRC = True' 'Check the CRC of each packet'

branch agent/sleep-schedule
on 2026-11-20; add firmware/sleep.c 'int period_s = 600;' 'Sleep between readings'
branch agent/refactor-readings main
on 2026-11-20 15; add gateway/readings.py 'class Reading: pass' 'Refactor readings'
on 2026-11-23; add gateway/readings.py '# TODO: units' 'another approach'
branch agent/readings-api-v2 agent/refactor-readings
on 2026-11-24; add gateway/api.py 'VERSION = 2' 'Readings API v2'
branch agent/ci-cache main
on 2026-11-24 15; add .ci/cache.yml 'key: deps' 'Cache the build'
branch agent/tmp-debug-crc main
on 2026-11-25; add gateway/receiver.py 'print(packet)' 'debug'
branch agent/store-vacuum main
on 2026-11-25 16; add gateway/store.py 'VACUUM = "weekly"' 'Vacuum the store weekly'
trunk; on 2026-11-26; merge agent/fix-flaky-uplink-test 'Merge the uplink test fix'
on 2026-11-27; add dashboard/index.html '<main></main>' 'Update the dashboard'

if [ "$STATE" = before ]; then
  echo "demo (before): $(git -C "$REPO" rev-list --all --count) commits on $(git -C "$REPO" branch --list | wc -l) branches"
  exit 0
fi

# --- after: the project adopts Tableaux ----------------------------------------------------------------------------------
# Ada asks her agent to set the plan up; the commit is hers, with the agent as co-author.
who ada; on 2026-12-01
put .tableaux/version.yaml <<'Y'
tableaux: 0.5.0
trunk: main
Y
put .tableaux/agents.yaml <<'Y'
agents:
  - agent@example.org
Y
# The software gate set, verbatim from SYNTAX.md of https://github.com/nbyoung/tableaux at commit 008baf6.
put .tableaux/gates.yaml <<'Y'
gates:
  - key: undefined
    symbol: ❔
    name: Undefined
    criteria: No one has started work on the definition
    risk: None; the gate records a need and retires no risk

  - key: defined
    symbol: 📝
    name: Defined
    criteria: Title, description, assignee and references define the outcome
    risk: Nobody agrees what the task delivers, why, or who answers for it
    conditions:
      - The title is a noun phrase that names the main artefact the task delivers or the property it achieves
      - The title is short enough to recognise at a glance and specific enough to tell the task apart from every other task in the project
      - The description states the outcome, its purpose and its scope, including what lies outside it, well enough that an informed domain expert can specify the mockup and the functional prototype
      - The assignee answers for all the task's work, doing it or delegating it through the task's junctions
      - The references cite every applicable historical precedent, requirement, design pattern and technical constraint
      - The junctions, the task's own or those it inherits, record each gate that does not apply and each gate the task hands to a subproject
      - The requirements name every task whose result this task needs
    guidance:
      - The description states the outcome, not the method; detail that belongs to the design binds the solution too early
      - A change to an authorised task by anyone but one of its authorities returns it to proposed (the Tableaux README.md, Proposed and authorised tasks), so a definition that has to change often was not ready
      - A task with no applicable reference carries none; the condition asks for every reference that applies, not for at least one

  - key: mockup
    symbol: 📌
    name: Mockup
    criteria: A mockup conveys the outcome and its essential trade-offs
    risk: The task delivers the wrong outcome, one its users or neighbouring tasks do not want
    conditions:
      - The mockup depicts each aspect of the outcome that its users or neighbouring tasks might not accept, among its appearance, its function as they would experience it, and its interfaces with their outcomes
      - The mockup puts the task's essential trade-offs before an informed analyst, in whatever medium conveys them most cheaply and quickly
      - Deliberation over the mockup settles, or explicitly defers, each trade-off it raises
      - The mockup claims nothing about feasibility; whatever technology it uses, it is no evidence for the functional prototype gate
    guidance:
      - The mockup omits the aspects nobody doubts; depicting them costs time and settles nothing
      - The mockup exists to provoke deliberation and explore the solution space cheaply; its value lies in the discussion, not in its fidelity
      - A person might use hand-drawn sketches, scale or toy physical models, or altered screenshots of incumbent solutions
      - An agent may use sophisticated media, or the eventual implementation technology, where that conveys the mockup's goals most expediently
      - 'The mockup is scaffolding; the project does not maintain it after the gate, and later decisions live in the design (Parnas and Clements, "A Rational Design Process: How and Why to Fake It", 1986)'
      - More fidelity answers more questions, but it costs time and anchors the discussion on one solution

  - key: function
    symbol: 🔧
    name: Functional prototype
    criteria: A technical demonstration of function exists
    risk: The chosen technology cannot achieve the required function
    conditions:
      - The demonstration uses the specific technology the task's eventual solution employs
      - The demonstration proves that this technology achieves each functional requirement the definition and the mockup settle
      - The demonstration runs on at least one representative execution environment or target
      - The tests prove the specified function and no more; they leave the full range of inputs, environments and failure modes to the design gate
      - The contributor records the technology choice and each unknown the demonstration leaves open, where the design's contributor finds them
    guidance:
      - A narrow prototype retires feasibility risk quickly and leaves coverage risk to the design; a broad one delays the evidence
      - The prototype may be discarded; the design need not grow from its code
      - A project that must prove physical properties follows this gate with the performance or reliability gate

  - key: design
    symbol: 📐
    name: Design
    criteria: A model and sufficient tests exist
    risk: The solution does not hold across every environment, input and interface, or its parts do not compose
    conditions:
      - The design defines every execution environment, target and peripheral hardware configuration the solution supports
      - The design models the composite system's function and performance well enough to implement from
      - The design enumerates the input combinations and failure modes the functional prototype deferred, and states the intended behaviour for each
      - The design defines every system and integration test of function and performance, each traceable to a requirement or to the model
      - The design defines the field evaluation criteria that the validation gate applies
      - The design identifies and references every externally sourced component
      - The design specifies, or references the specification of, every component interface completely
    guidance:
      - Sufficient means a reviewer can derive the implementation and its tests without making a further design decision
      - Completeness costs time before implementation; a gap left here surfaces as rework during integration, where it costs most

  - key: implementation
    symbol: 🧱
    name: Implementation
    criteria: Artefacts suffice for unit, integration and validation tests
    risk: The solution cannot be built as designed, completely and repeatably
    conditions:
      - Every locally developed component is complete; no placeholder stands in for designed function
      - Every externally sourced component is pinned to a version and referenced
      - The build produces the artefacts from version-controlled sources, and repeating it from the same sources produces equivalent artefacts
      - The contributor defines the unit tests for every locally developed component and the tests the project relies on for each externally sourced component
    guidance:
      - A departure from the design returns to the design gate rather than living only in the code
      - Unit tests defined here follow the code's structure; tests defined at the design gate would constrain that structure earlier

  - key: unit
    symbol: 📏
    name: Unit test
    criteria: All prescribed unit tests pass
    risk: A component does not meet its own specification
    conditions:
      - Every defined unit test passes in every execution environment, target and hardware configuration the design defines
      - Every defined unit test runs; the reviewer accepts each one skipped, disabled or waived
      - The tests run against the artefacts and pinned versions the implementation gate produced
    guidance:
      - A configuration left untested here moves its risk to integration

  - key: integrate
    symbol: 🔗
    name: Integration
    criteria: Assembled with neighbouring components
    risk: Components that work alone fail together, or the assembled system departs from the design's model
    conditions:
      - The assembly includes the neighbouring tasks' outcomes at the versions the project fixes
      - Every system and integration test of function and performance passes in every execution environment, target and hardware configuration the design defines
      - Measured performance agrees with the design's model, or the design records the difference
      - The field evaluation is ready; its conditions, use cases, sites and evaluators are arranged
    guidance:
      - Integrating early and often finds interaction faults cheaply but costs churn; integrating once finds them late

  - key: validate
    symbol: 🌍
    name: Validation
    criteria: Passes user and field tests
    risk: The verified solution does not serve its users' needs under real conditions
    conditions:
      - Every field evaluation criterion passes under its specified conditions and use cases
      - Representative users or operators, not only the contributors, carry out or witness the evaluation
      - The evaluated artefacts are the release candidate, identified by version
      - The contributor fixes and re-verifies each defect the evaluation finds, or the reviewer accepts it as a known issue
    guidance:
      - Verification asks whether the solution meets its specification; validation asks whether the specification meets the need
      - Each condition or use case left out of the field evaluation is a risk the release accepts

  - key: release
    symbol: 🚀
    name: Release
    criteria: All variants documented and approved
    risk: The delivered solution cannot be identified, reproduced, supported or traced to its approval
    conditions:
      - The documentation describes every released variant, and the junction's reviewer, or its contributor where it has none, approves each
      - The released artefacts are exactly the validated ones, identified by version and digest
      - The project documents every source repository and secures it against loss and unauthorised change
      - The project documents every build configuration and workflow and keeps them under version control, so that an authorised party can rebuild each variant
      - The release states its known issues, its limitations, the licences of its own and its externally sourced components, and how users report defects
    guidance:
      - Each approval step protects users and delays them; the project sets the controls the outcome's risk warrants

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
# The root states who works and who reviews at each gate, and every task inherits it: an agent does the work, Ada
# reviews the mockup and the design, the gates between pass on the agent's tests, and Ada validates and releases.
put .tableaux/tasks/a1c0.yaml <<'Y'
title: Weather station
description: >
  A solar-powered sensor node, a gateway that stores its readings,
  and a dashboard, mounted on a mast at the allotment.
assignee: ada@example.org
references:
  - { url: docs/overview.md, text: Project overview }
junctions:
  defined:        { contributor: agent@example.org, model: claude-sonnet }
  mockup:         { contributor: agent@example.org, model: claude-opus, reviewer: ada@example.org }
  function:       { contributor: agent@example.org, model: claude-sonnet, reviewer: false }
  design:         { contributor: agent@example.org, model: claude-opus, reviewer: ada@example.org }
  implementation: { contributor: agent@example.org, model: claude-sonnet, reviewer: false }
  unit:           { contributor: agent@example.org, model: claude-sonnet, reviewer: false }
  integrate:      { contributor: agent@example.org, model: claude-sonnet, reviewer: false }
  validate:       { contributor: ada@example.org }
  release:        { contributor: ada@example.org }
Y
put .tableaux/tasks/4e2b.yaml <<'Y'
title: Sensor node
description: The mast-mounted node and the firmware that reads its sensors, sleeps between readings and publishes to the gateway.
assignee: ada@example.org
parent: { id: "a1c0", order: 1 }
Y
put .tableaux/tasks/c07d.yaml <<'Y'
title: Uplink retry
description: The node sends each reading again until the gateway acknowledges it, within the power budget.
assignee: ada@example.org
references:
  - { url: firmware/lora.c }
parent: { id: "4e2b", order: 1 }
Y
put .tableaux/tasks/5a1f.yaml <<'Y'
title: Sleep schedule
description: The node sleeps between readings and wakes on a period the gateway sets.
assignee: ada@example.org
references:
  - { url: firmware/sleep.c }
parent: { id: "4e2b", order: 2 }
Y
put .tableaux/tasks/e81b.yaml <<'Y'
title: Battery curve
description: The node reports its battery's state of charge from a calibrated discharge curve.
assignee: ada@example.org
references:
  - { url: firmware/battery.c }
parent: { id: "4e2b", order: 3 }
Y
put .tableaux/tasks/7b2e.yaml <<'Y'
title: Gateway
description: A mains-powered box indoors that receives the node's readings over LoRa and stores them.
assignee: ada@example.org
parent: { id: "a1c0", order: 2 }
Y
put .tableaux/tasks/d3a6.yaml <<'Y'
title: Readings store
description: The gateway keeps every reading in a database and migrates its schema without losing one.
assignee: ada@example.org
references:
  - { url: gateway/store.py }
parent: { id: "7b2e", order: 1 }
Y
put .tableaux/tasks/9c44.yaml <<'Y'
title: LoRa receiver
description: The gateway receives each packet, checks its CRC and acknowledges it to the node.
assignee: ada@example.org
references:
  - { url: gateway/receiver.py }
parent: { id: "7b2e", order: 2 }
Y
put .tableaux/tasks/3c5d.yaml <<'Y'
title: Dashboard charts
description: A web page on the gateway that charts the last week of readings and marks the gaps.
assignee: ada@example.org
references:
  - { url: dashboard/charts.js }
parent: { id: "a1c0", order: 3 }
Y
put .tableaux/tasks/f2a8.yaml <<'Y'
title: Mast trial
description: Two weeks of readings from the node on its mast, compared with a reference station.
assignee: ada@example.org
requires:
  - { id: "c07d", from: integrate, to: validate, text: Firmware that keeps its uplink }
junctions:
  mockup:         { applies: false }
  function:       { applies: false }
  design:         { applies: false }
  implementation: { applies: false }
  unit:           { applies: false }
  integrate:      { applies: false }
parent: { id: "a1c0", order: 4 }
Y
commit -m 'Plan the weather station in Tableaux' -m 'Co-Authored-By: Agent <agent@example.org>'

# Ada accepts the mockups and designs that the work so far already holds, and the agent records where each task stands.
commit -m 'Accept the work the project already holds' \
  -m 'Reviewed: d3a6 mockup
Reviewed: d3a6 design
Reviewed: 3c5d mockup
Reviewed: 3c5d design
Reviewed: 9c44 mockup
Reviewed: c07d mockup
Reviewed: e81b mockup'
who agent; M=claude-sonnet-5-5
on 2026-12-01 13; tio record d3a6 --gate integrate --state nominal --model $M --note 'The migration runs on a copy of the live database'
on 2026-12-01 14; tio record 3c5d --gate implementation --state nominal --model $M --note 'The charts draw a week and mark the gaps'
on 2026-12-01 15; tio record 9c44 --gate function --state nominal --model $M --note 'The receiver checks each CRC'
on 2026-12-01 16; tio record c07d --gate function --state nominal --model $M --note 'One packet in ten still drops at 800 ms'
on 2026-12-01 17; tio record e81b --gate function --state nominal --model $M --note 'Calibrated on one cell only'
on 2026-12-01 18; tio record 5a1f --gate defined --state nominal --model $M
on 2026-12-01 19; tio record f2a8 --gate defined --state nominal --model $M

# --- the days that follow -------------------------------------------------------------------------------------------------
M=claude-opus-5-5
on 2026-12-02; put docs/sleep-schedule.md <<'Y'
# Sleep schedule: mockup

A day of readings at three periods, and the battery each one costs.
Y
commit -m 'Sketch the sleep schedule' -m "Model: $M"
on 2026-12-02 13; tio record 5a1f --reason review --model $M --note 'Three periods to choose from'
on 2026-12-03; put docs/battery-curve.md <<'Y'
# Battery curve: design

The discharge model, its calibration over three cells, and the tests that hold it.
Y
commit -m 'Design the battery curve' -m "Model: $M"
on 2026-12-03 13; tio record e81b --reason review --model $M --note 'Calibration over three cells'
on 2026-12-04; put docs/uplink-retry.md <<'Y'
# Uplink retry: design

The acknowledgement, the backoff and its bound, and the tests that prove no reading is lost.
Y
commit -m 'Design the uplink retry' -m "Model: $M"
on 2026-12-04 13; tio record c07d --reason review --model $M --note 'Backoff bounded at 800 ms'
who ada;   on 2026-12-04 15; tio review c07d design -m 'Accept the uplink retry design'
who agent; on 2026-12-04 16; tio record c07d --gate design --state nominal --no-reason --model $M
echo "demo: $(git -C "$REPO" rev-list --count HEAD) commits at $(git -C "$REPO" rev-parse --short HEAD)"
