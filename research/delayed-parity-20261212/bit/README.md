# A single bit at the center, with hard input cutoffs

**Proposed written criterion.** Use [SHARP](SHARP.md) and
[CORRECTION](CORRECTION.md) with their inputs. These include
Tao's Proposition 7.3 as used in [TAO](../harmonic/TAO.md).
This replaces the last block in [SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md)
by **one bit**. It retains the sharp input window, including
an edge that may split a cluster of escaping states.

Take the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$,
$q_n(x)$ the number of odd departures through n steps, and
$r_n=2q_n-n$. For even n put $R=(4/3)^{n/2}$.
For **any** fixed $b,c>0$, sample positive integers with
probability proportional to $1/x$ on
$$
        R e^{-c\sqrt n}<x\le R e^{b\sqrt n},\qquad q_n(x)=n/2.
$$
Write $P_n$ for the probability that $T^n x$ is odd.
Then
$$
 \boxed{\begin{array}{ll}
    P_n\longrightarrow \tfrac12
       &\text{if every positive start reaches 1},\\
    \liminf P_n>\tfrac12
       &\text{if even one positive start fails to reach 1}.
 \end{array}}                                                     \tag{1}
$$
Thus an upper bound of $1/2+o(1)$ on an unbounded subsequence
would suffice. The **upper half alone**, using
$2R<x\le R e^{b\sqrt n}$, gives (1) for absence or existence
of escape. On the lower half $R e^{-c\sqrt n}<x\le2R$ it
gives (1) for absence or existence of extra cycles.
No input is classified by its eventual fate in any of the tests.
Proving the required upper bound is open.

**Smaller samples.** [NARROW](NARROW.md) extends the sufficient
direction of the full test to log radii growing arbitrarily
slowly. The proof uses a positive sum over [strict cells](CELLS.md)
with a bounded error at the scale of one octave.

## 1. Size of the bias

Let $S_n$ be the signed reciprocal sum in the full test, with
sign $+1$ at an odd output and $-1$ otherwise. Let
$\nu=\log2-\tfrac12\log3$, $a=\tfrac12\log3$, and use natural
logs. Write $d_\infty$ for the logarithmic density of escaping
starts. For each extra cycle component C write $d_C$ for its
density, $p_C$ for the limiting odd fraction,
$m'_C=2p_C-1$ and $\chi_C=\log2-p_C\log3$. Both $m'_C$ and
$\chi_C$ are strictly positive by [CURRENT §4](../harmonic/CURRENT.md).
With $\Phi$ the standard normal distribution function,
$$
 \boxed{\displaystyle
 \liminf S_n\ \ge\
 \nu d_\infty\left[2\Phi\!\left(\frac b{\log(3/2)}\right)-1\right]
   +\nu\sum_{\text{extra cycles } C} d_C
         \left[2\Phi\!\left(\frac{c m'_C}{\chi_C}\right)-1\right].} \tag{2}
$$
The second term is the exact limit on the lower half. The first
is a lower bound on the upper half, which tends to zero in signed
mass if there are no escapes. The distinction matters since a
hypothetical escape need not have a limiting odd frequency.

Apply [SHARP (1)](SHARP.md) with $z=0$, the indicated thresholds
in log coordinates and the parity sign as F. The short harmonic
term tends to zero. For the standard cycle the contribution vanishes
by alternation. On an extra cycle the j-th scaled odd excess is
$m'_C j/\sqrt n+O_C(1/\sqrt n)$ and the log argument in SHARP is
$-\chi_C j+O_C(1)$. Averaging the sign over one period and using
Riemann summation gives the term displayed in (2). This contribution
lies entirely in the lower half in the limit. At fixed C on escape,
$H(T^jm_C)\to\infty$ with $m_C$ the least start, so only boundedly
many j can contribute to the lower half since $v\ge c_0>0$ in
CORRECTION. The upper half therefore keeps its full contribution.
These passages to the limit are dominated by a constant times
$d_C$ by SHARP §3.

For the denominator take $F=1$. The full mass and both restricted
masses stay bounded. The upper half has lower limit at least
$2b\phi(0)>0$ by the first term in SHARP. The standard component
contributes $2c\phi(0)d_1>0$ to the lower half in the limit,
where $d_1$ denotes its density. Indeed its log argument is
$-\nu j+O(1)$ and its odd excess is bounded. This proves (1)
from (2), since $2P_n-1$ is the ratio of signed to unsigned
masses and every nonempty component has positive density.

## 2. Pair each downward crossing with its return

Fix an escaping component, start at its least member m and write
$r_j=r_j(m)$, $y_j=T^j m$. We have $r_0=0$ and
$r_j\ge(2\rho-1)j$ with $\rho=\log2/\log(10/3)>1/2$ as in
[TERMINALS §5](../local/TERMINALS.md). The parity sign is
$r_{j+1}-r_j$. At fixed v in the support of $\sigma_C$ the
sum in SHARP for the upper half, up to a negligible initial part,
is
$$
 \frac2{\sqrt n}\sum_{j\ge0}\phi(r_j/\sqrt n)(r_{j+1}-r_j)
       \mathbf1_{\{\log(v H(m))+a r_j-\nu j\le b\sqrt n\}}.        \tag{3}
$$
In particular the threshold uses the level **before** the step.

Every downward crossing $h+1\to h$ has a subsequent upward
crossing $h\to h+1$. Match it to the first such return. Because
crossings of the same edge alternate, these pairs are disjoint
and leave just the first upward crossing of every edge unmatched.
The sum is absolutely convergent by the linear lower bound on r.
The Gaussian has at least as much weight at the returning up-step.
The expression on the left of the cutoff has decreased by $a+\nu(j'-j)$ for a return at $j'>j$.
Hence if the down-step is included so is the returning up-step.
Every matched contribution is nonnegative regardless of how
often the cutoff is crossed.

At the first upward crossing of level h we have $j\ge h$ and
$v\le1$. Thus it is included whenever
$$
              \log H(m)+\log(3/2)h\le b\sqrt n .
$$
These levels alone give lower limit $2\Phi(b/\log(3/2))-1$.
Integration over v and summation over components give (2).
The sign pairing uses the positive measure from CORRECTION,
since a lower bound applied directly to signed source terms
would not be valid.

## 3. What this leaves

Even and odd next bits have equal counts within each grade
on a complete period of length $2^{n+1}$. Here the starts
have only about $0.208n$ bits. An error bound appropriate
for a complete period does not control these much smaller
weighted samples. The arithmetic challenge is to exclude
a positive next-bit bias on this part of the central grade.

[Exact checks](check_bit.py) test the crossing pairs and all their
thresholds on 1,065 finite walks, plus the correction identity on
finite stopped paths. They do not establish the asymptotics.

## 4. A finite certificate with an end correction

[Crossing.lean](Crossing.lean) proves the following inequality
for a nonnegative walk starting at zero with unit steps, and
nonnegative nonincreasing weights w on the levels. For
$a\ge\nu\ge0$, any real cutoff B and any finite M,
$$
 \sum_{j<M} w(r_j)(r_{j+1}-r_j)
         \mathbf1_{\{a r_j-\nu j\le B\}}
 \ge \sum_{\substack{h<M\\(a-\nu)h\le B}}w(h)
                  -\sum_{r_M\le h<M}w(h).
$$
The proof takes a potential equal to the remaining sum above
the current level, with the time at a level h frozen at h
until the clock reaches h. This freezing does not affect
the test because $r_j\le j$. In (3) take
$B=b\sqrt n-\log(v H(m))$ and
$w(h)=2\phi(h/\sqrt n)/\sqrt n$. At each fixed n the final
sum vanishes as $M\to\infty$ because $r_M\to\infty$.
The Lean proof stops at the finite inequality.
