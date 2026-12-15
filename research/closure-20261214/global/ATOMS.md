# At the critical tilt, any atom must lie in the negative tree

**Proposed elementary theorem.** Consider the full compact state space
$\mathbb Z_3$ with its Borel sets. Do not assume that a measure
is on ordinary integers, or that it is absolutely continuous.
For $a,b>0$ put
$$
  K_{a,b}f(y)=a f(2y)
       +b\,\mathbf1_{\{y\equiv2\bmod3\}} f((2y-1)/3).
$$
The second test is evaluated only on the indicated class.
We ask about finite measures $\xi$ satisfying
$K_{a,b}^*\xi=\xi$. For $a=1-p$, $b=3p$ the operator preserves
Haar integrals and Haar probability is one solution. This is the
shortcut form of the tilted ternary law, see
[PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
It is the **left** fixed measures here, distinct from the stationary
density satisfying $K_{a,b}g=g$.

Let $P_j$ consist of positive integers first reaching one under
$$
  S_-(m)=
       \begin{cases}m/2&m\ \text{even},\\(3m-1)/2&m\ \text{odd},\end{cases}
$$
with exactly $j$ even departures, using time zero for $m=1$.
These are precisely the sets in [AFFINE §2](../coordinator/AFFINE.md).
In particular $P_0=\{1\}$ and $P_j\subset [1,2^j]$, by running
the path backwards.

* If $0<a,b<1$ then every finite fixed measure is nonatomic.
* If $0<a<1$ and $b=1$, the atomic part is exactly
$$
                  \xi(\{-1\})\sum_{j\ge0}a^j
                                   \sum_{m\in P_j}\delta_{-m}.      \tag{1}
$$
  If the scalar is zero the formula means the zero measure.
  Any finite measure of form (1) is fixed.
* If $a=1$, for any $b>0$ the only possible atomic part of a
  positive finite fixed measure is a multiple of $\delta_0$.
  All such multiples are fixed.

In particular at the tilt $p=1/3$ a nonzero atom anywhere on
$\mathbb Z_3$ is possible **if and only if**
$$
                    \sum_{j\ge0}(2/3)^j|P_j|<\infty.               \tag{2}
$$
No positive integer atom, nonintegral rational atom or irrational
atom can occur. In (2) we obtain an exact boundary question for a
single ordinary tree. We do not determine convergence here.

## Proof

Set $h(x)=\xi(\{x\})$. Testing singletons gives for all $x\in\mathbb Z_3$
$$
 h(x)=a h(Rx)+b h(Ux),\qquad R(x)=x/2,\quad U(x)=(3x+1)/2.          \tag{3}
$$
Both maps are everywhere defined on the trits. They need not follow
the ordinary parity rule. Since both inverse branches in $K$ are
injective, the atomic and nonatomic parts are separately fixed.
Except in the last assertion the proof also permits finite signed
or complex measures.

Read any word $w$ of length $t$ on $R,U$ in chronological order,
writing $F_w$ for the resulting map and $j(w)$ for its number of
letters R. For fixed $t,j$ the numbers $F_w(x)$ are **distinct**.
Indeed they are $(3^{t-j}x+d_w)/2^t$ where
$$
          d_w=\sum_{i:\ w_i=U}2^{i-1}3^{\#\{l>i:w_l=U\}} .
$$
The least binary valuation identifies the first U since its
coefficient is odd. Remove its known summand and continue. Thus,
even allowing collisions between different grades,
$$
  |h(x)|\ \le\
   \sum_{j=0}^t a^j b^{t-j}
      \sum_{\substack{w:\ |w|=t\\j(w)=j}} |h(F_w(x))|
       \ \le\ \|h\|_1\sum_{j=0}^t a^j b^{t-j}.                    \tag{4}
$$
This proves the first assertion by letting $t$ grow.

Suppose $b=1$, $0<a<1$ and $h(x)\ne0$. In (4) the part
$j>J$ can be made less than $|h(x)|/3$ uniformly in t.
Choose a finite set of atoms B so that
$\sum_{y\notin B}|h(y)|<(1-a)|h(x)|/3$. At every t some word
with $j\le J$ must then have $F_w(x)\in B$. Pass to lengths tending
to infinity with a common endpoint y and a fixed number j of
letters R.

Split the words at the letters R and pass to a subsequence on
which each of the $j+1$ runs of U has either a fixed length or
length tending to infinity. Taking the **last** unbounded run,
the words have form $w_t' U^{l_t}v$ with $l_t\to\infty$ and v fixed.
But
$$
              U^l(z)+1=(3/2)^l(z+1)
$$
tends to zero in $\mathbb Z_3$ uniformly for all trit integers z.
Hence $y=F_v(-1)$. Since $F_v$ is injective, the part before v
takes x to $-1$ exactly. Every trit-integral inversion from an
ordinary negative integer stays an ordinary negative integer.
Specifically $2y$ is even, and whenever $(2y-1)/3$ is a trit
integer it is an odd negative integer. This proves $x\in-\bigcup P_j$.

On these ordinary sites exactly one of $Rx,Ux$ is an ordinary
integer. Equation (3) now gives (1) by first passage. Conversely
the measure in (1), if finite, satisfies (3) at every integer and
at all other trit points, since preimages of its supporting sites
under $R,U$ are again in the support whenever defined in
$\mathbb Z_3$. This proves sufficiency.

Finally if $a=1$ and $\xi$ is positive, (3) gives $h(2x)\ge h(x)$.
For $x\ne0$ the resulting infinite list of distinct sites rules out
an atom. $K^*\delta_0=\delta_0$ follows directly.


## Location of the boundary

**Additional proposed estimate with the pressure inputs of
[WIDTH §2](../coordinator/WIDTH.md).** For $m\in P_j$ denote
the number of odd departures before the first 1 by $q(m)$. For
fixed $0<b\le3/2$,
$$
 \boxed{\displaystyle
       Z_j(b)=\sum_{m\in P_j} b^{q(m)}
                  =(1-b/3)^{-j}2^{o(j)} .}                        \tag{5}
$$
In particular $|P_j|=(3/2)^j 2^{o(j)}$, so the radius in (2) is
exactly $2/3$. For $0<a<2/3$, (1) with coefficient one is
a finite positive fixed measure. Its supremal finite nonnegative
power moment s is the unique positive solution of
$$
                   2^s a=1-(2/3)^s/3 .                            \tag{6}
$$
We do not assert the moment at equality. Under uniform counting
on $P_j$ the ratio $q(m)/j$ tends to $1/2$ with exponential tails
for every fixed positive tolerance.

Here are the details. Write $\gamma=\log_2 3$ and $\kappa=1/\gamma$.
Let $A_z^\kappa(t,k)$ be the legal inverse shortcut words of length
t with k odd letters from z, with odd fraction strictly below
$\kappa$ in each nonempty **inverse prefix**. Legality means trit
integrality throughout. The number depends only on $z\bmod3^k$,
so ordinary positive targets in the pressure estimates can
represent all trit targets, including negatives. Put $p=b/3$ and
$\alpha=1-p$. We use
$$
         \# A_z^\kappa(t,k)\, \alpha^{t-k} b^k \le 2^{o(t)}        \tag{7}
$$
uniformly in z and k. At units and $k/t\to p$ the left hand side
is $2^{o(t)}$ also from below.

For specificity these statements follow from
[PR 237, PRESSURE (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md)
with its stated hypotheses. For a strict cutoff $\beta$ between
$1/2$ and $\kappa$, its tangent
$J_p(u)=-(1-u)\log_2\alpha-u\log_2 b$ satisfies
$J_p(\beta)\ge1-\gamma\beta>(1-\gamma\beta)H_2(\beta)$, since
$J_p(\beta)$ decreases as p increases to $1/2$. Thus the upper
estimate holds at $\beta$ and its lower estimate already suffices.
For (7) at $\kappa$ use the first forward maximum split of WIDTH.
The residual h steps with l odds have $l\le\kappa h$ and odd
fraction at least $\beta$ on every forward prefix. Inverting the
affine formula gives $O_\beta(2^{(1-\gamma\beta)h})$ possible
intermediate integers for each $h,l$ and a fixed positive target.
Each has at most one forward continuation. Moreover
$\alpha^{h-l}b^l\le1$, since $J_p(u)$ is nonnegative on
$[0,\kappa]$ by its endpoint values. Use the $\beta$ bound on
the first part, then take $\beta\uparrow\kappa$. This proves (7).

Every $m\in P_j$ for $j>0$ first reaches 1 from 2. Reverse up to
$-m$ from $-2$ in the positive-sign shortcut notation. A reverse
step changes the positive magnitude v either to $2v$ or to
$(2v+1)/3\le (5/6)v$, since all magnitudes are at least two.
Thus $q(m)=O(j)$. For any inverse prefix with e even and k odd
steps its final magnitude is
$$
             2\cdot 2^e(2/3)^k
                  \prod_{\rm odd\ inversions}(1+1/(2v)).
$$
All v on the path are distinct positive integers. Hence the
product is between one and $O(1+j)$ by harmonic summation.
This proves both
$$
             \log_2 m=j-(\gamma-1)q(m)+O(\log(2+j))               \tag{8}
$$
and $\gamma k-e-k\le O(\log(2+j))$ uniformly for each prefix.

Take $L=O(\log(2+j))$ larger than the latter upper bound and
begin instead at the trit target $-2/2^L$ with L inverse doublings.
The extended words are all strict at $\kappa$. Their common even
count is $j-1+L$, their lengths are $O(j)$, and distinct m give
distinct words. Sum (7) over the $O(j)$ possible odd counts,
absorbing the padding cost $\alpha^{-L}$, to get the upper estimate
of (5). For the lower estimate take $j-1$ even steps and
$k=\lfloor p(j-1)/(1-p)\rfloor$ odd steps from $-2$, using (7)
from below. All such legal words end at negative integers $\le-2$.
No path can have passed through $-1$ before its forward arrival
at $-2$, and the words determine distinct members of $P_j$.
This gives (5).

Now (8) and (5) applied at $b=(2/3)^s$ give the exponential test
for (6). The function $2^{-s}-3^{-1-s}$ decreases strictly on
$s\ge0$ from $2/3$ to zero. Finally $\log Z_j(e^u)/j$ tends to
$-\log(1-e^u/3)$ near zero by (5), with derivative $1/2$ there.
Exponential Markov bounds at small positive and negative u give
the asserted tails.

