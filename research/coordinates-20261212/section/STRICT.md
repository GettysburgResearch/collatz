# Strict columns from a single extra trit

**PROPOSED alternate derivation of (S)** of
[DENOMINATORS §1](../backward/DENOMINATORS.md), using
[MARKED §§1,4](MARKED.md) and hence the cited white-point
estimate of Tao. The strict column theorem is already in
[PR 231, TERNARY_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
and [RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
Here we go directly from grade j to grade $j+1$ rather than
using a convolution on both clocks. The same reasoning works for
any fixed $1/2<\theta<\log_3 2$. The constants need not be
uniform as the threshold approaches either endpoint.

## 1. One chronological gap

Use the notation of [TRIT_WINDOWS](TRIT_WINDOWS.md), requiring
$\theta t-i>0$ at every nonempty reverse prefix. Denote by
$V_j^z$ the measure at trit z which gives each legal strict word
through its j-th one mass $A_w$ at its mark $\beta_w$.
Take $V_0^z$ to be unit mass at zero. Our estimate is
$$
 \sup_z\|V_{j+1}^z-V_j^z\|_{\rm BL}\ll_A (1+j)^{-A}              \tag{1}
$$
for each fixed A. Test functions have supremum norm and
Lipschitz constant at most one.

Write $\gamma=\log_2 3$, $c=1-\gamma\theta>0$.
On every nonempty strict prefix of length t we have
$A_w\le 2^{-ct}$. Each new one adds one third of the new
slope to the intercept. Thus all marks are in $[0,C]$
with C depending only on $\theta$. For the comparison at j
choose a positive odd ordinary integer $y>C+2$ representing z
through $j+1$ trits. At grade j, $j\ge1$, every legal word
decodes to an ordinary positive odd x. The ordinary path
from x to y has exactly j complete gaps with total time t
in physical order. The new letter, in the gap alphabet, is
an innermost gap g. Appending it is legal if and only if
$$
           2^g x\equiv 1\bmod3,\qquad
                   \theta(t+g)>j+1.
$$
Indeed its intervening zeros only raise the score. Its relative
weight is $3/2^g$ and it shifts the mark by $A_w2^{-g}$.
Ignoring the score for a moment gives the signed factor
$$
        \psi(x)=\sum_{g\ge1}3\cdot 2^{-g}
                               1_{2^g x\equiv1\bmod3}-1 ,
$$
which is bounded and has mean zero modulo three.

We may omit $t>10j$ at exponentially small cost, since without
any legality or prefix tests the total old weight there is
$3^j\Pr(\operatorname{Bin}(10j,1/2)<j)\le(15(3/5)^{10})^j$.
New mass over those old words is at most three times that.
At fixed $t\le10j$ put $R=2^t3^{-j}\ge2^{ct}$.
All inputs have $x\in[(y-C)R,yR]$, with no multiplicity, so
the total weight here is $O(1)$. Consequently ignoring the
translation of the mark costs $O(j2^{-cj})$.

## 2. A short initial test in actual order

Fix $\alpha>0$ small with $\alpha<c/4$ and
$\delta=\alpha(\theta-1/2)/4$. Put $m=\theta t-j$ and use
$Q_i$ for the chronological odd count. On the words in the
cell, strictness is equivalent to
$$
                       \theta i-Q_i(x)<m\qquad(0\le i<t).
$$
If $0<m\le\delta t$, test $l=\lfloor\alpha t\rfloor$ bits.
We require $Q_l>\theta l-\delta t$ which exceeds
$(1/2+(\theta-1/2)/2)l$ for large t. The source interval has
length $O(R)$ and $2^l\le R$. Complete binary periods and the
binomial bound give $O(R e^{-c't})$ possible x. Thus all such
cells cost exponentially little. In the remaining cells the
new gap score is automatically positive.

There the inequalities are automatic for $i\le\delta t/2$.
Take the first $q=\lfloor\alpha'\log_2 N\rfloor$ complete
odd gaps from the N odd integers in the source interval.
Here $\log_2 N=\log_2 R+O(1)$, and take a fixed
$0<\alpha'<\min(1/8,\delta/20,1/30)$.
Then $q<j$ since $t\le10j$. The total S of these q gaps
is $\le\delta t/2$ except on an exponentially small fraction
of the interval: use the binomial lower tail on the available
bits after the initial one, with complete periods. On the good
event, the entire remaining cell test is a function of
$(S,T^S x)$. Indeed the odd count so far is q, and the rest
of the trajectory, its scores and final y are fixed by these
data. The requirement of a complete gap at the end is represented
by reaching y at exactly the $(j-q)$-th subsequent odd transition
and matching the total time.

For a test of the old mark we also have a weight
$g(y-x/R)$ of uniformly bounded variation on this interval.
Partition into $\lceil t^{A+2}\rceil$ consecutive near-equal
parts and freeze this function separately on each. The total
normalized error is $O_A(t^{-A-2})$. In each part choose q
afresh with its new N. The change in $\log_2 N$ is $O_A(\log t)$,
so all the preceding inequalities and exponentially small
errors still apply for large t. The cell itself did not depend
on the auxiliary cut q. By MARKED (4), $\psi(x)$ has mean
$O_A(t^{-A-2})$ against the bounded test of the two recorded
variables, since one additional trit randomizes the initial
residue. Sum with weight $1/R$ over each part, then over the
$O(j)$ cells. This proves (1).

## 3. Positivity at every unit

The summability in (1) gives the asserted uniform convergence
in bounded Lipschitz norm with every inverse power as rate,
by compact support and bounded mass. The limiting mass
$\Lambda(z)$ is continuous since the approximants depend on
finitely many trits. The Haar mean at each j is exactly the
probability that the fair sequence is strict through its
j-th one. This has a positive limit. Indeed begin with many
zeros. After that prefix, the minimum of the fresh positive-drift
score is finite almost surely by the strong law. With a long
enough prefix the probability of staying strictly above zero
is positive. Hence $\Lambda$ has a positive lower bound on
some trit cylinder of depth h.

For any unit z choose a first outer gap g large enough to be
strict, such that $(2^g z-1)/3$ lies in that cylinder. This can
be done with g bounded in terms of h and $\theta$ alone since
two generates the units modulo $3^{h+1}$, by lifting the exponent
on $4-1$. Any strictly admissible suffix remains strict when
prepended by this gap. Passing to the limit gives
$\Lambda(z)\ge3\cdot2^{-g}\Lambda((2^g z-1)/3)$.
For nonunits every positive-grade mass vanishes. This proves
the floor and finishes the claimed derivation of (S).
