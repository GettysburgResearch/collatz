# From polynomial growth to a sharp dyadic profile

**PROPOSED written theorem.** Use [ENERGY](ENERGY.md) throughout,
including its hypotheses $0<p<\log_3 2$, $p\ne1/2$, its
normalizations for the shortcut map and its dependencies.
We improve the range of the high moment theorem. It suffices to
obtain a **polynomial**, with arbitrary finite exponent, at a
single lower moment. The reason is that a large coefficient forces
one long run occupying a fixed fraction of its length. Splitting
there gives a square-root smoothing estimate at two shorter lengths.
Interpolation can then be iterated downwards in the moment.

For primitive frequencies write
$$
 \mathcal A_n(d)=\sum_{v\bmod 2^n,\ v\ {\rm odd}} A_n(v)^d,
       \qquad A_n(v)=\sum_{q=0}^n|P_{n,q}(v)|,\qquad
 U_n(d)=\sum_{v\bmod 2^n,\ v\ {\rm odd}} |F_n(v)|^d .
$$
Here $P$ is the unnormalized grade contribution of ENERGY §2,
and $F_n(v)=\sum_q P_{n,q}(v)=\widehat\eta_p(v/2^n)$.
Use $U_0(d)=\mathcal A_0(d)=1$.

## 1. Statement

Suppose for some real $D\ge3$ and finite $B\ge0$ that
$$
                      \mathcal A_n(D)\ll(1+n)^B .                 \tag{1}
$$
When $D$ is even, the polynomial bound just on $U_n(D)$
suffices. For every real $d>D$ we obtain both
$$
 \boxed{\displaystyle
   U_n(d)\sim n^{-(d-1)/2}
       \left(\int_{\mathbb R}\phi(x)^d\,dx\right)
       \sum_{\xi\in\mathcal D}|\widehat\eta_p(\xi)|^d
       \sum_{m\in\mathcal M}|C_p(m)|^d }                          \tag{2}
$$
and the same asymptotic for $\mathcal A_n(d)$ with $|C_p(m)|$
replaced by
$$
                      H_p(m)=\sum_{k\in\mathbb Z}|f_p(3^k m)| .
$$
Use the two-coordinate transform $f_p$ of
[PACKETS §2](PACKETS.md) and the Gaussian, dyadic character group
and signed integers prime to six from ENERGY. The constants are
finite and strictly positive.

Equivalently there is a finite threshold $d_*\ge3$ such that
these asymptotics hold for every $d>d_*$, whereas for $3\le d<d_*$
even polynomial growth of the absolute graded moments is
impossible. In fact $d_*=\inf\{d:\sum_n\mathcal A_n(d)<\infty\}$,
and the endpoint itself is left open.
The range in (2) includes every $d$ above any even exponent
at which the summability in [DYADIC (1)](DYADIC.md) is known.
We have no proof of (1) at $D=6$ or $4$, or even a proof that
$A_6(p)=0$ in [ADDITIVE](../global/ADDITIVE.md) at $p=1/3$.
Vanishing of an exponential rate alone would not meet (1).

To justify the even-$D$ assertion, Hölder gives
$$
 \mathcal A_n(D)\le(n+1)^{D-1}
     \sum_{v\bmod2^n}\sum_q |P_{n,q}(v)|^D
 \le(n+1)^{D-1}\sum_{j=0}^n U_j(D).                            \tag{3}
$$
Indeed the middle sum is $2^n$ times the probability that
$D$ independent dyadic sources of law $\eta_p$ have equal
sums modulo $2^n$ on their two halves, **and** that all their
length-$n$ grades agree. The last inequality drops this grade
restriction. Enlarging B if needed proves (1).

## 2. A graded version of the packet estimate

Take $t\ge2$ and $2\le\ell\le t$. For the centered odd
representatives $y\bmod2^t$ with
$$
          y=3^r m,\quad m\in\mathcal M,\qquad
                     2^{\ell-2}\le|m|<2^{\ell-1}
$$
we claim
$$
           \sum_y A_t(y)^d
                \ll_{p,d}(1+t-\ell)^{-(d-1)/2}\mathcal A_\ell(d)
                           \quad (d\ge1).                        \tag{4}
$$
Indeed, use the first $T=t-\ell$ chronological parities for
the prefix in ENERGY (8). For each prefix grade q the prefix
factor in absolute value is
$$
    w_q=\Pr(Q_T=q)\,|M_{T,q}(3^{r-q}m/2^\ell)|
$$
by PACKETS §2. Summing absolutely over the full grade gives
$$
                   A_t(y)\le\sum_q w_q A_\ell(3^{r-q}m).
$$
We have $\sum_q w_q\ll(1+T)^{-1/2}$ exactly as in
PACKETS §4. For grades in a fixed compact range containing
$p$ in its interior and contained in $(0,\log_3 2)$ this
uses the atom bound and the uniform inverse powers of
$1+|r-q|$ from PACKETS (5), and for the remaining grades
use the exponential binomial tail. At $T=0$ (4) is immediate.
Apply weighted convexity with the sum bound on $d-1$
powers. At fixed $r,q$ the characters of order $2^\ell$
on the right are distinct in m. Sum the rapid bound over r
at each central q, or pay $O(1+T)$ for r on the tail.
This proves (4).

## 3. A macroscopic split

For any $d>1$ set $S_n(d)=\sum_{s=0}^n\mathcal A_s(d)$.
We prove the implication
$$
 \boxed{\quad
 1<d_0<d,\qquad S_\infty(d_0)<\infty
        \quad\Longrightarrow\quad
              \mathcal A_n(d)\ll n^{-(d-1)/2} .\quad}             \tag{5}
$$
More explicitly, for **any fixed** $B_1>0$ the contribution
to $\mathcal A_n(d)$ from $A_n(v)\ge n^{-B_1}$ is at most
$$
                  O_{p,d,B_1}\!\left(n^{-(d-1)/2} S_n(d)^2\right).
                                                                    \tag{6}
$$
This bound does not require (1). Under the assumption in (5)
the remaining contribution is at most
$n^{-B_1(d-d_0)}\mathcal A_n(d_0)$. Taking $B_1$ sufficiently
large gives (5).

To prove (6), take an odd v meeting the cutoff and a maximizing
grade. ENERGY §2 supplies a regular path with $O_{B_1}(\log n)$
jumps and $O_{B_1}(1)$ long zero runs. Outside those runs the
total length is $o(n)$. Thus one zero run has length at least
$c n$ for fixed $c=c(p,B_1)>0$. Choose a cut at a pair index i
at least $cn/4$ from each end of that run. Only **boundedly
many** cut positions need be tried over all frequencies, by
using a fixed lattice of spacing $\lfloor cn/8\rfloor$.

Put $l=2i,\ t=n-l$. Both lengths are comparable to n. The
midpoint expansion of ENERGY (11) gives
$$
          v=2^t U+b,\qquad b=3^{R_i} W,\qquad W=2^t x_i
$$
for the centered representative of v. The integer W is odd,
and for some $c'>0$
$$
                |W|2^{-t}\le e^{-c'n},\qquad v_3(W)\ge c'n .
$$
This follows as in ENERGY (12) from the remaining macroscopic
zero run, the regular counts and $p\log 3<\log 2$.
For every j with $|j-pl|\le\epsilon n$ and $\epsilon>0$
small enough, we therefore have
$$
      y_j=3^{-j} b\in 2\mathbb Z+1,\qquad
               |y_j|2^{-t}\le e^{-c'n/2},\quad v_3(y_j)\ge c'n/2 ,
                                                                    \tag{7}
$$
since $|R_i-pl|\le\sqrt n\log n$.
Use ENERGY (8) at this cut, summing absolutely over all grades.
The atypical prefix grades cost exponentially little by the
binomial tail. For the rest, the additional prefix phase due
to b differs from one by an exponentially small amount in mean,
by the fractional moment argument of ENERGY §4 and (7).
The boundedness of every $A_t$ by one and the triangle inequality
now give
$$
       A_n(v)\le
          \sum_{|j-pl|\le\epsilon n}|P_{l,j}(U)| A_t(y_j)
                        +O(e^{-c''n}) .                          \tag{8}
$$
At the cutoff of (6) we can absorb the error on the left.

Raise (8) to d by weighted convexity. For each fixed cut and
j, the pair $(U\bmod 2^l,y_j)$ identifies v modulo $2^n$
since $v=2^tU+3^j y_j$. We may therefore sum over all such
pairs, retaining just (7) on the suffix. By the real bound
there, the shell parameter in (4) is at most $t-c_1 n$
for fixed $c_1>0$ and sufficiently large n. It follows that
the total for the cut is bounded by
$$
 \begin{split}
 &\ll \sum_{U\bmod2^l} A_l(U)^{d-1}
       \sum_j |P_{l,j}(U)|\cdot n^{-(d-1)/2}S_n(d)\\
 &\le n^{-(d-1)/2} S_n(d)^2 .
 \end{split}
$$
In the last line, if $U/2^l$ has order $2^s$, its graded
sequence is the length-s sequence convolved with a probability,
as in ENERGY (10). Hence the sum over U of $A_l(U)^d$ is
bounded by $S_l(d)$. Summing over the bounded number of cuts
proves (6).

## 4. Lowering the moment

There is some finite $d_1$ with $\sum_n\mathcal A_n(d_1)<\infty$.
For example (1) and $A_n(v)\ll n^{-1/2}$ at primitive v by
ENERGY (9) give this for $d_1>D+2(B+1)$. An initial even D
with (1) is available by DYADIC and (3). On the other hand
$\sum_n\mathcal A_n(3)=\infty$ by PACKETS (2). Thus the finite
infimum $d_*$ in §1 satisfies $d_*\ge3$ and summability holds
at every $d>d_*$ by monotonicity. By (5), for every such d,
$$
                      \mathcal A_n(d)\ll_d n^{-(d-1)/2}.          \tag{9}
$$

If (1) holds with $D<d_*$, then $d_*>3$. Choose fixed
$D<d<d_*<d'$ with d and $d'$ sufficiently close to $d_*$
that
$$
     (1-\theta) B-\theta(d'-1)/2<-1,\qquad
                      \theta=\frac{d-D}{d'-D}.
$$
This is possible since $\theta\to1$ and $(d_*-1)/2>1$.
By Hölder between (1) and (9) the displayed exponent gives
a summable bound for $\mathcal A_n(d)$, a contradiction.
Thus $D\ge d_*$ under (1).

## 5. The sharp graded asymptotic

Use the shifted frequencies of ENERGY (3), distinct for large n.
For odd v define $Z_n^+(v)$ to vanish elsewhere and to equal
$$
          n^{-1/2}|\widehat\eta_p(\xi)| H_p(m)
                            \phi((r-pn)/\sqrt n)
$$
on those frequencies. First,
$$
          \sup_{v\ {\rm odd}} |A_n(v)-Z_n^+(v)|
                        \ll n^{-1/2-1/100}.                     \tag{10}
$$
Outside the indicated set use ENERGY §4, starting with
$A_n(v)\ge n^{-1}$. The maximizing grade is large enough
for the same path argument. The omitted grades there have
small **absolute** sum by ENERGY (9), and the bound (15)
there already sums (14) absolutely. Thus it holds for $A_n$.

On the indicated set use all n bits instead of $t=n-\ell$
in ENERGY (17). For $k=r-q$ the exact grade term is
$$
   \Pr(Q_n=q)\,
       \mathbb E[e(\xi X)\psi_{3^k m}(B_n)\mid Q_n=q] .
$$
For $|k|>n^{1/10}$ the same mask estimate applies since
$\log(2+|m|)=O(n^{1/16})$, and the endpoint restriction
$|3^rm|2^{-n}\le1/2$ holds. Outside central grades use
the binomial tail. For $|k|\le n^{1/10}$ the truncation
in ENERGY §5 still works since the additional real frequency
factor $|m|^\theta$ costs only $\exp(O(n^{1/16}))$ against
an exponential in $n^{1/5}$. Thus each central conditional
expectation equals
$$
             \widehat\eta_p(\xi) f_p(3^k m)+O(n^{-1/4}).
$$
Take absolute values with the same error, use uniform Stirling
and sum over k. The tail in $H_p(m)$ is rapid by PACKETS (5)
under the same log-size condition on m. This gives (10).

We also need $\sum_{m\in\mathcal M} H_p(m)^d<\infty$ for
every $d>d_*$. At $a=m/2^\ell$ the first $\ell$ bits of
the intercept series give
$$
 f_p(3^k m)=\sum_{q=0}^\ell
               P_{\ell,q}(3^{k+q}m) f_p(3^{k+q} a).
$$
Indeed the first intercept is $D_w/2^\ell$ with w in
chronological order and the remaining multiplier is
$3^q/2^\ell$. Taking absolute values and summing over k
gives
$$
        H_p(m)\le\sum_j A_\ell(3^j m) |f_p(3^j a)|.
$$
On $2^{\ell-1}\le|m|<2^\ell$, the last factor is
$O_p((1+|j|)^{-2})$ by PACKETS (5). Convexity and bounded
multiplicity modulo $2^\ell$ at each j give a shell sum
of $H_p(m)^d$ bounded by $O_{p,d}(\mathcal A_\ell(d))$.
This proves the desired summability.

For $d>d_*$ the Gaussian Riemann sum and the two converging
series now give (2) and its graded version for the profile
functions $Z_n,Z_n^+$. Choose $d_*<d'<d$. By (9) and the
profile sum, the sum of $d'$-powers of the errors in
ENERGY (4) and (10) here is $O(n^{-(d'-1)/2})$. Use the
uniform saving on the remaining $d-d'$ powers. The total
$d$-power error is $O(n^{-(d-1)/2-(d-d')/100})$, giving
both asymptotics by the triangle inequality. The nonzero
constants follow from PACKETS §5.

[check_bootstrap.py](check_bootstrap.py) tests (3), the
finite graded packet decomposition and the shifted graded
intercept identity. It does not test limiting estimates or
give a numerical threshold.

