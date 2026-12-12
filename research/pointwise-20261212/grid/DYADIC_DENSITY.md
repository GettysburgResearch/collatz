# Reachable dyadic densities on a hypothetical escaping orbit

**Proposed written theorems, source-qualified.** Let $N_k(a)$
count distinct rationals in $[1,4)$ of exact denominator $2^k$
reachable from a positive integer a by arbitrary compositions
of $F_0(x)=x/2$, $F_1(x)=(3x+1)/2$, as in [BRIDGES](BRIDGES.md).
Suppose the ordinary parity orbit of a escapes to infinity.
Then for every $\epsilon>0$, for all sufficiently large k,
$$
                  \boxed{\quad N_k(a)\gg_\epsilon
                                  2^k k^{-1/4-\epsilon}.\quad}     \tag{1}
$$
Moreover for all large K and $\sqrt K\le H\le K/2$,
$$
      \boxed{\quad
         \max_{K-H\le k\le K}\frac{N_k(a)}{2^k}
                    \gg_\epsilon K^{-\epsilon}\sqrt{H/K}.
                          \quad}                                  \tag{2}
$$
In particular on every sufficiently late doubling interval
the maximal density would be at least $K^{-o(1)}$.
A bounded ordinary orbit has $N_k(a)\ll_a 2^k/\sqrt k$
by [DYNAMICS_REACH](DYNAMICS_REACH.md).
The argument gives neither an effective onset nor a universal
upper bound ruling out escape.

The main inputs are [TILE_BUDGET](../capacity/TILE_BUDGET.md),
[SILENT_INTERVALS](SILENT_INTERVALS.md) and
[HORIZONTAL_TESTS](HORIZONTAL_TESTS.md). They concern, respectively,
the total sides of macroscopic silent tiles, the stochastic
cost of intervals of silence, and the localization of failures
of the conditional pair estimate. We combine them by adapting
the next starting scale to the depths of the flags.

## 1. A mean bound for a common board

Use the setup and notation of SILENT_INTERVALS with its
uniform bounds and $0<\varepsilon<1/4$. Consider any family
of pair experiments on the **same** board X at the same K
with $x=P_0/\gamma$ separated by at least $1/2$.
The numbers k and the initial data can vary between experiments.
Fix powers of two
$$
                  K^\varepsilon\le n_*\le N\le K^{1-\varepsilon}
$$
and take the positions x inside a dyadic interval of length N.
Write $E$ for the event that both remaining counts are zero
at $p=0$. We claim that for each $0<\eta<1/4$,
$$
         \frac1N\sum_x\Pr(E)
             \ll_\eta \frac{\sqrt{n_*}}{\sqrt{KN}}
                            (N/n_*)^\eta+O(K^{-4}).               \tag{3}
$$
All fixed constants in the setup may affect the threshold
in K. The normalization by N is convenient for incomplete cells.

Use $\rho=1/2-\eta$ in HORIZONTAL_TESTS and choose
$\delta>0$ so $e^{\delta/2}\le2^{\eta/2}$. Apply that note in
each subsequent n-cell for groups of L consecutive octaves.
The small cutoff $c_*=2^{-D_0}$ and the constants $L,\omega$
will be chosen below. In an n-cell and for $0\le m\le L$
the weights $W_m$ of that note satisfy
$$
 \frac1n\int W_m(x)\,dx\ll1,\qquad
 \frac1n\sum_{I:\,|I|=2^{-m}n}|I|\sup_I W_m
                                      \ll c_*^{-1/2},             \tag{4}
$$
where I runs through the dyadic descendants of the indicated
length and both constants are absolute.

Indeed the first estimate follows from the last consequence
of TILE_BUDGET (5), taking a fixed floor smaller than
$c_*2^{-L-2}n$ and using $y=p/\gamma$. For the second, put
$P=2^{-m}n$. On any octave $Q\ge P/c_*$ with
$Q=2^{-q}n$, $q<m$, the oscillation of $R_Q$ on a P-cell
is $O(P/(c_* Q))$. At most $O(1/c_*)$ tiles of side
$\ge c_* Q$ can meet those rays there, by TILE_BUDGET (1).
For this application decrease a to at most $2Q$ as in the
last paragraph of that note. The p interval of a given tile
in the octave has endpoints given by taking a maximum or
minimum of affine functions of x with bounded slopes.
Its logarithmic length, zero for an empty interval,
is Lipschitz with constant $O(1/Q)$. This proves the oscillation
claim. Summing over these Q costs an absolute constant.
Over the remaining at most $D_0$ octaves the bound
$0\le R_Q\le\log 2$ suffices. Here and in exponential weights
$\log$ means natural logarithm. Exponentiating half this
oscillation and using the first estimate proves (4).

## 2. Sweeping the dyadic cells

We describe a deterministic schedule for each position x,
with a multiplicative price for each selected step. A step from
n to $n'=2^{-d}n$ costs a number M for which $\mathbb E_n F_{n'}
\le M F_n$, given the initial intercept bounds at that n.
For an unrestricted step we may take $M=C 2^{d/2}$ by
SILENT_INTERVALS (2). A step passing the tests of
HORIZONTAL_TESTS (4) costs $C e^{\delta d/2} W_d(x)$.
Use a common absolute C large enough for both, with cost
one for a step of length zero. We may always increase a price.

For an n-cell with fewer than L octaves left before $n_*$,
take a single unrestricted step to $n_*$ and stop. Otherwise
apply the two flag lists at that cell.

1. If x has a first-list flag at depth j, take an unrestricted
   step of j octaves, or to $n_*$ if closer. We choose $\omega<1$
   so $j\ge1$.
2. Otherwise, if a second-list flag occurs, take its earliest
   octave, say $P=2^{-m}n$ with $0\le m<L$. Use the tested step
   of m octaves, and then an unrestricted step from P of j
   octaves, j the depth of the flag in the P-cell, truncated
   as in rule 1.
3. If there is no flag, use the tested L-octave step.

Within a rule any tie can be resolved deterministically.
In rules 2 and 3 raise the tested price by replacing $W_m$
(or $W_L$) with its supremum over the corresponding P-cell
(or last cell). Restart at the ending scale and in the descendant
containing x. All steps are chosen before the random bits are read.

Let $M(x)$ be the product of prices down to $n_*$. In every
n-cell with a family of positions as above we have
$$
             \frac1n\sum_x M(x)\le C_L(n/n_*)^\eta                \tag{5}
$$
for an appropriate constant $C_L$ and parameter choices.
To prove this by induction normalize every step by $2^{-\eta d}$.
The short final rule costs at most $C2^{\rho L}$ and the count
of positions in an interval of length at least one is at most
three times that length. This gives the base bound with $C_L$
large. At each nonterminal rule use the induction hypothesis
on the destination cell, summing the corresponding bounds over
all possible choices, even if this counts a position more than
once. If a flag ends deeper than the stopping scale, use
the count of positions in the flag itself and its **full**
normalized unrestricted price $C 2^{\rho j}$. This bounds
the shorter normalized price, and the flag has length at least
$n^{1/3}$. Thus in every case the remaining normalized sum
is bounded by $C_L$ times the length of the cell or flag used.

After dividing by $C_L n$, rule 1 costs at most $C\omega$
by HORIZONTAL_TESTS (2). Rule 3 costs at most
$$
                  C' c_*^{-1/2}2^{-\eta L/2}
$$
by (4). In rule 2 sum first over all flags in a P-cell.
By HORIZONTAL_TESTS (3) the relative normalized unrestricted
price on them is at most
$$
   C'\delta^{-1}\sum_{j\ge D_0}(j-D_0+1)^2
                       2^{-(1-\rho)j}\ll_\eta c_*^{1-\rho}.
$$
Using (4) for the earlier tested price, the resulting total for
rule 2 is
$$
       \ll_\eta c_*^{1/2-\rho}\sum_{m\ge0}2^{-\eta m/2}
                      \ll_\eta c_*^\eta .
$$
Choose $c_*$ small enough for rule 2 to cost less than $1/3$,
then L large for rule 3, and $\omega$ small for rule 1.
This proves (5). All these choices precede taking K large.

To deduce (3), discard paths whose intercept exceeds $K^{10}$
on either arm at any of the dyadic starting dates. The cost
per experiment is $O((\log K)K^{-5})$ by the unconditional
square-root bound in SPECTRUM §1. On the other paths iterate
the prices by conditional expectation, imposing the intercept
tests as each prefix is reached. Future restrictions only
decrease the nonnegative terminal test. At the beginning,
$\mathbb E F_N\ll1/\sqrt{KN}$ by SILENT_INTERVALS (2)
from $p=k$, since $F_k\le1/k$ and $k\asymp K$. At the
end use SILENT_INTERVALS (3). This gives
$$
         \Pr(E)\ll \sqrt{n_*}\,M(x)/\sqrt{KN}+O(K^{-4}).
$$
Averaging (5) proves (3).

## 3. Many positions in a common board

Put $M=\lfloor\sqrt K\rfloor$. We use a high segment of the
ordinary parity orbit $v_i=T^i v_0$ with a collection of
selected starting indices i and integers $k_i\asymp K$.
For (1) set $K=k$ and use the auxiliary length $H=\sqrt K$.
In both constructions there are $\gg H$ selected indices and
$$
    0\le i=O(H),\qquad \log_2 v_i=\mu k_i+O(M),\qquad
                       i+k_i\text{ pairwise distinct}.            \tag{6}
$$
We include $M$ additional dates after the last selected index.
Throughout the segment all states are at least $2^{cK}$
for some absolute $c>0$, and $d_0=\lfloor\log_2 v_0\rfloor
\le\mu K+1$.

For (1), take $v_0$ at the first crossing of $2^{\mu K}$.
Select $0\le i<M$ all with $k_i=K$. The bounds follow directly
from $v/2\le T(v)\le2v$.

For (2) use the first crossing of $2^{\mu(K-2)}$, taking the
$R=\lfloor H/16\rfloor$ steps preceding it, with $v_R$ the
crossing. They exist for large K since the start a is fixed
and each growth factor is at most two. Put
$$
          k_i=\min(K,\lfloor(\log_2 v_i)/\mu\rfloor),
                           \qquad 0\le i\le R .
$$
Then $K-H\le k_i\le K$, since a step costs at most one
in base-two logarithm and $1/\mu<5$. Also $k_R\ge K-2$
and $k_0\le K-2$. The integers $i+k_i$ increase by at most
six per step and have total net increase at least R.
They take $\gg H$ distinct values, as seen by considering
successive records. Keep one index for each distinct value.
The crossing overshoots in logarithm by at most one, so
(6) holds. The same growth and decline bounds prove the
asserted high-state estimates in both constructions.

At each selected i take the M sources $v_{i+j}$,
$0\le j<M$, all at the common output denominator $2^{k_i}$.
For each source position l in this block let $r_l$ be the
integer making
$$
                t_l=2^{-k_i}3^{r_l}v_l\in[1,3).
$$
Within this block $r_l=k_i/2+O(\sqrt K)$, and in particular
$0<r_l<k_i$ for large K. The notation for r and t is local
to a block. With $Q_l$ counting the genuine odd departures
from $v_0$ up to l and $D_l=r_l+Q_l$, we have
$$
           t_l=2^{-k_i-l}3^{D_l}v_0(1+O(e^{-c'K})),\qquad
                     D_l=(k_i+l-d_0)/\gamma+O(1).
$$
This follows by multiplying the correction factors
$1+1/(3v)$ at odd states of the high segment.

Fix a pair of offsets $j,j+d$ with $d>0$, put $l=i+j$,
and let i vary. The integer $f=D_{l+d}-D_l=d/\gamma+O(1)$
takes only boundedly many values. For each of these use a separate
board. By the finite irrationality measure of $\gamma$ used
in [DYNAMICS_REACH §2](DYNAMICS_REACH.md), the number
$2^{-d_0}v_0|1-2^{-d}3^f|$ is between $K^{-C}$ and an
absolute constant. Choose $A=O(\log K)$ integral making
$$
 X=2^{A-d_0}v_0|1-2^{-d}3^f|\in[1,2).
$$
Then SILENT_INTERVALS (4) holds for the distance
$|t_l-t_{l+d}|$, with
$$
             P_0=k_i+l-d_0+A,\qquad B_0=D_l.
$$
We have $x=P_0/\gamma\asymp K$, since
$k_i\ge K/2$ and $d_0\le\mu K+1$. At fixed $j,d,f$
the positions x have spacing at least $1/\gamma>1/2$
by (6), and lie in an interval of length $O(H)$.

Choose $n_*$ the least power of two at least $K^\varepsilon$
and N the greatest power of two at most $HK^{-\varepsilon}$.
Use (3) in $O(H/N)$ cells, separately for each f.
For every fixed pair of offsets, the average over the
selected i of the joint bridge probability is therefore
$$
       \ll_\eta \frac{K^{\varepsilon+\eta}}{\sqrt{KH}} .           \tag{7}
$$

## 4. Multiplicities

For each source in a selected block let $A_l$ consist of
its length-$k_i$ outputs of grade $r_l$ in $[1,4)$ of exact
denominator $2^{k_i}$. By [BRIDGES §1](BRIDGES.md),
$$
      |A_l|\gg 2^{k_i}/\sqrt K,\qquad
      |A_l\cap A_{l+d}|\le 2^{k_i}\Pr(E).
$$
For the size estimate the deviation of $r_l$ from $k_i/2$
is now an absolute constant times $\sqrt K$. The same local
binomial bound applies. For clarity, prescribe a wrong first
parity and a fixed large number of zeros at the outer end.
Then the inner intercept has bounded expected square root
conditional on the grade, by the sampling-without-replacement
estimate used in DYNAMICS_REACH. Thus a fixed positive fraction
have final intercept below one. Each has exact denominator by
the wrong first parity, and distinct words of that grade give
distinct outputs by the parity peeling argument there.
All these outputs are reachable from a, since each source
is on its genuine path. The upper bound $|A_l|\ll2^{k_i}/\sqrt K$
also follows by counting words.

For each block i consider the sum of intersection sizes over
ordered pairs, divided by $2^{k_i}$. By (7) and the diagonal
bound, its average over i is
$$
             \ll_\eta 1+ M^2 K^{\varepsilon+\eta}/\sqrt{KH}
                  \ll_\eta K^{\varepsilon+\eta}\sqrt{K/H}.
$$
Choose an i with at most this value. The sum of individual sizes
divided by $2^{k_i}$ is bounded below by an absolute positive
constant. Cauchy–Schwarz applied to the multiplicities gives
$$
               \frac{N_{k_i}(a)}{2^{k_i}}
                     \gg_\eta K^{-\varepsilon-\eta}\sqrt{H/K}.
$$
Taking $\varepsilon+\eta<\epsilon$ proves (1) and (2).

These are conditional implications for an escaping orbit.
The arithmetic packing and limiting stochastic arguments are
written proofs. They depend in particular on the source-qualified
bounds named in the three input notes.


[DyadicSweep.lean](DyadicSweep.lean) checks the finite normalized
induction with overlapping choices from the single-step budget,
the record count from the increment and net gain bounds, and
the scalar drift inequality used with the backward Gaussian.
The application of these comparisons to the probabilistic
experiments and the derivation of the budgets remain written.
