# Every peak type survives arbitrarily long finite tests

**Explore · PROPOSED.** For each of the three clock differences
in [Peak](Peak.md), and for each L, there are positive unit
trajectories starting at an inverse winner that switches on its
first step. A strict global maximum of relative loss has the
specified clock difference. **All** the winner decisions up to
and including the original meeting remain optimal through L
additional odd steps. The minimum of all the states in this
finite example can be made arbitrarily large. The launch may
change with L.

## 1. Three controls

At terminal v let $(w_j,t_j)$ be the optimal unit start and
its total gap for j returns, as in [Peak](Peak.md), writing
$P_j=3^jw_j/2^{t_j}$. Use $w_n$ as the initial reference,
$x_k=S^k w_n$. Here are the data, numbered from date zero.

| v | n | peak date i | $x_{i-1}\to x_i$ | $w_{n-i+1}\to w_{n-i}$ | $\Delta$ | $R_i$ |
|---:|---:|---:|---|---|---:|---:|
| 6401 | 11 | 7 | 53945 to 40459 | 215749 to 40453 | 0 | 40459/40453 |
| 695 | 5 | 3 | 823 to 1235 | 1645 to 617 | 1 | 1235/1234 |
| 119 | 4 | 3 | 211 to 317 | 421 to 79 | 2 | 317/316 |

Run `python3 -B check_peak.py` for the finite checks using
the prefix update of [PR 251][pairs]. In particular at each
entry in the table the stated peak is strict and the difference
$$
    H_k=3^{n-k}2^{-(t_n-B_k(w_n))} x_k-P_{n-k}
$$
is maximal at k=i, with ties allowed for H. This matters for
lifting the example. The peak ratio is $1+H_i/P_{n-i}$.

For any terminal $V=v+2\cdot3^{n+1}q$ with $q\ge0$ integral,
the legal incoming gap words of every length $j\le n$ are
unchanged. Indeed a backward step with gap a replaces the
endpoint by $(2^a V-1)/3$. A change by a multiple of
$2\cdot3^{n+1}$ preserves oddness and the unit condition to
depth n, with the remaining power of three dropping by one
each time. Whenever integral and odd the predecessors are
positive. Thus each price increases by $V-v$, the intercepts
and H are unchanged, as are all optimal words. Comparing
$H_k/(P_{n-k}+V-v)$ by cross multiplication shows that the
original strict maximum persists. The two clocks are unchanged.
All displayed finite starts tend to infinity with V.

## 2. Extension across the terminal

Choose V also congruent to $-1\bmod 2^{L+1}$. This is possible
by the Chinese remainder theorem and makes the next L gaps
all one, by $Sx+1=3(x+1)/2$ on such a step. Prices for the
original candidates through that tail are multiplied by
$A^L$, $A=3/2$. We must still exclude an entirely different
incoming path, which is the main issue.

Write C for one plus the intercept of a word. Appending an
edge of gap a transforms it to
$$
                  C'=3\cdot 2^{-a} C +1-2^{1-a}.
$$
Since $C\ge1$, the maximum over a is at one, giving $AC$.
In particular $C\le A^s$ on a word of length s. Put
$C_j=1+v-P_j$. The finite check proves simultaneously
$$
        A^3 C_j > A^{j+3}/64 + 35/32 \qquad(0\le j\le n) .       \tag{6}
$$
The least margin is $1141/512$ in each case.

Read an alternative word backwards, omitting the common final
ones. Suppose d of the prescribed ones remain, so the comparison
is at depth $d+j$ into $S^d V$. For $d=1,2$ the script checks
the optimizer for each j by the same prefix algorithm, on one
lift for each d. That suffices since $S^d V$ has fixed residue
modulo $2\cdot3^{n+d+1}$ as V varies over the lifts for that d.

If $d\ge3$, the correct preceding state y is $-1\bmod9$
by the previous two unit-gap steps. A different last gap
must be odd. Gap three would give $4y+1$, divisible by three.
Gap five gives $16y+5\equiv7\bmod9$ and therefore requires
a preceding gap of at least four. For gap at least seven
the update of C gives at most $A^{d+j}/64+1$. For gap five
and preceding gap at least four, apply the last two updates
to get at most $A^{d+j}/128+1+3/32$. Both are strictly
below $A^d C_j$ by (6). This excludes any first divergence.
The dates after V itself have the all-ones optimizer.
Thus no appended date creates a larger relative loss.
The script also replays examples through 3, 12 and 120
extra steps, separately from the proof for all L.

This is a limitation on testing permanence with a fixed number
of steps. It does not give an infinite trajectory with the same
winner decisions. The long run of ones requires $V+1$ divisible
by a growing power of two.

[pairs]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md
