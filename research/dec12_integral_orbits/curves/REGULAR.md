# No hidden algebraic relations between generating functions of tapes

**Written lemma.** Let \(\mathcal A\) be the ring of all integer
power series converging on the open complex unit disk. Its fraction
field is a **regular extension** of \(\mathbb Q(X)\). In particular
the following holds for any finite list of tapes
\(f_i\in\mathcal A\), including indicator tapes of the letters
of an arbitrary infinite word.

* A list linearly independent over \(\mathbb Q(X)\) remains
  independent over the algebraic closure of \(K(X)\) inside
  \(\overline{K((X))}\), for **any** characteristic-zero field K.
* More generally if \(E=\mathbb Q(X,f_1,\ldots,f_s)\), and
  \(L/K(X)\) is any field extension, then
  \(E\otimes_{\mathbb Q(X)} L\) is a domain. Inside \(K((X))\)
  let \(E_K=K(X,f_1,\ldots,f_s)\). The same holds for
  \(E_K\otimes_{K(X)} L\).

This concerns **arbitrary rational expressions** in the tapes.
A nonrational tape is transcendental by the usual Fatou theorem,
but that assertion for individual series would not suffice here.
The proof below does not invoke that theorem.

[Regular.lean](Regular.lean) verifies the denominator argument
including its finite truncation and the eventual vanishing from
the integer squared-sum bound. Analytic estimates, formal series
manipulations and field extensions are treated on paper.

## 1. A fixed denominator for all powers

Take an element of the fraction field algebraic over \(\mathbb Q(X)\).
After multiplying by a nonzero integer polynomial, it suffices to
treat an element g with
\[
                 g^d+\sum_{i<d}p_i(X)g^i=0,\qquad
                 p_i\in\mathbb Z[X],\quad d\ge1 .                 \tag{1}
\]
Indeed multiply an arbitrary integral polynomial equation by the
\((d-1)\)-st power of its leading coefficient. Write \(g=A/B\)
with \(A,B\in\mathcal A,\ B\ne0\). In the open disk g is meromorphic.
The root bound in (1) is uniform there, so all poles are removable
and g is a bounded analytic function. In particular it has a Taylor
expansion at zero, with rational coefficients by formal division.

Every Taylor coefficient is an integer. Suppose that the first
exception has index j. Subtract the integral polynomial of lower
coefficients, obtaining h with first term \(cX^j,\ c\notin\mathbb Z\).
The function h is again integral, satisfying a translated monic
equation of degree d, and \(Bh\in\mathcal A\). Thus
\[
                  B^{d-1} h^n\in\mathcal A\qquad(n\ge0)
\]
by reduction to powers below d. Write b for the first nonzero
coefficient of \(B^{d-1}\). Its product with \(c^n\) is the first
coefficient of this series at its starting degree, hence is integral
for every n. Impossible for \(c\notin\mathbb Z\), by considering
any prime of its reduced denominator. This argument includes \(d=1\).

By orthogonality on every circle of radius \(0<r<1\),
\[
             \sum_{j\ge0}|[X^j]g|^2 r^{2j}
                   \le \left(1+\max_{i<d}\|p_i\|_1\right)^2 .
\]
Let r increase to one. Only finitely many integer coefficients can
be nonzero. Consequently g is a polynomial, proving the required
relative algebraic closure. Its degree if nonzero is at most the
largest \(\deg p_i/(d-i)\) over nonzero \(p_i\), by comparing degrees
in (1).

## 2. Why arbitrary extra constants and fields are allowed

Write \(F=\mathbb Q(X)\). For any subfield E of the above fraction
field containing F, and any finite extension of F, its defining
irreducible polynomial remains irreducible over E. In fact the
coefficients of a monic factor belong to E and are algebraic over F,
so belong to F by §1. Here we use characteristic zero and the
primitive element theorem. Hence \(E\otimes_F\overline F\) is a domain.

For completeness, this proves the claim with every extension L.
Otherwise take a product of two nonzero finite sums of elementary
tensors giving zero in \(E\otimes_F L\). Use F-linearly independent
elements of E in each sum. Express the pairwise products of those
elements in an F-basis of their finite-dimensional span. The product
equations are finitely many polynomial equations over F on the
coefficients in L. Preserve one nonzero coefficient in each sum by
adjoining inverse variables. A solution in L gives one in
\(\overline F\) by the weak Nullstellensatz, a contradiction.

In the actual series field, \(E\otimes_F K(X)\to K((X))\)
is injective. Clear the denominators of the \(K(X)\) coefficients
in any alleged relation. Expand their finitely many constants in a
\(\mathbb Q\)-basis. Equating each Laurent coefficient then gives
a separate relation over F for each basis element. Thus \(E_K\)
is the fraction field of this tensor product. Localizing
\(E\otimes_F L\) proves the second domain statement.
For any finite algebraic extension of \(K(X)\) the corresponding
tensor with \(E_K\) is a finite-dimensional domain over \(E_K\),
hence a field. The homomorphism to any common overfield respecting
the embeddings is injective. This proves the linear independence
assertion by restricting to finitely many algebraic coefficients.

## 3. A use with moving boundary values

Let \(F_0=K(X)\), and let \(L/F_0\) contain elements
\(b_0,\ldots,b_s\). Consider the formal combination
\[
                       G=b_0+\sum_{i=1}^s b_i f_i .
\]
Its proper home is \(L\otimes_{F_0} E_K\). It is zero there
exactly when it vanishes coefficient by coefficient in any
\(F_0\)-basis of the span of the b's, after expressing the b's
in that basis. In particular, if nonzero, multiplication by G
is injective on **every** finite-dimensional subspace after
extension of scalars to \(E_K\). For instance, take the span
of monomials of degree at most r in the b's as domain and the
span through degree \(r+1\) as codomain. The rectangular matrix
of multiplication has full column rank, still so over \(K((X))\)
by its nonzero minor. This does not require the b's to remain
linearly independent under a chosen specialization into a completion.

When \(f_i=\sum_{j\ge0,\,a_j=i} X^j\), the formal combination
represents a succession of labels on the clock X. The lemma only
controls algebraic dependencies. It does not show by itself that
an ordinary orbit uses few labels.

## 4. Rational weights with a limiting mean at each place

Use the usual normalized absolute values of \(\mathbb Q\), so
\(|p|_p=p^{-1}\). Fix a finite set S of places containing infinity.
Choose real numbers \(0<R_v<\infty\), equal to one off S, with
\(\prod_v R_v=1\). Replace \(\mathcal A\) by the ring of rational
power series with coefficients integral off S, of radius at least
\(R_v\) at each \(v\in S\). **All the conclusions above persist.**

Here are details for the nonarchimedean step. Use (1) again.
The same meromorphic argument on the complex disk of radius
\(R_\infty\) shows that \(g=\sum c_j X^j\) is analytic and bounded
there. For a prime p define
\[
         D_p=\max(1,\max_{i,k}|[X^k]p_i|_p R_p^k).
\]
We claim \(|c_j|_p R_p^j\le D_p\). Fix \(0<r<R_p\) and use
the coefficient norm \(\|f\|=\sup_k |[X^k]f|_p r^k\).
In particular A and B have finite norm. By induction in n,
\[
             \|B^{d-1}g^n\|\le C_r D_p^n\quad(n\ge0).
\]
The first d cases use A and B. The subsequent ones use (1),
submultiplicativity and the ultrametric triangle inequality.
Suppose the desired coefficient bound at radius r holds below
index j. Then \(P=\sum_{i<j} c_i X^i\) has norm at most \(D_p\),
and the binomial formula gives
\(\|B^{d-1}(g-P)^n\|\le C_r D_p^n\).
Reading the coefficient at index \(\operatorname{ord}_0(B^{d-1})+nj\)
and taking n-th roots proves \(|c_j|_p r^j\le D_p\).
This argument starts at \(j=0\) and needs no division on the p-adic
disk. Let r increase to \(R_p\).

Since \(D_p=1\) off S, the product formula now implies at every
nonzero coefficient
\[
                    |c_j|_\infty R_\infty^j
                               \ge 1/\prod_{p\text{ prime}} D_p .
\]
The squared sum on the left is finite by the complex argument,
so again g is a polynomial. Sections 2 and 3 apply unchanged.

For example use a label tape with integer dates
\(0=t_0<t_1<\cdots\), and assign weights \(w_j\in\mathbb Q^*\)
that are units outside S. Use
\[
           f_i=\sum_{j:\,a_j=i} w_j X^{t_j}.
\]
It suffices that for each \(v\in S\) the finite limit
\(\lambda_v=\lim_{j\to\infty}t_j^{-1}\log |w_j|_v\) exists.
Take \(R_v=\exp(-\lambda_v)\), whose product is one. This allows
fixed rational factors for successive clock errors with convergent
average logarithms, including products growing exponentially in
some places. The hypothesis cannot be inferred just from uniformly
bounded successive ratios.
