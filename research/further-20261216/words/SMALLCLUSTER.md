# Any fixed number of clustered earlier dates with small states

**Proposed written theorem.** Assume rational abc and the rational-point
Vojta inequality of [Triples](../offsets/TRIPLES.md). Use the notation of
[Clusters](../offsets/CLUSTERS.md). Take any fixed number r of earlier dates
\[
    1\le n=n_1<\cdots<n_r<N,\qquad A_{n_r}-A_n=o(N),
\]
on trajectories of distinct odd states. The launches X may vary subject
to \(\log_2 X=o(N)\). For arbitrary integers \(k\ge2\) and coefficients
with \(k\nmid B_N\), we have
\[
 \boxed{\displaystyle
 \liminf\frac1N
   \sum_{q\,\mathrm{prime}:\ k\nmid B_N v_q(C_N)
                       +\sum_{j=1}^r B_{n_j} v_q(C_{n_j})}
                         \log_2 q>0 .}                          \tag{1}
\]
The result allows arbitrary moduli and coefficients varying with N.
For large states it follows from Clusters. The argument here treats
small states by factoring polynomials over a parameter field.
For arbitrary r we do not infer that a prime occurs exactly once
across the offsets from this argument.

## 1. Setup

Suppose the sum in (1) is \(o(N)\). Along a subsequence either
\(\log x_n\gg N\) or \(\log x_n=o(N)\), writing binary logs throughout.
A single terminal label is excluded by the ordinary abc estimate
\[
      \log(C_N/\operatorname{rad} C_N)\le\log x_N+o(N),
       \qquad\log x_N\le(\gamma-1)N+o(N),\quad
       \gamma=\log 3,                                          \tag{2}
\]
as in [Private §2](../offsets/PRIVATE.md). The same proof applies to
varying X with log weight \(o(N)\), since any common gcd in the abc
equation divides X. The full terminal weight is
\(\log C_N=\gamma N+o(N)\), and the full weight in primes of repeated
order is at most twice the excess in (2). Thus we can also exclude
\(n=o(N)\), since all earlier dates would then have negligible weight.
Take \(n\gg N\).

In the large-state case the earlier offsets are pairwise
nearly coprime. More precisely every gcd divides an inner offset
whose log is \(o(N)\) by the short clock span. Each earlier excess
is at most \((\gamma-1)n+o(N)\) by (2). Thus primes occurring exactly
once across any nonempty sublist of earlier labels have weight
\(\gg N\). The same holds for every sublist containing the terminal
label by Clusters (1) if at least two earlier labels remain.
For just one earlier label and the terminal label, we give a
two-label argument in §4 below.

In the small-state case all earlier states have log \(o(N)\) by the
short clock span, so the same pairwise gcd and individual excess
argument applies to sublists of earlier labels.

Divide the coefficients and modulus by their joint gcd, reduce
modulo a prime p dividing the new modulus, and remove coefficients
vanishing modulo p. As in [Coefficients §1](COEFFICIENTS.md), the
new violating-prime weight is still \(o(N)\). At least one coefficient
survives. The preceding observations allow us to assume all surviving
coefficients are nonzero and the terminal label survives, with at
least one earlier label. Relabel the earlier list in order.

## 2. The parameter curve for small states

For \(\log x_n=o(N)\), put
\[
       U=2^{A_n}/3^n,\quad Y_i=2^{A_i}x_i/(3^i X),\quad y=Y_N,
       \qquad c_j=Y_{n_j}/U .
\]
The \(c_j\) are positive, distinct and of log height \(o(N)\).
Indeed they use only the earlier states, X, and the clock and date
differences within the short interval. The valuations at two and
three, and the heights, satisfy
\[
 \begin{array}{lll}
  v_2(U)=A_n=\gamma n+o(N),&v_3(U)=-n,&h(U)=\gamma n+o(N),\\
  v_2(y)=A_N,&v_3(y)=-N-v_3(X),&h(y)=\gamma N+o(N).
 \end{array}
\]
We use \(Y_i=1+C_i/(3^i X)\) and the real size bound in Clusters §1.

Use the moving-parameter argument of
[Moving](../states/MOVING.md) and Clusters §2 over the parameter
\(\theta=(X,c_1,\ldots,c_r)\) of log height \(o(N)\).
Choose a generic sequence on a minimal irreducible locus of
\((\theta,U,y)\). Write K for the function field of the parameter
locus. The relative dimension is positive by the ordinary root
height bound, since \(h(U)\gg N\).

In relative dimension two take the product boundary at
\(0,\infty,1/c_j\) on the U-line and \(0,1,\infty\) on the y-line.
As in Clusters §2 its log canonical height is at least
\(r h(U)+h(y)-o(N)\). The zero and pole counts away from two and
three cost at most \(\log x_N+o(N)\), since U is a unit there.
The remaining contact count is at most
\[
                    \tfrac12(rh(U)+h(y))+o(N) .
\]
Indeed primes of order one across the product of all labels violate
the relation, and poles or coincidences of the moving targets outside
the fixed places have total log weight \(o(N)\). Thus Vojta gives
\(\gamma N/2\le(\gamma-1)N+o(N)\), impossible.

In relative dimension one, take the reduced boundary over the
generic fiber at all preimages of \(U=0,\infty\) and \(y=\infty\).
The truncated counts outside two and three cost \(o(N)\).
By Moving the geometric generic curve has genus zero and at most
two boundary points on each component. Indeed the components are
conjugate. The function U is nonconstant, so exactly one point lies
over zero and one over infinity.

For precision, let \(K_0\) be the algebraic closure of K inside the
function field of the full locus. This is a finite extension of K.
Every fixed element of \(K_0\) specializes along our sequence to
rational numbers of log height \(o(N)\), by its algebraic equation
over K and the root height bound. Over \(K_0\) the generic curve is
geometrically integral. The unique zero and pole of U are rational
there. Choosing them as zero and infinity of a rational parameter T
gives
\[
      U=cT^a,\qquad y=P(T),\qquad
      c\in K_0^*,\quad a\ge1,\quad P\in K_0[T,T^{-1}].
\]
At the sampled points T is rational, since it is a rational function
on the full locus. It has
\[
     v_2(T)=A_n/a+o(N),\quad v_3(T)=-n/a+o(N),\quad
     h(T)=\gamma n/a+o(N).
\]
The total absolute valuations outside two and three, weighted by log
prime, are \(o(N)\) by \(U=cT^a\).
The least exponent m of P dominates at two and the largest b at
three, because the coefficients have negligible heights. Therefore
\[
     1\le m\le b,\qquad
     A_N=m\gamma n/a+o(N),\qquad N=bn/a+o(N).
\]
In particular P is a polynomial. Since \(A_N-A_n\ge N-n\),
\[
                  m-a\ge(b-a)/\gamma,\qquad b\ge a.             \tag{3}
\]

## 3. Factoring at the roots

At each geometric root of the polynomial product
\[
             (1-P(T))\prod_{j=1}^r(1-c c_j T^a)
\]
the weighted sum of the orders is zero modulo p, on a subsequence.
To justify the assertion with varying p, form the reduced product F
of the monic irreducibles over \(K_0\) for which this is false. There
are finitely many choices. Suppose its degree f is positive on a
subsequence. Adjoin the coefficients of these factors and of the
displayed parametrization to the parameters. Their heights are
\(o(N)\) and their function field is algebraic over K. The coordinate
T is still transcendental over that field. Use the moving product
argument of Clusters §2 on the T-line at \(0,\infty\) and the roots
of F. The degree of the log canonical bundle on the generic fiber
is f, so its height is at least \(f h(T)-o(N)\). Zero and infinity
cost \(o(N)\). Outside primes of total weight \(o(N)\), including
those of the fixed nonzero discriminants, resultants, coefficients
and leading terms under specialization, a prime of order one on
\(F(T)\) violates the relation. Its log weight is therefore negligible
in total. All remaining finite contacts with F cost at most
\(f h(T)/2+o(N)\) after truncation. This contradicts Vojta.

Choose one prime p and list of nonzero coefficients satisfying the
resulting geometric order conditions. The factors \(1-c c_j T^a\)
are pairwise coprime with simple roots. At each of the a roots of
the jth factor the order in \(1-P\) is congruent to
\(-B_{n_j}/B_N\) modulo p. At other roots the order is divisible by
p. Consequently
\[
                1-P(T)=G(T)^p\prod_{j=1}^r(1-c c_j T^a)^{e_j},
           \qquad 1\le e_j<p,\qquad G(0)=1 .
\]
The polynomial G may be taken over \(K_0\), by factoring over that
field and normalizing at zero. By (3) we have \(\deg G\le b/p<m\).
**Every exponent of G is a multiple of a.** Otherwise the first
exponent not divisible by a has coefficient on the right equal to
p times the corresponding nonzero coefficient of G. Its degree is
less than m, which is impossible. Thus P itself belongs to
\(K_0[T^a]\).

Write \(y=Q(U)\) with \(Q\in K_0[U]\), of degree \(d=b/a\)
and order \(h=m/a\). Each of the r distinct roots \(1/c_j\) is a
root of \(1-Q\), and all other roots have multiplicity at least
two. Specialize at a sufficiently late term, preserving degrees
and root multiplicities. The r specified roots are distinct positive
real numbers. If the number of distinct roots of \(1-Q\) is R, then
\(R\le(d+r)/2\). The derivative has \(h-1\) zeros at zero,
\(d-R\) zeros at the roots counted by excess multiplicities, and at
least \(r-1\) more by Rolle between the specified roots. For the last
step, if other real roots intervene, use two consecutive distinct
roots in each interval to keep the derivative zero disjoint from all
roots. Therefore
\[
             d-h\ge(d-r)/2+r-1,\qquad 2h\le d-r+2 .
\]
Yet (3) gives \(h\ge1+(d-1)/\gamma\), hence \(2h>d+1\) for
\(d>1\). The only possibility is \(d=r=h=1\). Then
\(Q(U)=c_1 U\), giving \(Y_N=Y_n\) on the actual sequence.
This contradicts strict increase.

## 4. The case of just two labels with varying launch

We give the moving version because (1) permits varying launches.
In fact a stronger pair statement holds. For \(n\gg N\), primes of
order one in \(C_n C_N\) have log weight \(\gg N\).
Suppose otherwise. The generic plane case is immediate from
Triples §2, applied to \((Y_n,Y_N)\). Indeed the additional finite
denominators at primes dividing X cost \(O(\log X)=o(N)\) in the
star count at 1 and in the star at 0. All normalized real coordinates
are bounded and at least 1. The estimate there yields
\[
     \log(C_n C_N/\operatorname{rad}(C_n C_N))
                            \le(\gamma-1)N+o(N).
\]
Hence we may work on an ordinary fixed curve in the normalized
coordinates. We spell out why the polynomial description continues
to hold with the small extraneous denominators.

On the normalization take the reduced pole divisor of both
coordinates. Its truncated count is at most \(\log X+O(1)=o(N)\),
since \(Y_n,Y_N\) are integral away from three and primes dividing X.
The proof of Triples §3 goes through with this error. Indeed the
height of the larger coordinate is \(\gamma N+o(N)\); the
normalization has genus zero by Vojta and has at most two poles
in total. If there were two poles, adding the reduced inverse image
of zero of \(Y_N\) away from the poles would subtract a positive
multiple of N from the count, by \(v_2(Y_N)=A_N\ge N\).
With just one pole, write the coordinates as rational polynomials
\(P(t),Q(t)\). The two-adic limiting common zero of these polynomials
has multiplicity at least \(\deg Q/\gamma>\deg Q/2\) in Q by the
same count as in Triples §3, so it is rational. Translate it to 0.

Put \(a=\deg P\), \(b=\deg Q\), \(m=\operatorname{ord}_0P\),
\(l=\operatorname{ord}_0 Q\), \(H=h(t)\), and \(w=\lim v_2(t)/H\).
With \(\alpha=1/\gamma\) and \(d=1-\alpha\), we have
\[
    H=\gamma N/b+o(N),\qquad n/N\to a/b,\qquad
    0<a\le b,\quad m\le l,\quad
    wm\ge\alpha a,\quad wl\ge\alpha b,\quad \alpha\le w\le1.
\]
The argument of Coefficients §2 also gives
\[
                    d(b-a)\ge w(b-l)+(1-w)m .                  \tag{4}
\]
For clarity, the real parameters remain bounded and cannot approach
0 since \(1<Y_n<Y_N\ll1\). If the nonzero polynomial \(Q-P\)
is exponentially small there, pass to an approached real root
\(\xi\ne0\), of multiplicity at most \(b-m\). Vojta on the
parameter line with reduced targets \(0,\infty\) and the conjugates
of \(\xi\) gives
\(-\log|t-\xi|\le H-v_2(t)+o(N)\), as the pole count now costs
\(o(N)\). Thus
\[
             -\log|Y_N-Y_n|\le (b-m)(1-w)H+o(N)
\]
also when there is no exponential smallness, taking subsequences of
the normalized logs. In the other direction the real gap is a sum
of at most N terms \(Y_i/(3x_i)\), \(n\le i<N\). The growth
inequality \(x_{i+1}+1\le(3/2)(x_i+1)\) bounds its negative log
below by \(\log x_N-(\gamma-1)(N-n)-O(\log N)\), that is,
\((b-wl-d(b-a))H+o(N)\). Comparison gives (4).

Every root of \((1-P)(1-Q)\) must have multiplicity at least two.
Otherwise apply Vojta on the parameter line with boundary
\(0,\infty\) and all simple roots of the product. With f such roots,
its log canonical height is \(fH+O(1)\). Outside primes of log
weight \(o(N)\), an order-one contact with those roots gives a
prime occurring exactly once across the two offsets. The total
truncated count is thus at most
\((1-w)H+fH/2+o(N)\), a contradiction to \(w>1/2\).

Now \(1-Q\) alone has at least l distinct roots, by differentiating.
Thus \(2l\le a+b\). If \(a<b\), (4) forces \(w\le2d\), while
\(wl\ge\alpha b\) gives \(a/b\ge\alpha/d-1>0.7\).
Consequently \(m\ge\alpha a>(b-a)/2\), so the right side of
(4) is at least \((b-a)/2\), impossible. If \(a=b\), then (4)
forces \(l=b\). All b roots of \(1-Q\) are simple and must also be
roots of \(1-P\). The degrees and constant terms agree, giving
\(P=Q\), again impossible. This proves the pair statement and
completes (1).
