# A terminating proof search for exact clocks at every growth rate

**Proposed written theorem.** There is an algorithm taking any
three positive integers \(r,D,Z\) and returning two integers
\(M,B_0\) with the following property. Use any coprime positive
integers A and \(B\ge B_0\) with \(A\le B^D\). Let
\[
       1\le y_0\le B^Z,\qquad b_1,\ldots,b_r\in[-B^Z,B^Z]\cap\mathbb Z .
\]
Suppose the positive integer states obey
\[
        B^{k_i}y_{i+1}=A^{k_i}(y_i+b_{a_i})\qquad(0\le i<M),       \tag{1}
\]
where \(k_i\ge1\) are arbitrary integers and \(a_i\in\{1,\ldots,r\}\).
Then two of \(y_0,\ldots,y_M\) coincide. The labels can be signed
and the exponents need not be bounded in advance.

In particular use the shortcut map from a positive \(x_0\le2^{Z_0 L}\)
with integer \(Z_0\ge1\). Consider a prefix tiled by at most r
different words with respective lengths and odd counts
\[
                (k_iL,k_i q),\qquad 1\le k_i\le K,\quad 0\le q\le L .
\]
Use \(D=2,\ Z=4K+Z_0,\ B=2^L,\ A=3^q\). Write the affine correction
of word a as \(C_a\), so its terminal state is
\((3^{k_iq}x+C_a)/2^{k_i L}\). Use
\[
                  y=3^{Kq}x,\qquad b_a=3^{(K-k_i)q} C_a .
\]
The bound on labels holds by \(0\le C_a<3^{k_iL}\), and (1) follows.
Thus both the block length threshold and the number of such blocks
before repetition are **computable for every fixed dictionary size**,
uniformly in the actual words and their common slope. For fixed K
and \(Z_0\) this also gives a computable unbounded, possibly very
slowly increasing, dictionary size as a function of L. For instance
run the searches for successive r for a total of L computation steps,
keeping the largest initial list of finished searches whose thresholds
are met at L. The allowed block count can grow with this choice.

The issue is effectivity. [FIELD](../independent/FIELD.md) already
gives an explicit memory length with an ineffective height threshold,
and a second proof for exact clocks using tensor multiplication.
Here a finite certificate is forced to exist by **letting all
unproved polynomial equalities remain undecided**. We do not require
effective versions of the Subspace Theorem or its moving-target
variants. Unlike [FUTURE](../independent/FUTURE.md) there is no
useful complexity bound. This procedure does not decide Collatz.
General paths need not admit any of these short descriptions.

## 1. Certificate rules for one finite string

Use the ring \(\mathcal R=\mathbb Q[X,U_0,\ldots,U_r]\).
Write \(t_i=\sum_{j<i}k_j\) and
\[
           S_i=U_0+\sum_{j<i} U_{a_j}X^{t_j}.
\]
Under the specialization \(X=B/A,\ U_0=y_0,\ U_j=b_j\ (j\ge1)\),
(1) says
\[
                            S_i=X^{t_i}y_i .                       \tag{2}
\]
Clear rational numerical denominators throughout when needed.
A certificate consists of finitely many polynomial identities.

* Start with the zero ideal. At every stage all members of the
  ideal generated thus far are known to vanish at the specialization.
* To adjoin an **integer polynomial** P, exhibit some \(i\) in
  the string, \(1\le n\le t_i\), and integer polynomials Q and R with
  \[
                P-Q S_i-X^n R\in I,\qquad
          D\deg_X P+Z\deg_U P<n,                                \tag{3}
  \]
  where I is the current ideal and the U-degree is total.
  Use nonzero P. Record \(\|P\|_1\), the sum of the absolute
  coefficients. Ideal membership here and below can simply be
  certified by giving a polynomial linear combination of earlier
  generators over the rationals.
* Finish by exhibiting a member of I of the form
  \[
     C(X)\prod_{i<j}(S_j-X^{t_j-t_i}S_i)^{m_{ij}},                \tag{4}
  \]
  with nonzero integer polynomial C and nonnegative integral
  exponents. Record \(\|C\|_1\).

The certificate excludes distinct states whenever B exceeds
every recorded norm. Indeed (2) gives \(B^n\mid A^{\deg_X P}P\)
after evaluation in (3). To see the divisibility first evaluate
in \(\mathbb Z[1/A]\), then use coprimality. This integer has
absolute value at most
\(\|P\|_1 B^{D\deg_X P+Z\deg_U P}<B^n\). Finally \(C(B/A)\ne0\)
by stripping initial zeros and reducing the cleared value modulo B.
The other factors in (4) are \(X^{t_j}(y_j-y_i)\) by (2).
This proves soundness. Scalar multiplication lets us use (3)
also with rational polynomials by clearing **all three** together.

## 2. Searching finitely branching strings

Put \(h_0=Z,\ h_{i+1}=(D+1)(h_i+1)\). At a boundary with
\(y_i\le B^{h_i}\), positivity and coprimality imply
\[
                B^{k_i}\le y_i+b_{a_i}\le B^{h_i+1}\qquad(B\ge2).
\]
Thus \(k_i\le h_i+1\) and \(y_{i+1}\le B^{h_{i+1}}\).
Enumerate the finitely branching tree satisfying these k bounds.
Search for a depth M at which every string has a certificate,
including certificates using a shorter prefix. Dovetail over
depths and finite lists of polynomial identities, checking the
identities by integer arithmetic. Return M and one plus the maximum
recorded norm, taking at least two.

It remains to prove termination. If no depth works then by the
infinite path lemma there is an infinite string with **no**
certified prefix. Let I be the union of all ideals obtainable
on its prefixes. It is an ideal since two finite proofs can
be concatenated. It is closed under (3) because any ideal
membership uses only finitely many generators.

Let \(\mathcal S\) be the multiplicative system generated by
nonzero polynomials in X over the rationals and all the differences
in (4). Then \(I\cap\mathcal S=\varnothing\). There is a polynomial
H such that
\[
      \mathfrak p=(I:H)=\{W:HW\in I\}\quad\text{is prime and}\quad
                      \mathfrak p\cap\mathcal S=\varnothing .       \tag{5}
\]
Here H is fixed once and for all. To prove this, take a maximal
such colon ideal among those disjoint from \(\mathcal S\),
initially without requiring primality. This uses Noetherianity
and \(H=1\) as a starting choice. For \(s\in\mathcal S\),
\((\mathfrak p:s)\) is still disjoint, hence equals \(\mathfrak p\).
Consequently for \(a\notin\mathfrak p\), \((\mathfrak p:a)\)
is disjoint also, hence equals \(\mathfrak p\). This proves (5).
In particular every equality modulo the prime becomes a certified
equality after multiplication by **the same H**. We will spend
only a bounded extra degree on this multiplication.

## 3. The tensor argument in the prime quotient

Let \(F=\mathbb Q(X)\). In \(L=\operatorname{Frac}(\mathcal R/\mathfrak p)\)
denote the images of the labels by \(u_0,\ldots,u_r\). We have an
embedding \(F\subset L\) by (5). Form the integer series
\[
           f_0=1,\qquad f_j=\sum_{i:\,a_i=j} X^{t_i}
                 \quad(1\le j\le r),\qquad E=F(f_1,\ldots,f_r).
\]
The \(f_j\) converge on the open unit disk. By
[REGULAR §2](REGULAR.md) the ring \(L\otimes_F E\) is a domain.
We claim that
\[
                      G=\sum_{l=0}^r u_l\otimes f_l=0 .             \tag{6}
\]

Suppose \(G\ne0\). As in FIELD §5 let \(V_j\) be the F-span of
monomials of degree at most j in the \(u_l\), with dimension \(d_j\).
Take \(0<c<1/D\) fixed, then j with
\(d_j>(1-c)d_{j+1}\), possible by polynomial growth and \(d_0=1\).
In monomial bases \(z_a,w_b\) of \(V_j,V_{j+1}\), choose a common
nonzero polynomial denominator J and matrices \(M_l\) over
\(\mathbb Q[X]\) such that
\[
                 J u_l z_a=\sum_b w_b (M_l)_{ba}.
\]
The matrix \(M=\sum f_l M_l\) has full column rank over E since
multiplication by G is injective. Its nonzero maximal minor
has some finite order of vanishing v at zero.

Take n large, \(h=\lfloor cn\rfloor\). There is a polynomial column
W over the rationals with \(d_j\) entries of degree below n and
\[
                    M W=P_0+O(X^n),\qquad
                    P_0\ne0,\quad\deg P_0<h .                     \tag{7}
\]
Indeed cancelling degrees h through \(n-1\) leaves dimension
at least \(nd_j-(n-h)d_{j+1}\), tending to infinity. The solutions
with \(P_0=0\) have dimension at most \(v d_j\) by the adjugate
of the minor, since W must then be divisible by \(X^{n-v}\).
This argument concerns exact formal series coefficients.

Use the same monomials in the indeterminates U, denoted with tildes.
In the polynomial ring put
\[
           P=\sum_b \widetilde w_b(P_0)_b,\qquad
           Q=J\sum_a\widetilde z_a W_a .
\]
Then \(P\notin\mathfrak p\) by independence of the basis \(w_b\).
Take i with \(t_i\ge n\). Replacing the \(f_l\) by the finite
series in \(S_i\) leaves (7) unchanged below n. Multiplying out
the matrix identities therefore gives
\[
                         P-Q S_i-X^n R\in\mathfrak p               \tag{8}
\]
for some polynomial R over the rationals. Specifically the
discarded matrix terms of degrees at least n are multiples of
\(X^n\) times polynomials, then combined with the \(\widetilde w_b\).
There is no division by a function of U.

Multiply (8) by H. The result lies in I, and
\[
         D\deg_X(HP)+Z\deg_U(HP)
               \le D(h-1)+Z(j+1)+D\deg_X H+Z\deg_U H<n
\]
for all sufficiently large n. Clearing numerical denominators,
(3) gives \(HP\in I\). This says exactly \(P\in\mathfrak p\),
a contradiction proving (6).

## 4. Why the zero tensor forces a repeated boundary

Choose an F-basis \(e_b\) of the span of the \(u_l\). Express
\(J u_l=\sum_b e_b \mu_{bl}(X)\) with a common nonzero polynomial
J and rational polynomials \(\mu_{bl}\) of degree at most a.
If the span is zero all differences are already in the prime.
Otherwise (6) gives formal **coefficient** identities
\[
                     \sum_l \mu_{bl}(X) f_l(X)=0
                               \qquad\text{for every b}.
\]
At \(t_i>a\), the polynomial
\[
                \mu_{b0}(X)+\sum_{j<i}\mu_{b,a_j}(X)X^{t_j}
\]
is divisible by \(X^{t_i}\), since the omitted terms start there or
later. After division its value only depends on the last a
positions in the indicator tapes before \(t_i\). In fact every
term with \(t_j<t_i-a\) has degree less than \(t_i\) and the
initial polynomial also has lower degree. All surviving terms
are determined by the types at the specified positions or their
absence. Thus \(J X^{-t_i} S_i\) in L takes only finitely many values.

Two such boundaries i and j give
\(S_j-X^{t_j-t_i}S_i\in\mathfrak p\) with \(i<j\), contradicting (5).
This proves termination. Neither the choice of the prime nor the
analytical argument establishing regularity is a step the search
has to perform. All accepted certificates involve only finitely
many exact identities and size bounds.
