# ISS Addendum Verification v1.0

**Status:** Independent mathematical verification of the addendum claims.  
**Lean/Mathlib status:** No Lean verification is claimed.

## Verdict

- Theorem 1.1: \(I=\operatorname{Ann}_R(\varepsilon)\) — **PROVED**.
- Corollary 1.2: \(I\) is an ambient ideal — **PROVED**.
- Lemma 2.1: reduced ordered rings satisfying A3 are domains — **PROVED**.
- Theorem 2.2: \(N\) is prime and \(R/N\) is an ordered domain — **PROVED**.
- Theorem 2.3: \(I\) is radical and prime and \(R/I\) is an ordered domain — **PROVED**.
- Countermodel C: a single ISS-ring with \(N^m\neq0\) for every standard \(m\geq1\) — **PROVED**.

References to Countermodel A, Countermodel B, and M01 are not verified in this addendum record.

- Strictness \(N\subsetneq I\) remains **UNVERIFIED IN THIS RECORD** until Countermodel B is separately reviewed.
- Non-Archimedean quotient claims remain **UNVERIFIED IN THIS RECORD** until Countermodel A and/or B is separately reviewed.
- Countermodel C itself gives \(R_C/I_C\cong\mathbb Z\), so it proves that \(R/I\) need not be a field without relying on M01.

## 1. The identity \(I=\operatorname{Ann}_R(\varepsilon)\)

### First inclusion: \(I\subseteq\operatorname{Ann}_R(\varepsilon)\)

Let \(x\in I\), and set \(a=|x|\geq0\). By the definition of \(I\) with \(n=2\),

\[
2a<1.
\]

Multiplying by \(\varepsilon\geq0\) using weak multiplication monotonicity gives

\[
2a\varepsilon\leq\varepsilon.
\]

A3 gives \(a\varepsilon\geq0\). Suppose \(a\varepsilon>0\). By A2,

\[
\varepsilon\leq a\varepsilon.
\]

Adding the inequality to itself,

\[
2\varepsilon\leq2a\varepsilon\leq\varepsilon.
\]

But \(\varepsilon>0\) implies \(2\varepsilon>\varepsilon\), a contradiction. Thus \(a\varepsilon=0\), and so \(x\varepsilon=0\).

### Second inclusion: \(\operatorname{Ann}_R(\varepsilon)\subseteq I\)

Let \(x\varepsilon=0\), and set \(a=|x|\). Then \(a\varepsilon=0\).

Suppose \(x\notin I\). There exists a standard \(n\geq1\) such that \(na\not<1\). Since \(na\geq0\), totality gives

\[
1\leq na.
\]

Multiplying by \(\varepsilon\geq0\),

\[
\varepsilon\leq na\varepsilon=n(a\varepsilon)=0,
\]

where the equality follows from distributivity of external finite sums. This contradicts \(\varepsilon>0\). Hence \(x\in I\).

### Consequence

In a commutative ring, \(\operatorname{Ann}_R(\varepsilon)\) is an ideal: it is closed under addition, additive inverses, and multiplication by arbitrary ring elements. Therefore \(I\) is an ambient ideal of \(R\).

The earlier proof that \(I\) is an ideal of \(R_{\mathrm{fin}}\) is redundant but remains correct.

### Full convexity

The addendum's order argument first proves the zero-based form: if \(0\leq a\leq b\) and \(b\in I\), then \(a\in I\).

For full convexity, suppose \(a\leq b\leq c\) with \(a,c\in I\). Since \(I\) is an additive subgroup, \(c-a\in I\). Now

\[
0\leq b-a\leq c-a.
\]

The zero-based result gives \(b-a\in I\), hence \(b\in I\). The same translation argument supplies full convexity of \(N\) from its zero-based convexity result.

## 2. Reduced ordered rings satisfying A3 are domains

Let \(A\) be a nontrivial commutative ring with a translation-invariant total order satisfying A3. Suppose \(A\) is reduced.

If nonzero \(x,y\) satisfy \(xy=0\), put \(a=|x|\), \(b=|y|\). Then \(a,b>0\) and \(ab=0\). By totality, \(a\leq b\) or \(b\leq a\).

If \(a\leq b\), multiplication by \(a\geq0\) gives

\[
a^2\leq ab=0.
\]

A3 gives \(a^2\geq0\), so \(a^2=0\), contradicting reducedness since \(a\neq0\). The other case gives \(b^2=0\). Thus no nonzero zero-divisors exist.

## 3. Quotients

### Quotient order made explicit

Let \(J\) be a convex ideal and define

\[
a+J\geq0
\quad\Longleftrightarrow\quad
\exists j\in J,\ a+j\geq0.
\]

- **Addition:** if \(a+j_1\geq0\) and \(b+j_2\geq0\), then \((a+b)+(j_1+j_2)\geq0\).
- **Multiplication:** if those representatives are nonnegative, A3 gives \((a+j_1)(b+j_2)\geq0\). Expanding, the difference from \(ab\) is in \(J\), since \(J\) is an ideal. So the product coset is nonnegative.
- **Totality:** for each \(a\), either \(a\geq0\) or \(-a>0\).
- **Pointedness:** if \(a+j_1\geq0\) and \(-a+j_2\geq0\) for \(j_1,j_2\in J\), then \(-j_1\leq a\leq j_2\). Convexity gives \(a\in J\), so its coset is zero.

Thus the quotient inherits a total translation-invariant order satisfying A3.

### The nilradical is prime

The quotient \(R/N\) is reduced: if \((a+N)^m=0\), then \(a^m\in N\), so \((a^m)^k=0\) for some \(k\), hence \(a\in N\).

Since \(N\) is convex, the quotient order above applies. Lemma 2.1 then shows that \(R/N\) is an integral domain. Hence \(N\) is prime.

### The infinitesimal ideal is radical and prime

Suppose \(x^m\in I\). Then \(x^m\varepsilon=0\). Put \(a=|x|\), so \(a^m\varepsilon=0\).

Suppose \(a\varepsilon>0\). By A2,

\[
\varepsilon\leq a\varepsilon.
\]

Multiplying successively by \(a\geq0\),

\[
\varepsilon\leq a\varepsilon\leq a^2\varepsilon
\leq\cdots\leq a^m\varepsilon=0,
\]

a contradiction. Thus \(a\varepsilon=0\), hence \(x\varepsilon=0\), and Theorem 1.1 gives \(x\in I\).

Therefore \(I\) is radical. The quotient order and Lemma 2.1 show that \(R/I\) is a domain. Hence \(I\) is prime.

## 4. Countermodel C — verification

### The ring \(S\)

Let

\[
A=\mathbb Z[\mathbb Q_{\geq0}],\qquad
J=(T^q:q\geq1),\qquad S=A/J.
\]

Every element has a unique finite normal form with rational exponents in \([0,1)\). Multiplication is truncated: \(T^pT^q=T^{p+q}\) when \(p+q<1\), and zero otherwise.

### Order on \(S\)

For nonzero \(s\), let \(\nu(s)\) be its least exponent. Declare \(s>0\) iff the coefficient at \(\nu(s)\) is positive. This is total and translation-invariant.

For addition, if lowest exponents differ, the smaller exponent determines the sum's sign; if they agree, positive coefficients add.

For multiplication, if lowest terms are \(aT^p\), \(bT^q\) with \(a,b>0\), then if \(p+q<1\), the product has lowest term \(abT^{p+q}\), with no lower term that could cancel it. If \(p+q\geq1\), every product term has exponent at least one and vanishes. Hence positive products are positive or zero, and the nonnegative cone is multiplicatively closed.

### The map \(\phi\)

The map \(\phi:S\to\mathbb Z\) taking the coefficient of \(T^0\) is a unital ring homomorphism: for nonnegative exponents, only \(0+0=0\) contributes to the constant term.

If \(s\geq0\), then \(\phi(s)\geq0\). If its constant coefficient is nonzero, that coefficient is the lowest coefficient and is positive; if it is zero, its image is zero.

### Critical lemma

If \(s,u>0\) and \(su=0\), then \(\phi(s)=\phi(u)=0\).

If \(\phi(s)>0\), then \(s\) has lowest exponent zero. If \(bT^q\) is the lowest term of \(u\), the product coefficient at exponent \(q\) is \(\phi(s)b>0\), and no other term can cancel it. Thus \(su>0\), contradiction. So \(\phi(s)=0\); symmetry gives \(\phi(u)=0\).

### Idealization \(R_C\)

Let

\[
R_C=S\oplus\mathbb Z,
\qquad
(s,a)(u,b)=(su,\phi(s)b+\phi(u)a).
\]

This is the idealization of the \(S\)-module \(\mathbb Z\) via \(\phi\), hence a commutative ring with identity \((1_S,0)\). Let \(\varepsilon=(0,1)\), and order pairs lexicographically.

A1: \((0,0)<(0,1)<(1_S,0)\).

A2: if \((s,a)>0\) and \(s>0\), it exceeds \((0,1)\); if \(s=0\), then \(a\geq1\).

A3: there are four cases according to whether each first coordinate is zero or positive. If both are positive and \(su>0\), the product is positive. If both are positive but \(su=0\), the critical lemma forces both constant terms \(\phi(s),\phi(u)\) to vanish, so the product's second coordinate also vanishes. If exactly one first coordinate is zero, the product's second coordinate is a product of nonnegative quantities because \(\phi\) is nonnegative on the positive cone. If both are zero, the product is zero.

A4: \(n\varepsilon=(0,n)<(1_S,0)\) for every standard \(n\geq1\).

Thus A1–A4 hold.

### Nilradical of \(S\)

\[
\operatorname{Nil}(S)=\ker\phi.
\]

If \(s\in\ker\phi\) is nonzero, its least exponent \(q_0\) is positive. Choose standard \(m\) with \(mq_0\geq1\); every monomial of \(s^m\) vanishes. Conversely, if \(s\) is nilpotent, \(\phi(s)\) is nilpotent in \(\mathbb Z\), hence zero.

### Nilradical of \(R_C\)

\[
N_C=\ker\phi\times\mathbb Z.
\]

A nilpotent in \(R_C\) has nilpotent first coordinate, so that coordinate lies in \(\ker\phi\). Conversely, if \(\phi(s)=0\), then \((s,a)^2=(s^2,0)\) and for \(j\geq2\), \((s,a)^j=(s^j,0)\). Nilpotence of \(s\) gives nilpotence of \((s,a)\).

### No finite power annihilates \(N_C\)

For every standard \(m\geq1\), let

\[
z_m=(T^{1/(2m)},0)\in N_C.
\]

Then

\[
z_m^m=(T^{1/2},0)\neq0
\]

because \(1/2<1\). Thus \(N_C^m\neq0\) for every standard \(m\).

### Infinitesimals and quotient

Since

\[
(s,a)\varepsilon=(0,\phi(s)),
\]

we have

\[
\operatorname{Ann}_{R_C}(\varepsilon)=\ker\phi\times\mathbb Z=N_C.
\]

By Theorem 1.1, \(I_C=N_C\). The map \(\pi(s,a)=\phi(s)\) is a surjective ring homomorphism with kernel \(N_C\), so

\[
R_C/N_C\cong\mathbb Z.
\]

Hence \(R_C/I_C\cong\mathbb Z\), an Archimedean integral domain which is not a field.

### Finiteness scope note

Countermodel C does not disprove universal finiteness. Each \(s\in S\) has form \(c+r\), with integer constant term \(c\) and remainder supported on positive exponents. The lowest-exponent order gives \(|r|<1\), so \(|s|<|c|+1\) when \(c\neq0\), and \(|s|<1\) when \(c=0\). A strict bound on the first coordinate bounds every lexicographic pair, regardless of the second coordinate. Thus every element of \(R_C\) is finite.

## 5. Updated claim-status register

| Claim | Status in this addendum verification |
|---|---|
| \(\varepsilon^2=0\) | PROVED in foundational theory |
| \(N\) is a convex ideal | PROVED in foundational theory |
| \(N\subseteq I\) | PROVED |
| \(I=\operatorname{Ann}_R(\varepsilon)\) | PROVED |
| \(I\) is an ambient ideal | PROVED |
| \(I\) is convex and radical | PROVED |
| \(N\) is prime; \(R/N\) is an ordered domain | PROVED |
| \(I\) is prime; \(R/I\) is an ordered domain | PROVED |
| \(N=I\) must always hold | Not assessed here; requires Countermodel B |
| \(N\) must be nilpotent in every ISS-ring | FALSE, by Countermodel C |
| \(R/N\) must be Archimedean | Not assessed here; requires Countermodel A/B |
| \(R/I\) must be a field | FALSE, Countermodel C gives \(\mathbb Z\) |
| Every element is finite, i.e. \(R=R_{\mathrm{fin}}\) | Not assessed here; Countermodel C itself is finite |

## 6. What remains outside this verification record

- Countermodel A and Countermodel B must be supplied and reviewed separately if their claims are to be marked verified in a review register.
- The claim that every ISS-ring is finite is false in the consolidated manuscript because of Countermodel A; Countermodel C itself does not settle that question.
- Lean/Mathlib targets are separate and are not claimed verified: formalise \(I=\operatorname{Ann}(\varepsilon)\), radicality and convexity of \(I\), the reduced ordered ring lemma, quotient orders/domains, the definition and order on \(S\), idealization, A1–A4 for \(R_C\), the nilradical calculation, and \(N_C^m\neq0\).

---

**Verification record owner:** ISS — Infinite Separation System  
**Researcher and project author:** Khaled AL-MAHDY  
**Machine verification:** None claimed.
