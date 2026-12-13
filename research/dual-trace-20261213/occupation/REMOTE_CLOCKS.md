# A sharp entropy threshold for reading an infinite inverse path

**Proposed written theorem, using the pressure and record estimates
specified below.** Use independent fair bits, first map outermost,
with affine maps
$$
          F_0(z)=z/2,\qquad F_1(z)=(3z+1)/2.
$$
Their series has simultaneous real and ternary values $(R,Z)$.
For a word w of length t and count r write
$$
 F_w(z)=\beta_w+A_w z=(B_w+3^r z)/2^t,\qquad
       a_w=(a-\beta_w)/A_w,\qquad D(w)=22t-35r .
$$
A word is legal at a ternary a when $a_w\in\mathbb Z_3$.
For a positive integer target a this gives **actual** inverse
shortcut steps, with successive states $2a$ or $(2a-1)/3$
whenever integral. The final state $a_w$ is positive integral.

Split the bits into disjoint L-bit blocks from the beginning.
Read a finite-valued mark M on each block, with the following
two properties.

* The mark determines the number of ones.
* Some pair of words with the same mark have block numerators
  differing by exactly one. For instance the pair ending in
  01 and 10 with all earlier bits zero works if those words
  have the same mark.

Let p be the distribution of M on a fair block, $h=H(p)/L$
its entropy per bit in natural logarithms, and $\Pi=p^{\mathbb N}$
the product mark law. We use the following path laws.

| Path law | Threshold b |
| --- | --- |
| Canonical harmonic inverse path at any positive integer a prime to three, including a periodic target | $\log 2-\tfrac12\log 3$ |
| Natural precursor path at any nonperiodic positive odd unit a | $\log 2-\tfrac12\log 3$ |
| Strict inverse path at **any** ternary unit a | $\log 2-\tfrac12\log 3$ |
| Conditional path at $R=x$ for any positive integer x | $\tfrac12\log 3$ |

The definitions of the laws and the extensions of the first
row to other targets are in §§2–5. For each row let P be the
resulting law of the **entire** mark sequence. Then
$$
 \boxed{\begin{array}{ll}
       h<b & P\ll\Pi,\\[2pt]
       h\ge b & P\perp\Pi .
       \end{array}}                                                \tag{1}
$$
In the first case P and $\Pi$ admit a single coupling in which
all marks agree after an almost surely finite date. In the
strict row the date has all finite moments uniformly in a.
In the real row the moments are finite at each x.

In particular take the count together with the first d bits
of each block, $d\le L-2$. Any fixed revealed fraction strictly
less than $1-\tfrac12\log_2 3$ on ordinary rays, or less than
$\tfrac12\log_2 3$ on real sections, works by taking L large.
Indeed $H(p)\le d\log 2+\log(L+1)$. The count alone works at
large L on either side. On a common probability space with
an iid fair tape, the running counts at *all* raw dates then
differ by at most an almost surely finite random constant.
At all sufficiently late block boundaries their difference
is one fixed random integer. To obtain the tape, fill the
independent product marks with conditionally uniform blocks.

For a comparison with results on the size of the fluctuations
see [ordinary inverse shells](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md).
The present claim concerns exact simultaneous agreement of
observations at remote dates on an infinite path. It is a
statement for the indicated inverse laws. It does not show
that an individual infinite forward orbit has typical clocks.

## 1. Two conditional smoothing estimates

Here and throughout use the sum norm for signed measures.
A finite offset in the marking scheme will also be useful.
Reveal the first $u<L$ bits individually and then begin the
L-bit marks. Denote the resulting sequence by W. At a split
inside an L-bit block, these initial bits on the new side
suffice to complete the one straddling mark.

**Ternary estimate.** For depth m define the measure on W
$$
          K_m(z)=3^m\Pr\{W\in\cdot,\ Z=z\bmod 3^m\}.
$$
For $h<\log 2-\tfrac12\log 3$,
$$
    \int_{\mathbb Z_3}\|K_{m+1}(z)-K_m(z)\|\,dz
                          \ll_A (1+m)^{-A}                         \tag{2}
$$
for every A, with probability Haar measure. We use
[PR 231, PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md)
and the conditional calculation in
[AC §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
We explain how to reserve the extra binary choice at arbitrarily
small entropy cost.

Initially let $u=0$. Group k blocks into each larger block
of length $l=kL$. Use its k marks with one refinement as the
iid clock. In its first L-bit block reveal the word except
that the distinguished pair is kept as a single symbol.
For this symbol the remaining binary choice is independent
and uniform, displacing the full numerator by $2^{l-L}$.
Use the lower of the two numerators for the digit list.
The list is conditionally uniform. All digits are distinct
modulo $2^l$ at fixed count, by reading the least binary
exponent with its odd coefficient and repeating. The extra
squared Fourier mask is $\cos^2(\pi 2^{l-L}y)$ on that symbol,
and one elsewhere. This gives PRESSURE (2). If $Q=3^r$ is
the multiplier numerator and $\mathcal D$ the digit list,
$$
  \mathbb E\log|\mathcal D|=(k-1)L(\log 2-h),\qquad
  \mathbb E\log Q=l(\log 3)/2 .
$$
The first exceeds the second for large fixed k. The grade
is nonconstant and the real drift positive, as required.

Condition on the whole refined clock sequence $\omega$.
For its conditional ternary density on m trits write
$g_{\omega,m}$. Equation (4) of AC bounds the expected
$2/q$ power of the $L^2$ norm of successive differences
at **block** depths by every inverse power of the block
index, for a fixed $q\ge2$. Interpolating with the trivial
sum-norm bound two as in AC gives the same estimate for the
expected $L^{q/(q-1)}$ norm, hence for the expected $L^1$
norm. Summing from $\lfloor m/l\rfloor$ onward suffices
also at deterministic trit depths m and $m+1$. Indeed the
initial block projection there uses at most m trits, and
projection onto m or $m+1$ trits contracts the norm. Thus
$$
           \mathbb E_\omega
             \|g_{\omega,m+1}-g_{\omega,m}\|_1
                               \ll_A(1+m)^{-A}.
$$
Testing W by arbitrary bounded functions proves (2), since
W is determined by the refined clocks. Equivalently use
the joint density with respect to Haar times the clock law
and project the clock coordinate. A fixed u-bit initial
word of grade r replaces the trit depth by $m-r$ on its
legal cylinder, with density multiplier $3^r$ cancelled by
the Haar measure of that cylinder. This proves (2) for
all indicated offsets, treating bounded m trivially.

**Real estimate.** For $h<\tfrac12\log 3$, the conditional
real density $f_\omega$ given the entire block marks exists
almost surely and
$$
   \sup_{|t|\le 2^{-m}}
       \mathbb E_\omega\| f_\omega(\cdot+t)-f_\omega\|_1
                                      \ll_A (1+m)^{-A}.             \tag{3}
$$
Here use [PR 232, REAL_PRESSURE](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_PRESSURE.md)
with the unrefined marks, and
[REAL_TILT §§1–2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_TILT.md).
The mean log list size $L(\log 2-h)$ exceeds the mean real
drift $L(\log 2-\tfrac12\log 3)$. The two digits differing
by one force phase zero whenever the squared mask on their
symbol equals one, by integrality of $(N+x)/Q$ in that
notation. Thus the band estimate (5) in
[REAL_COUNTS](REAL_COUNTS.md) holds with these clocks.
Use its §1 interpolation on each smoothed difference,
taking the expectation of the norm before summing. This
bounds the expected $L^{q/(q-1)}$ norm of the smoothing
error by every inverse power of the log frequency and
bounds the expected norm of the density. The passage to
$L^1$ there works with the expected tail since the mixture
is the original density f with tail $O(1/y)$ above y.
This proves (3). Conditioning on the u initial bits changes
the translation size after pullback by at most $2^L$ and
preserves the estimate.

## 2. A strict ternary cylinder at an individual target

We use [PR 231, TERNARY_TRACE §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
and [RECORD_CONES §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
Call a word strict if D is positive at every nonempty prefix.
Let $\mathcal S_j^a$ be the measure on infinite bit paths
given by multiplying fair measure by $3^j$ and requiring
$Z=a\bmod 3^j$ and strictness up to and including the j-th
one. For $j=0$ there are no restrictions.
The total masses tend to $\Lambda(a)\asymp1$ uniformly on
units by TERNARY_TRACE (4). We claim for the image measures
on the marks, using $h<\log 2-\tfrac12\log 3$,
$$
     \sup_{a\in\mathbb Z_3}
        \|W_*\mathcal S_{j+1}^a-W_*\mathcal S_j^a\|
                                   \ll_A(1+j)^{-A}.                \tag{4}
$$
This holds also if the first $\lfloor j/2\rfloor$ bits are
given in addition to W.

Choose a small fixed $\delta>0$ and set
$r=j-\lfloor\delta j\rfloor$, $d=j-r$.
Take a positive integer representative $y\ge3$ of a modulo
$3^{j+1}$ and split at the r-th one. A legal strict prefix
w of length t carries weight $A_w=3^r/2^t$. Its inverse
integer $x=y_w$ belongs to an interval
$$
             R_0(y-C_0)\le x\le R_0 y,\qquad
             R_0=2^t/3^r\ge e^{\gamma_0 t},\quad
             \gamma_0=\log 2-(22/35)\log 3>0.                      \tag{5}
$$
This follows from the geometric intercept bound on strict
words. At fixed t the integers x are distinct.

Discard $t>20j$ at exponential cost by
$3^{j+1}\Pr\{\mathrm{Bin}(20j,1/2)<r\}$.
At each remaining t the prefixes of score
$D(w)\le\epsilon_0 t$ have total weight $O(e^{-ct})$
for some absolute $\epsilon_0,c>0$ by the unsigned
small-score estimate of RECORD_CONES §2. The weight there
is $y/x\ge A_w$. The continuation costs at most $3^{d+1}$,
so these terms are exponentially negligible for small
enough $\delta$. With $\delta$ still smaller we have
$\epsilon_0 t>13(d+1)$ on the remaining prefixes.
Thus **every** continuation through the next $d+1$ ones
keeps strictness, since a one lowers the score by 13.

The difference of the two measures after such a prefix
is a pushforward of $A_w(K_{d+1}(x)-K_d(x))$, using the
residual marks with a partial first block as in §1. All
extra early bits have already been specified by w.
The offset of the partial block is constant at fixed t.
The norm $E_d(x)=\|K_{d+1}(x)-K_d(x)\|$ is periodic of
period $3^{d+1}$, and its complete period mean satisfies
(2). Choose $\delta$ so small that $3^{d+1}\le R_0$ for
large j, using (5). Distinctness in the interval (5) gives
$$
          \sum_w A_w E_d(y_w)
              \le (C_0+2)\int E_d(z)\,dz
                          \ll_A (1+d)^{-A}.
$$
Summing over the $O(j)$ possible lengths proves (4).
All choices of $\delta$ were strict upper constraints
by positive constants.

Every finite bit prefix therefore has a limiting measure.
For this conclusion alone one can always use the mark
consisting of the count on a sufficiently long block.
The resulting finite measure $\mathcal S^a$ on bit paths
has mass $\Lambda(a)$. Its mark image is the sum-norm
limit in (4), since finite mark cylinders already determine
that image. The strict path law in (1) is
$\mathcal S^a/\Lambda(a)$.

Let $\pi_N$ retain the marks of blocks beginning at or
after raw bit date N, indexing bits from zero. For the
strict path law we obtain
$$
                  \|(\pi_N)_* P-\Pi\|\ll_A (1+N)^{-A}.              \tag{6}
$$
Take $j=\lfloor N/20\rfloor$ and replace the limit by its
j-th approximation using (4). Except for mass bounded by
$3^j\Pr\{\mathrm{Bin}(N,1/2)<j\}$, the defining conditions
of that approximation are decided by the first N bits.
The discarded bound is exponentially small. The remaining
mass gives exactly product remote marks. Division by
$\Lambda(a)$ is uniform on units. This reasoning allows
every alignment of the blocks.

## 3. Unrestricted harmonic and natural paths

For $0<H(a)<\infty$ use the ternary trace of PR 231,
$$
                 H(a)=\lim_j 3^j\Pr\{Z=a\bmod 3^j\}.
$$
The unrestricted measures have a weak limit on bit paths
of total mass H. On any fixed legal prefix w the limiting
mass is $A_w H(a_w)$ by the affine factorization, hence
each such $H(a_w)$ is finite. Normalization gives the
canonical harmonic law. This applies at every positive
ordinary unit by TERNARY_TRACE §§2,4. It also applies
without change to other a with finite positive H.

Cut at the last weak minimum of D before or at the j-th one,
including the initial position. Write $\mathcal N$ for words
attaining such a minimum at their end, including the empty
word. Each nonempty such word ends in one. At the limit the
unnormalized path law is
$$
       \sum_{w\in\mathcal N\ \mathrm{legal\ at}\ a}
                     A_w (w\,\Vert\,\cdot)_*\mathcal S^{a_w}.        \tag{7}
$$
Indeed at depth j each term with $r=\#1(w)\le j$ uses
$\mathcal S_{j-r}^{a_w}$ exactly. Its mass is $O(A_w)$
and the sum of the $A_w$ is finite by TERNARY_TRACE (7).
Thus dominated convergence applies on any cylinder.
The right side of (7) is a countable mixture of finite
prefixes and strict laws, ignoring zero mass terms. Using
(6) for the appropriate block alignment yields remote
convergence in sum norm to $\Pi$, without a uniform rate.

For clarity the natural-law comparison can also be derived
from the record input. For nonperiodic positive integer
$y\ge3$ let $d(y)$ be the density of starts ever hitting y.
The exact disjoint union of such starts is
$$
        \coprod_{w\in\mathcal N\ \mathrm{legal\ at}\ y} A_{y_w},
$$
where $A_v$ here denotes the **set** called the record cone
at v in RECORD_CONES. In fact no starting path to y repeats
or reaches 1 or 2. Cut its forward scores at the first
attainment of their maximum up to y. The earlier segment
ends in a strict record, and the later segment reversed is
w. These two conditions conversely force precisely that cut.
We have $A_w\asymp y/y_w$ by the simple-path reciprocal
bound in RECORD_CONES §1. Consequently
$\sum_w 1/y_w<\infty$ by TERNARY_TRACE (7).
The uniform count and density statements of RECORD_CONES
(1),(3) now give
$$
  d(y)\asymp \sum_{w:\ 3\nmid y_w}\frac1{y_w}
             \asymp H(y)/y,\qquad
  \#\{x\le X:x\text{ hits }y\}\ll X(1+H(y))/y .                        \tag{8}
$$
Here w ranges over the same legal minimum words, and the
second comparison uses (7) and the bounds on $\Lambda$.
For the count upper bound, include also nonunit $y_w$ using
$\sum_w A_w\ll 1+H(y)$ from TERNARY_TRACE (7).

For nonperiodic odd unit a, the precursor probability of
each specified finite inverse cylinder ending at x is
$d(x)/d(a)$. To check consistency one may split the hitting
set according to the previous shortcut step, discarding
the single start at the target. There are at most two
choices, each giving the full corresponding hitting set.
By (8) each cylinder probability is bounded above and below
by absolute multiples of $A_w H(x)/H(a)$ using again the
simple-path estimate. The comparison extends to all Borel
sets by the monotone class theorem. This is the natural
path law, with the raw intervening zeros included.

## 4. The real section at a positive integer

Use [PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
and its density f, positive on the positive axis with
$f(y)\asymp(1+y)^{-2}$ there. At a positive integer x
the real section gives each prefix w of count r mass
$$
                        3^{-r} f(x_w)/f(x) .                        \tag{9}
$$
Indeed condition on $x<R<x+2^{-i}$ and increase i.
The pulled-back endpoint $x_w$ is a rational of odd
denominator and cannot vanish. A nonempty numerator
$B_w\ne0$ has least set bit below the word length.
Continuity at these points proves (9).

Write $P_i^x$ for the unnormalized measure on bit paths
$2^i\Pr\{\cdot, x<R<x+2^{-i}\}$. For $h<\tfrac12\log 3$
we have
$$
      \sup_{x\in\mathbb Z_{>0}}
             \|W_*P_{i+1}^x-W_*P_i^x\|\ll_A(1+i)^{-A}.              \tag{10}
$$
This is the argument of [REAL_COUNTS §2](REAL_COUNTS.md)
with marks retained. Split at i bits. For each count r the
residual intervals $[(2^ix-B_w)/3^r,(2^ix-B_w+1)/3^r]$
have disjoint interiors. Each word compares its first
and second half integrals. Condition on the residual W,
including any bits to finish the straddling mark. At fixed
r, summing the norms over the words therefore costs at most
the expected translation norm in (3) at $1/(2\cdot3^r)$.
This works even though the map joining prefix to residual
marks depends on the word, since each pushforward contracts
the sum norm. For $r\ge\sqrt i/2$ this suffices. For smaller r
the same binary weight estimate as in REAL_COUNTS applies.
The numerator has at most $r^2$ ones, so $2^ix-B_w$, if
positive, is at least $2^{\lfloor i/2\rfloor}$. The negative
case contributes nothing. The intervals thus have exponentially
small total probability at fixed r by the ordinary f tail
and disjointness. This proves (10).

The image of the limiting section (9) is identified using
finite mark cylinders. For the remote estimate replace its
unnormalized measure by $P_i^x$ with $i=\lfloor\sqrt N\rfloor$
using (10). Replace R in the test by the prefix of N bits
applied to zero. The cost after normalization by interval
length is exponentially small in N. Indeed
$\mathbb E|R-\beta_{[0,N)}|^{1/2}\ll
 ((1+\sqrt3)/(2\sqrt2))^N$, and f is bounded, so split at
a sufficiently small exponentially decreasing tolerance.
The prefix test is independent of the remote blocks.
Division by $f(x)$ gives (6), with constants depending on x.

## 5. Coupling and the converse

Convergence in sum norm of the remote laws to the product
implies the stated coupling. Start at the first block and
match the common part of the two sequence measures. At each
successive block match the common part of the remaining
measures projected to their tails starting there, lifting
each match by the two conditional laws of the earlier
blocks. Previously matched paths project equally on that
tail. Thus after this step the mass left on each side is
exactly half the sum norm distance of the two original tail
laws. It tends to zero. This constructs the coupling and
proves the moment assertion under (6). It gives absolute
continuity because finite changes of a product sequence
on its finite positive alphabet preserve null sets, taking
the countable union over possible finite changes. Conversely
absolute continuity gives convergence of the remote laws
by approximating an integrable density in $L^1$ by functions
of finite prefixes. These arguments and (8) finish the
first line of (1).

For the converse, write $m_1,\ldots,m_n$ for the marks of
the first n blocks, $q_i$ for their counts, and put
$$
          L_n=\frac{P[m_1,\ldots,m_n]}{\prod_{i=1}^n p(m_i)} .
$$
Under $\Pi$ this nonnegative martingale has a finite limit
almost surely. On a path sampled by the strict law its
prefix has legal terminal unit almost surely. Indeed there
are infinitely many ones by the coupling already established
using the count alone on sufficiently long blocks, and a
nonunit cannot continue to a one. The same holds for the
unrestricted laws. Every strict prefix can be continued
with a fresh strict path at that unit. Its probability is
therefore at least $A_w\Lambda(a_w)/\Lambda(a)$ by the
finite-depth definition and passage to the limit. For the
harmonic law use $H(a_w)\ge\Lambda(a_w)$ instead. With (8)
this gives in all three ternary rows, P-almost surely,
$$
     \log L_n\ge -O_a(1)+
          \sum_{i=1}^n(-L\log 2+q_i\log 3-\log p(m_i)).            \tag{11}
$$
Indeed a marked cylinder contains the full bit cylinder
that generated it.

For the real row the analogous bound from (9) is
$$
     \log L_n\ge -O_x(1)-O(\log n)+
           \sum_{i=1}^n(-q_i\log 3-\log p(m_i))                    \tag{12}
$$
eventually almost surely. At length $nL$ and each fixed
count r the distinct positive $x_w$ have spacing at least
$3^{-r}$. Summing (9) over $x_w>n^4$ thus costs $O_x(n^{-4})$
per count by the quadratic upper envelope. Sum over counts
and use Borel–Cantelli followed by the quadratic lower bound.

In each row the sum on the right under $\Pi$ has iid bounded
increments of mean $L(h-b)$. At equality their variance
is positive. Indeed the all-ones block in (11), or all-zero
block in (12), has singleton mark class and gives a strictly
positive increment. Thus for $h\ge b$ the sum exceeds any
fixed multiple of $\log n$ along a subsequence almost surely
under $\Pi$, by the strong law or the law of the iterated
logarithm. This is incompatible with finite martingale
limit on any common positive part of the two measures,
by (11) or (12). This proves singularity including equality.
