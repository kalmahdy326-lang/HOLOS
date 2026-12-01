# ISS Verification Record v1.0

**Status:** Proof-level verification record. Separate from the master manuscript.  
**Lean/Mathlib:** No machine verification is claimed. Lean work remains pending.

## Scope

This record verifies the mathematical proofs in **ISS Master Manuscript v1.0** as itemized below. It does not verify any claim not proved in that manuscript. The review status here is proof-level only; it is not a compiler result or a formal proof object.

## 1. Core theory — verified

- **Lemma 1.1, Lemma 1.2:** Ordered-ring monotonicity, absolute value, external powers, and power monotonicity. Verified by sign-case analysis and induction. A3 gives only \(xy\geq0\) for \(x,y\geq0\). Strict positivity is not used where it has not been proved.
- **Theorem 2.1:** \(I=\operatorname{Ann}_R(\varepsilon)\). Verified. The forward direction uses \(n=2\) and A2 to force \(a\varepsilon=0\). The reverse direction uses \(1\leq na\implies\varepsilon\leq n(a\varepsilon)=0\), a contradiction.
- **Corollary 2.2:** \(I\) is an ambient ideal. Verified because \(\operatorname{Ann}_R(\varepsilon)\) is an ideal.
- **Corollary 2.3:** \(I\) is convex. Verified. The zero-based case plus additive-subgroup translation gives full convexity.
- **Theorem 2.4:** \(I\) is radical and prime. Verified. Radicality uses \(\varepsilon\leq a\varepsilon\leq\cdots\leq a^m\varepsilon=0\), a contradiction. Primality follows from quotient order and Lemma 3.1.
- **Lemma 3.1:** A reduced ordered ring satisfying A3 is a domain. Verified. If \(ab=0\) with \(a,b>0\) and \(a\leq b\), then \(0\leq a^2\leq ab=0\), so \(a^2=0\), contradicting reducedness.
- **Quotient order:** Verified. \([a]\geq0\) iff the coset has a nonnegative representative. Pointedness uses convexity: \(-n_1\leq a\leq n_2\), with \(n_1,n_2\) in the convex subgroup, implies \(a\) belongs to it.
- **Theorem 3.2:** \(N\) is convex and prime. Its ideal property follows from the binomial theorem. Convexity follows from power monotonicity. \(R/N\) is reduced by definition of \(N\), and is a domain by Lemma 3.1.
- **Corollary 3.3:** \(N\subseteq I\). Verified.
- **Theorem 3.4:** \(\varepsilon^2=0\). Verified. Assuming \(\varepsilon^2=\varepsilon\), the expression \(\varepsilon(1-2\varepsilon)=-\varepsilon<0\) contradicts A3.

## 2. Countermodel A — verified

- \(S_A=\mathbb Z[H]\) with leading-coefficient order is totally and translation-invariantly ordered; products of positive elements are positive. The element \(1\) is least positive: a positive constant polynomial is a positive integer, while a positive-degree polynomial exceeds every standard integer.
- **Construction correction:** \(R_A=S_A[\varepsilon]/(\varepsilon^2)=S_A\oplus S_A\), with multiplication
  \[
  (s,a)(u,b)=(su,sb+ua).
  \]
  It is the dual-number extension with coefficient ring \(S_A\). It is **not** the constant-term idealization \(S_A\ltimes_\phi\mathbb Z\).
- The lexicographic order and A1–A4 are verified. For A3, if both first coordinates are positive, their product is positive because \(S_A\) is an ordered domain. If one first coordinate is zero, the product reduces to multiplication in \(S_A\) of nonnegative elements. If both are zero, the product is zero.
- \(N_A=0\times S_A\): a nilpotent must have first coordinate zero because \(S_A\) is a domain, and \((0,a)^2=(0,0)\). Also \(I_A=N_A\), since \((s,a)\varepsilon=(0,s)\).
- Projection gives \(R_A/N_A\cong\mathbb Z[H]\). The element \(h=(H,0)\) exceeds \((n,0)\) for every standard \(n\), so it is not finite. Universal finiteness is false.
- **Why the construction correction matters:** the constant-term map is not positive for leading-coefficient order: \(H-5>0\) but its constant term is \(-5\). The alternative constant-term idealization \(S_A\ltimes_\phi\mathbb Z\) would therefore fail A3. The dual-number extension above is the verified model.

## 3. Countermodel B — verified

- \(S_B=\mathbb Z[t]\) with lowest-degree order is totally and translation-invariantly ordered, and products of positive elements are positive. It has \(0<t\) and \(nt<1\) for every standard positive integer \(n\).
- The constant-term map \(\phi:S_B\to\mathbb Z\) is nonnegative on nonnegative elements: if the constant term is nonzero, it is the lowest coefficient and is positive; if it is zero, its image is zero.
- \(R_B=S_B\ltimes_\phi\mathbb Z\), with lexicographic order, satisfies A1–A4. A3 uses that \(S_B\) is a domain and \(\phi\) is nonnegative on its nonnegative cone.
- \(N_B=0\times\mathbb Z\): a nilpotent must have first coordinate zero, and \((0,a)^2=(0,0)\).
- \(I_B=\ker\phi\times\mathbb Z\), since \((s,a)\varepsilon=(0,\phi(s))\).
- \((t,0)\in I_B\setminus N_B\). Therefore \(N_B\subsetneq I_B\).
- Projection gives \(R_B/N_B\cong\mathbb Z[t]\), which is non-Archimedean because \(0<t\) and \(nt<1\) for every standard positive integer \(n\).

## 4. Countermodel C — verified

- \(S=\mathbb Z[\mathbb Q_{\geq0}]/(T^q:q\geq1)\), with lowest-exponent order, satisfies: if \(s,u>0\), then \(su>0\) or \(su=0\).
- The constant-term map \(\phi\) is positive. If \(s,u>0\) and \(su=0\), then \(\phi(s)=\phi(u)=0\), by the lowest-exponent argument.
- \(R_C=S\ltimes_\phi\mathbb Z\), with lexicographic order, satisfies A1–A4. The critical A3 case \(s,u>0\), \(su=0\) forces both constant terms to vanish, hence the second coordinate of the product is zero.
- \(\operatorname{Nil}(S)=\ker\phi\), and \(N_C=\ker\phi\times\mathbb Z\), by projection and the identity \((s,a)^j=(s^j,0)\) for \(j\geq2\) whenever \(\phi(s)=0\).
- For every standard \(m\geq1\),
  \[
  z_m=(T^{1/(2m)},0)\in N_C,
  \qquad
  z_m^m=(T^{1/2},0)\neq0.
  \]
  Hence \(N_C^m\neq0\) for every standard \(m\geq1\).
- \((s,a)\varepsilon=(0,\phi(s))\), so \(I_C=N_C\). Projection gives \(R_C/N_C\cong\mathbb Z\).
- Every element of \(R_C\) is finite. Write \(s=c+r\), with integer constant term \(c\) and remainder supported on positive exponents. Then \(|r|<1\), so \(|s|<|c|+1\) when \(c\neq0\), and \(|s|<1\) when \(c=0\). A strict bound on the first coordinate bounds every lexicographic pair regardless of its second coordinate. Thus \(R_C=(R_C)_{\mathrm{fin}}\). Countermodel C does not refute universal finiteness; Countermodel A does.

## 5. Updated status

| Claim | Status |
|---|---|
| \(I=\operatorname{Ann}_R(\varepsilon)\); \(I\) ambient, convex, radical and prime | PROVED |
| \(N\) convex and prime; \(R/N\) ordered domain | PROVED |
| \(R/I\) ordered domain | PROVED |
| A single ring can have non-nilpotent nilradical | PROVED by C |
| \(N\subsetneq I\) is possible | PROVED by B |
| Quotients need not be Archimedean | PROVED by A and B |
| Universal finiteness | FALSE by A |
| \(N=I\) always | FALSE by B |
| \(R/I\) must be a field | FALSE by C |
| Lean/Mathlib verification | PENDING |

## 6. Remaining open questions

- What additional assumptions force \(N=I\)?
- Which ordered domains can occur as \(R/N\) and \(R/I\)?
- What additional assumptions force either quotient to be Archimedean or a field?
- What further restrictions do A1–A4 impose on the prime-ideal interval \(N\subseteq I\)?

---

**Researcher and project author:** Khaled AL-MAHDY  
**Machine verification:** None claimed.  
**End of record.**
