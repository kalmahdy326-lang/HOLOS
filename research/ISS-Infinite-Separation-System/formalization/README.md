# ISS Lean / Mathlib Formalisation

**Status:** Draft sources added; uncompiled and not verified. No Pass log entry.  
**Researcher and project author:** Khaled AL-MAHDY

## Pinned versions

- Lean toolchain: `leanprover/lean4:v4.36.0`
- Mathlib source: `leanprover-community/mathlib4`, commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the `v4.36.0` release)

The direct Mathlib dependency is pinned to the commit in `lakefile.lean`. A generated `lake-manifest.json` is still pending: it must be produced by `lake update` and committed so the full transitive dependency graph is locked. No Lean build has been run in this environment.

## Current draft modules

- `ISS/Basic.lean` — ordered ring structure and frozen axioms A1–A4.
- `ISS/OrderLemmas.lean` — translation, weak multiplication monotonicity, natural multiples, powers, and absolute value.
- `ISS/Infinitesimals.lean` — `ε² = 0`, `I = Ann(ε)`, ideal, convexity, and radicality drafts.

Each module is explicitly labelled **Draft, uncompiled, not verified. No Pass log entry.**

## Non-negotiable verification rule

A paper-level proof, a source-level Lean draft, or a file that appears complete is not a machine-verified theorem. A result may be labelled **Lean verified** only after the project is pinned to exact Lean and Mathlib versions, the relevant source compiles, and no unresolved placeholder or temporary axiom remains.

Do not use any of the following as evidence of completion:

- a successful parse without theorem compilation;
- an isolated file build that omits dependencies;
- a source audit without a compiler run;
- an unresolved `sorry`, `admit`, or temporary axiom;
- a guessed or unrecorded toolchain version.

## Required next steps

1. Run `lake update` and commit the generated `lake-manifest.json`.
2. Compile the three draft modules with the pinned toolchain.
3. Fix all compiler errors without adding `sorry`, `admit`, or temporary axioms.
4. Add theorem-level build evidence only after a successful full project build.

The drafts are not included in the proof-level hand-check record and have no Pass entry.

## Planned later modules

- `ISS/Nilradical.lean` — nilradical ideal and convexity;
- `ISS/QuotientDomains.lean` — quotient orders, reduced ordered rings, and prime quotients;
- `ISS/Models/M01.lean`;
- `ISS/Models/M12.lean`;
- `ISS/Models/Rk.lean`;
- `ISS/Models/CountermodelA.lean`;
- `ISS/Models/CountermodelB.lean`;
- `ISS/Models/CountermodelC.lean`.

Countermodel C remains a separate, harder formalisation package.
