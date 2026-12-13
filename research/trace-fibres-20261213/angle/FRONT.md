# Measuring the fluctuations at the transition between rational and integer rows

**PROPOSED written theorem, source-qualified.** Use the notation,
map, invariant mark f and hypotheses of [LIFTS](LIFTS.md), plus
[LONG](LONG.md) and its stated inputs. The existence of an ordinary
mean is needed to identify the constant in LIFTS, and is **not**
needed for the following fluctuation formula.

Choose real s and put
$$
 Y_n(s)=2^{\lambda n+s\sqrt{2n}},\qquad
 M_s=M_{n,Y_n(s)},\qquad B_n=\lfloor n^\theta\rfloor,\qquad
                   0<\theta<1/2 .
$$
All rows are functions of the same uniform ternary unit u.
Let $E_b$ project onto the low b trits, $D_b=E_b-E_{b-1}$,
and put $M_s^\circ=M_s-E_{B_n}M_s$. Write $V=\pi(|f-\beta|^2)$
as in LIFTS, $Z$ standard normal, and
$\overline\Phi(z)=\Pr(Z>z)$.

**Theorem.** For each fixed s and t, as finite complex measures
on the closed nonnegative half-line,
$$
 \boxed{\displaystyle
 n^{1/4}\sum_{r>B_n}
     \langle D_r M_s,D_r M_t\rangle\,\delta_{r/\sqrt n}
    \ \Longrightarrow\
 \frac{V}{\pi\sqrt x}
         \overline\Phi\big(\sqrt2\max(s,t)+\lambda x\big)\,dx .}    \tag{1}
$$
Here $\pi$ in the denominator is the numerical constant. In
particular
$$
 \boxed{\displaystyle
  n^{1/4}\langle M_s^\circ,M_t^\circ\rangle\ \to\
       \frac{2 V}{\pi\sqrt\lambda}
          \mathbb E\sqrt{(Z-\sqrt2\max(s,t))_+}.}                    \tag{2}
$$
Consecutive disjoint increments in s are asymptotically
orthogonal at this normalization. We assert no Gaussian
limit for the rows. For two independent units conditional
on equality of the first $B_n$ trits, the mean squared
difference at s equals twice the left covariance before
normalization, with $t=s$. This is an observable using
only two samples. We do not bound the variance of
$E_{B_n}M_s$ on the finer scale here.

For the indicator of failure, the right side of (2) with
$s=t=0$ is positive if even one positive integer fails, by
positivity of the odd landing law and $f(1)=0$. This is
a necessary signature of a counterexample, without an
exclusion of that signature.

## 1. A formula for each conductor

Take the small buffer exponent $\alpha$ of LONG at
$\epsilon=1/100$, put $h=\lceil r^\alpha\rceil$ and
$G_r=D_r H_{r+h}$. The symbol R denotes $R g(u)=g(u/2)$
on trit units, with division modulo the indicated power
of three. In a fair bit walk let $L_i$ be the date of
the i-th one (first date numbered one), with $L_0=0$.
Set $W=\log_2 Y_n(s)$, and put
$$
       m=n-r-h+1,\qquad
     \mathcal P_s g=\mathbb E[
       1_{\{L_m\ge W+\gamma m\}} R^{L_m-1}g].
$$
The operator depends on n and r. For
$B_n<r\le\sqrt n\log n$, uniformly,
$$
       \|D_r M_s-\mathcal P_s G_r\|_2\ll n^{-1/2+1/32}.             \tag{3}
$$
For $\sqrt n\log n<r\le n$ the left field $D_r M_s$
alone has norm $O_A(n^{-A})$ for every fixed A.

We give the exact counting argument, because trit
restriction and the time of the first odd bit both matter
at this precision. For $0<r\le d$ define at a physical
interval I of length w
$$
 F_{d,I}(u)=\frac{1}{3^{d-r}w}
       \sum_{\substack{a/3^d\in I\\ a\equiv u\bmod3^r}}
                           f(a/3^d) .
$$
Use positive intervals and the left-open convention. The
initial field for $I=(0,Y_n(s)]$ and $d=n$ is $E_r M_s$.
Let $D_r$ act on this field. For any prescribed binary word
of length k and grade q on the initial inputs, with $n-q\ge r$,
the term of the field **before** taking $D_r$ is exactly
$$
                   2^{-k}R^k F_{n-q,I'} ,                          \tag{4}
$$
where $I'$ is its affine image interval of width
$w'=Y_n(s)3^q/2^k$. Indeed every final numerator b gives
one initial numerator by reversing the steps on the
stated grids. A step of grade zero has inverse numerator
$2b$, and a one has inverse $2b-3^{d'}$ with $d'$ the
destination depth. These give the required parities and
preserve positivity on the image interval. Thus
$a\equiv 2^k b\bmod3^r$. The normalizations give the
fair probability exactly. Formula (4) allows stopping
on any partition by prefixes not passing depth r. At
bounded-below widths all fields are bounded. In the stop
below the depth or width condition is necessarily met
by a deterministic finite date for each n.

With $Q_k$ the fair count let
$$
 Z_k=k-\gamma Q_k,\qquad
 \tau=\min\{k: Z_k> W\},\qquad \sigma=\tau\wedge L_{n-r}.
$$
Thus the physical width drops below one at $\tau$, by
an even step, remaining at least $1/2$. At the other
stop the terminal depth is r and width at least one.
The dates cannot tie.

### Wide intervals

At depth r on **any** interval of width $w\ge4$ we have
$$
                  \|D_r F_{r,I}\|_\infty
                              \ll_A (\log w)^{-A}                   \tag{5}
$$
for all fixed A. Use [LIFTS (4)](LIFTS.md) with the two
affine images of I replacing the initial intervals there.
Its removal of a trit of the translate index was uniform
in the position. The odd branch after removing that
restriction depends only on $u\bmod3^{r-1}$ and so
vanishes after applying $D_r$. This also holds for $r=1$,
when that branch gives an ordinary average independent
of u. Continue on the even branch for half the binary
log width, paying the geometric weights on all errors
and an inverse power of w on the remaining bounded field.

By the exponential drawdown estimate in LIFTS §3,
the maximum through $L_i$ differs from $L_i-\gamma i$
by $O_A(\log n)$ outside probability $O_A(n^{-A})$,
uniformly in $0\le i\le n$. At $L_{n-r}<\tau$ pay
(5) if the width is at least $2^{n^{1/32}}$. For smaller
widths in this case,
$L_{n-r}-\gamma(n-r)$ lies within $n^{1/32}$ of W.
This costs $O(n^{-1/2+1/32})$ by the maximum atom bound
when $r\le\sqrt n\log n$. For larger r both this event
and the width crossing before $L_{n-r}$ cost $O_A(n^{-A})$
by exponential deviations: the gap from the mean is at
least a fixed positive multiple of $\sqrt n\log n$,
and the centered geometric gaps have exponential moments
near zero. This proves the claimed upper tail.

### Small intervals and the first odd time

It remains to analyze $\tau<L_{n-r}$ in the range of (3).
Write $d=n-Q_\tau$. We claim that for $d\ge r+h$
the mark on the terminal interval I in (4) satisfies
$$
       D_r F_{d,I}=U K^{d-r-h}G_r+O_{L^2,A}(n^{-A}),
       \quad U=\sum_{v\ge0}2^{-v-1}R^v,\quad K=R U .               \tag{6}
$$
This holds on intervals of width $[1/2,1)$ with endpoints
bounded by any fixed power of n. The constants can depend
on the power and on $\theta,\alpha$. For the intervals in
(4) this restriction costs as little as desired. The
left endpoint is the affine image of zero and has bounded
square-root moment at each deterministic date by contraction
on fair bits. Use a union bound through $O(n)$ dates,
discarding later stops by the exponential tail of $L_n$.

To prove (6) write each input numerator as $2^v$ times
an odd one. The contribution with given v is exactly
$2^{-v-1}R^v$ applied to the odd-grid field of SIGNED
with the normalized indicator of $2^{-v}I$ as physical
density. For $v\le C\log n$ replace this density by
$\frac12 1_{(0,2]}$ using SIGNED (1) and (5) there
with $d-r\ge h\gg n^{\theta\alpha}$. The support and
variation are polynomial in $d-r$, and the residue is
retained. The odd mark agrees by invariance. This
gives a rapid error in mean absolute value and also
in norm by the uniform lattice count. The tail over v
costs $O(2^{-\lfloor C\log n\rfloor}+3^{r-d})$ by
counting the single divisibility condition together
with the residue. Now apply SIGNED (7) to $D_r H_d$,
using $h\gg n^{\theta\alpha}$. This proves (6).

The crossing with $d\ge r+h$ is exactly $\tau<L_m$.
Crossings with $r<d<r+h$ cost $O((h+\log n)/\sqrt n)$.
Indeed compare maxima through $L_m$ and $L_{n-r}$ to
their terminal values as above. The extra gaps have
total $O_A(h+\log n)$ except with rapidly small probability,
so a change of side requires $L_m-\gamma m$ within that
distance of W. In these assertions one can fix any
sufficiently large error power before choosing constants.

After $\tau$ continue with fresh fair bits. Conditional
on the past, the exponent in $R^\tau U K^{d-r-h}$
has exactly the distribution of $L_m-1$. Indeed the
initial zeros before the first one have the law in U,
and the next $d-r-h$ gaps have the law in K. Thus the
remaining operator after averaging is
$\mathbb E[1_{\tau<L_m}R^{L_m-1}]$. Replace its event
by $\{L_m\ge W+\gamma m\}$ at probability cost
$O((\log n)/\sqrt n)$ by drawdown and the atom bound.
All omitted fields are uniformly bounded, so this
finishes (3).

## 2. Correlation with the clock cut in two places

For the h used here put
$$
            a_r=\frac1{\sqrt{8\pi}}\sum_{|j|\le r^{1/8}} c_j.
$$
We use the conclusion of LAW §§2–3,
$$
 \sum_{r\le R}|a_r|\ll \sqrt R,\qquad
       N^{-1/2}\sum_r a_r\,\delta_{r/N}
                \ \longrightarrow\ \frac{V\,dx}{\pi\sqrt x}
                    \quad\text{vaguely}.                           \tag{7}
$$
That proof holds with this smaller positive buffer exponent:
SIGNED still gives an arbitrary power of r as error, and
both short and long correlation bounds used in LAW hold
by DETAIL or LONG. The proof of the vague limit used
the convergence of the total variance, so it applies also
when $V=0$.

For $B_n<r\le\sqrt n\log n$, define the truncated clock masses
$$
      w_s(k)=\Pr(L_m=k)1_{\{k\ge\log_2 Y_n(s)+\gamma m\}},
      \qquad p_j=\sum_k w_s(k)w_t(k+j).
$$
The covariance of the two fields in the main term of
(3) is $\sum_j p_j c_{-j}$ by a common translation
of the input. In particular
$$
  p_j\ll n^{-1/2},\quad
  |p_j-p_0|\ll |j|/n,\quad
  \sum_{|j|>\sqrt n\log n}p_j\ll_A n^{-A}.                          \tag{8}
$$
These follow from the maximum mass bound, variation at
most twice the maximum mass by unimodality after the cut,
and exponential deviations. By the lattice local limit
theorem for aperiodic geometric gaps,
$$
       \sqrt{8\pi n}\,p_0
               =\overline\Phi(\sqrt2\max(s,t)+\lambda r/\sqrt n)+o(1)
                                                                  \tag{9}
$$
uniformly on compact ranges of $r/\sqrt n$. In fact
$L_m$ has mean $2m$ and variance $2m$, and the larger
cut differs from the mean by
$\sqrt{2n}\max(s,t)+\lambda(r+h-1)$. Squaring the
normal density halves its variance after normalization.
Tails in the local limit calculation are controlled by
the maximum mass times the discarded probability. Also
$\sqrt n\,p_0\ll_{s,t}\exp(-c r^2/n)$ for all r in
the given range by the same maximum mass bound and
the exponential deviation estimate.

We claim, in the sum of absolute errors over these r,
$$
 \langle\mathcal P_s G_r,\mathcal P_t G_r\rangle
                  =\sqrt{8\pi}\,p_0 a_r+\mathrm{error}_r,\qquad
                  \sum_r|\mathrm{error}_r|=o(n^{-1/4}).           \tag{10}
$$
For $|j|\le r^{1/8}$ the replacement of $p_j$ by $p_0$
costs $O(n^{-1}r^{1/4}h/\sqrt r)$ per r by DETAIL (1)
and (8), sufficient on summing. For larger absolute
shifts through $\sqrt n\log n$ use LONG (1) on dyadic
ranges, which are polynomial in r because $r>B_n$.
The powers in the next bound are displayed to track
the lower endpoint. With $\epsilon=1/100$ the total
cost is at most a constant times
$$
 \frac{\log n}{\sqrt n}
  \sum_{B_n<r\le\sqrt n\log n} r^\epsilon
     \left(r^{-5/8}+r^{-1}+
                 n^{1/4}\sqrt{\log n}\,r^{-3/2}\right)
                        =o(n^{-1/4}).
$$
The three bounds correspond to $J\le\sqrt r$,
$\sqrt r<J\le r$ and $J>r$. The remaining tail is
negligible by (8). This proves (10).

## 3. The scale of the fluctuations

Apply (7) with $N=\sqrt n$ to (9) and (10).
Using the floor of N gives the same limit by the local
variation bound. Near zero the contribution of
$r\le a\sqrt n$ to the rescaled main term is
$O(\sqrt a)$. Above $b\sqrt n$ it has a vanishing
tail as b increases by the exponential bound after (9)
and (7) in dyadic blocks. This proves (1) with the
operator fields, including convergence of the total
covariance. In particular their summed squared norms
are $O(n^{-1/4})$ for either parameter.

By (3) the summed squared norm of the replacement
errors is $O(n^{-1/2+1/16}\log n)=o(n^{-1/4})$.
Cauchy–Schwarz transfers (1) in total variation of
the difference of the two discrete measures, and the
upper tail beyond $\sqrt n\log n$ is negligible by
§1. Integrating the displayed limit in (1) by first
fixing Z gives (2). The max in (2) directly gives the
zero limiting covariance for disjoint increments.
