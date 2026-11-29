# ISS — Research Addendum
## The Infinitesimal Ideal, Prime Quotients, and a Non-Nilpotent Nilradical

**Researcher and project author:** Khaled AL-MAHDY  
**Programme:** ISS — Infinite Separation System  
**Status:** Mathematical proofs and constructions for independent review  
**Formal verification:** Lean/Mathlib pending; no machine verification claimed

---

## Abstract

This addendum establishes three central results.

First, the infinitesimal set is exactly the annihilator of the distinguished element:

\[
\boxed{I=\operatorname{Ann}_R(\varepsilon).}
\]

Consequently, it is an ambient ideal. It is also convex and radical.

Second, both the nilradical and the infinitesimal ideal are prime. Thus the quotients \(R/N\) and \(R/I\) are linearly ordered integral domains.

Third, Countermodel C constructs a single ISS-ring whose nilradical consists entirely of individually nilpotent elements but is not itself nilpotent:

\[
\boxed{N_C^m\neq0\quad\text{for every standard }m\geq1.}
\]

This resolves the previously open question of whether one ISS-ring can have a non-nilpotent nilradical.

---

# 1. The infinitesimal set is an annihilator

Retain A1–A4 and the definitions of the foundational manuscript.

Recall

\[
I=\{x\in R:\forall n\in\mathbb N_{>0},\ n|x|<1\}
\]

and

\[
\operatorname{Ann}_R(\varepsilon)=\{x\in R:x\varepsilon=0\}.
\]

## Theorem 1.1 — Exact characterization

For every ISS-ring,

\[
\boxed{I=\operatorname{Ann}_R(\varepsilon).}
\]

### Proof

We prove both inclusions.

**First, \(I\subseteq\operatorname{Ann}_R(\varepsilon)\).**

Let \(x\in I\), and put \(a=|x|\). Then \(a\geq0\). Taking \(n=2\) in the definition of \(I\),

\[
2a<1.
\]

Multiplication by \(\varepsilon\geq0\), using weak multiplication monotonicity, gives

\[
2a\varepsilon\leq\varepsilon.
\]

A3 gives \(a\varepsilon\geq0\). Suppose \(a\varepsilon>0\). By A2,

\[
\varepsilon\leq a\varepsilon.
\]

Adding this inequality to itself gives

\[
2\varepsilon\leq2a\varepsilon\leq\varepsilon,
\]

contradicting \(\varepsilon>0\). Therefore \(a\varepsilon=0\), hence \(x\varepsilon=0\).

**Second, \(\operatorname{Ann}_R(\varepsilon)\subseteq I\).**

Suppose \(x\varepsilon=0\), and put \(a=|x|\). Then \(a\varepsilon=0\).

If \(x\notin I\), there is a standard \(n\geq1\) such that \(na\not<1\). Since \(na\geq0\), totality gives

\[
1\leq na.
\]

Multiplying by \(\varepsilon\geq0\),

\[
\varepsilon\leq na\varepsilon=n(a\varepsilon)=0,
\]

contradicting \(\varepsilon>0\). Thus \(x\in I\).

Combining the inclusions proves the identity. \(\square\)

## Corollary 1.2 — The infinitesimal set is an ambient ideal

The annihilator of an element in a commutative ring is an ideal. Hence

\[
\boxed{I\triangleleft R.}
\]

This settles the ambient ideal question positively. A separate proof of ideal closure only inside \(R_{\mathrm{fin}}\) is now redundant.

## Corollary 1.3 — Convexity

If \(0\leq a\leq b\) and \(b\in I\), then A3 gives \(a\varepsilon\geq0\), and weak multiplication monotonicity gives

\[
a\varepsilon\leq b\varepsilon=0.
\]

Therefore \(a\varepsilon=0\), so \(a\in I\). Since \(I\) is an additive subgroup, translation gives full convexity.

Thus \(I\) is a convex ideal.

---

# 2. Reduced ordered rings satisfying A3 are domains

## Lemma 2.1

Let \(A\) be a nontrivial commutative ring with a translation-invariant total order satisfying A3. If \(A\) is reduced, then it is an integral domain.

### Proof

Suppose nonzero \(x,y\) satisfy \(xy=0\). Put \(a=|x|\) and \(b=|y|\). Then \(a,b>0\) and \(ab=0\).

By totality, either \(a\leq b\) or \(b\leq a\). If \(a\leq b\), weak multiplication monotonicity gives

\[
a^2\leq ab=0.
\]

A3 gives \(a^2\geq0\). Thus \(a^2=0\), contradicting reducedness since \(a\neq0\). The other case gives the same contradiction for \(b\).

Therefore no nonzero zero-divisors exist. \(\square\)

---

# 3. Quotient order and prime ideals

## Lemma 3.1 — Quotient order

Let \(J\) be a convex ideal in a linearly ordered ring. Define a coset \(a+J\) to be nonnegative if it has a nonnegative representative:

\[
a+J\geq0\quad\Longleftrightarrow\quad
\exists j\in J,\ a+j\geq0.
\]

Addition closure follows by adding nonnegative representatives. Totality follows from the original total order.

For pointedness, if both \(a+J\) and \(-a+J\) are nonnegative, choose \(j_1,j_2\in J\) with

\[
a+j_1\geq0,\qquad -a+j_2\geq0.
\]

Then

\[
-j_1\leq a\leq j_2.
\]

Both endpoints belong to \(J\), so convexity gives \(a\in J\). Thus the coset is zero.

If the original ring satisfies A3, so does the quotient: choose nonnegative representatives, multiply them using A3, and use the ideal property to see that the product represents the product coset.

Therefore the quotient inherits a translation-invariant total order satisfying A3.

## Theorem 3.2 — The nilradical is prime

The nilradical \(N\) is a convex ideal by the foundational theorems. Hence \(R/N\) inherits a quotient order satisfying A3.

The quotient is reduced: if \((a+N)^m=0\), then \(a^m\in N\). Some power of \(a^m\) is therefore zero, so \(a\in N\).

By Lemma 2.1, \(R/N\) is an integral domain. Consequently,

\[
\boxed{N\text{ is prime and }R/N\text{ is an ordered domain}.}
\]

## Theorem 3.3 — The infinitesimal ideal is radical and prime

Suppose \(x^m\in I\), and put \(a=|x|\). By Theorem 1.1,

\[
a^m\varepsilon=0.
\]

If \(a\varepsilon>0\), A2 gives \(\varepsilon\leq a\varepsilon\). Multiplying successively by \(a\geq0\),

\[
\varepsilon\leq a\varepsilon\leq a^2\varepsilon
\leq\cdots\leq a^m\varepsilon=0,
\]

a contradiction. Therefore \(a\varepsilon=0\), hence \(x\varepsilon=0\) and \(x\in I\).

Thus \(I\) is radical. Since it is convex, its quotient inherits an order satisfying A3. The quotient is reduced, so Lemma 2.1 shows that it is a domain.

Therefore

\[
\boxed{I\text{ is prime and }R/I\text{ is an ordered domain}.}
\]

The general structure includes

\[
\boxed{N\subseteq I,\qquad N,I\text{ convex prime ideals}.}
\]

---

# 4. Countermodel C — One ring with a non-nilpotent nilradical

## 4.1 Truncated rational-exponent algebra

Let \(A=\mathbb Z[\mathbb Q_{\geq0}]\), the monoid algebra of the additive monoid of nonnegative rational numbers. Its monomials satisfy \(T^pT^q=T^{p+q}\).

Let \(J\) be the ideal generated by all \(T^q\) with \(q\geq1\), and define

\[
S=A/J.
\]

Every element has a unique finite form

\[
s=\sum_{q\in F}a_qT^q,
\]

where \(F\subseteq\mathbb Q\cap[0,1)\) is finite. Multiplication is

\[
T^pT^q=
\begin{cases}
T^{p+q},&p+q<1,\\
0,&p+q\geq1.
\end{cases}
\]

## 4.2 Lowest-exponent order

For nonzero \(s\), let \(\nu(s)\) be its least exponent with nonzero coefficient. Declare \(s>0\) exactly when the coefficient at \(\nu(s)\) is positive.

This is a translation-invariant total order. The positive cone is additive: if lowest exponents differ, the smaller exponent determines the sum; if they agree, positive leading coefficients add.

It is multiplicatively closed in the weak sense required by A3. If the lowest terms of two positive elements are \(aT^p\), \(bT^q\), with \(a,b>0\), then their product has positive lowest term \(abT^{p+q}\) when \(p+q<1\), and vanishes when \(p+q\geq1\).

Define the constant-term homomorphism

\[
\phi:S\to\mathbb Z.
\]

It is unital and maps nonnegative elements to nonnegative integers.

## 4.3 Critical multiplication lemma

If \(s,u>0\) and \(su=0\), then

\[
\boxed{\phi(s)=\phi(u)=0.}
\]

Indeed, if \(\phi(s)>0\), then \(s\) has lowest exponent zero. If \(bT^q\) is the lowest term of \(u\), the coefficient of the product at exponent \(q\) is \(\phi(s)b>0\). No other product term has exponent below or equal to \(q\) except this term. Thus \(su>0\), a contradiction. The same argument applies to \(u\).

## 4.4 Idealization

Let

\[
R_C=S\oplus\mathbb Z
\]

with componentwise addition and multiplication

\[
\boxed{(s,a)(u,b)=(su,\phi(s)b+\phi(u)a).}
\]

This is the idealization of the \(S\)-module \(\mathbb Z\) via \(\phi\), and is a commutative ring with identity \((1_S,0)\).

Set

\[
\varepsilon=(0,1)
\]

and order pairs lexicographically.

## 4.5 Verification of A1–A4

A1: \((0,0)<(0,1)<(1_S,0)\).

A2: if \((s,a)>0\) with \(s>0\), it exceeds \((0,1)\); if \(s=0\), then \(a\geq1\).

A3: for nonnegative \((s,a),(u,b)\), consider the following cases.

- If \(s,u>0\) and \(su>0\), the product is positive in its first coordinate.
- If \(s,u>0\) and \(su=0\), the critical lemma gives \(\phi(s)=\phi(u)=0\), so the second coordinate also vanishes.
- If \(s=0,u>0\), then \(a\geq0\) and the product is \((0,\phi(u)a)\geq0\).
- If \(s>0,u=0\), the symmetric argument applies.
- If \(s=u=0\), the product is zero.

Thus A3 holds.

A4: \(n\varepsilon=(0,n)<(1_S,0)=1\) for every standard \(n\geq1\).

Hence \(R_C\) satisfies A1–A4.

## 4.6 Nilradical

First,

\[
\boxed{\operatorname{Nil}(S)=\ker\phi.}
\]

If \(\phi(s)=0\) and \(s\neq0\), its least exponent \(q_0\) is positive. Choose standard \(m\) with \(mq_0\geq1\). Every term of \(s^m\) then vanishes. Conversely, nilpotence of \(s\) implies nilpotence of \(\phi(s)\) in \(\mathbb Z\), so \(\phi(s)=0\).

Projection onto \(S\) and the multiplication formula now give

\[
\boxed{N_C=\ker\phi\times\mathbb Z.}
\]

Indeed, if \(\phi(s)=0\), then \((s,a)^2=(s^2,0)\), and for every \(j\geq2\), \((s,a)^j=(s^j,0)\). Thus nilpotence of \(s\) implies nilpotence of \((s,a)\).

## 4.7 No finite power annihilates the nilradical

For every standard \(m\geq1\), set

\[
z_m=(T^{1/(2m)},0).
\]

Then \(z_m\in N_C\), while

\[
z_m^m=(T^{1/2},0)\neq0,
\]

because \(1/2<1\) and \(T^{1/2}\) survives in \(S\).

Consequently,

\[
\boxed{N_C^m\neq0\quad\text{for every standard }m\geq1.}
\]

This is one ring with a nilradical that is not nilpotent. Every element of the nilradical is individually nilpotent, but there is no common finite nilpotence exponent.

## 4.8 Infinitesimals and quotient

Since

\[
(s,a)\varepsilon=(0,\phi(s)),
\]

we have

\[
\operatorname{Ann}_{R_C}(\varepsilon)=\ker\phi\times\mathbb Z=N_C.
\]

Theorem 1.1 gives \(I_C=N_C\). The surjective homomorphism \((s,a)\mapsto\phi(s)\) has kernel \(N_C\), so

\[
\boxed{R_C/N_C\cong\mathbb Z.}
\]

Thus \(R_C/I_C\) is an Archimedean integral domain, but not a field.

Countermodel C also consists entirely of finite elements. Every \(s\in S\) can be written \(s=c+r\), where \(c\in\mathbb Z\) is its constant term and \(r\) has only positive exponents. The order gives \(|r|<1\), and therefore \(|s|<|c|+1\) when \(c\neq0\), while \(|s|<1\) when \(c=0\). A strict bound on the first coordinate bounds every lexicographic pair \((s,a)\), irrespective of its second coordinate. Hence \(R_C=(R_C)_{\mathrm{fin}}\).

---

# 5. Scope and limitations

This addendum establishes the infinitesimal-annihilator theorem, the prime quotient theorems, and Countermodel C.

It does **not**, by itself, verify Countermodels A and B. Those constructions are presented in the separate foundational master manuscript. The claims that \(N\subsetneq I\), that the quotients need not be Archimedean, and that universal finiteness fails depend on those models and must be reviewed separately.

No Lean/Mathlib verification is claimed.

---

**ISS — Infinite Separation System**  
**Researcher and project author:** Khaled AL-MAHDY

*We are not trying to make our theory right. We are trying to find out what is right.*
