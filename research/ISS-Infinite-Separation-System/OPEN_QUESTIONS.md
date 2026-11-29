# ISS — Open Questions and Research Register

**Programme:** ISS — Infinite Separation System  
**Researcher and project author:** Khaled AL-MAHDY  
**Register status:** Updated to reflect the consolidated master manuscript and Addendum Verification v1.0

This register distinguishes general theorems, model-specific constructions, claims covered by the supplied independent addendum verification, and questions that remain open. “Not assessed in Verification v1.0” does not mean “mathematically false”; it means the reviewer limited that report to the addendum and Countermodel C.

---

## 1. Settled general theorems

| Claim | Status | Source |
|---|---|---|
| \(\varepsilon^2=0\) | Proved at manuscript level | Foundational Master Manuscript, §3 |
| \(N\) is an ideal | Proved | Foundational Master Manuscript, §3 |
| \(N\) is convex | Proved | Foundational Master Manuscript, §3 |
| \(N\subseteq I\) | Proved | Foundational Master Manuscript, §3 |
| \(I=\operatorname{Ann}_R(\varepsilon)\) | Proved; independently reviewed in addendum verification | Addendum, §1; Verification v1.0 |
| \(I\) is an ambient ideal | Proved; independently reviewed in addendum verification | Addendum, §1; Verification v1.0 |
| \(I\) is convex and radical | Proved; independently reviewed in addendum verification | Addendum, §§1–3; Verification v1.0 |
| \(N\) is prime | Proved; independently reviewed in addendum verification | Addendum, §3; Verification v1.0 |
| \(I\) is prime | Proved; independently reviewed in addendum verification | Addendum, §3; Verification v1.0 |
| \(R/N\) is a linearly ordered domain | Proved; independently reviewed in addendum verification | Addendum, §3; Verification v1.0 |
| \(R/I\) is a linearly ordered domain | Proved; independently reviewed in addendum verification | Addendum, §3; Verification v1.0 |
| \(R_{\mathrm{fin}}\) is a subring | Proved at manuscript level | Foundational Master Manuscript, §4 |

## 2. Settled model-specific results

| Question or claim | Status | Model |
|---|---|---|
| Can nilpotence index be exactly two? | Yes | M01 |
| Can nilradical have index three? | Yes | M12 |
| Are arbitrarily large finite nilpotence indices possible across the class? | Yes | \(R_k\) |
| Can a single ISS-ring have non-nilpotent nilradical? | Yes | Countermodel C |
| Can \(N=I\) occur with a non-nilpotent nilradical? | Yes | Countermodel C |
| Can \(N\subsetneq I\) occur? | Yes, in the master manuscript; outside Verification v1.0 scope | Countermodel B |
| Can the quotient by \(N\) be non-Archimedean? | Yes, in the master manuscript; outside Verification v1.0 scope | Countermodels A and B |
| Must every element be finite? | No, in the master manuscript; outside Verification v1.0 scope | Countermodel A |
| Can \(R/I\) fail to be a field? | Yes | Countermodel C gives \(\mathbb Z\) |

## 3. Questions still open

### 3.1 Characterising equality \(N=I\)

The equality holds in M01, M12, the family \(R_k\), Countermodel A, and Countermodel C. It fails in Countermodel B.

**Open problem:** Find necessary and sufficient additional conditions on an ISS-ring for

\[
N=I.
\]

Possible approaches include analysing the reduced ordered domain \(R/N\), the induced annihilator structure, and conditions ensuring that every infinitesimal class modulo \(N\) vanishes.

### 3.2 Classifying possible quotient domains

The general theory proves that both quotients are linearly ordered integral domains:

\[
R/N,\qquad R/I.
\]

Examples include \(\mathbb Z\), \(\mathbb Z[H]\), and \(\mathbb Z[t]\) with the orders specified in the master manuscript.

**Open problem:** Characterise which linearly ordered integral domains can occur as these quotients, separately for \(R/N\) and \(R/I\).

### 3.3 Archimedean hypotheses

Countermodels A and B exhibit non-Archimedean quotients. Countermodel C has quotient \(\mathbb Z\).

**Open problem:** Identify additional assumptions, weaker than directly postulating an Archimedean quotient, that are sufficient to force \(R/N\) or \(R/I\) to be Archimedean.

### 3.4 Field conditions

Countermodel C gives \(R/I\cong\mathbb Z\), so a field quotient is not forced by A1–A4.

**Open problem:** Determine necessary and sufficient additional conditions under which either quotient is a field.

### 3.5 Structure between the two prime ideals

The general theory gives the nested convex prime ideals

\[
N\subseteq I.
\]

**Open problem:** Determine what other prime ideals may lie between \(N\) and \(I\), and whether the four axioms impose further restrictions on this interval.

### 3.6 The finite subring

Countermodel A shows that \(R=R_{\mathrm{fin}}\) is not universal, while Countermodel C is entirely finite.

**Open problem:** Characterise \(R_{\mathrm{fin}}\) more precisely in terms of the ordered quotient domains and the ideals \(N\) and \(I\). In particular, determine which structural conditions force \(R_{\mathrm{fin}}=R\).

---

## 4. Questions no longer open

The following questions were open in earlier drafts but are now settled:

- **Is \(I\) always an ambient ideal?** Yes. \(I=\operatorname{Ann}_R(\varepsilon)\).
- **Can one ISS-ring have non-nilpotent nilradical?** Yes. Countermodel C.
- **Must \(R/N\) be an integral domain?** Yes. It is an ordered domain.
- **Must \(R/I\) be an integral domain?** Yes. It is an ordered domain.

Do not reopen these as unanswered questions without identifying a specific flaw in the proofs.

---

## 5. Review boundaries

The supplied **ISS Addendum Verification v1.0** covers the addendum's annihilator theorem, quotient-domain theorems, and Countermodel C. It does not independently examine Countermodels A and B, nor the M01/M12 constructions.

The full proofs for A and B are in the Foundational Master Manuscript. Their claims should remain clearly labelled as manuscript-level results pending a separate independent review. This is a review-scope distinction, not a claim that the models are invalid.

No Lean/Mathlib verification is claimed for any result in this register.

