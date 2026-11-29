# ISS Lean / Mathlib Formalisation

**Status:** Pending. No successful compilation is claimed.  
**Researcher and project author:** Khaled AL-MAHDY

This directory is reserved for the future machine-checked formalisation of the ISS results. The mathematical manuscripts and the independent proof-review record are stored separately.

## Non-negotiable verification rule

A paper-level proof, a source-level Lean draft, or a file that appears complete is not a machine-verified theorem. A result may be labelled **Lean verified** only after the project is pinned to exact Lean and Mathlib versions, the relevant source compiles, and no unresolved placeholder or temporary axiom remains.

Do not use any of the following as evidence of completion:

- a successful parse without theorem compilation;
- an isolated file build that omits dependencies;
- a source audit without a compiler run;
- an unresolved sorry, admit, or temporary axiom;
- a guessed or unrecorded toolchain version.

## Required formalisation work packages

1. Pin the Lean toolchain and Mathlib dependency revision.
2. Define the ISS ordered-ring structure and frozen axioms A1–A4.
3. Formalise weak multiplication monotonicity and powers monotonicity.
4. Prove \(\varepsilon^2=0\).
5. Formalise the nilradical as an ideal and prove convexity.
6. Define the infinitesimal set and prove \(I=\operatorname{Ann}_R(\varepsilon)\).
7. Prove convexity and radicality of \(I\).
8. Formalise quotient orders by convex ideals.
9. Prove that reduced linearly ordered rings satisfying A3 are domains.
10. Prove that \(N\) and \(I\) are prime and both quotients are ordered domains.
11. Formalise M01 and its nilradical/quotient calculations.
12. Formalise M12 and its nilradical/quotient calculations.
13. Formalise the general \(R_k\) family and nilradical powers.
14. Formalise Countermodels A and B and their distinguishing properties.
15. Formalise the rational-exponent algebra, truncated multiplication, lowest-exponent order, homomorphism \(\phi\), and idealization Countermodel C.
16. Prove A1–A4 for Countermodel C and show \(N_C^m\neq0\) for every standard positive integer.
17. Remove all unresolved placeholders and temporary axioms.
18. Run the full project build and preserve the command, toolchain information, and successful output.

## Suggested source layout

Once the Lean project is initialized, keep the dependency structure modular. For example:

- ISS/Basic.lean — base structure, order, A1–A4;
- ISS/OrderLemmas.lean — weak monotonicity, absolute values, powers;
- ISS/Nilradical.lean — ideal, convexity, quotient;
- ISS/Infinitesimals.lean — \(I=\operatorname{Ann}(\varepsilon)\), radicality;
- ISS/QuotientDomains.lean — reduced ordered ring lemma and prime quotients;
- ISS/Models/M01.lean;
- ISS/Models/M12.lean;
- ISS/Models/Rk.lean;
- ISS/Models/CountermodelA.lean;
- ISS/Models/CountermodelB.lean;
- ISS/Models/CountermodelC.lean.

This is a proposed layout, not a claim that these files exist.

## Verification log template

For every claimed formal result, record:

| Field | Required entry |
|---|---|
| Theorem | Exact theorem name |
| Source | Lean file and declaration |
| Lean version | Exact pinned version |
| Mathlib revision | Exact commit or package revision |
| Build command | Exact command executed |
| Result | Pass/fail |
| Placeholders | Confirm none remain in the relevant dependency closure |
| Evidence | Retained build output or CI run URL |

**Current state:** No Lean/Mathlib theorem in the ISS subsection is marked machine-verified.
