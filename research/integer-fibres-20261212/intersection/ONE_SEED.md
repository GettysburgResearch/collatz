# A signed remainder predicts a whole parity string

**PROPOSED written theorem.** Use the shortcut map $T(2x)=x$,
$T(2x+1)=3x+2$ on ordinary positive integers. Number binary positions
from zero at the low end. A hit at a date means the state is odd and
contains the specified nonempty binary word $W$, read from high to low,
wholly within the designated band. Leading zeros outside the printed
numeral do not count.

**Result.** Fix $W$, a finite $B>0$ and $0<\epsilon<1$. There are
$C,c>0$ such that if $N$ successive states are distinct and bounded
by $N^B$, then for all sufficiently large $N$ and **simultaneously** at
every integer $0\le A\le(1-\epsilon)\log_2 N$, there are at least
$$
                         c\,N/(1+A)                                      \tag{1}
$$
hits in $[A,2A+C]$. In particular, the proportion at the low end
is bounded away from zero for **every** fixed polynomial height
bound. The power $B$ can be as large as desired. All constants
including the onset may depend on the fixed parameters.

The [two-code estimate](../bands/BAND_CODE.md) gives a narrower
band and a stronger lower bound at moving positions within its
range. We remove the upper threshold on the allowed power in the
low-position assertion. We can also replace the height hypothesis
by a positive amount of information at the low binary end,
as specified below. No assertion here controls the frequency
of hitting a prescribed exact residue.

## 1. What the finite covering argument needs

Write $L$ for an integer window length and $D$ for an odd positive
integer. Suppose the $L$ parities starting at $x$ have a central
stretch $[a,b)$, possibly empty. Set $x_i=T^i x$ and $e_i=x_i\bmod2$.
Suppose there are integers $u_i$ on $[a,b]$ such that
$$
     |D x_a-2u_a|\le H,\qquad
     2u_{i+1}=3^{e_i}u_i\quad(a\le i<b).                                 \tag{2}
$$
There are at most $s$ odd departures outside this stretch. Then all
possible $L$-bit parity strings of this kind number at most
$$
                 (L+1)^2(2H+1)\sum_{j=0}^s\binom Lj .                      \tag{3}
$$

The idea is to keep the signed remainder instead of the high part.
Put $r_i=D x_i-2u_i$. Its parity is $e_i$, even for $r_i<0$, and
$$
                 2r_{i+1}=3^{e_i}r_i+D e_i .
$$
Consequently $r_a$ determines **every** parity through the central
stretch. The other data needed are $a,b$ and the set of odd dates
on the complement. In particular no size bound is needed on the
other remainders, and no exclusion of negative cycles is needed.
If the stretch is empty choose $u_a$ by rounding, with $H\ge1$.

The number of residue classes modulo $2^L$ has the same bound.
Indeed a length-$L$ parity string determines that residue by the odd
slope in the affine iterate, and congruence of two starts gives
identical parities by induction. [Residual.lean](Residual.lean)
checks the signed dynamics and gives the exact finite count (3)
on any family of starts separated modulo $2^L$, assuming (2) and
the bound $s$. The two divisibilities in its separation premise
handle truncated subtraction in the naturals.

## 2. A low-cost seed at the first dense group of odd dates

Fix any desired rate $\eta>0$. We show that, with $C$ sufficiently
large in terms of $W,\eta$, **every** positive input having no hit
in the first $L$ departures in $[A,2A+C]$ belongs to a collection
of at most
$$
                             2^{A+\eta L+C'}                             \tag{4}
$$
residues modulo $2^L$, where $C'$ is independent of $A,L$.
This statement includes inputs that are small anywhere along
the window.

We use the [moving precision argument of PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/ADAPTIVE_WINDOW.md).
Two details are important. The dense group that starts the central
piece will have a fixed time budget, however high the band.
Also its rounded high part may be zero. Here is the argument with
these changes.

Use the finite circle test for the dyadic arc $I$ of $1W$ from
[PR 229, §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Window.md).
There are an integer $D_0>0$, $m\ge |W|+1$ and $\rho>0$ such
that $\|D_0z\|\ge1/8$ forces some $2^u3^v z\bmod1$ with
$0\le u,v\le m$ inside $I$ with margin $>\rho$. This is the
compact consequence of Furstenberg's topological theorem recalled
there. Write $D_0=2^cD$ with $D$ odd, and set $n=m+1$.
Choose a fixed integer $P$ so large that $n/P<1/4$ and
$h_2(2n/P)<\eta/2$, with $h_2$ binary entropy.

List the odd departure dates $d_0<\cdots<d_{r-1}<L$, and set
$S(j,v)=d_{j+v}-d_j$ whenever defined. Find the first $i$
with $S(i,n)\le P$. Before $d_i$ there are at most $nL/P+n$
odd dates by grouping successive gaps $n$ at a time. If there is
no such $i$, this bound holds on the whole interval, and there is
nothing more to do. Otherwise, for all complete windows $j\ge i$,
$$
                          S(j,n)\le A+E_0,                               \tag{5}
$$
where $E_0$ is fixed, depending on $W,P$. For clarity, use the
[crossing lemma of PR 229, §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Slide.md)
with $l=|W|$, $F=2\cdot3^n$, $U=F+l+2(n+1)+1$,
$Q=A+F+l+2n+P$, and $E_0=Q-A+nU$. A last gap of at least $U$
following a window of length at most $Q+nU$ forces the enlarged
sum below $Q$, provided $2A+C+1\ge Q+(n+1)U$.
Otherwise the crossing lemma would give a hit at the initial odd date.
A last gap below $U$ increases the preceding suffix sums by less
than $U$. The bounds $Q+kU$ on all suffixes of $k\le n$ gaps
therefore persist from the first complete group. This proves (5).

Choose $a_0\ge m+l+1$ with $2^{m-a_0}3^m<\rho$ and
$2^{a_0}\ge D_0$. Put $a_j=A+a_0+S(j,m)$ and $B'=2A+C$.
Increase $C$ so that $C\ge E_0+a_0+4+c$ as well.
For every $i\le j\le r-1-n$ we get an integer $V_j$ satisfying
$$
                     |D_0 x_{d_j}-2^{B'} V_j|\le 2^{a_j}.                \tag{6}
$$
Indeed test $z=x_{d_j}/2^k$ for all $a_j\le k\le B'$.
For $u,v\le m$, the later odd state at distance $t=S(j,v)$,
divided by $2^{k-u-t}$, differs from $2^u3^v z$ by at most
$2^{u+t-k}3^v<\rho$, by the affine shortcut identity.
The test for $1W$ would give actual printed bits inside the required
band. Avoidance forces $\|D_0z\|<1/8$. Rounding at consecutive
cuts doubles the nearest integer on moving to the lower cut,
since $3/8<1$. This gives (6).

For $g=d_{j+1}-d_j$ on adjacent such dates we have
$g+a_{j+1}=A+a_0+S(j,n)\le 2A+a_0+E_0$.
The identity $2^g x_{d_{j+1}}=3x_{d_j}+1$ and (6) show
$$
  2^{B'}|2^g V_{j+1}-3V_j|
       \le 2^{g+a_{j+1}}+3\cdot2^{a_j}+D_0 < 2^{B'} .
$$
Thus $2^g V_{j+1}=3V_j$. In particular $2^g\mid V_j$, so
we may interpolate $V$ at every intervening raw time by multiplying
by three and halving on the first step, then halving on the others.
On the central stretch $[d_i,d_{r-1-n})$ put
$u_t=2^{B'-c-1}V_t$ in raw-time notation. This gives (2) with
$$
                  H=2^{A+a_0+P},\qquad s=\lfloor nL/P\rfloor+2n+2 .
$$
Crucially $S(i,m)\le P$ at the *first* date. The other remainders
can be much larger without increasing the number of messages.
The binomial sum in (3) is at most $2^{\eta L/2}$ for sufficiently
large $L$. Adjusting $C'$ for smaller lengths proves (4).

## 3. Recovering frequency on a single path

Here is the more general hypothesis promised above. For some fixed
$B,\delta>0$, take $L=\lceil B\log_2 N\rceil+1$ and suppose the
Shannon entropy in bits of $x_I\bmod2^L$ for a uniform date
$I<N$ is at least $\delta\log_2 N$. No global height bound or
distinctness is needed with this hypothesis. Then (1) holds
through $A\le(\delta-\epsilon)\log_2 N$ for $0<\epsilon<\delta$.

Let $J$ count hits up to time $N$. For any $1\le l\le L$ the
probability of seeing even one hit in the next $l$ departures
from the uniform date is at most $l(J+1)/N$, allowing all
overhangs at the end. A binary flag and (4) bound the entropy of
the next $l$ parities by
$$
                       1+A+\eta l+C'+l^2(J+1)/N .
$$
The same bound with another $L/N$ added to the probability
applies for any shift up to $L$ of the starting date, by total
variation on dates. Split the full $L$ parities into consecutive
blocks of length $l$ and a possible shorter final block. They
determine the low residue, so
$$
 \delta\log_2 N
 \le \lceil L/l\rceil(A+C'+1)+\eta L+ L l(J+1)/N+L^2/N.                \tag{7}
$$
Choose $\eta$ so that $\eta L\le(\epsilon/8)\log_2 N$ eventually.
Take $l=\min(L,\lceil K(A+C'+1)\rceil)$ for fixed large $K$.
The first term on the right is at most
$A+C'+1+L/K$ also when $l=L$. Choose $K$ so that
$L/K\le(\epsilon/8)\log_2 N$. Now (7) implies
$J+1\gg N/l$, proving (1). Distinct states through $N^B$
satisfy this hypothesis with $\delta=1$ by injectivity.

For a fixed low band the contraposition is useful. A vanishing
frequency along a sequence, for every fixed width, forces
$o(\log N)$ entropy in the low $\lceil B\log_2 N\rceil$ bits
for **each** fixed $B$. This is compatible with extremely tall
states. The unknown step is to force information there, or to
rule out the resulting low-information trajectory by a different
method. The argument also leaves open the parity bias even if every
word occurs.

**Replay.** Run `lean -DwarningAsError=true Residual.lean` with Lean
4.36.0 and Mathlib as in [the replay note](../RECOVERY.md).
The circle test, the derivation of the coverage hypotheses, and
the entropy inequalities are written arguments.
