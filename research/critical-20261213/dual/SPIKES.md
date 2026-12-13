# What a pointwise predecessor certificate must pay

**PROPOSED.** Elementary, on the positive integers for
$T(2u)=u,\ T(2u+1)=3u+2$. For arbitrary real $g$ write
$$
        Jg(y)=g(y)-\sum_{Tx=y}g(x).
$$
The sign convention here has $g=-h$ in [CONTINUOUS](CONTINUOUS.md).
One may take $s$ arbitrarily large in the following test. Large
$s$ makes a requirement on high inputs easier pointwise.

## What it would take

Fix $s>1$. The full conjecture is equivalent to a nonnegative
function $g$ tending to zero with
$$
                  Jg(y)\ge y^{-s}\qquad (y\ge3).                  \tag{1}
$$
Indeed a path avoiding 1 and 2 forces a strictly increasing
sequence of positive values of $g$. This rules out repetition,
and escape contradicts the limit. Conversely under convergence use
$$
          g_*(y)=\sum_{x:\ \exists j\ge0,\ T^j x=y} x^{-s}
                    \quad (y\ge3),\qquad g_*(1)=g_*(2)=0 .
$$
Each seed visits finitely many sites, so the convergent series
majorant proves the limit. Each inverse tree off the standard cycle
splits disjointly into its root and predecessor trees. Consequently
$Jg_*(y)=y^{-s}$ at every $y\ge3$. Iteration shows $g\ge g_*$ there.
If only a **signed** absolutely summable $g$ satisfying (1) is given,
the full conjecture follows by summing over the failing set. Moreover,
$g\ge g_*$ still follows by summing over each predecessor tree.
This last argument uses both absolute convergence and absence of cycles
in the tree.

The rate matters. A bound $g(y)=O(y^{-b})$ with $b>0$ gives
$\max_j T^j x\ll x^{s/b}$ for every start by propagation.
Conversely if convergence and $\max_j T^j x\ll x^A$ are known
then $g_*(y)\ll y^{-(s-1)/A}$ by dropping the hitting test
after imposing the lower cutoff on $x$. Thus the infimum of $s/b$
over all such power certificates is the optimal uniform excursion
exponent under convergence, with the infimum of an empty set infinite.

## A universal lower bound on moments, with no regularity assumption

In fact suppose just that $g\ge0$ and (1) holds. For $p\ge1$ put
$r=sp$. Then, as $X$ tends to infinity,
$$
 \sum_{3\le y\le X}\frac{(y^s g(y))^p}{y}\gg_{s,p}
 \begin{cases}
     (\log X)^2,&r=2,\\
     X^{\log_3((1+3^{r-1})/2^r)},&r>2 .
 \end{cases}                                                       \tag{2}
$$
In the second line the exponent is strictly positive by strict
convexity of $\log(1+3^{r-1})-r\log2$ and its zeros at 1 and 2.
Thus even allowing arbitrary signs in an absolutely summable
certificate cannot give a bounded average per octave at or above
this critical moment.

**Proof.** Inequality (1) excludes nonstandard cycles even without
the limit at infinity. Hence unrolling it on any finite inverse
tree with root $y\ge3$ charges $x^{-s}$ for every ancestor $x$
including $y$, with no repeats. The $p$-th power pays for the sum
of the individual $p$-th powers. For each integer $N\ge1$ start
with $4\cdot2^N\le x<5\cdot2^N$. For all $0\le k\le N$,
$$
 4\le x/2^k\le 3^{q_k}x/2^k\le T^k x
     \le (3/2)^k(x+1)\le 5\cdot3^N,
$$
where $q_k$ counts the odd departures. The last upper bound uses
$T(u)+1\le 3(u+1)/2$.
Thus for $5\cdot3^N\le X$ every pair $(x,T^kx)$ contributes at
least $x^{-1}(3^{q_k}/2^k)^{r-1}$ to the left side of (2).
These pairs are distinct across all chosen $N,x,k$, since an
earlier repeat above two is impossible and the starting intervals
are disjoint. Each length-$k$ parity pattern occurs exactly
$2^{N-k}$ times in the interval. Indeed, it selects one residue
modulo $2^k$ by induction on the bits using the odd numerator
multiplier. So the total contribution for this $N,k$ is at least
$$
            \tfrac15\left(\frac{1+3^{r-1}}{2^r}\right)^k.
$$
Summing proves (2).

**Implication for the search.** A potential that pays a specified
power at every input has to develop large spikes, even with no
smoothness condition whatsoever. A sign-only condition is different.
[CONTINUOUS](CONTINUOUS.md) treats that condition and admits sparse
errors. Neither proof constructs a decaying certificate. It is still
open whether the inverse sums tend to zero off the standard cycle
and whether any other cycles exist.
