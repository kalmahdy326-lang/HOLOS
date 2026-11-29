# ISS — Infinite Separation System

**A distinct mathematical research subsection within the HOLOS repository**  
**Researcher and project author:** Khaled AL-MAHDY

ISS is an independent mathematical programme studying commutative rings equipped with a translation-invariant total order and a distinguished least-positive element subject to four frozen axioms.

> **Research principle:** We are not trying to make our theory right. We are trying to find out what is right.

## Scope and separation

This directory houses the ISS mathematical programme. It is not part of the HOLOS animation-production pipeline, does not introduce a dependency into the production engine, and is not being presented as a theorem or derivation of the separate HOLOS reality-research programme. Its placement in this repository is organizational only.

The ISS axioms A1–A4 are frozen for the results recorded here. Any future change to those axioms must be versioned and justified explicitly rather than silently incorporated.

## Document map

| Document | Purpose |
|---|---|
| [M01–M12 Master Paper v2.0](ISS-M01-M12-MASTER-PAPER-v2.0.md) | Revised core paper with full proofs, a complete M12 A3 coordinate argument, the ambient ideal theorem, and Countermodels A and B |
| [Foundational Master Manuscript](ISS-FOUNDATIONAL-MASTER-MANUSCRIPT.md) | Earlier consolidated manuscript containing the broader model collection and Countermodel C |
| [Research Addendum](ISS-ADDENDUM.md) | Focused presentation of (I=\operatorname{Ann}_R(\varepsilon)), prime quotient theorems, and Countermodel C |
| [ISS Verification Record v1.0](verification/ISS_Verification_Record_v1.0.md) | Broader proof-level review record for the core theory and Countermodels A, B and C; no Lean verification claimed |
| [Addendum Verification v1.0](verification/ISS_Addendum_Verification_v1.0.md) | Earlier, narrower mathematical review record for the addendum and Countermodel C; no Lean verification claimed |
| [Open Questions and Research Register](OPEN_QUESTIONS.md) | Current settled results, unresolved classification questions, and model-review boundaries |
| [Formalisation Status](formalization/README.md) | Lean/Mathlib work plan and verification requirements |

## Current mathematical status

The consolidated manuscript presents proofs of the following general results:

- (\varepsilon^2=0).
- The nilradical (N) is a convex prime ideal.
- (N\subseteq I).
- (I=\operatorname{Ann}_R(\varepsilon)), so (I) is an ambient convex radical prime ideal.
- Both (R/N) and (R/I) are linearly ordered integral domains.
- A single ISS-ring can have a nilradical that is not nilpotent (Countermodel C).

The models also show that:

- (N=I) need not hold (Countermodel B).
- Quotients by (N) need not be Archimedean (Countermodels A and B).
- Not every element of every ISS-ring need be finite (Countermodel A).
- Countermodel C has (N=I), a non-nilpotent nilradical, and quotient isomorphic to (\mathbb Z).

**Review boundary:** Verification Record v1.0 independently checks the addendum claims and Countermodel C. It does not itself verify Countermodels A and B. Their full proofs are included in the foundational master manuscript and should be reviewed on their own merits.

## Verification discipline

Mathematical proof status and machine-verification status are kept separate.

- The documents contain paper-level proofs and constructions for independent mathematical review.
- No theorem in this subsection is claimed to be Lean/Mathlib machine-verified.
- Formalisation is pending. No successful Lean build is claimed.
- ISS Verification Record v1.0 records proof-level verification of the core theory and Countermodels A, B and C, including the corrected dual-number construction in A.
- Addendum Verification v1.0 remains a separate, narrower record focused on the addendum and Countermodel C.
- M01, M12 and the general family R_k are present in the master manuscript but are not individually itemized in ISS Verification Record v1.0; do not treat their separate model calculations as independently reviewed by that record.

## Project attribution

**ISS — Infinite Separation System**  
Researcher and project author: **Khaled AL-MAHDY**

