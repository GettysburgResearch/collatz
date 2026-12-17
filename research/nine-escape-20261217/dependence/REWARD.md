# A sharp growth threshold for two companions

**D8, PROPOSED written elementary proof.** Use natural logs. Take any
positive integer clock $a_i$, put $A_i=\sum_{j<i}a_j$, and assume
$$
 h_i=2^{A_i}/3^i,\qquad J_n=\sum_{j\ge n}h_j,\qquad J_0<\infty .
$$
A companion, as in [Companion][C], consists of positive integers with
$$
    2^{a_i}d_{i+1}=3d_i+\epsilon_i,\qquad
    \epsilon_i\in\{-1,0,1\},\qquad h_i d_i\to0.
$$
Use the constants
$$
 L=\sqrt{9/8},\qquad \ell=\log L,\qquad
 \alpha=\log(101/100),\qquad \lambda=\liminf_n n^{-1}\log(1/h_n).
$$

* With two distinct companions, $J_n\gg L^{-n}$ and $\lambda\le\ell$.
  This threshold for uniqueness improves $\log(6/5)$ in [Companion][C] and
  is sharp for summable clocks.
* With $r\ge5$ distinct companions,
  $\lambda\le\ell-\alpha(r-4)/(r-3)$. One can also keep the bound
  $-\log(1-1/(3r))$ from [Companion][C] and use the smaller of the two.
* For an **ordinary positive escaping trajectory** with at least
  three companions, $J_n L^n\gg n^c$ for some absolute $c>0$.
  [Defects](DEFECTS.md) strengthens this to $n^{c\log\log n}$
  using an additional input.
* On an ordinary escape with at least two companions,
  $\liminf J_n L^n<\infty$ holds **if and only if** some tail
  consists of consecutive pairs $(1,2)$ and $(2,1)$.
  Then there are exactly two companions. The resulting test
  for such an escape is the existence of integers
  $z_0\ge3$, $8z_{j+1}\in\{9z_j,9z_j+1\}$ for every j.
  This existence question remains open here.

The ordinary assertions use $2^{a_i}x_{i+1}=3x_i+1$ with $x_i$
positive odd and distinct. As in [Slope rank §1](SLOPERANK.md),
$h_nx_n=x_0+\sum_{j<n}h_j/3$ increases to a finite positive limit,
so the clock is summable and $\lambda=\liminf n^{-1}\log x_n$.

## 1. A finite inequality

By telescoping,
$$
 h_n d_n\le J_n/3,\qquad
 \log\frac{d_0}{h_n d_n}=\sum_{i<n}\log\frac{3d_i}{3d_i+\epsilon_i}.
$$
Call a transition good if it is one of the following, where both
states and the clock step must satisfy the companion equation.

| $d_i$ | $d_{i+1}$ | $\epsilon_i$ |
|---|---|---|
| $3$ | $1,2,4$ | $-1$ |
| any $2^a$, $a\ge1$ | $3$ | $0$ |
| $5$ | $7$ | $-1$ |
| $7$ | $5$ | $-1$ |

Let $U_n$ count $i<n$ with $d_i=1$, and $B_n$ count nongood
transitions there with $d_i>1$. Set
$$
 u(3)=L,\qquad u(5)=15/(14L),\qquad u(d)=1\ \text{otherwise}.
$$
We claim
$$
 \boxed{\quad
 \log\frac{3d_0}{J_n}
    \le\log\frac{d_0}{h_n d_n}
    \le n\ell+\tfrac12(\log 2)U_n-\alpha B_n
            +\log\frac{u(d_0)}{u(d_n)}.\quad}                    \tag{1}
$$
To check this put $d=d_i$, $d'=d_{i+1}$ and take the ratio
$$
 R=\frac{L u(d)}{u(d')}\frac{3d+\epsilon_i}{3d}.
$$
It is one on all good transitions. If $d=1$, then $d'\le2$
and $R\ge 1/\sqrt2$. For even d one has $\epsilon_i=0$ and
$3\mid d'$, so except on good steps $R=L$.
For odd $d\ge3$, $3\nmid d'$, hence $L/u(d')\ge21/20$.
For $\epsilon_i=1$ this suffices for $R\ge101/100$.
With $\epsilon_i=-1$, the cases $d=3,5$ are all good.
At $d=7$ the remaining possibility is $d'=10$, giving
$R=20L/21>101/100$. For $d\ge9$ use
$R\ge(21/20)(26/27)=91/90$. Adding log inequalities gives (1).

We have $\liminf n^{-1}\log(1/J_n)=\lambda$ since $J_n\ge h_n$,
and for $\lambda>0$ the tail is bounded by a geometric sum with
any smaller positive decay exponent. Thus on every companion
the lower density of visits to one is at least
$2(\lambda-\ell)/\log2$.

Two distinct companions stay distinct after their first difference
because the reverse step $d=\lfloor(2^{a_i}d'+1)/3\rfloor$ is
deterministic and nondecreasing. Their order is preserved. For
any finite family of r distinct companions they are eventually
strictly ordered, so for $r\ge2$ the largest eventually avoids
one. Now (1) gives $J_n\gg L^{-n}$ and $\lambda\le\ell$.
For $r\ge5$ use the largest $r-3$, all eventually at least four.
A good step between two states at least four must be
$5\to7$ at clock one or $7\to5$ at clock two. At most one of
these companions has a good step at any given late date.
Sum (1) over them to obtain the claimed improvement.

## 2. Rigidity on an ordinary trajectory

If some companion is eventually at least three, three consecutive
late good steps force the last two clock counts to be $(1,2)$
or $(2,1)$. Indeed after the first good step the state belongs
to $\{3,4,5,7\}$, and the next good transitions alternate within
$\{3,4\}$ or $\{5,7\}$. Therefore the number $g_n$ of adjacent
clock pairs among the first n steps violating this alternation
satisfies $g_n\le3B_n+O(1)$.

On any alternating interval $[s,t)$ one can choose $p_i=5$ at
steps of clock one and $p_i=7$ at steps of clock two, continuing
the alternation one step beyond the interval to define $p_t$.
Then
$$
       2^{A_t-A_s}(x_t+p_t)=3^{t-s}(x_s+p_s).
$$
Thus $t-s\le\log_2(x_s+7)\le s\log_2(3/2)+O_{x_0}(1)$, by
$x_s+1\le(3/2)^s(x_0+1)$. Cut at all invalid adjacent pairs.
Each piece is alternating or a singleton, so its end date
satisfies $t\le s\log_2 3+O_{x_0}(1)$.
Iterating through $g_n+1$ pieces yields
$$
        g_n\ge\log n/\log(\log_2 3)-O_{x_0}(1).
$$
With at least three companions the largest is eventually at least
three. Apply (1) to obtain
$J_n L^n\gg n^{\alpha/(3\log(\log_2 3))}$.

Now suppose there are two companions and $\liminf J_n L^n<\infty$.
Apply (1) to the larger, which eventually avoids one. Then the
nondecreasing $B_n$ stays bounded, hence eventually all transitions
are good. An infinite good tail avoiding one either alternates
between five and seven, or repeatedly returns to three in exactly
two steps after at most one initial transition. The first case
is impossible by the alternating interval bound. The second gives
consecutive pairs $(1,2)$ and $(2,1)$ starting at the visits to
three.

Conversely, if such pairs form a tail, $h_{i+2}=(8/9)h_i$ at
the pair starts. Thus $J_n\asymp L^{-n}$. There are two companions
on this tail, one constant at one, the other equal to three at
pair starts and to four or two at the intermediate date according
as the first step has clock one or two. Both extend backwards
by the deterministic positive reverse map. This works for any
clock with this tail and proves sharpness for summable clocks.
On an ordinary trajectory a third companion is excluded above.
The argument uses bounded $J_n L^n$ along a subsequence, a
stronger condition than just $\lambda=\ell$.

## 3. A restricted integer recurrence

The correspondence in this section is already in [El Jaouhari,
Proposition 5][Z]. There it is also connected to the nearest-integer
window $1/9$ at powers of $9/8$. We include the integer calculation
to identify the equality case of the companion bound.

Restart at a pair boundary. Write $z_j=(x_{2j}+5)/2$.
The two possible two-step maps give
$$
   8x_{2j+2}=9x_{2j}+5+2b_j,\qquad
   8z_{j+1}=9z_j+b_j,\qquad b_j\in\{0,1\}.
$$
Conversely, given such integers $z_j$ with $z_0\ge3$, one has
$z_j\equiv0$ or $7\pmod8$ according as $b_j=0$ or $1$.
The resulting $x_{2j}=2z_j-5$ is congruent to 11 or 9 modulo
16, respectively. These yield precisely the halving counts
$(1,2)$ or $(2,1)$ and the indicated next odd pair endpoint.
The $z_j$ grow at least geometrically, proving escape.
This reduction gives a test on a restricted class of escapes.
It does not exclude an ordinary integer orbit of the restricted
recurrence or furnish a product relation among its prefix offsets.

Run `python3 -B check_reward.py` for finite tests.

[C]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/rigid/COMPANION.md
[Z]: https://rstation.ai/problems/collatz/papers/368/v2
