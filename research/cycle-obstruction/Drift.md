# Stabilization on an open interval crossing zero drift

**Explore · PROPOSED.** Use the map fibers of [Zero drift][zero]
and [Positive](Positive.md). The proof combines predictable
mismatch costs with a test on a logarithmic number of bits after
each long agreement, including those at unequal grades.
A short block then pays for the remaining list of mismatches.
We can restart inside successively shorter suffixes even at a
fixed bias below the critical one.

## 1. Results

Fix any odd integer $a\ge3$. The shortcut sends $x$ to $x/2$
if even and to $(ax+1)/2$ if odd. Let $\gamma=\log_2 a$,
$\alpha=1/\gamma$, and use natural logs unless otherwise shown.
Each chronological parity word $w$ of length $n$ specifies a unique
input representative $r_w\in[0,2^n)$ and a map of the remaining
quotient
$$
       u\longmapsto T^n(2^nu+r_w)=a^{Q_n(w)}u+z_w
$$
with $Q_n(w)$ the grade, or number of ones. Siblings have the same
map. For a tape of iid parity letters of bias $p$ for a one,
let $M_n$ count siblings of the prefix of length $n$, including
the prefix itself. Set $M_0=1$.

There are constants $\delta_0,c>0$ depending on $a$ such that,
uniformly for $|p-\alpha|\le\delta_0$,
$$
 \boxed{\displaystyle
       \mathbb E_p(1-M_{n-1}/M_n)
                   \ll \exp\big(-c\log^\lambda n\big),}          \tag{1}
$$
where $\lambda=2$. At $a=3$ one may take $\lambda=2+1/9$
using [Sparse §3](Sparse.md) and its quantitative Subspace
Theorem inputs. The exponent $2$ needs no such inputs.

In particular for **fixed** $p$ in this interval, including
$p<\alpha$, there is an almost surely finite positive integer
$M_\infty$ with $M_n=M_\infty$ eventually. Uniformly,
$$
 \begin{split}
  \mathbb E_p(1-M_n/M_\infty)&\ll \exp(-c'\log^\lambda n),\\
  \Pr_p(\log M_\infty>t)&\ll
                   \exp(-c'\log^\lambda t)\quad(t\ge2),\\
  \Pr_p(M_\infty>M_n)&\ll
                   \exp(-c'(\log\log n)^\lambda)\quad(n\ge3).
 \end{split}                                                     \tag{2}
$$
Thus all moments of $\log M_\infty$ are finite. At zero drift
itself see [Positive](Positive.md) for stronger results.

To deduce (2), recall that siblings extend under the same parity
suffix, so $M_n$ increases weakly. By (1) the sum of the relative
changes is finite almost surely. The product of $M_{n-1}/M_n$
therefore converges to a positive limit. The first line of (2)
follows by summing (1). For the second, take $m=\lfloor t/2\rfloor$
and use $M_m\le 2^m$. On $\log M_\infty>t$ the relative change
since $m$ is bounded below by a positive constant. For the third
line put $t=(c'/2)\log^\lambda n$ with $c'$ the constant in the
first line. On any change with $\log M_\infty\le t$, the
relative change is at least $e^{-t}$. Decrease the final
constant if necessary.

A **fresh** pair of siblings differs in the last letter.
Two words sampled uniformly with replacement within the fiber
of the driver both have the original tape law, since grade
is fixed on each fiber. Their probability of a fresh comparison
is the expectation in (1), by cancellation of a common last
letter as in [Zero drift §2][zero]. We exclude fresh pairs
among a large set of good drivers.

## 2. A comparison of arbitrary affine translates

Start at any cut, with driver state $X$ and rival state
$$
                     Y=a^g X+D ,
$$
where $g$ is an integer of either sign, $D\in\mathbb Z_2$.
For a finite tape use residues modulo powers of 2. The driver
parities determine $X$ modulo $2^m$ if there are $m$ letters.
At successive cuts the same relation holds with $g$ increased
by the rival grade minus the driver grade accrued since the
start. The new $D$ is determined by the two parity prefixes
and is integral at 2. This follows by iterating the two shortcut
branches. Every mismatch indicator is predictable from
the past, since changing the next driver parity changes
both next parities under the odd affine slope.

For a comparison on any interval, split the letters into
runs of agreement each followed by one mismatch, allowing
runs of length zero. **Ignore any final agreements** after
the last mismatch. Write $b$ for the mismatch count,
$\ell_j$ for these agreement lengths and $g_j$ for the
slope exponent during each run. Define
$$
 \begin{split}
  F&=\sum_{j=1}^b\big(1+\log(1+\ell_j)\big),\\
  V&=\sum_{j:g_j\ne0}
            (\ell_j-\nu_2(a^{g_j}-1))_+,\qquad G=F+V .
 \end{split}                                                     \tag{3}
$$
Costs of subintervals use the slope actually present there.
Across disjoint subintervals the sum of the costs is at most
the full cost. Indeed each summand is attached to its mismatch,
and on restriction the preceding run can only shorten. In
particular $G\le 2m$ on $m$ letters. To specify a mismatch
subset, $F$ is enough up to a constant. For instance
$$
  \sum_{\text{subsets}}\exp(-2F)
  \le\sum_{b\ge0}\left(e^{-2}
                   \sum_{\ell\ge0}(1+\ell)^{-2}\right)^b<\infty   \tag{4}
$$
uniformly in $m$.

**Comparison bound.** For iid driver letters of any bias in a
fixed compact subinterval of $(0,1)$ there are constants
$\epsilon>0$ and $C<\infty$ such that, for every fixed starting
relation and every $m$,
$$
                  \mathbb E\exp(\epsilon G-C b)
                              \le C(m+1)^C .                    \tag{5}
$$
The constants are independent of $g$ and $D$.
The remaining part of this section proves (5).

### Guaranteed agreement and the random excess

At the current start let
$$
 u=\nu_2(a^g-1),\qquad v=\nu_2(D),\qquad L=\min(u,v),
$$
with $\nu_2(0)=\infty$. The first mismatch occurs after
$\ell=\nu_2((a^g-1)X+D)$ letters, by parity bijectivity.
If $L=\infty$ all letters agree. If $v<u$ then $\ell=L$.
Otherwise $L=u<\infty$ and $\ell=L+d$, where for $s\ge0$
$$
                   \Pr(d\ge s)\le q^s,\qquad
                              q=\max(p,1-p)<1.                  \tag{6}
$$
Indeed this inequality on $d$ prescribes $X$ modulo $2^s$,
or the first $s$ driver letters. The event $d=j$ is determined
by the first $j+1$ letters. We may always speak of the infinite
driver here and stop the comparison at the available length.
Put $d=0$ in the deterministic case. The contribution to $V$
of this run is at most $d$.

### Detecting a sparse continuation

Take $L$ large, and let $W=\lceil 3\log_2(L+2)\rceil$.
We test the next $W$ letters **starting at the mismatch**
when they are available. Uniformly conditional on $d$,
$$
 \Pr(\text{at most }\eta\log L\text{ mismatches on these }W
               \text{ letters}\mid d)\le L^{-c_1}               \tag{7}
$$
for fixed small $\eta,c_1>0$ and sufficiently large $L$.
The condition that the test fits the tape
is determined by $d$ and the known length.

To prove (7), put
$$
  S_\ell=\sum_{j<\ell:\ w_j=1}2^j a^{-Q_{j+1}(w)},\qquad
  J=Q_\ell(w).
$$
At the mismatch the states are related by
$$
 Y_\ell=a^gX_\ell+a^J E,\qquad
        E=2^{-\ell}\big(D+(1-a^g)S_\ell\big).                    \tag{8}
$$
This follows by iterating the common parity word on both
arms. $E$ is an odd unit at 2, since the parities there
differ and the slope is odd. Also $E\bmod 2^W$ is determined
by the first $d+W$ letters, since $u\ge L=\ell-d$.
In the case $u=\infty$ it is already known.

Condition on these $d+W$ letters, which suffice for the
event specifying $d$. Condition also on the $W$ driver
letters starting at the mismatch. The intervening $L-W$
letters are still independent, so $J$ is a known shift of
a binomial variable of that length. A mismatch pattern on
the test specifies both state residues modulo $2^W$ at
the mismatch, hence $a^J\bmod 2^W$ by (8). Distinct possible
values of $J$ have distinct residues of this power, since
for $1\le j\le L$,
$$
                    \nu_2(a^j-1)\le C_a+\log_2 L<W
$$
for large $L$, by factoring at the successive squarings.
Thus each pattern costs $O(L^{-1/2})$ in conditional
probability by the binomial maximum bound. For small enough
$\eta$ there are at most $L^{1/4}$ patterns under consideration,
by $\binom{W}{j}\le(eW/j)^j$. This proves (7).

### Disjoint tests and the exponential moment

At each restart use $W=1$ if $L<L_0$, with $L_0$ sufficiently
large and fixed. Otherwise take the $W$ above. Read the
$\ell$ agreeing letters then the $W$ probe letters, stopping
if the tape runs out. After a full probe restart immediately,
using the new affine relation and fresh driver letters.
The stop after the probe is determined by the information
read up to that point, since the first mismatch is observable
and $W$ was known at the start.

For a complete step with $b_*$ mismatches in the probe, we have
$$
 G\le A+G_{\rm remaining},\qquad
 A=1+\log(1+\ell)+d+2W .
$$
The first mismatch costs at most $1+\log(1+\ell)+d$.
All other probe letters cost at most two each, including any
head of a run whose mismatch lies after the probe. Indeed
cutting $h$ agreements off the head of a run decreases its
two terms in (3) by at most $2h$ together.
The same $A$ bounds the total cost if there is a mismatch
but the probe is incomplete.

For sufficiently small $\epsilon>0$ and large $C_2$ we have
$$
  \mathbb E\!\left[{\bf1}_{\rm complete}
              e^{\epsilon A-C_2 b_*}\right]\le1/2.              \tag{9}
$$
For large $L$ use $A\le C_3\log L+2d$ and condition on $d$.
By (7) the expectation is bounded by
$$
   L^{C_3\epsilon}(L^{-c_1}+L^{-C_2\eta})\,
                                      \mathbb E e^{2\epsilon d}.
$$
The last factor is uniformly bounded by (6). Choose
$\epsilon$ small and $C_2$ large, then $L_0$ large.
For $L<L_0$ a complete step has $b_*=1$ and
$A\le C_{L_0}+2d$, so increase $C_2$ if necessary.

On a tape of length $m$, the cost when a first mismatch occurs
but the probe is incomplete is bounded in exponential moment by
$C_4(m+1)^{C_4}$, using $L<m$ and (6) again.
If there is no mismatch the cost is zero. By induction in $m$,
the polynomial bound (5) now follows. The complete case costs
at most half the inductive polynomial at the current length
by (9), leaving room for the two stopping cases by taking a
large enough polynomial. This proves (5).

We may include in $V$ the analogous contribution of a final
agreement with no following mismatch, using the same formula
$(\ell-\nu_2(a^g-1))_+$ when $g\ne0$. The skipped-letter
argument still applies. When no mismatch occurs the extra
charge is bounded by the geometric excess $d$ in (6), or zero
if $v<u$. Thus the last induction still works, using the
bounded exponential moment instead of the zero-cost stopping
case. We include this terminal term below. The disjoint
interval bound still holds, since splitting an agreement
of length $L$ into parts of lengths $L_j$ with the same slope
exponent gives $\sum_j(L_j-u)_+\le (L-u)_+$.

## 3. Two good tapes at an allowed offset

Here is a stronger exclusion that will give (1).
For a word $P$ of length $t$ and grade $q$ put
$$
                 B(P)=\sum_{j<t:\ P_j=1}2^j a^{q-Q_{j+1}(P)}.
$$
Consider two length-$n$ words $w,w'$ of possibly different
grades $h,h'$, a terminal slope exponent $e\in\mathbb Z$ and a
rational offset $U/V_0$, where $V_0$ is a positive integer.
Write $e_+=\max(e,0)$ and $e_-=\max(-e,0)$. Suppose
$$
 \begin{gathered}
       |e|,\ \log_2(2+|U|+V_0)\le n^{1/8},\\
   2^n U a^{e_-}\equiv
         V_0(a^{e_-}B(w')-a^{e_+}B(w))
                   \pmod{a^{\min(h+e_+,h'+e_-)}} .             \tag{10}
 \end{gathered}
$$
At cut $i$ let $P,P'$ be the remaining suffixes of length
$t=n-i$ and grades $q,q'$. Define
$$
  g_i=e+q-q',\qquad
  D_i=\frac{2^t U/V_0+a^e B(P)-B(P')}{a^{q'}}.                 \tag{11}
$$
The final condition for the exclusion is
$$
    D_i\ne0\quad\text{whenever }g_i=0
                  \text{ and }n^{1/4}\le t\le n^{1/2}.           \tag{12}
$$
All cut conditions refer to integer lengths in the stated ranges.

**Claim.** There is a set of good length-$n$ words of iid
probability at least $1-O(\exp(-c\log^\lambda n))$ containing
no pair satisfying (10)–(12), even allowing the parameters
to depend on the pair. This applies to suffixes of longer tapes
using the common length tested.

For siblings use equal grades, $e=0$ and $U/V_0=0/1$.
The map formula gives $2^n z_w=a^h r_w+B(w)$, so (10)
holds. For a fresh pair (12) follows since unequal words of
the same grade have different $B$'s. At the first difference
the contributions from earlier positions cancel and the
difference of the numerators has exactly that binary valuation.
Thus the claim implies (1).

We first prove quantitative control on large sets of drivers.
Fix a compact interval of biases about $\alpha$ excluding
$1/2$ and contained in $(0,1)$. We will shrink the allowed
bias interval within it, so all comparison constants may be
taken uniform. Set
$$
                H=\xi(\log n)^\lambda,\qquad
                   \delta=(\alpha-p)_+
$$
with $\xi>0$ small and fixed.
Except with probability $O(e^{-cH})$, every interval in one
tape has its grade within $K\sqrt{tH}$ of $pt$, where $t$
is its length. Use Hoeffding's inequality and a union over
all intervals. Require this property of both good tapes.

By projecting (10) onto the suffixes,
$$
                      V_0 a^{(-g_i)_+}D_i\in\mathbb Z.          \tag{13}
$$
Indeed the omitted terms are divisible by
$a^{\min(q+e_+,q'+e_-)}$, and the common power of 2 on
the suffix contributions cancels.
Put $s_0=\nu_2(V_0)\le n^{1/8}$.
For $t\ge s_0$ the numerator of $V_0 a^{(-g_i)_+}D_i$
has that binary divisibility too, so $D_i\in\mathbb Z_2$.
On the next $t-s_0$ letters the two actual words are related
by $Y_i=a^{g_i}X_i+D_i$ modulo $2^{t-s_0}$, for states specified
by their parity words. To see this, use
$X_i\equiv-B(P)/a^q\bmod 2^t$ and the same formula for $Y_i$.
The relations (11) propagate exactly to later cuts by
the two affine branches, with $g_{i+1}=g_i+w'_i-w_i$.

### Recovering the affine relation

At any comparison scale $n^{1/2}\le m\le n$ and any start with
$m/2\le t\le m$, a block of length
$$
      R_m=\left\lceil C_5\big(\delta m+\sqrt{mH}
                                       +n^{1/8}+\log n\big)\right\rceil
                                                                    \tag{14}
$$
suffices to recover $D_i$ from the two parity blocks and
$g_i$, provided the block ends before or at $n-s_0$. The
constant can be chosen uniformly.

In fact $|g_i|\le n^{1/8}+2K\sqrt{mH}$. The real bound
$$
        B(P)/a^q\le m\,2^{\gamma\delta m+\gamma K\sqrt{mH}}
$$
follows termwise from the grade estimates on all prefixes
of $P$, and similarly for $P'$. Also
$2^t/a^{q'}\le 2^{\gamma\delta m+\gamma K\sqrt{mH}}$.
Thus by (11) and (13), $D_i$ is a rational with reduced
numerator and denominator each of absolute value at most
$2^{R_m/3}$ when $C_5$ is large enough. Its denominator is odd.
The same bounds hold for the reversed relation with exponent
$-g_i$ and intercept $-a^{-g_i}D_i$, enlarging $C_5$ once.
Given $g_i$, the two parity blocks give $D_i\bmod 2^{R_m}$.
Two such rationals with the same residue would have
cross-difference of absolute value at most $2^{1+2R_m/3}$
divisible by $2^{R_m}$, forcing equality. In particular we
need not enumerate the offset.

### Paying for the continuation

Impose the following further property on the good words.
For any pair as above, a block of length $R_m$ at one of
these starts satisfies
$$
                 G_{\rm after}\le C_6(H+F_{\rm block}),         \tag{15}
$$
where the interval after the block ends at the cut $n-s_0$.
This costs probability $O(e^{-cH})$ in bad drivers.

To prove this, at each $m$, start, prescribed $g_i$ with
$|g_i|\le 3n$, and prescribed $s_0$, enumerate subsets of
the block as mismatch patterns. For each choice observe
only the driver block. Find the rational of the stated
height and residue, if one exists. Under the resulting
affine relation the rival is known on the block and determined
after it as the driver is read. Conditional on the observed
block, the remaining driver letters are independent. Thus
(5) gives, outside an event of probability
$O(e^{-cH-2F_{\rm block}}n^{-10})$ for this pattern,
$$
           G_{\rm after}\le C_7(b_{\rm after}+H+F_{\rm block}).
$$
We can choose the constants using (5) since $H/\log n\to\infty$.

On the same continuation multiply a martingale by $1/(2p)$
at a mismatch with a driver one, by $1/(2(1-p))$ at a
mismatch with a driver zero, and by 1 otherwise. Its mean
is one by predictability. If there are $b$ subsequent
mismatches with driver excess $r$ of ones over zeros among
them, the final value is
$$
        (2\sqrt{p(1-p)})^{-b}((1-p)/p)^{r/2}.
$$
Only when $r\log((1-p)/p)\ge0$, impose also
$b_{\rm after}\le C_8(H+F_{\rm block})$. By the martingale
this costs the same probability bound as before.
Sum both exceptional probabilities by (4) and over the
polynomial number of other parameters. For two good drivers,
at least one orientation has the required sign, and all
costs in (3) are unchanged upon reversal of the roles.
Here $\nu_2(a^g-1)=\nu_2(a^{-g}-1)$ for $g\ne0$.
This proves (15). No initial or terminal grade alignment
was needed.

## 4. Contraction through decreasing suffixes

Write $G(m)$ for the cost on $[n-m,n-s_0)$. In the first
$\lfloor m/2\rfloor$ letters of this interval pack disjoint
blocks of length $R_m$ with $m\ge\sqrt n$. By choosing
$\delta_0$ small enough we have $R_m/m\le1/16$ for large
$n$. There are at least $m/(4R_m)$ blocks. By disjointness
in (3) some block has $F_{\rm block}\le(4R_m/m)G(m)$.
By (15) and monotonicity under restriction,
$$
       G(\lfloor m/2\rfloor)\le C_6H+\tfrac18G(m),               \tag{16}
$$
where we have decreased $\delta_0$ again so
$4C_6 R_m/m\le1/8$. This choice works independently of the
fixed $\xi$ for large $n$.

Starting at $m=n$ with $G(n)\le2n$, halve with floors
until the length $m_*$ first falls below $3\sqrt n$.
Since $8^{-j}n=O(n^{-1/2})$ for this number $j$ of steps,
$$
                       G(m_*)\le C_9H.                          \tag{17}
$$
In the resulting interval there are $O(H)$ mismatches.
The total number of agreeing letters at nonzero $g_i$ is
$O(H\log n)$, since $V\le C_9H$ includes the terminal
term and each of the $O(H+1)$ agreement runs has allowance
at most $C_a+\log_2(3n)$ by the valuation bound in §2.
Consequently only $O(H\log n)$ cuts there have $g_i\ne0$,
counting all mismatches and the final cut too.

### The elementary contradiction

Take powers of two $M$ in $[n^{1/3},n^{5/12}]$.
Reserve the $M$ dates with remaining lengths in $(M,2M]$.
They lie inside the interval of (17) and in the range
of (12). Each reservation contains a mismatch. Otherwise
$g_i$ would be constant on it, necessarily zero by the
preceding count. At the initial cut $i=n-2M$ we have
$D_i\ne0$ by (12), with
$$
                |V_0D_i|
                    \le 2^{2\gamma\delta M+o(M)}<2^{M/2}         \tag{18}
$$
from (11) and the interval grade estimates, since $g_i=0$.
Decrease $\delta_0$ if needed. The nonzero integer $V_0D_i$
cannot be divisible by $2^M$, as agreement throughout the
reservation would force.

Use disjoint pairs of consecutive reservations. Within each
pair, up to a mismatch in the second chronological reservation
there are at least $M$ letters when $M$ is the smaller length.
Their cost $F$ is at least $\log(1+M)$, since a run of
$\ell$ agreements followed by a mismatch costs
$1+\log(1+\ell)\ge\log(1+(\ell+1))$ and these lower bounds
add to at least the log of one plus the total length.
Summing gives $G(m_*)\gg\log^2 n$. For $\lambda=2$ and
sufficiently small $\xi$ this contradicts (17), as claimed.

## 5. More agreements forced at good scales for $a=3$

Now take $\lambda=2+1/9$. We show that the same contradiction
uses a larger number of separate agreements in most reservations.
Put $d=\lfloor\kappa(\log n)^{1/9}\rfloor$, with a sufficiently
small fixed $\kappa>0$. For the $M$ in §4 take only scales
good in the sense of [Sparse §3](Sparse.md). Its input
[General §4][gen] excludes at most $O(d^9)$ powers, so
$\gg\log n$ such $M$ remain.

At each such scale place an interval of length $M$ with
initial remaining length in $[5M/4,3M/2]$ and $g_i=g_j=0$
at both ends $i,j$. This is possible by the bound on
nonzero exponents following (17). We may use every third
dyadic index in one residue class to keep $\gg\log n$
disjoint intervals. Both endpoints are in the range of (12).
Let $P,P'$ be the two words on that interval. They have
equal grade $q_*$, since both ends are aligned. By the affine
recurrence, with $v_0=2^{-s_0}V_0$ odd,
$$
      3^{q_*} v_0D_i + v_0(B(P')-B(P))=2^M v_0D_j .             \tag{19}
$$
Both $v_0D_i$ and $v_0D_j$ are nonzero integers by (12),
(13) and integrality at 2. Also $\log_2|v_0D_i|\le M/4$
by the same estimate as (18) with a small enough $\delta_0$.

Mark every complete run of aligned agreements of length
at least $n^{1/8}$, along with the portions of aligned runs
crossing either end. Unmarked dates number at most
$$
                 O(H\log n+(H+1)n^{1/8})=o(M).
$$
Indeed all mismatches and nonaligned agreements are already
bounded after (17), and each run of agreements is aligned
throughout or nowhere.

Apply the proof of [Sparse (11)](Sparse.md) directly to
(19). To spell out the hypotheses, each unmarked portion
between marks or interval edges has equal grades. Its
numerator difference contributes one term if nonzero,
with coefficient of absolute log height at most
$\log_2 v_0+4l$ for portion length $l$.
The terms have distinct binary valuations below $M$ by the
first differing bits in the portions. No subsum containing
the initial term of (19) can vanish, since the full sum is
nonzero and the omitted terms of any proper subsum cannot
sum to a multiple of $2^M$. With at most $d$ terms the
total coefficient log height is at most
$M/4+d\log_2 V_0+o(M)<3M/4$, forbidden at a good scale.
Thus each test forces at least $d-4$ complete long
agreement runs.

These runs are distinct across the disjoint intervals.
All but possibly the final agreement of the entire interval
of (17) are followed there by mismatches. Each contributes
$\gg\log n$ to $F$, so $G(m_*)\gg d\log^2 n$. This again
contradicts (17) on taking $\xi$ small enough, proving the
stronger claim.

**Boundary.** No explicit numerical value of $\delta_0$
is claimed. The proof uses a sampled tape and the constant
in a power or moment bound for one bias cannot be inferred
from a different bias. In particular (1) does not settle
the fate of any one positive integer or exclude a single
cycle.

[zero]: ../fibers/ZeroDrift.md
[gen]: ../cycle-count-dec29/General.md
