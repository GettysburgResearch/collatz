# The volume carrying the stationary mass

**PROPOSED written theorem.** Use the law $\mu$ on
$\mathcal S$, Haar probability H and effective length
$a=\min(m/\nu,2k)$ of [BOXES](BOXES.md). Put
$D_A=[0,A)\times\mathbb Z_3$ for a sufficiently large
fixed integer A. Write $\pi$ for projection to
$\mathcal S$. Consider the decreasing sets
$$
     E_t=\pi\left(\bigcup_{l\ge t}
                    \bigcup_{|w|=l}F_w(D_A)\right),\qquad t\ge1 .
$$
The words are unrestricted affine compositions.
Then
$$
        \boxed{\displaystyle
              \mu(E_t)=1,\qquad H(E_t)\sim1/\sqrt{\pi t}.}        \tag{1}
$$
In constants such as $\sqrt{\pi t}$ we use the usual
number $\pi$. Normalized Haar sampling on $E_t$ leads
to a Brownian meander in [MEANDER](MEANDER.md).

Let f denote a smoothed density of BOXES or the cell
density for the nested partitions of [PROCESS §1](PROCESS.md),
with any fixed dyadic length adjustment b and shift.
The density is viewed here on Haar space. Then
$$
 \boxed{\displaystyle
       \int f^p\,dH\sim(2\sqrt a)^{p-1}
                        \frac2{\sqrt\pi}\Gamma((p+2)/2)
                           \quad\text{for every }p>0 .}           \tag{2}
$$
The extension to $0<p<1$ uses a volume bound in
addition to the distributional limit. In fact if
Y is sampled with density f and $M=f(Y)/(2\sqrt a)$,
then $M\Rightarrow\mathcal R_1$ with all real moments
of order **strictly above $-1$**. For finite k,
$\mathbb E[1/M]=2\sqrt a$ exactly. On the part of the
volume carrying nearly all the mass we have convergence
even of the first reciprocal moment, as specified below.

For the nested observations $Z_j$ at the original sample
of PROCESS with $a_j\sim\beta j$, the almost sure law is
$$
 \boxed{\displaystyle
       \lim_{j\to\infty}\frac{\log Z_j(\bar X)}{\log j}
           =\frac12,\qquad
       \liminf_{j\to\infty}\frac{Z_j(\bar X)}{\sqrt j}=0,\quad
       \limsup_{j\to\infty}\frac{Z_j(\bar X)}{\sqrt j}=\infty .}   \tag{3}
$$
These conclusions also hold for the density in symmetric
intervals at the sample, with the indicated ternary balls.

Beyond BOXES and PROCESS we use the simultaneous
support count in
[PR 232, DYADIC_CORES (3), (6)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
with its stated inputs, including the small-class
bounds of PR 230.

## 1. Volume from fine diagonal grids

Work before projection with Lebesgue times ternary
Haar measure. For fixed $t\le T$ the finite union
of all $F_w(D_A)$ at lengths $t\le |w|\le T$ is a
finite union of products of bounded real intervals
and ternary cylinders. Its volume is the limit, as
$h\to\infty$, of $2^{1-h}$ times the number of points
of the form
$$
                    (v,v),\qquad v=u/2^h,\quad u\text{ odd}
$$
in the union. This holds on each such product because
the numerator is restricted to one odd progression
modulo twice the cylinder modulus, and extends to
finite unions by inclusion-exclusion.

For $h>T$ the diagonal points are exactly those of
$\bigcup_{t\le l\le T} K_{h,l}(A)$ in DYADIC_CORES.
In fact the inverse under a length-l word is diagonal
of denominator dividing $2^{h-l}3^q$, where q is the
grade. Ternary integrality removes all threes, and the
odd numerator gives exact denominator $2^{h-l}$.
The real interval condition is the one in the grid
definition. By (3), (6) there on the whole real line,
uniformly in $h>T$ as t grows, the count is at most
$$
                      (1+o(1))\,2^h/\sqrt{\pi t}.
$$
The upper bound permits the longer union all the way
through h. Sending h to infinity and then T to infinity
bounds the unprojected volume by $(2+o(1))/\sqrt{\pi t}$.
Projection with normalized Haar gives
$$
                        H(E_t)\le(1+o(1))/\sqrt{\pi t}.           \tag{4}
$$

## 2. Containment with high probability

Write $X^{(l)}$ for the tail pair of [BESSEL §1](BESSEL.md)
and let its real coordinate be $V_l$. With
$$
       t=t(a)=\lfloor a-2a^{3/4}\rfloor,\qquad
       t\le l\le t+\lfloor a^{3/4}\rfloor ,
$$
there is some l with $V_l<A$ except with probability
$O(e^{-c a^{3/4}})$. Indeed read the tails in decreasing
order of l. This is the real affine walk with independent
bits starting in stationarity. When the current value is
$v\ge A$, the conditional expectation of the next
square root is at most
$$
          \frac{1+\sqrt{3+1/A}}{2\sqrt2}\sqrt v .
$$
The prefactor is below one for large A. Apply the
inequality on the surviving paths and use the finite
initial square-root moment. The same estimate on any
arbitrarily long range of lengths above a fixed t
gives $\mu(E_t)=1$.

Uniformly over the displayed l's, exclude grades q of
the l outer bits with
$|q-l/2|>\epsilon a^{3/4}$ for sufficiently small
fixed $\epsilon>0$. The cost is $O(e^{-c\sqrt a})$
by the binomial tail. Now $k\ge q$, and a real motion
of size at most $C e^{-m}$ at the endpoint, with C
fixed, moves the inverse seed by at most
$$
                 C 2^l3^{-q}e^{-m}\le e^{-c'a^{3/4}} .
$$
Ternary movements in $3^k\mathbb Z_3$ preserve legality.
By the bounded density of the real stationary law in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
we can exclude every $V_l$ within this distance of
zero or A at cost $O(e^{-c''a^{3/4}})$.
Consequently, except with probability $O(e^{-c\sqrt a})$,
the **entire box** with these motions from $\bar X$
lies in $E_{t(a)}$, by using the actual word at a
retained l with $V_l<A$. This includes either exact
coordinate with motion zero.

For a smoothed density f take $C_a=E_{t(a)}\cap\{f>0\}$.
For a cell density f let $\mathcal F$ be its observation
field and instead put
$$
       C_a=\{\mathbb E_H[1_{E_{t(a)}}\mid\mathcal F]=1\}
                                             \cap\{f>0\}.
$$
Thus $C_a$ is contained in $E_{t(a)}$ up to Haar-null
sets and is measurable at the observation in the cell
case. The containment above applies to the whole cell
as its real length is at most a fixed multiple of
$e^{-m}$. When observing an exact coordinate, use
the usual Haar conditional measure on the remaining
interval or ball in this definition. The exceptional
observation sets for these versions are null also
under $\mu$ by absolute continuity on $\mathcal F$.
Thus in both cases
$$
                 \Pr_{Y\sim f\,dH}\{Y\notin C_a\}
                                      \ll e^{-c\sqrt a}.          \tag{5}
$$

## 3. Saturation and inverse moments

From BOXES (6) and (1) of BESSEL, $M\Rightarrow\mathcal R_1$
with all positive moments. In the cell case use the
same rounding as in PROCESS (2), at a single effective
length a, or that result directly along nested choices.
At $a\to\infty$,
$$
 \mathbb E\left[\frac{1_{\{Y\in C_a\}}}{M}\right]
             =2\sqrt a\, H(C_a)\le 2/\sqrt\pi+o(1).              \tag{6}
$$
This upper bound uses (4). Conversely (5), weak
convergence and truncation of the reciprocal give
lower limit at least
$\mathbb E\mathcal R_1^{-1}=2/\sqrt\pi$.
Thus we have equality in the limit and uniform
integrability of the truncated-by-set reciprocals
in (6). In particular
$$
              H(C_a)\sim1/\sqrt{\pi a},\qquad
              H(C_a\triangle E_{\lfloor a\rfloor})
                                               =o(1/\sqrt a).    \tag{7}
$$
Indeed the lower bound for $H(E_{t(a)})$ and (4)
give (1) by monotonicity since $t(a)\sim a$ and
a can run through all large integers. Both sets of
(7) lie in $E_{t(a)}$ up to null sets, with the same
asymptotic volume.

On $Y\notin C_a$ we may use the crude full expectation
$\mathbb E M^{-1}\le 2\sqrt a$. Hence for $0<r<1$,
$$
     \mathbb E[M^{-r}1_{\{Y\notin C_a\}}]
            \le (2\sqrt a)^r\,\Pr(Y\notin C_a)^{1-r}=o(1).
$$
This proves the negative moment assertion and (2)
since $\int f^p\,dH=\mathbb E f(Y)^{p-1}$. It gives
in particular the uniform lower tail bound
$$
            \Pr\{M\le u\}\ll u+e^{-c\sqrt a}\qquad(u>0)
$$
directly by (5)–(6).

For finite k we verify that $f>0$ Haar-almost everywhere.
At fixed depth k, choose a sufficiently large positive
even lift of the target so that its trit residue is a unit.
For any such residue there exists a word ending at it
with k odd bits and dyadic intercept smaller than the
target real coordinate. To see this, peel off one outer
gap at a time. At current unit z choose $g\ge1$ with
$2^gz\equiv4\bmod9$ by the order of two. The next
residue $(2^gz-1)/3$ is again a unit. This may be done
on any lift of the initial trits and specifies a word
with k ones legal on the desired class. Increase the
outermost g by any multiple of $2\cdot3^{k-1}$ to
preserve the initial trit class and make the intercept
arbitrarily small when $k>0$. With no trit condition
take the empty word. The independently sampled real
tail has positive density on the positive axis by
DENSITY, so the resulting component gives a positive
real density there above the intercept. Taking countably
many such words and the even lifts gives positivity
almost everywhere for the density smoothed just in k
trits. Additional real averaging or passage to cells
preserves this assertion. Therefore $\mathbb E M^{-1}=
2\sqrt a$ at finite k. This explains why the full
reciprocal cannot be passed to the limit along these
observations.

## 4. Almost sure growth

Under $\mu$, $Z_j(\bar X)$ is a nonnegative submartingale
by PROCESS §2. Also $1/Z_j(\bar X)$ is a nonnegative
supermartingale. Indeed its conditional expectation
on $\mathcal F_j$ at the next date is
$$
          \mathbb E_H[1_{\{Z_{j+1}>0\}}\mid\mathcal F_j]/Z_j
                                      \le 1/Z_j
$$
almost surely under $\mu$. The r-th power of the
reciprocal is still a supermartingale for $0<r<1$.
Its expectation at j is $O(j^{-r/2})$ by (2).
Thus on each block $N\le j\le2N$ the probability of
$Z_j<N^{1/2-\epsilon}$ somewhere is $O(N^{-r\epsilon})$
by the maximal inequality. The chance of
$Z_j>N^{1/2+\epsilon}$ somewhere is $O(N^{-2\epsilon})$
using the second moment and the submartingale
inequality. Sum over dyadic N and use Borel–Cantelli.
This proves the log exponent.

At the sample, the symmetric-interval density is
$(g^++g^-)/2$ with the parameters at j, up to possible
boundary masses. For an exact ternary coordinate the
conditional law has no atoms almost surely. In fact
an atom at the sample would force the one-sided
density at real width $e^{-m}$ and exact trits to grow
at least as a positive multiple of $e^m$, contradicting
the tightness after division by $\sqrt m$ in BOXES.
Since the sample is taken from that conditional law
with its trit weighting, this excludes all atoms
almost surely on the sampled trit fibers. With finite
ternary depth the real marginal is already atomless.
For the logarithmic law the symmetric density is bounded
below by a fixed positive fraction of the cell observation
with $b=-1$ containing the center, since that cell is
contained in the box. For an upper bound use the three
shifts of PROCESS §3, separately for the two sides.
At exact real observation there is no change. Thus the
first assertion of (3) applies also to the symmetric law.

Finally the finite-dimensional limits in PROCESS suffice
for the last two claims. For the limiting radius,
$\mathcal R_{2^l}/\sqrt{2^l}$ visits arbitrarily small
and arbitrarily large positive ranges with probability
tending to one as the number of tested dates increases.
Indeed the normalized Gaussian vectors have the same
marginal law and correlations $2^{-|l-l'|/2}$, so
indicators of any fixed ball or its exterior with
positive probability and null boundary have covariances
tending to zero with separation. Their mean over the
dates has variance tending to zero. Apply the
finite-dimensional convergence to $j=2^l n$ for any
fixed number of dates, then let the number grow.
Past every fixed initial date the probability of
meeting each fixed threshold is therefore one.
Intersecting over countably many thresholds and
initial dates proves (3). This last argument works
also for either one-sided version of BOXES.
