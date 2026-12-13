# What the twin-prime estimate gives for individual shifts

**PROPOSED, source-qualified.** This argument uses the actual
asymptotic in [Jared Duker Lichtman, Theorem 1 and the paragraph
after it][L]. It gives a sharp mean-square estimate for the
distribution of the leading coefficients of polynomial twins.
Then it transfers [the odd-count test](NoEndpoints.md) and
the **whole ordinary future** to polynomial pairs. Among the shifts
in the full additive group, one can choose a different test after
seeing each shift. The elementary fourth-moment identity doing the
work is checked in [Twins.lean](Twins.lean).

The regime differs from [PR 238, ROWS][R], which controls the
average over **short** shifts for a test fixed in advance. We
allow shifts of any degree below the polynomial degree and take
the average over this full set. The earlier result has the advantage
that it can constrain the shift to preserve the leading coefficients.

## 1. The exact variance and its scale

Fix an odd prime power $q=p^a>(600ep)^2$ as in [L], e.g.
$q=3^{16}$. Regard the monic polynomials F of degree n as an
affine space over $G_n=\mathbb F_q[T]_{<n}$. Put
$$
    w(F)=n\mathbf1_{\{F\ \mathrm{irreducible}\}},\qquad
    R(h)=\mathbb E_F w(F)w(F+h).
$$
For $1\le m<n$, write $F=H+g$ with the low m coefficients
$g\in G_m$ and remaining high part H. For each h in $G_n$ set
$$
        A_h(H)=\mathbb E_g\, w(H+g)w(H+g+h).
$$
All unspecified expectations are uniform and include zero shifts.
We have the exact identity
$$
 \boxed{\quad
 \mathbb E_h\mathbb E_H|A_h(H)-R(h)|^2
      =\mathbb E_{v\in G_m} R(v)^2-\mathbb E_{v\in G_n} R(v)^2.
 \quad}                                                         \tag{1}
$$
Expand the first square of $A_h$ using two low inputs g and
$g+v$. The four arguments are $F,F+v,F+h,F+h+v$. Given v,
$F,F+h$ are independent uniform monics, giving $R(v)^2$.
Centering subtracts the second term. No four-prime estimate
is required.

Under the input in [L] there is a $c_q>0$ such that
$$
 \mathbb E_{h,H}|A_h(H)-R(h)|^2
      = n^2 q^{-m}+O_q((m+1)^2 q^{-m}+q^{-c_qn}).                \tag{2}
$$
In particular this is asymptotic to $n^2/q^m$ for $m=o(n)$.
Here is the calculation. For nonzero v we use
$R(v)=\mathfrak S(v)+O_q(q^{-c_q n})$ uniformly. The square of
the singular series equals
$$
 \mathfrak S(v)^2=C^2\sum_{D\mid v} a(D),\quad
 C=\prod_P(1-(|P|-1)^{-2}),\quad
 a(D)=\mu^2(D)\prod_{P\mid D}
        \left((1+1/(|P|-2))^2-1\right)
$$
with monic D, irreducible monic P and $|P|=q^{\deg P}$.
All terms are nonnegative, $a(P)=2/|P|+O_q(|P|^{-2})$.
Using at most $q^j/j$ primes of degree j, the Euler product
over degrees through l gives
$\sum_{\deg D\le l}a(D)\ll_q(l+1)^2$. Thus the sum of
$a(D)/|D|$ over degrees at least l is $O_q((l+1)^2 q^{-l})$.
The unsquared singular series is $O_q(n+1)$ for the shifts here,
so squaring the approximation is harmless after decreasing $c_q$.

For v in $G_l$ the probability of being a **nonzero** multiple of
D of degree below l is $1/|D|-q^{-l}$ for $\deg D<l$. Also
$R(0)=n+O_q(n q^{-n/2})$ by the usual count of irreducibles. Hence
for $1\le l\le n$
$$
 \mathbb E_{v\in G_l} R(v)^2
 = C^2\sum_D a(D)/|D| + n^2 q^{-l}
       + O_q((l+1)^2 q^{-l}+q^{-c_q n}).
$$
Subtract the two instances to obtain (2).

For $h\ne0$ let $\mathcal P_h$ be the distribution of H for
uniform F with both F and $F+h$ irreducible, and let U be the
uniform law of H. The singular series is at least $C>0$, so for
all sufficiently large n the law exists for every such shift.
Its density relative to U is $A_h/R(h)$. In particular
$$
  \mathbb E_{h\ne0}\|\mathcal P_h-U\|_{\rm TV}^2
                       \ll_q n^2 q^{-m}+q^{-c_qn}.               \tag{3}
$$
The supremum over tests is **inside** the average over h.
Even $m=2\log_q n+\omega(1)$ suffices for convergence. Conversely
if $q^m=o(n^2)$ the average distance tends to one. Indeed the
fraction of high parts accessible at all is at most
$q^m R(h)/n^2$, whose mean is $O_q(q^m/n^2)$, since
$\mathbb E_h R(h)=(\mathbb E w)^2$. This explains the cost of
discarding low coefficients.

## 2. A single trajectory sample for all observation times

Here the projection from polynomials to ordinary starts is explicit.
Use the true map $T(2u)=u,\ T(2u+1)=3u+2$. First fix a bijection
from the field to $\{0,\ldots,q-1\}$. Read the $n-m$ free high
coefficients as a base-q integer $0\le j<Q=q^{n-m}$ and take
$t=(j+1/2)/Q$. We can sample an ordinary start uniformly from
$1,\ldots,Q$ by taking $j+1$. By (3) its **entire** deterministic
trajectory under $\mathcal P_h$ differs from the reference law
by at most the TV error. This statement applies simultaneously
to the partner, whose high digits follow by adding the high part
of h in the field, without integer carries. For the joint law use
the same digit operation on the reference point. No independence
of the two conditional trajectories is asserted.

For the harmonic test use a second explicit encoding. Fix N, let
$X=2^{N+2}$ and $L=\sum_{x\le X}1/x$. Take as start the least
$x\le X$ satisfying
$$
                         \sum_{y\le x}1/y\ \ge L t.
$$
Under U the law is within $X/Q$ in total variation of the harmonic
law on $[1,X]$, by counting midpoints in each of the X subintervals.
For every $1\le i\le N+2$, on this **same** sample form
$$
 C_{i,h}(r)=L\,\Pr_{\mathcal P_h}
                (x\le2^i,\ Q_i(x)\equiv r\bmod b),
$$
where $Q_i$ is the number of odd departures and $b=b_N\to\infty$
is arbitrary. With $C_i$ as in [NoEndpoints](NoEndpoints.md),
$$
       \max_i\|C_{i,h}-C_i\|_1
                 \le 2L(\|\mathcal P_h-U\|_{\rm TV}+X/Q).         \tag{4}
$$
Use $m=\lceil 6\log_q(N+2)\rceil$ and
$n=m+\lceil\log_q(X(N+2)^3)\rceil$. Then $n\asymp_q N$
asymptotically and the mean square of (4)'s right side is
$O_q(N^{-2})$. Only logarithmically many coefficients are discarded.

Put
$$
         A_{N,h}=\frac1N\sum_{i=1}^N\sum_{r\bmod b}
                           |C_{i+2,h}(r+1)-C_{i,h}(r)|^2 .
$$
The triangle inequality in this normalized Euclidean norm gives
$$
          \mathbb E_{h\ne0}|\sqrt{A_{N,h}}-\sqrt{A_N}|^2
                                               \ll_q N^{-2}.     \tag{5}
$$
Consequently, with the analytic inputs of NoEndpoints, if all
positive integers reach 1 then the **mean** of $A_{N,h}$ tends
to zero. If even one misses 1 then the means have strictly
positive lower limit. More strongly, draw one nonzero shift at
each N with the indicated uniform marginals, with any dependence
between draws. Almost surely $A_{N,h}\to0$ in the first case
and $\liminf A_{N,h}>0$ in the second by (5) and Borel–Cantelli.
Each individual statistic uses only finite rational calculations.
The theorem does not bound the work needed to form the statistic.

## 3. Using all the digits with ordinary place values

There is also a direct application which keeps the low coefficients
in the ordinary starting integer. Here we use the additional
[PR 238 digital sieve][S] and [counted merger inputs][T] as
source-qualified written arguments. Use exactly their notation
$$
 X(F)=1+\sum_{j<n} b(f_j)q^j,\quad
 Y(x)=(Q_K(x),T^K x),\quad K=\lfloor c_q n/\log(2n)\rfloor ,
$$
where b is their digit bijection and $c_q$ sufficiently small.
Take $100\log_q(2n)\le m=o(K)$. For a fixed h compare the
**joint** Y values of F and $F+h$ under their twin condition
with the joint law for the **same h** under uniform F. Let
$\Delta(h)$ denote this total variation distance. Then
$$
             \mathbb E_{h\ne0}\Delta(h)^2
                 \ll_q (m+1)/K+n^2 q^{-m}+q^{-c_q' n}.           \tag{6}
$$
Indeed replace F and $F+h$ in the Y tests by their respective
high parts H and $H+h_{\rm high}$. Given g each ordinary
displacement from its own high part is fixed, of magnitude at
most $q^m$. The cited counted merger bound and the sieve, which
is uniform over **all** nonzero h of degree below n, give
$O_q(\sqrt{(m+1)/K})$ error probability for each replacement.
For the second one one may equally start at $F+h$ with shift $-h$.
The same bound holds under the unweighted law. After replacement
the pair is a function of H for the given h, so (3) and the triangle
inequality give (6). This step does not assume that the two high
parts agree. The conditional distributions can be tested against
any h-dependent event in the two entire futures from date K.

A uniform nonzero h and then a uniform twin pair therefore give,
after forgetting h, asymptotically the product of the two ordinary
Y laws in total variation. Under the comparison law F and $F+h$
are uniform distinct monics, which differ from two independent
samples by at most $q^{-n}$. The order of drawing the shift and
then drawing the pair matters.

**Remaining question.** The two-prime asymptotic supplies the
sampling accuracy, even in an absolute norm for the unnormalized
harmonic test. It supplies no cancellation estimate for the
matched differences in (5). An upper bound tending to zero on
even one subsequence of the means in (5) for the twin statistic
itself would suffice. No result here concerns twin primes among
ordinary integers.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
[R]: https://github.com/GettysburgResearch/collatz/blob/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins/ROWS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins/SIEVE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins/README.md
