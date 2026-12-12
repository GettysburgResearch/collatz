# A polynomial test on the actual forward correction

**Proposed written theorem, with finite lemmas checked in Lean.** Use a
positive odd start \(x_0=x\), its successive odd states \(x_j\), and write
\[
   2^{1+u_j}x_{j+1}=3x_j+1,\quad r_n=\sum_{j<n}u_j,\quad
   s_n=\#\{j<n:u_j>0\},\quad
   B_n=\frac{2^{n+r_n}}{3^n}(x_n+1).
\]
Thus \(r_n\) counts even departures in the shortcut trajectory up
to the next n odd states. The shift by 1 is important.

Take any integer polynomial \(f\ne0\) of degree \(d\ge1\), of coefficient
height H. If \(n\ge1\), then
\[
 \boxed{\quad
 \min\!\left(n,\log^+\frac1{|f(B_n)|}\right)
       \ll_{x,d}(s_n+1)^{d+1}(r_n+\log(2H)).
 \quad}                                                        \tag{1}
\]
Use infinity for the logarithm when the value vanishes. Both the polynomial
and its height may depend on n. This theorem has no hypothesis about
the later trajectory.

For a hypothetical escape let
\[
      \xi=x\prod_{j\ge0}\left(1+\frac1{3x_j}\right).
\]
If \(\xi\) is algebraic of degree d, **every** n satisfies
\[
     \log\!\left(\min_{j\ge n}x_j\right)
                  \ll_{x,\xi} (s_n+1)^{d+1}(r_n+1).              \tag{2}
\]
In particular, on an escape with positive lower exponential growth
and algebraic corrected height one needs
\[
          (s_n+1)^{d+1}(r_n+1)\gg_{x,\xi} n,\qquad
                         r_n\gg_{x,\xi} n^{1/(d+2)} .
\]
A hypothetical escape with \(r_n=n^{o(1)}\) would automatically have
positive exponential growth. Its corrected height would have to be
transcendental. We do **not** know a reason that this height must be
algebraic. We have no exclusion of an escape or positive cycle.

The method of using holes in iterated sumsets is inspired by
[Bailey, Borwein, Crandall and Pomerance, *On the binary expansions
of algebraic numbers*](https://escholarship.org/uc/item/44t5s388).
Here the coefficients depend on the preceding exponents, the base
is rational, and the second vanishing condition comes from an
ordinary trajectory at the prime two.

## 1. The expansion and its arithmetic

Put \(q=2/3\), \(a_0=x+1\), \(a_j=2^{r_j}-2^{r_{j-1}}\) for \(j\ge1\).
Then
\[
       B_n=F(q),\qquad F(X)=\sum_{j=0}^n a_j X^j.
\]
Indeed the increment \(B_{j+1}-B_j\) is exactly
\(q^{j+1}2^{r_j}(2^{u_j}-1)\). All coefficients are nonnegative.
The support A of F has cardinality \(1+s_n\) and contains zero.
The coefficient sum equals \(x+2^{r_n}\). Also
\(3^n B_n=2^{n+r_n}(x_n+1)\), so \(B_n\) is divisible by
\(2^n\) in the ring of rationals with odd denominator.
[Defect.Path.clearing](Defect.lean) checks the recurrence after
clearing denominators.

Choose the sign of f so its leading coefficient is positive. Set
\[
   D=d+1,\qquad G(X)=F(X) f(F(X))=\sum_j g_j X^j,\qquad
   M=(d+1)H (x+2^{r_n})^D.
\]
Then \(\sum |g_j|\le M\). We have \(G(q)\in 2^n\mathbb Z_{(2)}\)
by the factor F. Here \(\mathbb Z_{(2)}\) denotes rationals with
odd denominator. Write \(hA\) for sums of h elements with repetition.
All indices of nonzero coefficients lie in \(D A\). On
\(D A\setminus dA\), every coefficient is strictly positive,
because only the top power contributes there.

Fix any integer \(0\le N\le n\) such that \(|G(q)|\le q^N\).
For \(0\le k\le N\) put
\[
                 z_k=q^{-k}\sum_{j\le k} g_j q^j.
\]
The displayed partial sum is in \(2^k\mathbb Z_{(2)}\), since its
difference from \(G(q)\) is in \(2^{k+1}\mathbb Z_{(2)}\). Thus
\(z_k\) has odd denominator. Its denominator also divides \(2^k\)
by its defining expression, so **it is an integer**. Moreover
\[
        2z_{k+1}=3z_k+2g_{k+1},\qquad |z_k|\le 1+M.
\]
The size bound uses \(q^{-k}|G(q)|\le1\) and the absolute sum of
the remaining coefficients. Take w the smallest positive integer
with \((3/2)^w>1+M\). In particular \(2^w\ge x+1\).

## 2. Positive terms inside gaps

Let \(L=(dA\cap[0,N])\cup\{0,N\}\) and
\(S=(D A\cap[0,N])\cup\{0,N\}\). Between two consecutive members
\(a,b\) of L, all the coefficients are nonnegative. If
\(g=b-a>16w\) there is at least one strictly positive coefficient at
\(a+v\), with \(g/8\le v\le g/2\).

To see this, \(a\in dA\) as \(a<N\). Put
\(i=\lfloor g/8\rfloor,\ k=\lfloor g/2\rfloor-i\).
If no \(a_v>0\) occurred for \(i<v\le i+k\), then
\[
        2^k(x_{i+k}+1)=3^k(x_i+1).
\]
Coprimality forces \(2^k\le x_i+1\). But \(x_i+1\le2^i(x+1)
\le2^{i+w}<2^k\). This contradiction gives v, and
\(a+v\in DA\setminus dA\). The actual-step assertion, with
\(v=j+1\), is [Defect.Path.supply](Defect.lean).

## 3. Charging length to the support

We show
\[
                       N\le32(2w+1)|S|.                          \tag{3}
\]
Call an index near if it is at distance at most w from S. At any
non-near index \(k\in[0,N]\), the next w coefficients vanish
and those w dates are still in range, since \(N\in S\). Thus
\(2^w z_{k+w}=3^w z_k\), so \(z_k=0\) by integrality and size.

Inside \([a,b)\), for any integer \(0\le h<(b-a)/16\), at least
one of \(a+h,b-1-h\) is near. For \(h\le w\) the left index is
near. Otherwise the gap is longer than \(16w\), and the positive
term just proved is strictly between the two indices. If neither
index were near, the integer sequence would be zero at both
ends of this shorter interval despite having nonnegative forcing
and one strictly positive term. This contradicts the recurrence.

Encode \(t\in[a,b)\) using \(h=\lfloor(t-a)/16\rfloor\). Record
a near index from that pair, one bit for the side, and the
remainder \((t-a)\bmod16\). The near index determines the gap
as a half-open interval. There are at most \((2w+1)|S|\)
near indices, proving (3). This whole counting lemma including
the recurrence and recovery is [Defect.support_bound](Defect.lean).

Now \(|S|\le (s_n+1)^D+1\), \(w\ll_{x,d} r_n+\log(2H)\).
Use the largest eligible N, or the trivial estimate if
\(|G(q)|>1\). Since \(G(q)=B_n f(B_n)\) and
\(0<B_n\le x+2^{r_n}\), the cost of the factor \(B_n\) and
integer rounding is absorbed by the right side. This gives (1).

## 4. The minimum on the remaining path

For an escape the odd states are distinct. By the elementary
[occupation argument](../altitude/SIMPLE.md), for an absolute
\(\sigma<1\) their count up to Y is \(O(Y^\sigma)\), uniformly
also on any tail. Summing over doubled intervals gives
\[
      \sum_{j\ge n}1/x_j\ll m_n^{\sigma-1},\qquad
                      m_n=\min_{j\ge n} x_j.
\]
In particular \(\xi\) exists and is finite. The product stopped at
n equals \(2^{n+r_n}3^{-n}x_n\). Thus \(|\xi-B_n|
\ll_x m_n^{\sigma-1}\), by bounding both the tail of the product
and \(B_n/(x_n+1)\). If \(f(\xi)=0\) is a fixed minimal polynomial,
then \(|f(B_n)|\ll_{x,f}m_n^{\sigma-1}\). Also \(m_n\le x_n
\le 2^n(x+1)\). Use (1) to obtain (2), including the case
of an exactly vanishing value at a finite n.

The finite lemmas above do not formally check the polynomial
composition argument, its application to the lemma hypotheses,
or the limiting step.
