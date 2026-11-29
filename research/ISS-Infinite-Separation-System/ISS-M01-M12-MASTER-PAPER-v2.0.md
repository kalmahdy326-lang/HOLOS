# ISS — M01–M12
## Foundational Models, Infinitesimals, and Countermodels

**Version:** 2.0  
**Programme:** ISS — Infinite Separation System  
**Researcher and project author:** Khaled AL-MAHDY  
**Status:** Mathematical manuscript for independent review  
**Formal verification:** Lean/Mathlib pending; no machine-verified theorem is claimed

> **Research principle:** We are not trying to make our theory right. We are trying to find out what is right.

---

## Abstract

This paper develops the core ISS theory from four frozen axioms on a commutative ring whose additive group is linearly ordered. It presents the M01 integer-dual-number model, the M12 higher-nilpotence model, and two countermodels that settle the first three structural questions concerning finiteness, the ambient ideal property of infinitesimals, and equality between infinitesimals and nilpotents.

The central general identity is

\[
\boxed{I=\operatorname{Ann}_R(\varepsilon).}
\]

It follows that the infinitesimal set is an ambient ideal of the entire ring, not merely an ideal of the finite subring. Further consequences include convexity and radicality of the infinitesimal ideal, convexity and primality of the nilradical, the inclusion \(N\subseteq I\), and ordered-domain structures on both quotients \(R/N\) and \(R/I\).

The M12 verification is expanded into a complete coordinate-by-coordinate proof of A3. Countermodel A shows that not every element of an ISS-ring need be finite. Countermodel B shows that the nilradical can be strictly smaller than the infinitesimal ideal.

One scope clarification is necessary concerning the fourth question. The M01–M12 and A/B model collection in this paper does not itself construct a non-nilpotent nilradical. However, the programme-wide question has already been answered affirmatively by Countermodel C in the separate ISS research addendum: a single ISS-ring can have \(N^m\neq0\) for every standard \(m\geq1\). That result is cross-referenced rather than silently omitted.

No Lean/Mathlib verification is claimed.

---

# 1. Foundations

## 1.1 Ordered ring structure

Let \(R\) be a nontrivial commutative ring with identity \(1\). Equip its additive group with a total order \(\leq\) satisfying translation invariance:

\[
a\leq b\implies a+c\leq b+c
\]

for all \(a,b,c\in R\).

Thus \((R,+,\leq)\) is a linearly ordered abelian group. The ring is nontrivial, and the order is compatible with addition. We do **not** assume strict monotonicity of multiplication by positive elements. We impose only the multiplicative positivity condition A3 below.

The notation \(n x\), for a standard natural number \(n\), means the external \(n\)-fold sum of \(x\).

## 1.2 The frozen ISS axioms

An ISS-ring is a structure \((R,\leq,\varepsilon)\) satisfying the ordered-ring assumptions and the following axioms.

**A1 — Distinguished positive element below unity**

\[
\boxed{0<\varepsilon<1.}
\]

**A2 — Least-positive-element property**

\[
\boxed{0<x\implies\varepsilon\leq x.}
\]

Thus \(\varepsilon\) is the least strictly positive element of the additive order.

**A3 — Multiplicative closure of the nonnegative cone**

\[
\boxed{x\geq0\ \land\ y\geq0\implies xy\geq0.}
\]

A3 asserts nonnegativity, not strict positivity. A product of positive elements may be zero.

**A4 — Standard-natural separation**

\[
\boxed{n\varepsilon<1\quad\text{for every standard integer }n\geq1.}
\]

These four axioms are fixed throughout this paper.

## 1.3 Absolute value, finite elements, and infinitesimals

Define

\[
|x|=
\begin{cases}
x,&x\geq0,\\
-x,&x<0.
\end{cases}
\]

Then

\[
|x|\geq0,\qquad -|x|\leq x\leq|x|.
\]

Define the finite part by

\[
R_{\mathrm{fin}}
=
\{x\in R:\exists m\in\mathbb N_{>0},\ |x|<m\}.
\]

Define the infinitesimal set by

\[
\boxed{
I=
\{x\in R:\forall n\in\mathbb N_{>0},\ n|x|<1\}.
}
\]

An element is infinitesimal if every positive standard integer multiple of its absolute value remains strictly below \(1\).

Define the nilradical by

\[
\boxed{
N=\operatorname{Nil}(R)
=
\{x\in R:\exists m\in\mathbb N_{>0},\ x^m=0\}.
}
\]

---

# 2. Order lemmas used throughout

## Lemma 2.1 — Weak multiplication monotonicity

If \(a\leq b\) and \(c\geq0\), then

\[
\boxed{ac\leq bc.}
\]

### Proof

Translation invariance gives \(0\leq b-a\). By A3,

\[
0\leq(b-a)c=bc-ac.
\]

Translating by \(ac\) yields \(ac\leq bc\). Commutativity gives the corresponding result for multiplication on the other side. \(\square\)

## Lemma 2.2 — Nonnegative powers

If \(a\geq0\), then \(a^m\geq0\) for every standard integer \(m\geq1\).

### Proof

For \(m=1\) this is the hypothesis. If \(a^m\geq0\), then A3 applied to \(a^m\) and \(a\) gives \(a^{m+1}\geq0\). Induction proves the result. \(\square\)

## Lemma 2.3 — Power monotonicity

If

\[
0\leq a\leq b,
\]

then for every standard integer \(m\geq1\),

\[
\boxed{0\leq a^m\leq b^m.}
\]

### Proof

Nonnegativity follows from Lemma 2.2. The inequality is immediate for \(m=1\).

Suppose \(a^m\leq b^m\). Multiplying this inequality by \(a\geq0\), using Lemma 2.1, gives

\[
a^{m+1}\leq ab^m.
\]

Since \(a\leq b\) and \(b^m\geq0\), another application of Lemma 2.1 gives

\[
ab^m\leq b^{m+1}.
\]

By transitivity, \(a^{m+1}\leq b^{m+1}\). Induction proves the result. \(\square\)

## Lemma 2.4 — Absolute-value inequalities

For all \(x,y\in R\),

\[
|x+y|\leq |x|+|y|
\]

and

\[
|xy|\leq |x||y|.
\]

### Proof

The additive inequality follows from

\[
-|x|\leq x\leq|x|,
\qquad
-|y|\leq y\leq|y|,
\]

by adding the inequalities and using the definition of absolute value.

For the product inequality, split according to the signs of \(x\) and \(y\). Since each of \(x\) and \(y\) equals either its absolute value or the negative of its absolute value, the product \(xy\) equals either \(|x||y|\) or \(-|x||y|\). The quantity \(|x||y|\) is nonnegative by A3. Hence

\[
-|x||y|\leq xy\leq |x||y|,
\]

which is equivalent to the claimed inequality. \(\square\)

## Lemma 2.5 — Absolute values commute with powers

For every \(x\in R\) and standard \(m\geq1\),

\[
\boxed{|x^m|=|x|^m.}
\]

### Proof

If \(x\geq0\), then \(|x|=x\), and the identity is immediate. If \(x<0\), then \(|x|=-x\). Depending on the parity of \(m\), \(x^m\) is either nonnegative or negative, and its absolute value is \((-x)^m\). Thus the identity holds in both sign cases. \(\square\)

---

# 3. The distinguished element is square-zero

## Theorem 3.1 — Square-zero theorem

Every ISS-ring satisfies

\[
\boxed{\varepsilon^2=0.}
\]

### Proof

By A1, \(\varepsilon>0\). A3 therefore gives

\[
0\leq\varepsilon^2.
\tag{3.1}
\]

Since \(\varepsilon<1\), translation invariance gives \(0<1-\varepsilon\). Applying A3 to \(\varepsilon\) and \(1-\varepsilon\),

\[
0\leq\varepsilon(1-\varepsilon)
=\varepsilon-\varepsilon^2.
\]

Hence

\[
\varepsilon^2\leq\varepsilon.
\tag{3.2}
\]

Suppose, for contradiction, that \(\varepsilon^2>0\). By A2,

\[
\varepsilon\leq\varepsilon^2.
\]

Together with (3.2), antisymmetry gives

\[
\varepsilon^2=\varepsilon.
\tag{3.3}
\]

A4 with \(n=2\) gives \(2\varepsilon<1\), so \(1-2\varepsilon>0\). A3 now gives

\[
0\leq\varepsilon(1-2\varepsilon)
=\varepsilon-2\varepsilon^2.
\]

Using (3.3),

\[
0\leq\varepsilon-2\varepsilon=-\varepsilon,
\]

contradicting A1, which gives \(-\varepsilon<0\).

Therefore \(\varepsilon^2\) is not strictly positive. By (3.1) it is nonnegative, so totality implies

\[
\boxed{\varepsilon^2=0.}
\]

\(\square\)

In particular, \(\varepsilon\) is nilpotent and belongs to \(N\).

---

# 4. The infinitesimal set is an ambient ideal

This section strengthens the earlier finite-subring statement. The crucial identity is that the infinitesimal set is exactly the annihilator of \(\varepsilon\).

## Theorem 4.1 — Infinitesimals annihilate the distinguished element

For every \(r\in I\),

\[
\boxed{\varepsilon r=0.}
\]

### Proof

Let \(r\in I\), and put \(a=|r|\). Then \(a\geq0\). Taking \(n=2\) in the definition of \(I\),

\[
2a<1.
\]

By Lemma 2.1, multiplication by \(\varepsilon\geq0\) gives

\[
2a\varepsilon\leq\varepsilon.
\tag{4.1}
\]

A3 gives

\[
a\varepsilon\geq0.
\tag{4.2}
\]

Suppose \(a\varepsilon>0\). By A2,

\[
\varepsilon\leq a\varepsilon.
\]

Adding this inequality to itself,

\[
2\varepsilon\leq2a\varepsilon.
\]

Combining with (4.1),

\[
2\varepsilon\leq\varepsilon,
\]

which contradicts \(\varepsilon>0\), since \(2\varepsilon=\varepsilon+\varepsilon>\varepsilon\).

Therefore \(a\varepsilon=0\). Since \(r\) is either \(a\) or \(-a\), it follows that \(r\varepsilon=0\). \(\square\)

## Theorem 4.2 — Exact characterization of infinitesimals

For every ISS-ring,

\[
\boxed{
I=\operatorname{Ann}_R(\varepsilon)
=
\{r\in R:r\varepsilon=0\}.
}
\]

### Proof

The inclusion \(I\subseteq\operatorname{Ann}_R(\varepsilon)\) is Theorem 4.1.

For the reverse inclusion, suppose \(r\varepsilon=0\), and put \(a=|r|\). Then \(a\varepsilon=0\).

Suppose \(r\notin I\). By the definition of \(I\), there is a standard integer \(n\geq1\) such that

\[
na\not<1.
\]

Since \(na\geq0\) and the order is total,

\[
1\leq na.
\]

Multiplying by \(\varepsilon\geq0\) and using Lemma 2.1,

\[
\varepsilon\leq na\varepsilon
=n(a\varepsilon)
=0,
\]

contradicting \(\varepsilon>0\). Therefore \(r\in I\). \(\square\)

## Corollary 4.3 — The infinitesimal set is an ideal of all of \(R\)

Since \(R\) is commutative, the annihilator of any element is an ideal. Theorem 4.2 therefore gives

\[
\boxed{I\triangleleft R.}
\]

In particular, the ideal property is not restricted to the finite subring \(R_{\mathrm{fin}}\).

### Direct closure argument

The same conclusion can be proved without appealing to the general annihilator-ideal fact. Let \(r\in I\), put \(a=|r|\), and take any \(x\geq0\). Theorem 4.1 gives \(a\varepsilon=0\).

Suppose \(nax\geq1\) for some standard \(n\geq1\). Then \(nax-1\geq0\), so A3 gives

\[
0\leq\varepsilon(nax-1)
=n\varepsilon a x-\varepsilon
=-\varepsilon,
\]

a contradiction. Thus \(nax<1\) for every standard \(n\), which means \(ax\in I\). Since \(|rx|=|r||x|=a|x|\), the same conclusion holds for arbitrary \(x\in R\). This proves ideal closure directly. The annihilator proof remains the shorter argument.

## Corollary 4.4 — The distinguished principal ideal is contained in \(I\)

For every \(w\in R\),

\[
\boxed{\varepsilon w\in I.}
\]

### Proof

By Theorem 3.1,

\[
\varepsilon(\varepsilon w)=\varepsilon^2w=0.
\]

Theorem 4.2 now gives \(\varepsilon w\in I\). Thus

\[
\varepsilon R\subseteq I.
\]

\(\square\)

## Corollary 4.5 — The infinitesimal ideal is convex

Suppose \(0\leq a\leq b\) and \(b\in I\). By A3,

\[
a\varepsilon\geq0.
\]

By Lemma 2.1,

\[
a\varepsilon\leq b\varepsilon=0.
\]

Hence \(a\varepsilon=0\), so \(a\in I\) by Theorem 4.2.

This proves the zero-based convexity property. Full convexity follows by translation: if \(u\leq z\leq v\) with \(u,v\in I\), then

\[
0\leq z-u\leq v-u.
\]

Since \(I\) is an additive subgroup and \(v-u\in I\), the zero-based result gives \(z-u\in I\), hence \(z\in I\).

Therefore \(I\) is convex.

## Theorem 4.6 — The infinitesimal ideal is radical

If \(x^m\in I\) for some standard \(m\geq1\), then \(x\in I\).

### Proof

By Theorem 4.2,

\[
x^m\varepsilon=0.
\]

Put \(a=|x|\). By Lemma 2.5, \(a^m=|x^m|\), and therefore

\[
a^m\varepsilon=0.
\]

A3 gives \(a\varepsilon\geq0\). Suppose \(a\varepsilon>0\). By A2,

\[
\varepsilon\leq a\varepsilon.
\]

Multiplying successively by \(a\geq0\) and using Lemma 2.1 gives

\[
\varepsilon
\leq a\varepsilon
\leq a^2\varepsilon
\leq\cdots
\leq a^m\varepsilon
=0,
\]

a contradiction. Thus \(a\varepsilon=0\), so \(x\varepsilon=0\), and Theorem 4.2 yields \(x\in I\). \(\square\)

---

# 5. The nilradical and the quotient structure

## Theorem 5.1 — The nilradical is an ideal

For every commutative ring \(R\), the nilpotent elements form an ideal.

### Proof

The zero element is nilpotent. If \(a^m=0\), then

\[
(-a)^m=(-1)^ma^m=0,
\]

so nilpotents are closed under additive inverses.

Suppose \(a^m=0\) and \(b^n=0\). By the binomial theorem,

\[
(a+b)^{m+n}
=
\sum_{j=0}^{m+n}
\binom{m+n}{j}a^jb^{m+n-j}.
\]

For each term, either \(j\geq m\), in which case \(a^j=0\), or \(j<m\), in which case \(m+n-j>n\) and \(b^{m+n-j}=0\). Hence every term is zero and

\[
(a+b)^{m+n}=0.
\]

Finally, if \(a^m=0\) and \(r\in R\), then

\[
(ra)^m=r^ma^m=0.
\]

Thus \(N\) is closed under addition, additive inverses, and multiplication by arbitrary elements of \(R\). It is an ideal. \(\square\)

## Theorem 5.2 — The nilradical is convex

If \(0\leq a\leq b\) and \(b\in N\), then \(a\in N\).

### Proof

Choose standard \(m\geq1\) with \(b^m=0\). Lemma 2.3 gives

\[
0\leq a^m\leq b^m=0.
\]

Thus \(a^m=0\), so \(a\in N\).

The full convex-subgroup statement follows by translation, exactly as in Corollary 4.5. Since \(N\) is an additive subgroup, if \(u\leq z\leq v\) with \(u,v\in N\), then

\[
0\leq z-u\leq v-u\in N,
\]

and the zero-based property gives \(z-u\in N\). Hence \(z\in N\). \(\square\)

## Theorem 5.3 — Every nilpotent is infinitesimal

For every ISS-ring,

\[
\boxed{N\subseteq I.}
\]

### Proof

Let \(u\in N\). Choose standard \(m\geq1\) such that \(u^m=0\), and put \(a=|u|\). By Lemma 2.5,

\[
a^m=|u^m|=0.
\]

Suppose \(u\notin I\). Then for some standard \(n\geq1\),

\[
na\not<1.
\]

Since \(na\geq0\), totality gives \(1\leq na\). Lemma 2.3, applied to \(1\leq na\), gives

\[
1=1^m\leq(na)^m=n^ma^m=0,
\]

which contradicts \(0<1\). Hence \(u\in I\). \(\square\)

## Lemma 5.4 — Quotient order by a convex ideal

Let \(J\) be a convex ideal of a linearly ordered ring. Define a quotient coset to be nonnegative precisely when it has a nonnegative representative:

\[
a+J\geq0
\quad\Longleftrightarrow\quad
\exists j\in J,\ a+j\geq0.
\]

This defines a translation-invariant total order on \(R/J\). If \(R\) satisfies A3, then \(R/J\) also satisfies A3.

### Proof

The definition is independent of the representative: replacing \(a\) by \(a+k\), with \(k\in J\), merely replaces the witness \(j\) by \(j-k\in J\).

For addition, if \(a+j_1\geq0\) and \(b+j_2\geq0\), then

\[
(a+b)+(j_1+j_2)\geq0.
\]

Thus nonnegative cosets are closed under addition.

Totality follows from the total order on \(R\): for every \(a\), either \(a\geq0\) or \(-a>0\).

For pointedness, suppose \(a+J\) and \(-a+J\) are both nonnegative. Then there exist \(j_1,j_2\in J\) such that

\[
a+j_1\geq0,\qquad -a+j_2\geq0.
\]

Equivalently,

\[
-j_1\leq a\leq j_2.
\]

Both endpoints belong to \(J\), so convexity gives \(a\in J\). Hence the coset is zero.

The cone therefore defines a translation-invariant total order on \(R/J\).

Finally, suppose two cosets are nonnegative. Choose nonnegative representatives \(a+j_1\) and \(b+j_2\). By A3,

\[
(a+j_1)(b+j_2)\geq0.
\]

Expanding,

\[
ab+\bigl(aj_2+bj_1+j_1j_2\bigr)\geq0.
\]

The parenthesized term belongs to \(J\), since \(J\) is an ideal. Thus the product coset \(ab+J\) is nonnegative. This proves A3 in the quotient. \(\square\)

## Lemma 5.5 — Reduced ordered rings satisfying A3 are domains

Let \(A\) be a nontrivial commutative ring with a translation-invariant total order satisfying A3. If \(A\) is reduced, then \(A\) is an integral domain.

### Proof

Suppose nonzero \(x,y\in A\) satisfy \(xy=0\). Put

\[
a=|x|,\qquad b=|y|.
\]

Then \(a,b>0\), and \(ab=|xy|=0\).

By totality, either \(a\leq b\) or \(b\leq a\). Suppose \(a\leq b\). Multiplication by \(a\geq0\), using Lemma 2.1, gives

\[
a^2\leq ab=0.
\]

A3 gives \(a^2\geq0\), so \(a^2=0\). This contradicts reducedness because \(a\neq0\).

The case \(b\leq a\) similarly gives \(b^2=0\), also a contradiction. Thus there are no nonzero zero-divisors, and \(A\) is a domain. \(\square\)

## Theorem 5.6 — The nilradical is prime

For every ISS-ring,

\[
\boxed{N\text{ is prime and }R/N\text{ is a linearly ordered domain}.}
\]

### Proof

By Theorem 5.2, \(N\) is a convex ideal. Lemma 5.4 gives a quotient order on \(R/N\) satisfying A3.

The quotient is reduced. Indeed, if

\[
(a+N)^m=0,
\]

then \(a^m\in N\). Thus there is a standard \(k\geq1\) such that

\[
(a^m)^k=a^{mk}=0.
\]

Hence \(a\in N\), so \(a+N=0\).

Lemma 5.5 now shows that \(R/N\) is an integral domain. Therefore \(N\) is prime. \(\square\)

## Theorem 5.7 — The infinitesimal ideal is prime

For every ISS-ring,

\[
\boxed{I\text{ is prime and }R/I\text{ is a linearly ordered domain}.}
\]

### Proof

Theorem 4.5 establishes that \(I\) is convex, Theorem 4.6 establishes that it is radical, and Corollary 4.3 establishes that it is an ideal. Therefore Lemma 5.4 gives an order satisfying A3 on \(R/I\).

Radicality means that \(R/I\) is reduced: if \((a+I)^m=0\), then \(a^m\in I\), so \(a\in I\), and \(a+I=0\).

By Lemma 5.5, \(R/I\) is an integral domain. Hence \(I\) is prime. \(\square\)

Combining Theorems 5.3, 5.6, and 5.7 gives the general structure

\[
\boxed{
N\subseteq I,\qquad
N,I\text{ are convex prime ideals},\qquad
R/N,\ R/I\text{ are ordered domains}.
}
\]

## Proposition 5.8 — The finite part is a subring

The set \(R_{\mathrm{fin}}\) is a subring of \(R\).

### Proof

The element \(1\) is finite, since \(|1|<2\). If \(a\) is finite, then \(|-a|=|a|\), so \(-a\) is finite.

If \(|a|<m\) and \(|b|<n\) for standard positive integers \(m,n\), then Lemma 2.4 gives

\[
|a+b|\leq|a|+|b|<m+n,
\]

and

\[
|ab|\leq|a||b|<mn.
\]

Thus the finite set is closed under addition, additive inverses, and multiplication. It is a subring. \(\square\)

---

# 6. M01 — Integer dual numbers

## 6.1 Construction

Define

\[
R_1=\mathbb Z[\varepsilon]/(\varepsilon^2).
\]

Every element has a unique normal form \(a+b\varepsilon\), with \(a,b\in\mathbb Z\). Identify it with \((a,b)\in\mathbb Z^2\).

Addition is componentwise, and multiplication is

\[
\boxed{(a,b)(c,d)=(ac,ad+bc).}
\]

The identity and distinguished element are

\[
1=(1,0),\qquad \varepsilon=(0,1).
\]

Equip \(\mathbb Z^2\) with lexicographic order, comparing the first coordinate first and then the second.

## 6.2 Verification of A1–A4

**A1.** Lexicographic order gives

\[
(0,0)<(0,1)<(1,0).
\]

Thus \(0<\varepsilon<1\).

**A2.** Let \((a,b)>(0,0)\). If \(a>0\), then \((0,1)<(a,b)\). If \(a=0\), positivity gives \(b\geq1\), so \((0,1)\leq(0,b)\). Hence \(\varepsilon\) is the least positive element.

**A3.** Let \((a,b),(c,d)\geq0\). Each first coordinate is either positive or zero; when it is zero, the second coordinate is nonnegative.

- If \(a>0\) and \(c>0\), then \(ac>0\), so the product is positive.
- If \(a>0\) and \(c=0\), then \(d\geq0\), and the product is \((0,ad)\geq0\).
- If \(a=0\) and \(c>0\), then \(b\geq0\), and the product is \((0,bc)\geq0\).
- If \(a=c=0\), the product is zero.

Thus A3 holds.

**A4.** For every standard \(n\geq1\),

\[
n\varepsilon=(0,n)<(1,0)=1.
\]

Therefore M01 satisfies all four axioms.

## 6.3 Nilradical, infinitesimals, and quotient

If \((a,b)\) is nilpotent, the first coordinate of every positive power is \(a^m\). Since \(\mathbb Z\) has no nonzero nilpotents, \(a=0\).

Conversely, every pair \((0,b)\) squares to zero. Therefore

\[
\boxed{N=(\varepsilon)=\{(0,b):b\in\mathbb Z\}.}
\]

By Theorem 4.2, \(I=\operatorname{Ann}(\varepsilon)\). Direct multiplication gives

\[
(a,b)\varepsilon=(0,a),
\]

so \(I=N\).

Projection onto the first coordinate gives

\[
\boxed{R_1/N\cong\mathbb Z.}
\]

---

# 7. M12 — A nilradical of nilpotence index three

## 7.1 Construction and normal form

Define

\[
\boxed{
R_3=\mathbb Z[x,\varepsilon]/(x^3,\varepsilon^2,x\varepsilon).
}
\]

Every element has a unique normal form

\[
a+bx+cx^2+d\varepsilon,
\qquad a,b,c,d\in\mathbb Z.
\]

This follows because the surviving monomials are exactly \(1,x,x^2,\varepsilon\). Identify the element with \((a,b,c,d)\in\mathbb Z^4\).

Addition is componentwise, and multiplication is

\[
\boxed{
(a,b,c,d)(a',b',c',d')
=
(aa',\ ab'+ba',\ ac'+bb'+ca',\ ad'+da').
}
\]

The identity and distinguished element are

\[
1=(1,0,0,0),\qquad
\varepsilon=(0,0,0,1).
\]

Order the tuples lexicographically in the coordinate order \((a,b,c,d)\).

## 7.2 Verification of A1

We have

\[
(0,0,0,0)<(0,0,0,1)<(1,0,0,0).
\]

Thus \(0<\varepsilon<1\).

## 7.3 Verification of A2

Let \((a,b,c,d)>0\). Its first nonzero coordinate is positive.

- If \(a>0\), the tuple is greater than \(\varepsilon\).
- If \(a=0\) and \(b>0\), it is greater than \(\varepsilon\).
- If \(a=b=0\) and \(c>0\), it is greater than \(\varepsilon\).
- If \(a=b=c=0\), positivity gives \(d\geq1\), so \(\varepsilon\leq(0,0,0,d)\).

Thus every positive element is at least \(\varepsilon\).

## 7.4 Verification of A3 — Full coordinate proof

Let

\[
u=(a,b,c,d)\geq0,\qquad
v=(a',b',c',d')\geq0.
\]

We consider all possible cases for the constant coordinates.

**Case 1: \(a>0\) and \(a'>0\).**

The first coordinate of the product is

\[
aa'>0.
\]

Therefore \(uv>0\).

**Case 2: \(a>0\) and \(a'=0\).**

Since \(v\geq0\) and its first coordinate is zero, the first nonzero coordinate of \(v\), if one exists, is the first positive coordinate among \(b',c',d'\).

The product is

\[
uv=(0,\ ab',\ ac'+bb',\ ad').
\]

We distinguish the possible first nonzero coordinate of \(v\).

- If \(b'>0\), the second coordinate of \(uv\) is \(ab'>0\). It is the first nonzero coordinate of the product.
- If \(b'=0\) and \(c'>0\), the second coordinate is zero and the third coordinate is \(ac'>0\). Thus the first nonzero coordinate of the product is positive.
- If \(b'=c'=0\) and \(d'>0\), the second and third coordinates vanish and the fourth coordinate is \(ad'>0\).
- If \(b'=c'=d'=0\), then \(v=0\), so \(uv=0\).

In every case, \(uv\geq0\). This is the precise reason the cross terms do not invalidate A3: any cross terms involving \(b\) or \(c\) occur at coordinates later than the first nonzero coordinate contributed by the positive constant \(a\).

**Case 3: \(a=0\) and \(a'>0\).**

This is symmetric to Case 2. Since \(u\geq0\), its first nonzero coordinate among \(b,c,d\), if any, is positive. Multiplication by the positive constant \(a'\) places a positive coefficient at that same first possible coordinate of the product; the cross terms occur only later. Hence \(uv\geq0\).

**Case 4: \(a=a'=0\).**

Since both tuples are nonnegative and their first coordinates vanish, we have \(b,b'\geq0\). Substituting \(a=a'=0\) into the multiplication formula gives

\[
uv=(0,0,bb',0).
\]

Because \(bb'\geq0\), the product is nonnegative.

These four cases exhaust all possibilities. Hence A3 holds.

## 7.5 Verification of A4

For every standard \(n\geq1\),

\[
n\varepsilon=(0,0,0,n)<(1,0,0,0)=1.
\]

Thus M12 satisfies A1–A4.

## 7.6 Nilradical

The constant-coordinate projection

\[
\pi:R_3\to\mathbb Z,\qquad
\pi(a,b,c,d)=a
\]

is a ring homomorphism.

If a tuple is nilpotent, its constant coordinate is nilpotent in \(\mathbb Z\), so that coordinate must be zero.

Conversely, if \(a=0\), then the corresponding element is

\[
u=bx+cx^2+d\varepsilon.
\]

Using \(x^3=0\), \(\varepsilon^2=0\), and \(x\varepsilon=0\),

\[
u^2=b^2x^2,
\]

and therefore \(u^3=0\).

Consequently,

\[
\boxed{N=(x,\varepsilon)=\{(0,b,c,d):b,c,d\in\mathbb Z\}.}
\]

## 7.7 Nilpotence index

Since \(N=(x,\varepsilon)\), its square is generated by

\[
x^2,\quad x\varepsilon,\quad\varepsilon^2.
\]

The defining relations give

\[
\boxed{N^2=(x^2)\neq0.}
\]

The element \(x^2\) is nonzero because it is one of the surviving basis monomials in the quotient.

Every product of three generators from \((x,\varepsilon)\) vanishes. Hence

\[
\boxed{N^3=0.}
\]

Thus M12 has nilradical of nilpotence index exactly three.

## 7.8 Infinitesimals and quotient

Direct multiplication gives

\[
(a,b,c,d)\varepsilon=(0,0,0,a).
\]

Therefore

\[
\operatorname{Ann}_{R_3}(\varepsilon)
=
\{(0,b,c,d):b,c,d\in\mathbb Z\}
=N.
\]

By Theorem 4.2,

\[
\boxed{I=N=(x,\varepsilon).}
\]

The constant-coordinate projection has kernel \(N\), so

\[
\boxed{R_3/N\cong\mathbb Z.}
\]

---

# 8. Q1 — Not every element of an ISS-ring is finite

We give a corrected dual-number extension countermodel.

## 8.1 The ordered coefficient domain

Let

\[
S_A=\mathbb Z[H].
\]

Declare a nonzero polynomial positive precisely when its leading coefficient is positive.

The positive cone is closed under addition. If the degrees of two positive polynomials differ, the term of greater degree determines the leading coefficient of the sum and it remains positive. If the degrees agree, the positive leading coefficients add to a positive integer.

The positive cone is closed under multiplication because the leading coefficient of a product is the product of the leading coefficients, hence positive.

Thus this defines a translation-invariant total order compatible with multiplication.

The element \(1\) is the least positive element of \(S_A\). If a positive polynomial has degree zero, it is a positive integer and is at least \(1\). If it has positive degree, subtracting any standard integer leaves the same positive leading term, so the polynomial exceeds every standard integer.

In particular,

\[
H>n
\]

for every standard integer \(n\geq1\).

## 8.2 The dual-number extension

Define

\[
R_A=S_A[\varepsilon]/(\varepsilon^2).
\]

Represent an element by \((s,a)\in S_A\times S_A\), with multiplication

\[
\boxed{(s,a)(u,b)=(su,sb+ua).}
\]

Order pairs lexicographically, comparing the \(S_A\)-coordinate first. Let

\[
\varepsilon=(0,1).
\]

This is the dual-number extension over \(S_A\). The second coordinate is an arbitrary element of \(S_A\).

## 8.3 Verification of A1–A4

**A1.** Lexicographic order gives

\[
(0,0)<(0,1)<(1,0).
\]

**A2.** If \((s,a)>0\) and \(s>0\), it exceeds \((0,1)\). If \(s=0\), positivity gives \(a>0\) in \(S_A\). Since \(1\) is the least positive element of \(S_A\), \(a\geq1\), so \((0,1)\leq(0,a)\).

**A3.** Let \((s,a),(u,b)\geq0\).

- If \(s>0\) and \(u>0\), then \(su>0\) because \(S_A\) is an ordered integral domain. The product pair is positive.
- If \(s=0\) and \(u>0\), then \(a\geq0\), and the product is \((0,ua)\geq0\).
- If \(s>0\) and \(u=0\), then \(b\geq0\), and the product is \((0,sb)\geq0\).
- If \(s=u=0\), the product is zero.

Thus A3 holds.

**A4.** For every standard \(n\geq1\),

\[
n\varepsilon=(0,n)<(1,0)=1.
\]

Therefore \(R_A\) is an ISS-ring.

## 8.4 An element that is not finite

Let

\[
h=(H,0).
\]

Since \(H>m\) for every standard positive integer \(m\), and \(h>0\), we have

\[
|h|=h>m
\]

for every such \(m\). Thus no standard integer bounds \(|h|\), and

\[
\boxed{h\notin(R_A)_{\mathrm{fin}}.}
\]

Therefore the universal finiteness claim is false.

## 8.5 Nilradical and quotient

Projection onto the first coordinate \(S_A\) shows that a nilpotent pair must have first coordinate zero, because \(S_A\) is an integral domain.

Conversely, every \((0,a)\) squares to zero. Hence

\[
N_A=0\times S_A.
\]

Also,

\[
(s,a)\varepsilon=(0,s),
\]

so

\[
I_A=\operatorname{Ann}_{R_A}(\varepsilon)=0\times S_A=N_A.
\]

The quotient is

\[
\boxed{R_A/N_A\cong\mathbb Z[H].}
\]

It is non-Archimedean because \(H>n\) for every standard positive integer \(n\).

**Construction warning.** This countermodel uses the dual-number extension \(S_A[\varepsilon]/(\varepsilon^2)\), whose coefficient pair is in \(S_A\times S_A\). It must not be replaced by the constant-term idealization \(S_A\ltimes_\phi\mathbb Z\): the constant-term map is not positive for the leading-coefficient order, since \(H-5>0\) while its constant term is \(-5\).

---

# 9. Q3 — The infinitesimal ideal can strictly contain the nilradical

## 9.1 The lowest-degree ordered domain

Let

\[
S_B=\mathbb Z[t].
\]

For a nonzero polynomial, declare it positive when the coefficient of its lowest-degree nonzero term is positive.

This defines a translation-invariant total order. To check closure under addition, let \(p,q>0\), with lowest nonzero degrees \(i,j\).

- If \(i<j\), the coefficient at degree \(i\) in \(p+q\) is unchanged and positive.
- If \(j<i\), the coefficient at degree \(j\) is unchanged and positive.
- If \(i=j\), the coefficients at that degree add and remain positive.

For multiplication, if the lowest terms are \(at^i\) and \(bt^j\), where \(a,b>0\), then the lowest term of the product is \(ab\,t^{i+j}\), which has positive coefficient. Thus \(S_B\) is a linearly ordered integral domain.

In this order,

\[
0<t
\]

and for every standard \(n\geq1\),

\[
0<nt<1,
\]

because \(1-nt\) has positive constant coefficient.

## 9.2 The constant-term homomorphism

Define

\[
\phi:S_B\to\mathbb Z,\qquad \phi(p(t))=p(0).
\]

This is a unital ring homomorphism.

It is nonnegative on the nonnegative cone. If \(s>0\) and its constant coefficient is nonzero, that coefficient is its lowest-degree coefficient and is therefore positive. If its constant coefficient is zero, its image under \(\phi\) is zero. Hence

\[
s\geq0\implies\phi(s)\geq0.
\]

## 9.3 The idealization ring

Let

\[
R_B=S_B\ltimes_\phi\mathbb Z.
\]

Its elements are pairs \((s,a)\), with componentwise addition and multiplication

\[
\boxed{
(s,a)(u,b)
=
(su,\phi(s)b+\phi(u)a).
}
\]

Its identity is \((1,0)\). Let

\[
\varepsilon=(0,1).
\]

Order pairs lexicographically, comparing the polynomial coordinate first and the integer coordinate second.

## 9.4 Verification of A1–A4

**A1.**

\[
(0,0)<(0,1)<(1,0).
\]

**A2.** If \((s,a)>0\) with \(s>0\), it exceeds \((0,1)\). If \(s=0\), then \(a>0\) in \(\mathbb Z\), so \(a\geq1\).

**A3.** Let \((s,a),(u,b)\geq0\).

- If \(s,u>0\), then \(su>0\) because \(S_B\) is an ordered domain. The product pair is positive.
- If \(s=0\) and \(u>0\), then \(a\geq0\), and the product is \((0,\phi(u)a)\geq0\), because \(\phi(u)\geq0\).
- If \(s>0\) and \(u=0\), the product is \((0,\phi(s)b)\geq0\).
- If \(s=u=0\), the product is zero.

Thus A3 holds.

**A4.**

\[
n\varepsilon=(0,n)<(1,0)=1
\]

for every standard \(n\geq1\).

Therefore \(R_B\) is an ISS-ring.

## 9.5 Nilradical

Projection onto the first coordinate \(S_B\) is a ring homomorphism. Since \(S_B\) is an integral domain, if \((s,a)\) is nilpotent then \(s=0\).

Conversely,

\[
(0,a)^2=(0,0).
\]

Therefore

\[
\boxed{N_B=0\times\mathbb Z.}
\]

## 9.6 Exact infinitesimal ideal

Multiplication by \(\varepsilon\) gives

\[
(s,a)\varepsilon=(0,\phi(s)).
\]

By Theorem 4.2,

\[
\boxed{I_B=\operatorname{Ann}_{R_B}(\varepsilon)
=\ker\phi\times\mathbb Z.}
\]

Since \(\ker\phi=(t)\), this ideal is

\[
I_B=(t,\varepsilon).
\]

The element \((t,0)\) belongs to \(I_B\), because \(\phi(t)=0\). It is not nilpotent, since its first coordinate in every positive power is \(t^m\neq0\) in \(\mathbb Z[t]\).

Thus

\[
\boxed{N_B\subsetneq I_B.}
\]

This proves that the equality \(N=I\) is not forced by A1–A4.

## 9.7 Quotient

Projection onto \(S_B\) has kernel \(N_B\), so

\[
\boxed{R_B/N_B\cong\mathbb Z[t].}
\]

The quotient is non-Archimedean because \(0<t\) but \(nt<1\) for every standard positive integer \(n\).

---

# 10. The four structural questions

This section records the status of the four questions within the M01–M12 and A/B model development, while maintaining consistency with the separate ISS addendum.

## Q1 — Must every element of an ISS-ring be finite?

**Answer: No.**

Countermodel A satisfies A1–A4 and contains \(h=(H,0)\) such that \(h>m\) for every standard positive integer \(m\). Hence \(h\notin R_{\mathrm{fin}}\).

## Q2 — Is the infinitesimal set an ideal of the entire ring?

**Answer: Yes.**

Theorem 4.2 proves

\[
I=\operatorname{Ann}_R(\varepsilon).
\]

Therefore \(I\) is an ambient ideal. The former restriction to \(R_{\mathrm{fin}}\) is unnecessary.

## Q3 — Must the infinitesimal ideal equal the nilradical?

**Answer: No.**

Countermodel B proves

\[
N_B\subsetneq I_B.
\]

The witness is \((t,0)\), which is infinitesimal but not nilpotent.

## Q4 — Can a single ISS-ring have a nilradical that is not nilpotent?

**Scope clarification.** The M01–M12 and Countermodels A/B in this paper do not themselves give such a construction. If this paper were considered in isolation, it would not settle Q4.

However, Q4 is **not open for the full ISS programme**. Countermodel C in the separate document [ISS Research Addendum](ISS-ADDENDUM.md) constructs a single ISS-ring \(R_C\) with

\[
N_C^m\neq0
\quad\text{for every standard }m\geq1.
\]

That construction was separately checked in [ISS Addendum Verification v1.0](verification/ISS_Addendum_Verification_v1.0.md). Therefore the programme-wide answer to Q4 is affirmative: the nilradical of one ISS-ring can fail to be a nilpotent ideal.

The separate addendum should remain part of the master ISS record. Q4 must not be listed as an unresolved programme-wide question unless a specific flaw is found in Countermodel C.

---

# 11. Consolidated conclusions

The results proved in this v2 paper are:

1. The distinguished element is square-zero:
   \[
   \varepsilon^2=0.
   \]
2. The infinitesimal set is exactly the annihilator:
   \[
   I=\operatorname{Ann}_R(\varepsilon).
   \]
3. The infinitesimal set is an ambient convex radical ideal.
4. The distinguished principal ideal is contained in the infinitesimal ideal:
   \[
   \varepsilon R\subseteq I.
   \]
5. The nilradical is a convex ideal and
   \[
   N\subseteq I.
   \]
6. Both \(N\) and \(I\) are prime.
7. Both quotients \(R/N\) and \(R/I\) are linearly ordered integral domains.
8. M01 has square-zero nilradical.
9. M12 has nilradical of nilpotence index exactly three.
10. Countermodel A disproves universal finiteness.
11. Countermodel B disproves universal equality \(N=I\).
12. The separate Countermodel C settles affirmatively the existence of one ISS-ring with non-nilpotent nilradical.

The finite part \(R_{\mathrm{fin}}\) is always a subring. The infinitesimal set is an ideal of all of \(R\), which is stronger than the earlier finite-subring ideal statement.

---

# 12. Formal verification status and completion requirements

The results above are mathematical proofs and explicit constructions. They are not represented as machine-verified Lean theorems.

The Lean/Mathlib formalisation remains pending. Completion requires:

1. Pin the exact Lean toolchain version.
2. Pin the Mathlib dependency revision.
3. Define the ISS ordered-ring structure and frozen axioms A1–A4.
4. Formalise weak multiplication monotonicity, absolute values, and powers.
5. Prove \(\varepsilon^2=0\).
6. Prove \(I=\operatorname{Ann}_R(\varepsilon)\).
7. Prove ambient ideal closure, convexity, and radicality of \(I\).
8. Formalise the nilradical ideal and convexity theorems.
9. Formalise quotient orders by convex ideals.
10. Prove that reduced linearly ordered rings satisfying A3 are domains.
11. Prove that \(N\) and \(I\) are prime and both quotients are ordered domains.
12. Formalise M01 and its nilradical/quotient calculations.
13. Formalise M12 and its full A3 coordinate proof.
14. Formalise Countermodels A and B.
15. Formalise Countermodel C from the separate addendum.
16. Remove every unresolved placeholder and temporary axiom.
17. Run the full project build and preserve the exact command, toolchain information, and successful output.

A paper-level proof, a source-level Lean draft, or a successful parse is not a substitute for a successful full build. No theorem should be labelled machine-verified until the corresponding files compile against the pinned dependencies without unresolved placeholders.

---

**ISS — Infinite Separation System**  
**Version:** 2.0  
**Researcher and project author:** Khaled AL-MAHDY

*We are not trying to make our theory right. We are trying to find out what is right.*
