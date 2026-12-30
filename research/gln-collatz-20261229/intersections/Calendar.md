# Below half through ratio 5.64, including bands chosen separately on runs

**Proposed improvement in the fixed-ratio range.** The numerical exponents below use the counting argument of [PR 264, Runs][runs], [Width][width], [Boxes][boxes] and [Cubes][cubes], with their finite-place Subspace Theorem dependency. The new ingredients are the moving precision cut, four types of calendar intervals, and exact counts on large cyclic groups through depth twelve. This is independent of any asserted GL theorem.

Write $2^{g_i}y_{i+1}=3y_i+1$ on successive positive odd states. Use binary logs and $\gamma=\log 3$. The following pairs $(F,\beta)$ are admissible:
$$
             (45/8,\ 0.498),\qquad (141/25,\ 0.4998).            \tag{1}
$$
The earlier range in Runs is $(11/2,0.49945)$.

1. There are fixed $L\in\mathbb N$ and $\sigma,\delta>0$ such that for $N=\lceil\log_3 M\rceil$, $H=LN$, at most $M^\beta$ odd starts in $[M,2M]$ have all states through date $H$ at least $M^{1-\sigma}$ and dates $0,\ldots,H-1$ partitioned into at most $\delta H$ consecutive runs of ratio at most $F$. The ratio is the largest divided by the smallest state in the run. This holds for all sufficiently large $M$.
2. On a segment of distinct consecutive odd states let $V(X)$ be the count at most $X$ and $J_b(X)$ the count at most $X$ whose next window of $b+1$ states, including the counted state, has ratio above $F$. Use only complete windows in $J_b$. For every $\epsilon>0$ there are $b,C$ with
$$
                       V(X)\le C X^\beta+C J_b(X^{1+\epsilon}) .    \tag{2}
$$
3. In particular there are at most $M^{\beta+o(1)}$ distinct consecutive odd states with all but a vanishing fraction in $[M,FM]$. For this last consequence one can apply the fixed-strip form of [Width §1][width] with the new local costs directly. Alternatively discard the few length-$LN$ windows with too many exceptional states or with a bad start or end. All internal heights are then at least $M^{1-o(1)}$ by the upward growth bound per step, and there are $o(N)$ runs. Cover the possible starts by a bounded number of octaves and enlarge the window by a fixed number of dates if needed.

For primitive cycles the implication from a half exponent to a positive fraction of dates above $F$ times the odd minimum uses the **additional external irrationality input stated in [Cubes §5][cubes]**, giving $M\le k^{2+o(1)}$ for the minimum and odd period $k$. Indeed otherwise along a subsequence $k\le M^{\beta+o(1)}$, and $2\beta<1$. This does not exclude cycles with larger excursions. On an infinite distinct trajectory with all sufficiently late length-$(b+1)$ ratios bounded by $F$, (2) gives $\sum_i y_i^{-1/2}<\infty$ by summing over octaves. This remains compatible with escape.

## 1. The calendar

Set
$$
 u=2-\gamma,\qquad d=2\gamma-3,\qquad a=u-2d,
 \qquad v=\log(F/4),\qquad e=v-u-a .
$$
For both pairs (1) we have $0<e<d-2a<a$ and $u<v<1-u$.

On a run with minimum $R$ write $\log(y_i/R)=h_i+\theta_i$ with $0\le\theta_i<1$. As in Runs, in the limiting contradiction we use $o(N)$ runs, $y_i\ge M^{1-o(1)}$ and $\max y_i\le M^{1+o(1)}$ (only $o(N)$ run boundaries, upward growth at most two per step). The exact internal exponents and transitions are
$$
  a_i=\lfloor\theta_i+\gamma+\log(1+1/(3y_i))\rfloor,\qquad
  g_i=a_i+h_i-h_{i+1},\qquad
  0\le h_{i+1}\le h_i+a_i-1 .                                   \tag{3}
$$
Use a reference rotation advancing the phase by $\gamma$ modulo one, treating ambiguous dates as in Runs. The exponent is 1 below $u$, otherwise 2. The height cap is 2 through phase $v$ and 1 above it.

Write $S$ for a single exponent 2 at a group start of phase $u+z$, $0\le z<d$, and $P$ for one pair of exponents $1,2$ with height caps $2,1$. These caps follow since the pair starts below $u$ and the second phase is at least $1-u$. Consecutive groups have form $S P^3$ for $z<a$, otherwise $S P^2$, with the next $z$ equal to $z-a\bmod d$. Indeed the successive pair starts are $z,z+d,\ldots$ until first reaching $u$; see [Cubes §4][cubes]. Each group of length seven is preceded by one of length five because $2a<d$. Combine the two when this happens. Ignoring bounded end fragments per run, the resulting types are as follows, with $S_h$ specifying the cap on that date.

| starting $z$ | exponents with caps | next starting cap | frequency per odd date |
|---|---|---:|---:|
| $[2a+e,d)$ | $S_1 P^2$ | 1 | $d-2a-e$ |
| $[2a,2a+e)$ | $S_1 P^2$ | 2 | $e$ |
| $[a+e,2a)$ | $S_1 P^2 S_2 P^3$ | 1 | $a-e$ |
| $[a,a+e)$ | $S_2 P^2 S_2 P^3$ | 1 | $e$ |

In fact a cap 2 on $S$ is allowed through $z=a+e$. A pair ends at $z'=z-2a+d\ge d-a>a+e$. A single ends at $z'=z-a$, giving the indicated split. Endpoints of half-open intervals can be frozen. The frequencies follow by uniform equidistribution of the reference phases. As a check, multiplying the four frequencies by lengths $5,5,12,12$ and summing gives 1.

Retain the encoding of [Runs §1][runs]. Subdivide runs at block boundaries of length $K=\lceil\sqrt{N(E_N+\log N)}\rceil$ as there, with $E_N=o(N)$ a bound for the discrepancy $|\sum g_i-\gamma l|$ on every length-$l$ interval. Such a bound follows from the upper and lower scales just noted. On each resulting run of length $l$, choose the phase in one of $l$ equal arcs. The true reference error is $1/l+M^{-1+o(1)}$ in circle distance. Freeze end fragments, the last departure of each run and types meeting ambiguous cuts, including the additional finitely many type boundaries. There are $o(N)$ frozen dates by uniform rotation discrepancy on long runs and negligible total length of bounded runs. The locations, phase choices and actual gaps at frozen departures cost $o(N)$ bits by concavity and compositions, since the total raw gap sum is $O_L(N)$. A stretch is a consecutive list of complete unfrozen types in a run. Also fix the two endpoint heights of every stretch. This still costs $o(N)$ bits, and makes all raw stretch totals and block totals common by (3). Type frequencies are unchanged up to $o(N)$ dates.

## 2. Moving a bit between adjacent types

For a type $T=[p,q)$ put $b_T=\sum_{p\le i<q}a_i$ and
$$
    Z_T=\sum_{p\le i<q}3^{q-1-i}2^{A_{p:i}}2^{2-h_i},
                  \qquad A_{p:i}=\sum_{p\le j<i}a_j.
$$
Use all internal heights allowed by (3) and the caps above. At a cut define $c_p=2-$ (cap at its first date), so $c_p$ is zero or one, and define $c_q$ from the table's next starting cap even if that next type will be frozen. The digit set used in the count is
$$
             U_T=\left\{ Z_T/2^{c_p}\bmod 2^{b_T+c_q-c_p}\right\}.          \tag{4}
$$
Division is exact by the first digit and the initial exponent 2. The four moduli are $2^8,2^7,2^{19},2^{20}$ respectively. The last two are the paired types. Keeping the extra bit on the last type matters. The second type gives up a bit to make this possible. The program below verifies injectivity of the permitted height words into (4) individually in all four cases.

Here is the justification that these cyclic counts bound the integer counts required by the pressure argument. Write $G_{s:t}=\sum_{s\le i<t}g_i$. On an unfrozen stretch $[s,t)$ its raw offset $D_{s:t}=2^{G_{s:t}}y_t-3^{t-s}y_s$ satisfies
$$
       D_{s:t}=2^{h_s-2}\sum_{T=[p,q)\subset[s,t)}
                      3^{t-q}2^{A_{s:p}+c_p}(Z_T/2^{c_p}).       \tag{5}
$$
This follows by substituting $G_{s:i}=A_{s:i}+h_s-h_i$ in the affine offset. In the integer box equations for a full block, subtract the fixed frozen contributions and multiply by four. Read the types in order. Inside a stretch, the increase in the current power of two from one type to the next is exactly $b_T+c_q-c_p$. At a stretch ending before later unfrozen terms, the intervening frozen departure supplies
$$
                G_{s:t}+g_t+2\ge A_{s:t}+h_s+1 ,
$$
because $h_t\le2$ and $g_t\ge1$. Thus even when $c_q=1$ the later **whole integer offsets** disappear after reducing by the required power. This last qualification is important since the coefficient in (5) can be a quarter. Treat the later stretches as whole integers until their turn. If no later terms occur, the reduction is automatic.

After fixing earlier words, the box equations at the current type are translated box equations in (4), up to a common odd unit. Their solution set is empty or a translate of the unshifted solution space. The box inequality in [Boxes §3][boxes] applied to translated indicators bounds their count by the ordinary unshifted box count in $U_T$. Injectivity in (4) allows moving on with all current lifts fixed. Equivalently first choose one representation per full raw offset, an upper bound device that does not require global uniqueness. Thus every required integer box count on a block is at most the product of the corresponding four local counts for its unfrozen types.

## 3. Counts and pressure

Use the $B_{r,s}$ convention in [Pressure](Pressure.md). Make twelve insertions in Boxes (1), eleven with $s=2$ then one with $s=3$. Thus for a type with cyclic alphabet $U$ the cost is
$$
         p(U)=c_0\log|U|+c_1\log B_{1,3}(U)
                             +\sum_{r=2}^{12}c_r\log B_{r,2}(U)
$$
with the coefficients given by [Pressure (1)](Pressure.md) using the indicated final slots. In table order the sizes are $30,30,4141,6766$. The respective upper bounds for $p$ are $3.927706,4.085330,9.459728,10.027038$. The [rational checker](verify_calendar.py) uses more digits and gives
$$
      \frac{(d-2a-e)p_1+e p_2+(a-e)p_3+e p_4}{\gamma}
        <\begin{cases}
         0.497943 & F=45/8,\\
         0.499700 & F=141/25.
        \end{cases}                                             \tag{6}
$$
Both are strictly below the stated exponents (1).

This supplies the changed input in [Runs §1, Arithmetic count][runs]. All $13$ costs are bounded per date with constants independent of $N$. In the subspace step nothing has changed about the boundary estimates $2^{G}=3^l2^{O(E_N)}$ and $|D|\le3^l2^{O(E_N+\log N)}$ or the $2^{o(N)}$ total cost of fixing all boundary differences. Twelve applications still use only a fixed number of iterations. Choose the tolerances smaller than the strict margins in (6) and take $L$ sufficiently large. The same contradiction with a violating sequence as $\sigma,\delta\to0$ proves the first assertion. [Runs §2][runs] uses the resulting start estimate and works with either pair of constants, proving (2).

## 4. Reproducing the local counts

Run with enabled assertions, C++17 with the unsigned 128-bit extension, and Python 3. No floating-point computation enters a certificate. A full replay can take several minutes.

```sh
g++ -O3 -Wall -Wextra -std=c++17 calendar.cpp -o /tmp/calendar
(
  /tmp/calendar 1ABAB 1 1
  /tmp/calendar 1ABAB 1 2
  /tmp/calendar 1ABAB2ABABAB 1 1
  /tmp/calendar 2ABAB2ABABAB 2 1
) > /tmp/calendar.txt
cmp calendar.txt /tmp/calendar.txt
python3 verify_calendar.py /tmp/calendar.txt
```

In [calendar.cpp](calendar.cpp) the digits 1 and 2 encode $S_1,S_2$, and the letters AB encode $P$. The program accepts the four displayed argument lists. Each section of the [stored table](calendar.txt) gives the arguments and size, then for $0\le r\le12$ one line with $r$ and $B_{r,s}$ for $1\le s\le5$. The Python checker may run alone on this table. It uses the rational log intervals in [verify_pressure.py](verify_pressure.py).

The following enumeration saves the cost of iterating through $2^{20r}$ tuples. For a tuple $h$ of nonzero directions let $A_h$ be the intersection of all translates of the alphabet making $x+\omega\cdot h$ admissible. Write $W_r(s)=\sum_h |A_h|^s$ for these **nonzero** direction counts. Then
$$
 B_{r,s}=\sum_{j=0}^r\binom rj W_j(s),\quad
 W_{r+1}(1)=W_r(2)-W_r(1),\quad
 W_r(s)-W_r(s-1)=\sum_h |A_h|^{s-1}(|A_h|-1).
$$
The second identity counts nonzero differences of ordered pairs in each intersection. The third needs only intersections of size at least two. Enumerate positive absolute directions in weakly increasing order through half the modulus. Permutations and sign reversals, absorbed by translating the origin, give the exact multiplicity. If the newly added absolute direction ends a run of $j$ equal values in a list of length $r$, multiply the preceding multiplicity by $r/j$ and by two except at the half turn. The next intersections are computed by grouping unordered pairs by their absolute displacement, using both orientations at the half turn. A two-point intersection with separation other than a half turn has no further nonzero intersection of size two. This proves the pruning rules. The count accumulators check arithmetic overflow, and the multiplicities themselves are at most $12!2^{12}$.

[runs]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Runs.md
[width]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Width.md
[boxes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Boxes.md
[cubes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md
