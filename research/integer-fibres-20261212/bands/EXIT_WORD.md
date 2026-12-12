# A uniform logarithmic loss for fixed-width hits

**Proposed written theorem.** Use the shortcut $T(2u)=u$,
$T(2u+1)=3u+2$. Fix a finite $B\ge1$, a nonempty binary word W
and $0<\eta<1$. Put $L=\log_2 N$. Suppose $x_0,\ldots,x_{N-1}$
are distinct consecutive positive states, all at most $N^B$.
There are fixed $C,\sigma>0$ such that for all sufficiently large
N, simultaneously at every integer $0\le A\le(1-\eta)L$, we have
$$
 \boxed{
  \#\{t:x_t\ \text{odd},\ W\ \text{inside }[A,A+C]\}
      \ \ge\ \sigma N\min\left(\frac1{1+A},
                                   \frac{\log_2(2+A)}{L}\right).}    \tag{1}
$$
Read actual printed digits high to low. Position zero is the
units bit. In particular the count is at least $\sigma N/\log_2 N$
throughout this range. When A stays bounded, or when $A/L$ stays
bounded away from zero, stronger constant-proportion estimates are
available in [ONE_SEED](../intersection/ONE_SEED.md) and
[INTERIOR](INTERIOR.md).

The width is fixed independently of A. The loss for the full
position range in [BOTTOM](BOTTOM.md) was an arbitrarily small
fixed power of N. Here the extra argument is about what happens
when a positive state **leaves** the neighborhood of a signed
periodic point. The remaining parity agreement forces several
separate sightings of the desired word.

## 1. Many exits

If the theorem fails we can take $N\to\infty$ and widths tending
to infinity with hit count H little-oh of the right hand side for
$\sigma=1$. Pass to a subsequence. By the two stronger estimates
cited above we may assume $A\to\infty$ and $A=o(L)$.
In particular $H=o(N/(1+A))$.

Use the proof of [RESONANCE](RESONANCE.md) through (7),
taking $R\to\infty$ slowly enough that $R=o(A)$ as well,
and $\epsilon<1/(2cB)$ with $c=\log_2 3-1$. Its notation is
$$
  D x_t=M V_t+r_t,\quad -M/2\le r_t<M/2,\quad
     M=2^b,\quad b=A+2R-v_2(D_0)=(1+o(1))A.
$$
Here D is fixed odd and the circle test was chosen for multiplier
$2^{v_2(D_0)}D$. Also
$$
    2 r_{t+1}=3^{e_t}r_t+D e_t-M k_t,\qquad e_t=x_t\bmod2 .
$$
A positive fraction of dates have $r_t$ in a fixed finite
collection $\mathcal P$ of negative cycles of F. If that conclusion
is already impossible we are done. Otherwise let E count the exits,
a departure t from this set with $k_t\ne0$.

Each stretch in $\mathcal P$ has length $O_B(L)$ with implied
constant also allowed to depend on the fixed collection. Indeed on
n successive transitions in that set,
$2^n\mid D x_t-r_t$ at the start, by the homogeneous dynamics
of the difference. This positive integer is $O_D(N^B)$ for
sufficiently large N. Every exit leaves the set, by its jump
bound. Consequently
$$
                              E\gg N/L .                           \tag{2}
$$

## 2. The parity tape after an exit

Omit the last b dates as possible exits, costing $o(N/L)$.
At a remaining exit t, put $a_s=F^s(r_t)$ for $0\le s\le b$,
and write $d_s=r_{t+s}-a_s$. The parities on the next b
departures from t are exactly those of the cycle, since
$D x_t-r_t$ is divisible by $2^b$. Induct on s by the
odd multiplier and the affine rule with increment D. In particular
$$
        2d_{s+1}=3^{e_{t+s}}d_s-M k_{t+s},\qquad d_0=0.
$$
We have $k_t=-1$, by centering and negativity of the bounded $a_1$.
This gives the key precision **equality**
$$
      v_2(d_s)=b-s,\qquad  M 2^{-s}\le |d_s|\le M
                      \qquad (1\le s\le b).                        \tag{3}
$$
Indeed $d_1=M/2$. Thereafter the two terms in the recursion
have different 2-adic valuations whenever $k_{t+s}\ne0$, and
the lower valuation is that of $d_s$. The upper size bound
uses $|a_s|=O(1)$. In particular there is no other date with
remainder in $\mathcal P$ among $1\le s\le b/2$ after this exit,
since the difference between any two members of this fixed finite
set is bounded. These half-length windows are disjoint across
exits.

## 3. Repeated hits forced by expansion

On any interval of l steps of any of the finitely many signed
cycles let q be its odd count. For fixed constants $g>0$, $K\ge1$
we have $3^q/2^l\ge2^{gl-K}$ by the strictly positive average
drift proved in RESONANCE §3. If $s\ge1$, $s+l\le b$, and
$k_{t+i}=0$ on $s\le i<s+l$, equation (3) gives
$$
             M\ge |d_{s+l}|=(3^q/2^l)|d_s|
                         \ge M 2^{-s+gl-K},\qquad l\le(s+K)/g.     \tag{4}
$$
List the indices $1\le s<\lfloor b/3\rfloor$ with $k_{t+s}\ne0$,
and append $\lfloor b/3\rfloor$ as a final index. Start at 0,
the first crossing. By (4) each next index plus one is at most
a fixed multiple of the preceding index plus one. Thus the list
has $\gg\log b$ actual nonzero crossings.

Each such crossing forces a hit among at most a **fixed** number
of following dates, counting the crossing date itself. Indeed
one of $|r_{t+s}|,|r_{t+s+1}|$ is at least $M/8$, since otherwise
the numerator defining $M k_{t+s}$ has magnitude at most
$5M/8+D<M$. The circle test in [BAND_CODE §2](BAND_CODE.md)
at precision $A+2R$ applies to the corresponding state.
All the finitely many odd dates needed for it occur within a
bounded number of steps by the parity agreement and finiteness
of the collection of cycles. For large b this stays within
$t+\lfloor b/2\rfloor$. The tested bits are within the available
band because R tends to infinity. The correction errors there
go to zero for the same reason.

One hit accounts for at most a bounded number of these crossings.
The windows are disjoint across exits, so (2) yields
$$
                         H\gg E\log b\gg (N/L)\log(2+A).
$$
This contradicts the other little-oh assumption. The contradiction
gives uniform constants in (1). The argument does not require a
bound on the periods of all signed cycles for this D.

## A longer simultaneous approximation

Even without the second little-oh hypothesis, if $A\to\infty$,
$A=o(L)$ and $H=o(N/(1+A))$ with growing widths, the proof gives
$E\ll H/\log(2+A)+b$. Thus $E A\log(2+A)=o(N)$.
In the conclusion of RESONANCE one can replace h by
$\lfloor A\log_2(2+A)\rfloor$, or any fixed multiple thereof.
Indeed the extra loss $h(E+1)$ in its §4 is still $o(N)$.
This leaves genuine room for runs much longer than A when
$A\log(2+A)=o(L)$.

## Checks and scope

[ExitWord.lean](ExitWord.lean) checks preservation of the odd
part of (3), the size implication for (4) and the iteration
of the gap bound. [check_exit_word.py](check_exit_word.py)
enumerates release histories and longer paths, checking the sign
of the first jump. The asymptotic estimates, the circle input
and the argument in RESONANCE are written. Run with Lean 4.36.0
and Mathlib.
~~~sh
lean -DwarningAsError=true ExitWord.lean
python -OB check_exit_word.py
~~~
This still leaves open a positive constant proportion at
every moving low position for unrestricted B, and gives no
individual descent conclusion.
