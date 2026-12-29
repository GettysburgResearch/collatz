# One prescribed count, and a test insensitive to extra cycles

**Explore · PROPOSED.** We use relaxed reachability as in
[Excursions](Excursions.md). The tests below concern *all*
ordinary positive orbits, using a single family of inputs.
There is still an unbounded quantifier over slip budgets.
No estimate in this note excludes a large first bad budget.

A path takes $U(x)=3x+1$ on odd states and either $D(2w)=w$
or $U$ on even states. A **slip** is $U$ on an even state.
Stop immediately after the $k$-th division, and denote by
$a$ the total number of multiplications up to then.

## The count test

If ordinary positive Collatz is true then for each fixed $r$,
starting from $2^k+1$ **all** paths with at most $r$ slips satisfy
$$
                           a=k/2+O_r(1).                         \tag{1}
$$
If it is false then for **one fixed** $r$ and every sufficiently
large $k$, the attainable counts include **every integer** in
$$
              [\,k/2+O_r(1),\ (9/16) k\,] .                    \tag{2}
$$
Here the left endpoint can be taken as $k/2+C_r$ for a finite
positive constant. In particular the test of attainability of
the single count $\lfloor9k/16\rfloor$ has opposite eventual
answers. The same claims hold with launch 1.

To see this, for the first $k$ divisions a path from $2^k+1$
and the same word from 1 agree in all decisions, including
which multiplications are slips. At a prefix with $i$ multiplications
and $j$ divisions the states differ by $3^i 2^{k-j}$.
From 1, between two divisions, say the current state is $z$.
There is its first forced multiplication if odd, followed by
$t\ge0$ pairs of multiplications and the division. The new state is
$$
                  9^t T(z)+(9^t-1)/4 ,                        \tag{3}
$$
where $T$ is the ordinary shortcut. The number of slips is
$t$ and the cost in multiplications is $(z\bmod 2)+2t$.
Thus exact cost $r$ gives $\binom{k+r-1}r$ schedules.

If ordinary Collatz holds, the set reachable from 1 with at most
$r$ slips is finite. The claim follows by induction since a
finite set of possible slip outputs has a finite union of
ordinary futures. Each of the at most $r+1$ ordinary pieces
has a bounded transient, then repeats the cycle with one
multiplication per two divisions. This proves (1).

Otherwise reach a bad unit from 1 by a fixed word as in
[Excursions](Excursions.md). Continue ordinarily to just after
a division, still at a bad state $z$. Let the word have $a_0$
multiplications, $d_0$ divisions and $r$ slips. Write $b(s)$
for the number of multiplications on the ordinary path from $z$
through $s$ more divisions. Every odd departure is at least 3,
so the final state obeys
$$
                     1\le z(10/3)^{b(s)}2^{-s}.
$$
Thus $b(s)\ge(s-\log_2 z)/\log_2(10/3)$ and
$(10/3)^9<2^{16}$. First wait for $j$ rounds of the ordinary
cycle of 1, follow the fixed word and continue from $z$ for
$s=k-d_0-2j$ divisions. The total count
$$
                          j+a_0+b(s)
$$
starts above $9k/16$ at $j=0$ for all large $k$ and ends at
$k/2+O_r(1)$ for maximal $j$. Consecutive values differ by
at most 1, since two ordinary divisions cost 0, 1 or 2
multiplications. This proves (2). Choosing a minimal slip entry
shows that the least budget producing (2) is exactly the Return
order in [Excursions](Excursions.md). The same finite-set argument
proves (1) below that order.

## Isolating escape

For either sign $\sigma=\pm1$ and $k\ge2$, let $D_r^\sigma(k)$
count the distinct values of
$$
                       x_{\rm end}-3^a
$$
over the same experiment from $2^k+\sigma$. These differences
are precisely the endpoints from $\sigma$. Then on that side of
zero **every ordinary orbit is eventually periodic** if and only if
$$
            \forall r,\qquad \liminf_{k\to\infty}
                         D_r^\sigma(k)/k=0 .                    \tag{4}
$$
In fact each such count is bounded under eventual periodicity,
by the same finite-set proof. If some orbit escapes, use
[Excursions](Excursions.md) to enter an escaping orbit and wait
at the start as above. The initial cycle of $+1$ costs two
divisions, that of $-1$ one division. The different tail lengths
give distinct endpoints by simplicity, so the lower limit is at
least $1/2$ or $1$ respectively at a fixed budget.

The two cases are not separated by counting the *uncorrected*
endpoints alone. Two cycles with different ratios of the numbers
of multiplications and divisions already allow variations of $a$
on the scale of $k$ by waiting at one before entering the other.

## A size bound at the opposite launch

At $2^k-1$ let $P_r(k)$ be the least peak through division $k$
with at most $r$ slips. For the budgets checked by
[shadow.py](shadow.py) we obtain
$$
 \log_2 P_r(k)=
 \begin{cases}
   k\log_2 3+O(1) & r=0,\\
   (2/3)k\log_2 3+O(1)& r=1,\\
   (7/11)k\log_2 3+O_r(1)& 2\le r\le7 .
 \end{cases}                                                     \tag{5}
$$
The constants multiplying $k$ are about 1.585, 1.057 and 1.009.
For any fixed $r\ge2$ the last line follows if all negative
orbits reach the three known cycles.

Indeed the computation closes the ordinary negative graph
from $-1$ with successive budgets. The reachable cycles have
least absolute states 1, then also 5, then also 17, with
respective count ratios $1,2/3,7/11$. On a finite graph,
splitting at the slips gives $a\ge \lambda k-O_r(1)$, for
$\lambda$ the least ratio. The final state is $3^a+O_r(1)$.
Conversely reach a minimizing cycle with a fixed word and
continue ordinarily. Each prefix with $j$ divisions then has
$i=\lambda j+O_r(1)$ multiplications, so its lift is at most
$2^{k-j}3^i\ll_r 3^{\lambda k}$, proving (5).
For a path to any smaller value the $k$-division prefix is
unavoidable even without a budget, by [Length](Length.md).
The matching upper bounds in (5) concern the prefix only.

All finite graph checks in (5) are independent of the external
reachability theorem. To reproduce the largest one use
`python -B research/one-even/shadow.py --budget 7`.
The count of states is cumulative and includes raw even states.

| Budget | Positive states | Negative states |
|---|---:|---:|
| 0 | 3 | 2 |
| 1 | 17 | 7 |
| 2 | 154 | 40 |
| 3 | 1,559 | 351 |
| 4 | 16,801 | 3,119 |
| 5 | 183,516 | 32,937 |
| 6 | 2,028,205 | 360,284 |
| 7 | untested | 3,983,753 |

On the positive side the only cycle in these closures is
$1,4,2$. Thus both finite orders in [Excursions](Excursions.md),
if they exist, are at least 7.
