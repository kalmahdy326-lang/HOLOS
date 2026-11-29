# ISS — Infinite Separation System
## Foundational Models, General Theorems, and Counterexamples

**Researcher and project author:** Khaled AL-MAHDY  
**Programme:** ISS — Infinite Separation System  
**Document:** Consolidated foundational master manuscript  
**Status:** Mathematical proofs and constructions presented for independent review  
**Formal verification:** Lean/Mathlib verification pending; no machine-verified theorem is claimed

> **Research principle:** We are not trying to make our theory right. We are trying to find out what is right.

---

## Abstract

This paper studies commutative rings with identity, equipped with a translation-invariant total order on their additive groups and a distinguished element satisfying four axioms A1–A4.

The general theory forces the distinguished element to be square-zero. It also establishes that the nilradical is a convex prime ideal contained in the infinitesimal set. A stronger characterization identifies the infinitesimal set exactly as the annihilator of the distinguished element. Consequently, the infinitesimal set is itself a convex radical prime ideal. Both the nilradical quotient and the infinitesimal quotient are linearly ordered integral domains.

The paper gives three levels of concrete models: M01, the integer dual numbers; M12, a higher-nilpotence model; and a general family with arbitrarily large finite nilpotence indices. It also gives three countermodels. Countermodel A contains elements that are not finite and has a non-Archimedean nilradical quotient. Countermodel B has strict inclusion between the nilradical and the infinitesimal ideal. Countermodel C is a single ISS-ring whose nilradical is not nilpotent, even though every element of that nilradical is individually nilpotent.

The mathematical claims and the supplied addendum verification record are kept distinct from Lean/Mathlib formalisation. No machine verification is claimed.

---

# 1. Foundations

## 1.1 Ordered ring structure

Let (R) be a nontrivial commutative ring with identity (1). Equip its additive group with a total order \(\leq\) satisfying translation invariance:

\[
a\leq b\implies a+c\leq b+c
\]

for all \(a,b,c\in R\).

Equivalently, \((R,+,\leq)\) is a linearly ordered abelian group.

We do not assume that multiplication by every positive element is strictly order-preserving. Instead, the multiplicative condition is imposed explicitly by A3.

The order implies \(0<1\), since A1 and \(0<\varepsilon<1\) imply \(0<1\).

## 1.2 Frozen ISS axioms

An ISS-ring is a structure \((R,\leq,\varepsilon)\) satisfying the ordered-ring assumptions and the following four axioms.

**A1 — Distinguished positive element below unity**

\[
\boxed{0<\varepsilon<1.}
\]

**A2 — Least-positive-element property**

\[
\boxed{0<x\implies\varepsilon\leq x.}
\]

Thus \(\varepsilon\) is the least strictly positive element of the ordered additive group.

**A3 — Multiplicative closure of the nonnegative cone**

\[
\boxed{x\geq0\land y\geq0\implies xy\geq0.}
\]

**A4 — Standard-natural separation**

\[
\boxed{n\varepsilon<1\quad\text{for every standard integer }n\geq1.}
\]

Here \(n\varepsilon\) means the ordinary external sum of \(n\) copies of \(\varepsilon\). A4 ranges over standard positive natural numbers.

These axioms are frozen in this manuscript. No result below silently changes them.

## 1.3 Absolute value, finite elements, infinitesimals

Define

\[
|x|=\begin{cases}x,&x\geq0,\\-x,&x<0.\end{cases}
\]

Then \(|x|\geq0\) and \(-|x|\leq x\leq|x|\).

Under A3, the standard inequalities hold:

\[
|x+y|\leq|x|+|y|,\qquad |xy|\leq|x||y|.
\]

The finite part is

\[
R_{\mathrm{fin}}=
\{x\in R:\exists m\in\mathbb N_{>0},\ |x|<m\}.
\]

The infinitesimal set is

\[
\boxed{I=\{x\in R:\forall n\in\mathbb N_{>0},\ n|x|<1\}.}
\]

An element is infinitesimal when every positive standard integer multiple of its absolute value remains strictly below unity.

## 1.4 Nilpotents and nilradical

An element \(x\in R\) is nilpotent if \(x^m=0\) for some standard integer \(m\geq1\). The nilradical is

\[
\boxed{N=\operatorname{Nil}(R)=\{x\in R:\exists m\geq1,\ x^m=0\}.}
\]

---

# 2. General order lemmas

## Lemma 2.1 — Weak multiplication monotonicity

If \(a\leq b\) and \(c\geq0\), then

\[
ac\leq bc.
\]

**Proof.** Translation invariance gives \(0\leq b-a\). By A3,

\[
0\leq(b-a)c=bc-ac.
\]

Translating by \(ac\) yields \(ac\leq bc\). Commutativity gives the corresponding right-sided statement. \(\square\)

## Lemma 2.2 — Powers preserve order

If \(0\leq a\leq b\), then for every standard integer \(m\geq1\),

\[
\boxed{0\leq a^m\leq b^m.}
\]

**Proof.** Nonnegativity follows by induction using A3. The inequality is immediate for \(m=1\). If \(a^m\leq b^m\), multiply first by \(a\geq0\), obtaining \(a^{m+1}\leq ab^m\), and then use \(a\leq b\) with multiplier \(b^m\geq0\), obtaining \(ab^m\leq b^{m+1}\). Transitivity completes the induction. \(\square\)

## Lemma 2.3 — Absolute-value product bound

For all \(x,y\in R\),

\[
|xy|\leq|x||y|.
\]

**Proof.** From \(-|x|\leq x\leq|x|\) and \(-|y|\leq y\leq|y|\), use A3 on the nonnegative quantities and split into the possible signs of \(x\) and \(y\). This gives \(-|x||y|\leq xy\leq|x||y|\), which is the asserted absolute-value bound. \(\square\)

---

# 3. General structural theorems

## Theorem 3.1 — The distinguished element is square-zero

Every ISS-ring satisfies

\[
\boxed{\varepsilon^2=0.}
\]

**Proof.** A3 gives \(\varepsilon^2\geq0\). Since \(0<\varepsilon<1\), A3 applied to \(\varepsilon\) and \(1-\varepsilon\) gives

\[
0\leq\varepsilon(1-\varepsilon)=\varepsilon-\varepsilon^2,
\]

so \(\varepsilon^2\leq\varepsilon\).

Suppose \(\varepsilon^2>0\). By A2, \(\varepsilon\leq\varepsilon^2\), hence \(\varepsilon^2=\varepsilon\). A4 with \(n=2\) gives \(2\varepsilon<1\), so \(1-2\varepsilon>0\). A3 gives

\[
0\leq\varepsilon(1-2\varepsilon)
=\varepsilon-2\varepsilon^2=-\varepsilon,
\]

contradicting \(\varepsilon>0\). Thus \(\varepsilon^2\) is not positive. Since it is nonnegative, totality implies \(\varepsilon^2=0\). \(\square\)

In particular, \(\varepsilon\in N\).

## Theorem 3.2 — The nilradical is an ideal

For any commutative ring, the nilradical is an ideal.

**Proof.** If \(a^m=0\) and \(b^n=0\), expand \((a+b)^{m+n}\) by the binomial theorem. In every term, either the exponent of \(a\) is at least \(m\), or the exponent of \(b\) is at least \(n+1\). Every term vanishes. Negatives and ring multiples of nilpotents are nilpotent as well. Thus the nilpotent elements form an ideal. \(\square\)

## Theorem 3.3 — The nilradical is convex

If \(0\leq a\leq b\) and \(b\in N\), then \(a\in N\).

**Proof.** Choose \(m\geq1\) such that \(b^m=0\). Lemma 2.2 gives

\[
0\leq a^m\leq b^m=0.
\]

Thus \(a^m=0\), so \(a\in N\). Since \(N\) is an additive subgroup, translation gives full convexity: if \(u\leq z\leq v\) with \(u,v\in N\), then \(0\leq z-u\leq v-u\in N\), so \(z-u\in N\), hence \(z\in N\). \(\square\)

## Lemma 3.4 — Quotient order by a convex ideal

Let \(J\) be a convex ideal in a linearly ordered ring. Define a quotient coset to be nonnegative when it has a nonnegative representative:

\[
a+J\geq0\quad\Longleftrightarrow\quad
\exists j\in J,\ a+j\geq0.
\]

This defines a translation-invariant total order on \(R/J\). If the original ring satisfies A3, so does the quotient.

**Proof.** The set of nonnegative cosets is closed under addition. Totality follows from totality in \(R\). To prove pointedness, suppose \(a+J\) and \(-a+J\) are nonnegative. Then for some \(j_1,j_2\in J\),

\[
-j_1\leq a\leq j_2.
\]

Convexity gives \(a\in J\), so the coset is zero. Thus the cone defines a quotient order.

For multiplicative closure, choose nonnegative representatives \(a+j_1\) and \(b+j_2\) of two nonnegative cosets. A3 gives their product nonnegative. On expansion, its difference from \(ab\) lies in \(J\), since \(J\) is an ideal. Thus the product coset is nonnegative. \(\square\)

## Theorem 3.5 — The nilradical is contained in the infinitesimal set

\[
\boxed{N\subseteq I.}
\]

**Proof.** Let \(x\in N\) and set \(a=|x|\). For some standard \(m\geq1\), \(a^m=0\). If \(a\varepsilon>0\), A2 gives \(\varepsilon\leq a\varepsilon\). Multiplying successively by \(a\geq0\) yields \(\varepsilon\leq a^m\varepsilon=0\), a contradiction. Hence \(a\varepsilon=0\), so \(x\varepsilon=0\). Theorem 3.7 below identifies this condition with membership in \(I\). \(\square\)

## Theorem 3.6 — The infinitesimal set is exactly an annihilator

\[
\boxed{I=\operatorname{Ann}_R(\varepsilon)
=\{x\in R:x\varepsilon=0\}.}
\]

**Proof.** Let \(x\in I\) and put \(a=|x|\). Taking \(n=2\) in the definition gives \(2a<1\). Multiplication by \(\varepsilon\geq0\) and Lemma 2.1 give

\[
2a\varepsilon\leq\varepsilon.
\]

A3 gives \(a\varepsilon\geq0\). If \(a\varepsilon>0\), A2 gives \(\varepsilon\leq a\varepsilon\). Adding this inequality to itself yields

\[
2\varepsilon\leq2a\varepsilon\leq\varepsilon,
\]

contradicting \(\varepsilon>0\). Therefore \(a\varepsilon=0\), and hence \(x\varepsilon=0\).

Conversely, suppose \(x\varepsilon=0\), and again put \(a=|x|\). Then \(a\varepsilon=0\). If \(x\notin I\), some standard \(n\geq1\) has \(na\not<1\). Since \(na\geq0\), totality gives \(1\leq na\). Multiplication by \(\varepsilon\geq0\) gives

\[
\varepsilon\leq na\varepsilon=n(a\varepsilon)=0,
\]

a contradiction. Thus \(x\in I\). \(\square\)

## Corollary 3.7 — The infinitesimal set is an ambient convex ideal

Because \(I=\operatorname{Ann}_R(\varepsilon)\), it is an ideal of the entire ring, not merely of the finite subring.

It is convex: if \(0\leq a\leq b\) and \(b\in I\), then A3 gives \(a\varepsilon\geq0\), while Lemma 2.1 gives \(a\varepsilon\leq b\varepsilon=0\). Thus \(a\in I\). Translation gives full convexity.

## Theorem 3.8 — The infinitesimal ideal is radical

If \(x^m\in I\), then \(x\in I\).

**Proof.** Put \(a=|x|\). Since \(x^m\in I=\operatorname{Ann}(\varepsilon)\), we have \(a^m\varepsilon=0\). Suppose \(a\varepsilon>0\). A2 gives \(\varepsilon\leq a\varepsilon\). Repeated multiplication by \(a\geq0\) gives

\[
\varepsilon\leq a\varepsilon\leq a^2\varepsilon\leq\cdots\leq a^m\varepsilon=0,
\]

a contradiction. Hence \(a\varepsilon=0\), and Theorem 3.6 gives \(x\in I\). \(\square\)

## Lemma 3.9 — Reduced linearly ordered rings satisfying A3 are domains

Let \(A\) be a nontrivial commutative ring with a translation-invariant total order satisfying A3. If \(A\) is reduced, then it is an integral domain.

**Proof.** Suppose nonzero \(x,y\) satisfy \(xy=0\). Put \(a=|x|>0\) and \(b=|y|>0\). Then \(ab=0\). By totality, either \(a\leq b\) or \(b\leq a\). If \(a\leq b\), multiplication by \(a\geq0\) gives \(a^2\leq ab=0\), while A3 gives \(a^2\geq0\). Thus \(a^2=0\), contradicting reducedness and \(a\neq0\). The other ordering gives the same contradiction for \(b\). \(\square\)

## Theorem 3.10 — Both distinguished quotients are ordered domains

\[
\boxed{R/N\text{ and }R/I\text{ are linearly ordered integral domains}.}
\]

**Proof for \(R/N\).** By Theorem 3.3, \(N\) is a convex ideal, so Lemma 3.4 gives a quotient order satisfying A3. The quotient is reduced: if \((a+N)^m=0\), then \(a^m\in N\), so some power of \(a^m\) is zero and therefore \(a\in N\). Lemma 3.9 shows that \(R/N\) is a domain. Thus \(N\) is prime.

**Proof for \(R/I\).** Theorem 3.7 gives a convex ideal and Theorem 3.8 gives radicality. Lemma 3.4 supplies the quotient order and A3. The quotient is reduced, so Lemma 3.9 shows it is a domain. Thus \(I\) is prime. \(\square\)

The general prime-ideal chain is therefore

\[
\boxed{N\subseteq I,\qquad N\text{ and }I\text{ convex prime ideals}.}
\]

---

# 4. The finite part

## Proposition 4.1 — The finite part is a subring

\[
R_{\mathrm{fin}}=
\{x:\exists m\geq1,\ |x|<m\}
\]

is a subring of \(R\).

**Proof.** It contains \(1\), since \(|1|<2\), and is closed under negatives. If \(|x|<m\) and \(|y|<n\), then

\[
|x+y|\leq|x|+|y|<m+n,
\]

and

\[
|xy|\leq|x||y|<mn.
\]

Thus it is closed under addition and multiplication. \(\square\)

The infinitesimal set is an ambient ideal by Theorem 3.6, so the former separate claim that \(I\) is an ideal of \(R_{\mathrm{fin}}\) is now an immediate corollary and is not needed as a foundational step.

---

# 5. M01 — Integer dual numbers

## 5.1 Construction

Let

\[
R_1=\mathbb Z[\varepsilon]/(\varepsilon^2).
\]

Each element has a unique form \(a+b\varepsilon\), identified with \((a,b)\in\mathbb Z^2\). Addition is componentwise and multiplication is

\[
(a,b)(c,d)=(ac,ad+bc).
\]

Order pairs lexicographically, comparing the first coordinate and then the second. Set \(1=(1,0)\) and \(\varepsilon=(0,1)\).

## 5.2 Verification of A1–A4

A1 follows from \((0,0)<(0,1)<(1,0)\).

For A2, a positive pair either has positive first coordinate, in which case it exceeds \((0,1)\), or has first coordinate zero and positive integer second coordinate, which is at least one.

For A3, take nonnegative \((a,b),(c,d)\). If both first coordinates are positive, the product has positive first coordinate \(ac\). If \(a>0,c=0\), then \(d\geq0\) and the product is \((0,ad)\geq0\). The symmetric case is identical. If both first coordinates are zero, the product is zero.

For A4, \(n\varepsilon=(0,n)<(1,0)=1\) for every standard \(n\geq1\).

Thus M01 satisfies all four axioms.

## 5.3 Nilradical, infinitesimals, and quotient

The first-coordinate projection to \(\mathbb Z\) shows that a nilpotent must have first coordinate zero. Conversely, every \((0,b)\) squares to zero. Thus

\[
N=(\varepsilon)=\{(0,b):b\in\mathbb Z\}.
\]

If a pair has nonzero first coordinate, its absolute value has first coordinate at least one and is not infinitesimal. Every pair with zero first coordinate is infinitesimal. Therefore

\[
I=N=(\varepsilon),\qquad R_1/N\cong\mathbb Z.
\]

---

# 6. M12 — A nilradical of nilpotence index three

## 6.1 Construction

Let

\[
R_3=\mathbb Z[x,\varepsilon]/(x^3,\varepsilon^2,x\varepsilon).
\]

Every element has unique normal form

\[
a+bx+cx^2+d\varepsilon,
\]

represented by \((a,b,c,d)\in\mathbb Z^4\). Multiplication is

\[
(aa',\ ab'+ba',\ ac'+bb'+ca',\ ad'+da').
\]

Order tuples lexicographically in the coordinate order \((a,b,c,d)\). The identity is \((1,0,0,0)\), and the distinguished element is \((0,0,0,1)\).

## 6.2 Verification of A1–A4

A1 and A4 are immediate from the lexicographic order.

For A2, every positive tuple has a positive first nonzero coordinate. If that coordinate is not the final \(\varepsilon\)-coordinate, the tuple exceeds \(\varepsilon\). If it is the final coordinate, its positive integer value is at least one.

For A3, let \(u=(a,b,c,d)\geq0\), \(v=(a',b',c',d')\geq0\).

- If \(a>0\) and \(a'>0\), the product has constant coordinate \(aa'>0\).
- If \(a>0\) and \(a'=0\), the second tuple is nonnegative and multiplication by the positive integer \(a\) preserves nonnegativity; the product is \((0,ab',ac',ad')\).
- The case \(a=0,a'>0\) is symmetric.
- If \(a=a'=0\), then \(b,b'\geq0\) and the product is \((0,0,bb',0)\geq0\).

Thus A3 holds.

## 6.3 Nilradical and its powers

If a tuple is nilpotent, its constant coordinate is nilpotent in \(\mathbb Z\), hence zero. Conversely, for \(u=bx+cx^2+d\varepsilon\), the defining relations give \(u^2=b^2x^2\) and \(u^3=0\). Therefore

\[
N=(x,\varepsilon)=\{(0,b,c,d):b,c,d\in\mathbb Z\}.
\]

Its square is generated by \(x^2,x\varepsilon,\varepsilon^2\), hence

\[
N^2=(x^2)\neq0,\qquad N^3=0.
\]

The infinitesimal set consists exactly of tuples with zero constant coordinate, so \(I=N\). The constant-coordinate map gives \(R_3/N\cong\mathbb Z\).

---

# 7. General family — Arbitrarily large finite nilpotence indices

For every standard integer \(k\geq2\), define

\[
R_k=\mathbb Z[x,\varepsilon]/(x^k,\varepsilon^2,x\varepsilon).
\]

Write elements uniquely as

\[
a+b_1x+\cdots+b_{k-1}x^{k-1}+d\varepsilon
\]

and order their coefficient tuples lexicographically:

\[
(a,b_1,\ldots,b_{k-1},d).
\]

The distinguished element is \(\varepsilon\).

## Theorem 7.1 — Each (R_k) is an ISS-ring

A1 and A4 follow directly from the lexicographic order. A2 follows because every positive tuple has a positive first nonzero coordinate, and the least possible positive tuple is the final-coordinate unit \(\varepsilon\).

For A3, consider two nonnegative tuples. If both constant coordinates are positive, their product has positive constant coordinate. If exactly one constant coordinate is positive, multiplication is positive integer scaling of a nonnegative tuple.

If both constant coordinates vanish, write the elements as \(f(x)+d\varepsilon\) and \(g(x)+e\varepsilon\), where \(f,g\) have zero constant term. Mixed \(\varepsilon\)-terms vanish. If either polynomial part is zero, the product is zero. Otherwise, the lowest nonzero coefficients of \(f\) and \(g\) are positive, say \(\alpha x^i\) and \(\beta x^j\). The lowest possible product coefficient is \(\alpha\beta>0\) at degree \(i+j\). If \(i+j\geq k\), the product vanishes; otherwise its lowest surviving coefficient is positive. Thus A3 holds.

Hence every \(R_k\) satisfies A1–A4.

## Theorem 7.2 — Nilradical and powers

For every \(k\geq2\),

\[
N=(x,\varepsilon).
\]

Indeed, a nilpotent has constant coefficient zero by projection to \(\mathbb Z\). Conversely, for \(u=xq+d\varepsilon\), the relations give \(u^2=x^2q^2\), and then \(u^k=x^kq^k=0\).

The powers are

\[
N^1=(x,\varepsilon),
\]

\[
N^j=(x^j)\quad(2\leq j<k),
\]

and

\[
N^k=0.
\]

For \(j\geq2\), any product involving \(\varepsilon\) and another generator vanishes; the only potentially nonzero generator product is \(x^j\). It remains nonzero for \(j<k\) in the quotient.

Thus the class has no uniform finite nilpotence bound across all ISS-rings. This family alone does not prove that a single ring has non-nilpotent nilradical; Countermodel C below does.

The constant-coordinate projection also gives \(R_k/N\cong\mathbb Z\), and the lexicographic infinitesimal test gives \(I=N\).

---

# 8. Countermodel A — Not every element is finite; a non-Archimedean quotient

## 8.1 Ordered polynomial domain

Let \(S=\mathbb Z[H]\). Declare a nonzero polynomial positive when its leading coefficient is positive.

The positive cone is closed under addition: if degrees differ, the higher-degree leading term determines the sign; if they agree, positive leading coefficients add. It is closed under multiplication because leading coefficients multiply. Thus this is a translation-invariant total order compatible with multiplication.

Every positive constant is a positive integer and is at least one. Every positive-degree polynomial with positive leading coefficient exceeds one. Therefore one is the least positive element of \(S\).

For every standard integer \(n\), \(H-n>0\), so \(H>n\).

## 8.2 Dual-number extension

Let

\[
R_A=S[\eta]/(\eta^2).
\]

Represent elements by pairs \((s,a)\in S\times S\), with

\[
(s,a)(t,b)=(st,sb+ta).
\]

Order pairs lexicographically, and set \(\varepsilon=(0,1)\).

**Verification clarification:** This construction is the dual-number extension over \(S\), so its coefficient pair is in \(S\times S\). It must not be replaced by the constant-term idealization \(S\ltimes_\phi\mathbb Z\). For the leading-coefficient order used here, the constant-term map is not positive: \(H-5>0\) but its constant term is \(-5\). That alternative idealization would not satisfy the positivity requirement needed for A3.

A1 follows from \(0<\varepsilon<1\). A2 follows because \(S\) has least positive element one. For A3, take two nonnegative pairs: if both first coordinates are positive, their product has positive first coordinate; if one first coordinate is zero, the product is a nonnegative multiple of the other nonnegative second coordinate; if both first coordinates are zero, the product is zero. A4 follows from \(n\varepsilon=(0,n)<(1,0)\).

Thus \(R_A\) is an ISS-ring.

## 8.3 Non-finite element and quotient

The element \(h=(H,0)\) is not finite, because \(H>m\) for every standard positive integer \(m\).

Projection onto \(S\) shows that the nilradical is

\[
N_A=(\eta)=\{(0,a):a\in S\}.
\]

Therefore

\[
R_A/N_A\cong\mathbb Z[H].
\]

This quotient is non-Archimedean, since \(H>n\) for every standard natural number \(n\).

Countermodel A disproves both universal finiteness and the claim that the quotient by the nilradical must be Archimedean.

---

# 9. Countermodel B — Strict inclusion between nilpotents and infinitesimals

## 9.1 Lowest-exponent order

Let \(S=\mathbb Z[t]\). A nonzero polynomial is positive when the coefficient of its lowest-degree nonzero term is positive.

The positive cone is additive: if two lowest degrees differ, the smaller degree determines the sum's sign; if the degrees agree, the positive coefficients add. It is multiplicative because the product of the lowest terms \(at^i\) and \(bt^j\), with \(a,b>0\), has lowest term \(ab t^{i+j}\). Thus \(S\) is a linearly ordered integral domain.

In this order,

\[
0<t<1/n
\]

for every standard integer \(n\geq1\), because \(1-nt\) has positive constant coefficient.

Let \(\phi:S\to\mathbb Z\) be the constant-term homomorphism. It is nonnegative on nonnegative elements of \(S\).

## 9.2 Idealization

Let

\[
R_B=S\ltimes_{\phi}\mathbb Z
\]

with multiplication

\[
(s,a)(u,b)=(su,\phi(s)b+\phi(u)a).
\]

Order pairs lexicographically and set \(\varepsilon=(0,1)\).

This is a commutative ring with identity \((1,0)\). A1 and A4 are immediate. A2 follows from the least positive integer in the second coordinate when the first coordinate is zero. For A3, if both polynomial coordinates are positive, their product is positive in the domain \(S\); if one is zero, the product's second coordinate is a product of nonnegative integers; if both are zero, the product is zero. Thus \(R_B\) is an ISS-ring.

## 9.3 Nilradical and infinitesimal set

Projection to \(S\) gives

\[
N_B=\{(0,a):a\in\mathbb Z\}.
\]

The exact infinitesimal set is

\[
I_B=\{(s,a):\phi(s)=0\}.
\]

If \(\phi(s)=0\), then the constant coefficient of \(s\) vanishes. If \(s\neq0\), its lowest nonzero exponent is positive, so \(1-n|s|\) has positive constant coefficient for every standard \(n\). The integer second coordinate does not change the lexicographic comparison when the polynomial coordinate is strictly below one. If \(s=0\), then \((0,n|a|)<(1,0)\) for every standard \(n\).

Conversely, if \(\phi(s)\neq0\), the constant coefficient of \(|s|\) is \(|\phi(s)|\geq1\). Hence the constant coefficient of \(2|s|-1\) is positive, so \(2|s|>1\). The element is not infinitesimal.

Therefore \(I_B=\ker\phi\times\mathbb Z\), and

\[
\boxed{N_B\subsetneq I_B.}
\]

The witness is \((t,0)\in I_B\setminus N_B\): every standard multiple of it is below one, but it is not nilpotent because \(t^m\neq0\) in \(\mathbb Z[t]\).

The infinitesimal set is an ambient ideal in this model, as also guaranteed generally by Theorem 3.6.

The quotient \(R_B/N_B\cong\mathbb Z[t]\) is non-Archimedean because \(nt<1\) for every standard positive integer \(n\).

---

# 10. Countermodel C — One ISS-ring with a non-nilpotent nilradical

This is the decisive countermodel for the question whether a single ISS-ring can have a nilradical that is not nilpotent.

## 10.1 Truncated rational-exponent monoid algebra

Let \(A=\mathbb Z[\mathbb Q_{\geq0}]\) be the monoid algebra of the additive monoid of nonnegative rational numbers. Its monomials satisfy \(T^pT^q=T^{p+q}\).

Let \(J\) be the ideal generated by all \(T^q\) with \(q\geq1\), and set

\[
S=A/J.
\]

Every element of \(S\) has a unique finite normal form

\[
s=\sum_{q\in F}a_qT^q,
\]

where \(F\) is a finite subset of \(\mathbb Q\cap[0,1)\). Multiplication is truncated:

\[
T^pT^q=
\begin{cases}
T^{p+q},&p+q<1,\\
0,&p+q\geq1.
\end{cases}
\]

## 10.2 Lowest-exponent order

For nonzero \(s\in S\), let \(\nu(s)\) be the least exponent with nonzero coefficient. Declare \(s>0\) precisely when the coefficient at \(\nu(s)\) is positive.

This defines a translation-invariant total order. For addition, unequal lowest exponents leave the lower positive coefficient unchanged; equal lowest exponents have positive coefficients that add. For multiplication, if the lowest terms are \(aT^p\) and \(bT^q\) with \(a,b>0\), then either the product has positive lowest term \(abT^{p+q}\) when \(p+q<1\), or all terms vanish when \(p+q\geq1\). Thus the nonnegative cone is multiplicatively closed.

Define the unital homomorphism

\[
\phi:S\to\mathbb Z
\]

by taking the coefficient of \(T^0\). If \(s\geq0\), then \(\phi(s)\geq0\).

## 10.3 Critical multiplication lemma

**Lemma 10.1.** If \(s,u>0\) in \(S\) and \(su=0\), then \(\phi(s)=\phi(u)=0\).

**Proof.** Suppose \(\phi(s)>0\). Then the lowest exponent of \(s\) is zero. Let the lowest term of \(u\) be \(bT^q\), with \(b>0\). The coefficient of the product at its lowest possible exponent \(q\) is \(\phi(s)b>0\); no other term can cancel it because every exponent in \(s\) is nonnegative and every exponent in \(u\) is at least \(q\). Hence \(su>0\), a contradiction. Thus \(\phi(s)=0\). By symmetry, \(\phi(u)=0\). \(\square\)

## 10.4 The idealization ISS-ring

Set

\[
R_C=S\oplus\mathbb Z
\]

with componentwise addition and multiplication

\[
\boxed{(s,a)(u,b)=(su,\phi(s)b+\phi(u)a).}
\]

This is the idealization of the \(S\)-module \(\mathbb Z\) induced by \(\phi\). Its identity is \((1_S,0)\). Set

\[
\varepsilon=(0,1).
\]

Order \(R_C\) lexicographically, comparing the \(S\)-coordinate first and the integer coordinate second.

## 10.5 Verification of A1–A4

A1: \((0,0)<(0,1)<(1_S,0)\).

A2: if \((s,a)>0\) and \(s>0\), then it exceeds \((0,1)\); if \(s=0\), then \(a>0\) and hence \(a\geq1\).

A3: take nonnegative \((s,a),(u,b)\).

- If \(s,u>0\) and \(su>0\), the product is positive in its first coordinate.
- If \(s,u>0\) and \(su=0\), Lemma 10.1 gives \(\phi(s)=\phi(u)=0\), so the second coordinate also vanishes. The product is zero.
- If \(s=0,u>0\), then \(a\geq0\) and the product is \((0,\phi(u)a)\geq0\).
- If \(s>0,u=0\), the symmetric argument applies.
- If \(s=u=0\), the product is zero.

Thus A3 holds.

A4: for every standard \(n\geq1\),

\[
n\varepsilon=(0,n)<(1_S,0)=1.
\]

Therefore \(R_C\) satisfies all four ISS axioms.

## 10.6 Nilradical of (S)

\[
\boxed{\operatorname{Nil}(S)=\ker\phi.}
\]

If \(\phi(s)=0\) and \(s\neq0\), its least exponent \(q_0\) is positive. Choose a standard \(m\) such that \(mq_0\geq1\). Every monomial in \(s^m\) then has exponent at least one and vanishes in \(S\). Conversely, if \(s\) is nilpotent, applying \(\phi\) shows that \(\phi(s)\) is nilpotent in \(\mathbb Z\), hence zero.

## 10.7 Nilradical of (R_C)

\[
\boxed{N_C=\ker\phi\times\mathbb Z.}
\]

If \((s,a)\) is nilpotent, its first coordinate is nilpotent in \(S\), so \(\phi(s)=0\). Conversely, if \(\phi(s)=0\), then

\[
(s,a)^2=(s^2,0),
\]

and for every \(j\geq2\),

\[
(s,a)^j=(s^j,0).
\]

Since \(s\) is nilpotent, so is \((s,a)\).

## 10.8 The nilradical is not nilpotent

For every standard integer \(m\geq1\), define

\[
z_m=(T^{1/(2m)},0).
\]

Since \(\phi(T^{1/(2m)})=0\), we have \(z_m\in N_C\). But

\[
z_m^m=(T^{1/2},0)\neq0,
\]

because \(1/2<1\) and \(T^{1/2}\) survives in the truncated algebra.

Thus

\[
\boxed{N_C^m\neq0\quad\text{for every standard }m\geq1.}
\]

This is one ring, not merely a family of rings with growing finite nilpotence indices. Every element of \(N_C\) is individually nilpotent, but no common finite exponent annihilates the ideal.

## 10.9 Infinitesimals and quotient

Since

\[
(s,a)\varepsilon=(0,\phi(s)),
\]

we have

\[
\operatorname{Ann}_{R_C}(\varepsilon)=\ker\phi\times\mathbb Z=N_C.
\]

By Theorem 3.6,

\[
\boxed{I_C=N_C.}
\]

The surjective homomorphism \((s,a)\mapsto\phi(s)\) has kernel \(N_C\), so

\[
\boxed{R_C/N_C\cong\mathbb Z.}
\]

Thus equality \(N=I\) does not imply nilpotence of the nilradical. Also, the quotient by \(I\) need not be a field.

## 10.10 Finiteness in Countermodel C

Countermodel C does not refute universal finiteness.

Write \(s=c+r\), where \(c=\phi(s)\in\mathbb Z\) and \(r\) has only positive exponents. If \(r\neq0\), then \(|r|<1\), because \(1-|r|\) has positive constant coefficient. The same bound is immediate for \(r=0\).

If \(c\neq0\), the sign of \(s\) is determined by its constant coefficient, so \(|s|<|c|+1\). If \(c=0\), then \(|s|<1\). Thus every first coordinate is bounded by a standard integer. In the lexicographic extension, a strict bound on the first coordinate bounds \((s,a)\) regardless of its second coordinate. Hence every element of \(R_C\) is finite:

\[
R_C=(R_C)_{\mathrm{fin}}.
\]

Countermodel A, not Countermodel C, supplies the counterexample to universal finiteness.

---

# 11. Consolidated results and claim register

## 11.1 General theorems

1. \(\varepsilon^2=0\).
2. \(N\) is an ideal and is convex.
3. \(N\subseteq I\).
4. \(I=\operatorname{Ann}_R(\varepsilon)\).
5. \(I\) is an ambient convex radical ideal.
6. \(N\) and \(I\) are prime.
7. \(R/N\) and \(R/I\) are linearly ordered integral domains.
8. \(R_{\mathrm{fin}}\) is a subring.

## 11.2 Model-specific results

| Model | Nilradical | Infinitesimals | Quotient |
|---|---|---|---|
| M01 | \((\varepsilon)\), square-zero | \(I=N\) | \(\mathbb Z\) |
| M12 | \((x,\varepsilon)\), index three | \(I=N\) | \(\mathbb Z\) |
| \(R_k\) | \((x,\varepsilon)\), index \(k\) | \(I=N\) | \(\mathbb Z\) |
| Countermodel A | \((\eta)\) | \(I=N\) | \(\mathbb Z[H]\), non-Archimedean |
| Countermodel B | \(\{(0,a)\}\) | \(\ker\phi\times\mathbb Z\), strictly larger | \(\mathbb Z[t]\), non-Archimedean |
| Countermodel C | \(\ker\phi\times\mathbb Z\), not nilpotent | \(I=N\) | \(\mathbb Z\) |

## 11.3 Settled negative results

- Not every element of an ISS-ring must be finite (Countermodel A).
- The equality \(N=I\) is not forced (Countermodel B).
- The nilradical of a single ISS-ring need not be nilpotent (Countermodel C).
- Quotients by \(N\) need not be Archimedean (Countermodels A and B).
- The quotient by \(I\) need not be a field (Countermodel C gives \(\mathbb Z\)).

## 11.4 Remaining research questions

1. What necessary and sufficient conditions characterize \(N=I\)?
2. Which linearly ordered integral domains can occur as \(R/N\)?
3. Which linearly ordered integral domains can occur as \(R/I\)?
4. What additional hypotheses force either quotient to be Archimedean?
5. What additional hypotheses force either quotient to be a field?
6. What further restrictions do A1–A4 impose on the interval of prime ideals between \(N\) and \(I\)?
7. What additional constraints govern the finite subring and its relation to the two prime ideals?

The former open questions whether \(I\) is an ambient ideal and whether one ISS-ring can have non-nilpotent nilradical are settled by Theorems 3.6–3.8 and Countermodel C, respectively.

---

# 12. Formal verification status

This manuscript contains mathematical proofs and explicit constructions for independent review. It does not claim machine verification.

The Lean/Mathlib formalisation remains unfinished and uncompiled. The formalisation must use pinned Lean and Mathlib versions, complete all ring/order instances and theorem proofs, remove every unresolved placeholder or temporary axiom, and pass a full project build before any theorem is labelled machine-verified.

The addendum verification record is stored separately at:

- [ISS Addendum Verification v1.0](verification/ISS_Addendum_Verification_v1.0.md)

That record verifies the addendum claims and Countermodel C at the mathematical proof level. It explicitly does not claim Lean verification and does not itself independently verify Countermodels A and B. Their complete constructions and proofs are included in this manuscript for separate review.

---

**ISS — Infinite Separation System**  
**Researcher and project author:** Khaled AL-MAHDY

*We are not trying to make our theory right. We are trying to find out what is right.*
