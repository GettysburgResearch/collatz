# A band detecting escape alone, including escape of zero speed

**Proposed written theorem.** Use $J_{n,g}$, $W_j$, w, f,
$L_g$ and $O_{n,g}$ from [LATE_ARRIVAL](LATE_ARRIVAL.md) and
[TOTAL_ARRIVAL](TOTAL_ARRIVAL.md). Set
$\gamma=\log_2 3$, $\omega=2-\gamma$, and let E be the set
of positive integers on unbounded shortcut trajectories.
Equivalently these trajectories escape every finite interval.
Let $d_E$ be its ordinary natural density, which exists by the
inputs below. Each sum over x uses the positive odd integers.

Consider just the following partial sum of the total odd
density of $V+2^{-n}3^g U$ on the diagonal:
$$
       C_g=\frac1g\sum_{g\le n<\gamma g+\sqrt g} O_{n,g}.
$$
Then
$$
 \boxed{\displaystyle
 C_g=\frac{\gamma-1}{2}
       +\frac{\omega}{2}d_E
       +\sum_{x\in E} w(x)\frac{\log_2 S^g x}{g}+o(1).}           \tag{1}
$$
In particular
$$
          \liminf C_g\le(\gamma-1)/2
                 \quad\Longleftrightarrow\quad
           \text{every positive trajectory is bounded}.            \tag{2}
$$
Additional positive cycles, even arbitrarily long ones, make
no contribution to the excess in (1). An escape of zero
asymptotic growth rate would still contribute through its
whole basin in the second term. For positive speeds the third
term keeps the individual heights without assuming existence
of any speed. The upper cutoff may use any positive $o(g)$
in place of $\sqrt g$ provided it tends to infinity.

The inputs include [EARLY_ARRIVAL §§1–2](EARLY_ARRIVAL.md)
and [DENSITY_GAP](DENSITY_GAP.md) with their stated dependencies.
In particular every union of nonstandard components has an
ordinary density. If E is nonempty then $d_E>0$ by DENSITY_GAP (1).
We do not establish the upper bound in (2).

## 1. The positive indices

Use the exact decomposition TOTAL_ARRIVAL (3). At
$j=n-L_g(x)\ge0$ the lower cutoff is automatic since $L_g(x)\ge g$.
Exactly as in TOTAL_ARRIVAL §1, replace $W_j$ by w in the
average. Its contribution becomes
$$
                     \sum_x w(x)(\gamma-L_g(x)/g)_++o(1).
$$
Every bounded positive path has $L_g(x)/g$ tending to a value
strictly above $\gamma$, by multiplication around its cycle.
On a simple path
$$
             L_g(x)=\gamma g+\log_2 x-\log_2 S^g x+O(1),           \tag{3}
$$
with an absolute error from the bounded sum of reciprocals,
as in EARLY_ARRIVAL (7). Thus the last display gives just
the third term in (1), up to $o(1)$ by dominated convergence.
One may use $\log_2 S^g x\le g+\log_2 x$ and $w\le3 f/2$,
with $f(x)\ll(1+x)^{-2}$.

## 2. A count estimate before reaching the bottom scale

Write $\beta_r=W_{-r}$ and $Q_k(x)$ for the shortcut count.
For $r,g\to\infty$ with $r/g\to v>\omega$, on the positive
odd x we have
$$
                  L_g(x)/g\longrightarrow 2
                   \quad\text{in }\beta_r\text{-measure}.          \tag{4}
$$
We give the proof because the conclusion cannot follow just
from a statement on trajectories that do hit 1.

For $u\to\infty$ real, use the measure
$$
                P(u,k)=2^{-u}\sum_{1\le x<2^u}\delta_{Q_k(x)}
$$
with k any nonnegative integer. Use E' for shift of the count
by one. When $k\ge u/4$ we have, in sum norm,
$$
 P(u,k)=\tfrac12 P(u-1,k-1)+\tfrac12 E'P(u+\gamma-1,k-1)
                                          +O_A(u^{-A}).             \tag{5}
$$
Indeed even x give the first term. Odd x correspond to a class
of $y=(3x+1)/2$ modulo three, on which one needs $Q_{k-1}(y)$.
As in EARLY_ARRIVAL (3), use complete blocks of length $2^l$,
$l=\lfloor u/8\rfloor$, and
[INVERSE_EXCESS (2)](../labels/INVERSE_EXCESS.md) to remove the
class. The test factors through the first l counts and state,
since $k-1\ge l$. The incomplete end costs exponentially little.

Fix $\epsilon>0$. Uniformly for $k\le (2/\omega-\epsilon)u$,
the sum-norm distance of $P(u,k)$ from $\mathrm{Bin}(k,1/2)$
tends to zero. To check this, apply (5) along the fair walk in
the u variable until either the remaining count horizon is
less than a quarter of the current real variable or the variable
is below $c u$, with c a sufficiently small positive constant.
In the first case the remaining binomial approximation has
exponentially small error if the variable is still at least
$c u$, by the complete binary periods and parity bijection.
The second stopping event has exponentially small probability,
since at date $i\le k$ the real variable is $u-i+\gamma B_i$,
where $B_i$ counts the second branches, of mean $i/2$.
Its expectation is at least $\epsilon\omega u/2$ before
stopping, in the sense of the unrestricted walk. Take
$c<\epsilon\omega/4$ and use the binomial tails and union
bound on that walk. The errors of (5) sum to $O_A(u^{1-A})$.
Appending independent fair bits at any stopping date returns
exactly the full binomial law, proving the claim.

Apply this at $k=\lfloor(2\pm\epsilon')g\rfloor$ with $\epsilon'$
sufficiently small compared to $v-\omega$, taking $u=r+O(1)$.
On each fixed proportional interval of scale $2^r$, all but
$o(2^r)$ starts have the two counts below and above g respectively.
This follows by the binomial tails at these horizons. The same
exceptional set has $\beta_r$ mass $o(1)$. One way to see the
last assertion is the weighted comparison of EARLY_ARRIVAL §2.
On odd starts the replacement by $x+2j$ with j uniform modulo
$3^{\lfloor r^{1/20}\rfloor}$ preserves both counts on a counted
merger by date $\lfloor c_v r\rfloor$, for any sufficiently
small fixed $c_v>0$. Both horizons exceed this date. The same
supremum and derivative bounds and the real averaged profile
give the comparison to a bounded real density there.
The $\beta_r$ tails outside proportional intervals are uniformly
small as those intervals expand toward $(0,\infty)$.
This proves (4).

## 3. Remaining negative indices

The contribution in question is
$$
 \frac1g\sum_{r\ge1}\sum_{x\ {\rm odd}}\beta_r(x)
     \mathbf1_{\{g\le L_g(x)-r<\gamma g+\sqrt g\}} .                \tag{6}
$$
By TOTAL_ARRIVAL (6), $r>3g$ costs $o(1)$ and the other
summands have bounded mass. For $r/g\to v>\omega$, (4)
gives limiting inner mass $1/2$ if $v<1$ and zero if $v>1$.
Use (5) of TOTAL_ARRIVAL for the normalization.

For $0<v<\omega$ take $r/g\to v$. First stop at an odd
state at most H. The first-landing argument of DENSITY_GAP
§2 applies to this finite odd target set as well. Hitting it
is equivalent to entering $[1,H]$, by removing terminal
halvings. We may mark the particular odd target y of the
first landing in that argument. Indeed the recurrence and
counted merger only require the bounded mark to be determined
upon that landing. The single-target label may be replaced by
the first label on a finite ordered list of possible targets.
On each such marked class, write q for the odd count of the
hit. Then $q/g\to v/\omega$ in the weighted probability sense,
$\log_2 x=r+O_{\rm prob}(1)$ by real tightness, and with
exceptional mass $o(1)$ we have $q<g$. The analogue of (3) for
the simple path to y gives
$$
           L_g(x)-r=\gamma q+L_{g-q}(y)+
                          \log_2(x/2^r)-\log_2 y+O(1).             \tag{7}
$$
If y escapes, the lower bound $L_{g-q}(y)\ge g-q$ in (7)
puts the expression above g with probability tending to one,
since $q/g\to v/\omega>0$. The upper bound follows from (3)
at y and $\log_2 S^{g-q}y\ge0$. The diverging padding at
the cutoff absorbs the tight additive remainder. If y is
eventually periodic, $L_{g-q}(y)/(g-q)$ tends to a constant
strictly greater than $\gamma$, so the upper condition in (6)
fails with probability tending to one.

The unmarked mass tends to zero when H tends to infinity
by DENSITY_GAP §2. The ordinary density of starts marked by
an escaping y tends to $d_E$, by the same exhaustion. Thus the
inner sum in (6) tends to $d_E/2$ for $0<v<\omega$.
Integrating the associated step functions on $0<v<3$ by
bounded convergence gives
$\omega d_E/2+(1-\omega)/2$, proving (1).
