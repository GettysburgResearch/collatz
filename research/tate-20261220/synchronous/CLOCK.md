# Incoming minima at a fixed number of shortcut steps

**Proposed.** This continues [the alignment calculation](../winners/ALIGN.md).
It uses the question raised by [#252](https://github.com/GettysburgResearch/collatz/tree/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220)
of treating launches on one clock, and the change of optimizer in
[#248](https://github.com/GettysburgResearch/collatz/tree/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/incoming)
and [#251](https://github.com/GettysburgResearch/collatz/tree/738ed839c92ed142c20a1fc18f43d1f605326298).
Here we allow competitors taking **more** odd steps as well. This changes the optimization.

## Finite calculation

Use $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$.
Write $E_t(x)=T^t(x)$ and $Q_t(x)$ for the number of odd inputs in the first $t$ steps.
All launches and endpoints are positive integers coprime to 3, called units. Even launches are allowed.
Define

$$
 L_t(x)=3^{Q_t(x)}x,\qquad M_t(v)=\min_{E_t(x)=v} L_t(x).
$$

The minimum exists since $2^t v$ qualifies. It determines the start uniquely by removing factors of 3.
If two paths meet on this clock, their score ratio never changes thereafter.
Call a start **permanent** if it attains $M_t(E_t(x))$ for every $t$. For odd starts
this implies all the odd-depth minima of the previous alignment test. A larger-count rival
is an additional way to lose here.

**Update rule.** Start at $x=v,q=0$ for $t=0$. Given the optimizer $x$ and $q=Q_t(x)$,
the next optimizer at $t+1$ is either $2x$ with count $q$, or an odd $z$ with

$$
 2x=3^{j+1}z+c,\qquad 0<c\le3^j,\qquad
 E_{t+1}(z)=v,\quad Q_{t+1}(z)=q+j+1,\quad j\ge0.
$$

Use the largest successful $j$ if there is any. Only one quotient per $j$ needs testing.
For $j=0$ this is the immediate odd predecessor, available exactly at $x\bmod9\in\{2,8\}$.
For $j>0$ we have $z<2x/9$. If the immediate predecessor exists, $j=1$ is impossible.
Indeed $c$ would be odd, at most 3 and prime to 3, hence 1, contradicting $9\nmid 2x-1$.

**Proof.** The best even candidate is $2x$. If an odd $z$ beats it, compare $Tz$ with $x$
at time $t$. With $q'=Q_t(Tz)$ we have

$$
 0< 2\cdot 3^q x-3^{q'+1}z\le 3^{q'}.
$$

If $q'<q$, division by $3^{q'}$ gives a positive multiple of 3 at most 1.
Otherwise divide by $3^q$ to obtain the displayed rule. Conversely every successful
candidate beats $2x$, and the improvement divided by $3^q$ is the remainder modulo
$3^{j+1}$. These remainders are nondecreasing with $j$, strictly so between successes
since the quotient at the smaller exponent is a unit.

Through $n$ steps all the starts are at most $2^n v$ by comparison with the even path.
With $D=n+\lceil\log_2(v+1)\rceil$, successive small divisions and direct forward
checks take $O(n^2D^2)$ bit operations and $O(D)$ working bits, retaining only the current pair.
One may divide by 3 repeatedly and maintain the discarded suffix in base 3.

## Check

Run `python3 -B synchronous/clock.py` from the parent directory.
It compares the update with independent full inverse recursion for all 5,462 unit
endpoints through 8192 at times 0 through 20. All 114,702 triples agree. Here are
all nonzero skip sizes observed and a witness for each. The table uses the new time $t+1$.

| $j$ | occurrences | $v$ | $t+1$ | old $x$ | new $z$ | new count | $c$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2581 | 16 | 16 | 2138 | 475 | 7 | 1 |
| 2 | 274 | 248 | 20 | 6577 | 487 | 12 | 5 |
| 4 | 5 | 4801 | 19 | 575330 | 4735 | 12 | 55 |

This finite verification gives no uniform cutoff on $j$ or $t$.
