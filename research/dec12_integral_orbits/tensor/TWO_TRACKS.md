# Two odd tracks cannot spend much time in long agreements near their floors

**Proposed written theorem.** This uses [Endpoint](ENDPOINT.md)
including the quantitative counting input there. The rotation
requires only finite irrationality measure. The argument uses
neither the numerical exponent three nor either December 11
arithmetic preprint.

Consider two tracks of positive odd integers,
$$
   2^{a_i}x_{i+1}=3x_i+1,\qquad
   2^{a'_i}x'_{i+1}=3x'_i+1,\qquad 0\le i<N,
$$
with positive valuations. Let $s\to\infty$, $N\ge s^\eta$
for fixed $\eta>0$, and assume $x_i,x'_i\ge s$.
Let $L\to\infty$ **at any rate**. Call a date covered if it
belongs to an interval of at least L departures on which
$a_i=a'_i$ throughout. Then for every fixed $C\ge1$,
$$
  \boxed{\displaystyle
     \#\{\text{covered }i:x_i,x'_i\le Cs,\ x_i\ne x'_i\}=o(N).
  }                                                               \tag{1}
$$
There is no upper bound on intervening excursions. The two
tracks may be parts of a single orbit. The low dates themselves
can have an arbitrary pattern. There is no claim that a single
long match is impossible.

In particular if a fixed positive fraction of the dates have
distinct states both in $[s,Cs]$, a positive fraction of the
valuations must disagree. This holds on any observation interval
of length at least a fixed power of s. Indeed only
$L(1+\#\{i:a_i\ne a'_i\})$ agreements can lie in shorter runs.
Equivalently one can first take a sufficiently large **fixed** L
in (1) for any prescribed error proportion, by diagonalization.

Earlier bounds include
[PR 233, Density](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/DENSITY.md),
[PR 234, Eight shifts](https://github.com/GettysburgResearch/collatz/blob/56876c67634ec58d4422b21e58fb9771e22810a8/research/integer-fibres-20261212/cycles/EightShifts.md)
and [Many tracks](https://github.com/GettysburgResearch/collatz/blob/56876c67634ec58d4422b21e58fb9771e22810a8/research/integer-fibres-20261212/cycles/ManyTracks.md).
We use the last paper's common calendar. The new argument tests
just **two** tracks at arbitrary fixed spread. Its inputs and
conclusion differ from the explicit fourfold word entropy estimates
in [All mismatch](https://github.com/GettysburgResearch/collatz/blob/56876c67634ec58d4422b21e58fb9771e22810a8/research/integer-fibres-20261212/cycles/AllMismatch.md).

## 1. Localizing the endpoint test

Use $e(t)=\exp(2\pi\mathrm i t)$ and $\gamma=\log_2 3$.
Suppose $S\to\infty$, $M\ge S^\nu$ for fixed $\nu>0$, and
$$
       u_{i+1}=u_i+\gamma+\epsilon_i\pmod1,
       \qquad 0\le u_i<1,\quad |\epsilon_i|\le C_0/S
               \qquad(0\le i<M-1).
$$
Take $A_i\in\{0,1\}$ on this interval of M observations,
with
$$
           \sum_{i<M-1}|A_{i+1}-A_i|=o(M),\qquad
           \sum_{i<M-1} A_i |\epsilon_i|=o(M/S).
$$
For every fixed positive integer j we claim
$$
                 M^{-1}\sum_{i<M} A_i e(jS2^{u_i})=o(1).          \tag{2}
$$
Errors **outside** the selected dates can have order $1/S$ on
a positive proportion of the whole interval.

Here are the details of the change to Endpoint. Take
$V=S/(1+C_0)$, so that the discrepancy proof and the separated
moment bound (9) of Endpoint apply with scale V. Use a window
$$
               n=\left\lfloor\frac{\log V}{100j(1+C_0)}\right\rfloor.
$$
For all but a vanishing proportion of launches i the unperturbed
wrap list $B_h=\lfloor u_i+h\gamma\rfloor$ on $0\le h<n$
is the actual one as well. This follows as in Endpoint §4 by
avoiding n cut neighborhoods using the discrepancy bound.
There are $O(n)$ lists. On all but a vanishing proportion of
launches the window has $o(n)$ switches of A, and
$$
               S\sum_{h<n-1} A_{i+h}|\epsilon_{i+h}|=o(n),
$$
by the two mean bounds. Record the window of A, using
$\exp(o(n))$ choices.

Write $y_i=2^{u_i}$,
$E_{i,h}=\sum_{0\le l<h}\epsilon_{i+l}$,
$\Gamma_h=3^h/2^{B_h}$ and
$$
 F_h=j S y_i(2^{E_{i,h}}-1),\qquad
 jS y_{i+h}=jS\Gamma_h y_i+\Gamma_h F_h .
$$
The total variation of F in the window is $O(n)$, and its
variation on steps starting at an active date is $o(n)$.
At every fixed precision $\xi>0$ we can record F **on the active
dates** to within $\xi$ in $\exp(o(n))$ ways. Start with zero.
At the first date of each active run reset to the nearest multiple
of $\xi$. Within a run reset only when the error would exceed
$\xi$. Each of these latter resets requires travel at least
$\xi/2$ since the preceding reset. There are $o(n)$ resets of
both kinds combined. The sum of the absolute jumps of the record
in units of $\xi$ is $O_\xi(n)$ by the full variation bound.
Choosing $o(n)$ reset positions, their signs, and a weak composition
of at most $O_\xi(n)$ into $o(n)$ parts has subexponential cost.
In particular there is no factor of order n charged separately
at every entry.

For completeness suppose the absolute mean in (2) is at least
$p_0>0$ on a subsequence. Rotate the sum to make its real part
positive and average its length-n translates. Record as above
with $\xi$ small enough in terms of $p_0$. The loss in the
mean is at most $p_0/4$ eventually, since $\Gamma_h\le2$.
Among the cells where the approximated real mean is at least
$p_0/2$, one has relative mass $V^{-o(1)}$. On that cell let
$\mu$ be the empirical probability of $y_i$. The recorded
coefficients have modulus at most one, giving
$$
              n^{-1}\sum_{h<n}|\widehat\mu(j S\Gamma_h)|
                          \ge p_0/2 .
$$
All signed sums with coefficients $0,1,-1$ are 1-separated by
clearing $2^{B_{n-1}}$ and reducing at the first differing
power of three as in Endpoint §4. Indeed $2^{B_{n-1}}\le2\cdot3^n$
and $jS/(2\cdot3^n)>1$. They have magnitude at most
$2njS\le V\log V$.

By the Riesz lower bound of Endpoint §4 the sum of the r-th
absolute powers over this list is at least
$\exp(n(p_0/2)^{2r}/4)$ for every positive even r. On the other
hand, its bound (9) gives at most
$V^{\exp(-Ar)+o(1)}$ for each fixed A and every sufficiently
large fixed even r. The $o(1)$ includes the cost of the cell,
by applying (9) to its indicator divided by the square root of
its mass. Taking $A>2\log(2/p_0)+1$ gives a contradiction.
This proves (2). Complex conjugation includes negative j.

One useful consequence is
$$
                   \#\{i:A_i=1,\ S2^{u_i}\in\mathbb Z\}=o(M).
                                                                    \tag{3}
$$
Indeed for any positive integer J apply (2) to the nonconstant
terms of the nonnegative Fejér polynomial
$J^{-1}|\sum_{0\le j<J}e(jz)|^2$. Its constant coefficient is
one and it is J at integers, so the upper density in (3) is at
most $1/J$. No list specifying which of the active dates are
integral was needed.

## 2. A real difference at variable height

Let $b_i$ be an integer calendar with
$|\sum_{u\le i<v}b_i-(v-u)\gamma|\le C_1$ on every interval.
Suppose real numbers $H_i$ on dates $0,\ldots,n$ satisfy
$$
              2^{b_i}H_{i+1}=3H_i+d_i,\qquad
           |H_i|\le n^K,\quad |d_i|\le C_2,
$$
for fixed $K\ge1,C_1,C_2$. Let A on the n departures have
$o(n)$ switches and $d_i=0$ whenever $A_i=1$. We claim
$$
         \#\{i<n:A_i=1,\ H_i\in\mathbb Z\setminus\{0\}\}=o(n).
                                                                    \tag{4}
$$
The values outside the tested set need not be integers.

Otherwise write $U_i$ for the indicator of this tested set
and suppose $\sum U_i\ge p_0 n$ for some fixed $p_0>0$.
Set $V_i=|A_{i+1}-A_i|$, using $A_n=0$, and choose
$T\to\infty$, $T\le\sqrt n$, so slowly that
$T\sum V_i=o(n)$. The increments
$$
                         U_i-p_0/2-TV_i
$$
are at most one and their sum is at least $p_0n/3$.
There are at least $p_0n/3$ starts from which **all** forward
partial sums of these increments are nonnegative. Indeed for
the cumulative sum F use its future minimum G, including the
current value. Each increase of G is at most one and can occur
only where $G=F$. This elementary argument is formalized as
[Clusters.lean](Clusters.lean), declaration
`Collatz.SumClusters.prefix_count`.

Choose such a start t in the first $n-2\sqrt n$ places.
It has $U_t=1$. No switch is possible in the first
$\lfloor T/2\rfloor$ steps, and there is a second tested
date at distance $l\to\infty$ in that range by the prefix
lower density $p_0/2$. With $B=\sum_{t\le i<t+l}b_i$,
$$
                       2^B H_{t+l}=3^l H_t .
$$
Here B is positive eventually. The integer $H_t\ne0$ is
divisible by $2^B$, so $R=|H_t|\to\infty$.

Take $M=\lfloor R^{1/(2K)}\rfloor\le\sqrt n$ starting at t.
Throughout this interval $|H_i|\asymp R$ with constant sign.
Indeed each homogeneous multiplier is between $2^{-C_1}$
and $2^{C_1}$ and the accumulated forcing costs $O(M)=o(R)$.
Choose $S=cR$ with fixed c large enough that every $|H_i|\le S$.
Set $u_i=\{\log_2(|H_i|/S)\}$ on this interval.
The angular errors are $\log_2|1+d_i/(3H_i)|=O(1/S)$, zero
on A. The prefix inequalities give at most $M/T=o(M)$ switches
and at least $p_0 M/2$ tested dates here. At these dates
$S2^{u_i}$ is integral because the lift multiplies $|H_i|$
by a nonnegative power of two. As $M\ge S^{1/(3K)}$ eventually,
this contradicts (3), proving (4).

A consequence for the signed differences in
[PR 233, Axes](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md)
is worth distinguishing from its logarithmic-window count.
For fixed bounds as in this section, every everywhere nonzero
integer coordinate has at least $c n$ nonzero forces for some
uniform $c>0$ and all large n. Otherwise take A to be the
zero-force dates in (4). Thus a family of such coordinates
whose nonzero forces use pairwise disjoint dates has size
at most $1/c$. This applies when the height is polynomial in
the time horizon.

## 3. Folding the tracks

To prove (1) one may suppose on a contrary subsequence that
there is a fixed positive proportion of counted dates.
Split into intervals of
$n=\lfloor s^{\min(\eta/2,1/2)}\rfloor$ departures,
losing $o(N)$ dates at the last fragment. Keep one interval
with a fixed positive proportion of counted dates and restart
the indices at zero. The selected long runs are still those
of the full original paths.

Let $B_i=\lfloor i\gamma\rfloor$, $b_i=B_{i+1}-B_i$.
For the first track put
$$
 k=\left\lfloor\log_2(s/x_0)\right\rfloor+
                \lceil\log_2 C\rceil+2,\quad
 g_i=k+\sum_{0\le l<i}a_l-B_i,\qquad Y_i=2^{g_i}x_i .
$$
Do the same independently on the second track, denoting its
quantities by primes. The product law gives
$$
 g_i=k+\log_2(x_0/x_i)+\{i\gamma\}
                   +\sum_{0\le l<i}\log_2(1+1/(3x_l)).
$$
The last sum is $O(n/s)=o(1)$. Thus $Y_i\asymp_C s$ and
$g_i$ has a fixed upper bound. At low dates $x_i\le Cs$ it
also has a fixed nonnegative lower bound. Each folded track
obeys $2^{b_i}Y_{i+1}=3Y_i+2^{g_i}$, with real dyadic
values allowed. Analogous statements hold on the primed track.

The relative grade $g_i-g'_i$ is constant along each matching
run. At simultaneous low dates it lies in a fixed finite list.
Keep one value r carrying a positive proportion of the counted
dates, and let A indicate those intersections with the chosen
interval of the original long matching runs of relative grade r.
The intersections at the ends cost at most four switches and
the other runs have length at least L, so A has $o(n)$ switches.
Set $r_+=\max(r,0)$ and $r_-=\max(-r,0)$. The real difference
$$
                      H_i=2^{r_-}Y_i-2^{r_+}Y'_i
$$
has bounded forcing $2^{r_-+g_i}-2^{r_++g'_i}$, vanishing on A.
Its size is at most a fixed power of n. At the counted dates it is
a nonzero integer since both grades are nonnegative and the
powers multiplying $x_i,x'_i$ agree. This contradicts (4).

## 4. A consequence for cycles with excursions

On a primitive lap of period p and minimum s, suppose a proportion
at least $\alpha>0$ of odd states are at most $Cs$. For each
fixed integer $m>1/\alpha$, every shift h of order at least m
modulo p has a positive proportion of valuation disagreements,
uniformly for sufficiently large s. Indeed, on a sequence
with a vanishing proportion, each of the fixed shifts
$h,2h,\ldots,(m-1)h$ also has vanishing proportion by the union
bound. But among m consecutive translates of the set of low dates,
some two intersect in a fixed positive proportion since
$m\alpha>1$. The two tracks have distinct states at every date.
Repeat the cycle periodically for a whole number of laps to reach
the required length, or use the ordinary finite-type period lower
bound and a single lap. Formula (1) rules out the intersection.
For $\alpha>1/2$ this covers all nontrivial shifts.

**Open.** This is a separation estimate. A high-entropy valuation
sequence can meet such a restriction. No exclusion of cycles or
of general unbounded orbits follows here.

## Lean scope

In Lean 4.36.0 with matching Mathlib, run
`lean -DwarningAsError=true RunRecord.lean`.
The declarations in [RunRecord.lean](RunRecord.lean) check
the two finite reset estimates of §1 and the endpoint
divisibility in §2. For a record R constructed at mesh m,
`bound_changes` bounds m times half the number of changes by
the active variation of F plus m times one more than the switch
count. Then `bound_variation` bounds the total recorded change
by total variation plus m times the number of changes and
initial error. The combinatorial coding, analytic input and
asymptotic deduction are written arguments.
