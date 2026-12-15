# A local test counting only the strict maxima

**Proposed elementary theorem.** Consider positive odd states under $S(x)=(3x+1)/2^{v_2(3x+1)}$. Stop at 1. A strict local maximum is a state preceded by an increase and followed by a decrease. It is necessarily $5\bmod12$. Let $K(z)$ count these maxima after the starting value $z$, allowing infinity. Every nonterminating trajectory has infinitely many maxima. Indeed the odd states above 1 increase exactly at valuation 1 and an increasing run has finite length since $x+1$ is then multiplied by $3/2$. A decreasing run above 1 is also finite.

Use only the progression
$$
                   p_s=12s+5,\qquad s=0,1,2,\ldots .
$$
From $x=p_s$ take all consecutive decreasing steps. If they end at 1 leave $R(x)$ undefined. Otherwise take the consecutive increasing steps and put $R(x)$ equal to the resulting maximum. This is a finite calculation at each input. A final increase gives a state two modulo three and a pending decrease requires one modulo four, proving the progression claim. For each edge of this first return define
$$
       C(x)=\sum_{i=0}^{d-1}\frac1{S^i x},\qquad S^d x=R(x)
$$
where $d$ is the length just described. The endpoint is omitted.

We seek a sequence $Z$ on this progression. The differences tested are only the upward ones,
$$
                 g(s)=\big(Z(p_{s+1})-Z(p_s)\big)_+.
$$
There are no size bounds on individual values of $Z$.

* **Ordinary Collatz** is equivalent to the existence of $Z$ strictly increasing on every edge of $R$ with $g\in\ell^2$. Any fixed finite exponent $p\ge1$ in place of 2 works.
* **A polynomial bound on $K(z)$** for all odd $z$ is equivalent to the existence of $Z$ with
  $$
                        Z(R(x))\ge Z(x)+C(x)                        \tag{1}
  $$
  and $g\in\ell^p$ for some finite $p\ge1$. Such a $p$ implies $K(z)=o(z^p)$.
* **Convergence with polynomial peak height** is equivalent to (1) and $g(s)=O((s+1)^{-\beta})$ for some $\beta>0$. Such a $\beta$ gives maximum odd value $O(z^{1/\beta}+z)$.

The second test measures how often the direction changes, leaving the durations of individual increases and decreases free. It differs from [SUMMABLE](SUMMABLE.md), where all odd dates are counted. Only two simple families of returns will be needed to convert the local difference tests into estimates at infinity. No construction fulfilling a test unconditionally is claimed.

## Two families of exact edges

In the coordinate $s$ the graph contains both maps
$$
        U(s)=(9s+1)/8\quad(s\equiv7\bmod8),\qquad
        V(s)=(27s+1)/32\quad(s\equiv13\bmod32).                   \tag{2}
$$
These are respectively the valuation words $(2,1)$ and $(2,2,1)$. Substitution at $s=8r+7$ gives endpoint $p_{9r+8}$, and at $s=32r+13$ gives $p_{27r+11}$. In each case the intermediate steps have the stated directions and the endpoint admits a decrease, so no maximum has been skipped. The first affine formula also occurs in the different graph in [ANCHORS](../algebra/ANCHORS.md).

**Comparison on this progression.** Suppose merely that $Z$ does not decrease on the two families (2). If $g\in\ell^p$ for $1\le p<\infty$, there is a constant $d_*$ with $Z(p_s)-d_*\in\ell^p$. If $g(s)=O((s+1)^{-\beta})$, then $Z(p_s)-d_*=O((s+1)^{-\beta})$. These assertions remain true with one-sided local differences, as in the definition of $g$.

Here are the details of the comparison. They use the averaging argument in SUMMABLE with different multipliers. Put $a=9/8$, $b=32/27$. Subtraction of one at index $s$ costs at most $g(s-1)$ in any lower bound on the change of $Z$. Two increasing sequences starting at $P_0=w,Q_0=v$ will allow random choices. Define
$$
 \begin{split}
  P_{i+1}&=U(P_i-r_i-128\eta_i),\\
  Q_{i+1}&=(32(Q_i+t_i+432\zeta_i)-1)/27 .
 \end{split}                                                        \tag{3}
$$
Here $0\le r_i<8$ makes $P_i-r_i$ seven modulo eight. Also $0\le t_i<27$ makes $32(Q_i+t_i)$ one modulo 27. Thus the first sequence uses subtractions and then $U$. The second read backwards uses $V$ and then subtractions. Its inputs to $V$ are automatically 13 modulo 32. Use independent fair bits at dates $i=0,16,32,\ldots$ and zeroes at all other dates. Both sequences stay positive for sufficiently high starting values. At date $i$ each has size $c^i(t+O(1))$ for the corresponding multiplier $c=a,b$ and start $t=w,v$, by geometric summation.

The analogues of (5)–(7) in SUMMABLE hold with 16 replacing 6. To check separation, if two choices first differ on one bit, their immediate distance is $144$ or $512$. Measured relative to subsequent nominal growth, the total possible loss is at most
$$
        \frac{7a}{a-1}+\frac{144}{a^{16}-1}
         \quad\text{or}\quad
        \frac{26b}{b-1}+\frac{512}{b^{16}-1}
$$
respectively. Each is strictly below the corresponding distance. So at date $i$, the probability of an interval of length $S\ge1$ is $O((S/c^i)^{\log 2/(16\log c)})$ by agreement of the early bits. A given endpoint admits $O(1)$ starting indices since division by $c^i$ recovers the start to bounded error. For a fixed sufficiently large $J$ write $h(y)=\sum_{|r|\le J}g(y+r)$ with zero extension. Jensen's inequality and the resulting $O(2^{-i/16})$ column sum bound give
$$
  \left\|t\mapsto\mathbb E_t h(P_i)\right\|_p
       \ll 2^{-i/(16p)}\|h\|_p
$$
and the same for $Q$. In particular
$$
        A(w)=\sum_{i\ge0}\mathbb E_w h(P_i),\qquad
        B(v)=\sum_{j\ge0}\mathbb E_v h(Q_j)
$$
belong to $\ell^p$. In the pointwise case the geometric growth gives $A(w)=O(w^{-\beta})$, $B(v)=O(v^{-\beta})$ instead.

To pass between comparable high indices $w,v$, say $1/2\le v/w\le2$, take $n$ steps along $P$, then $l$ moves $V$ each preceded by the least nonnegative subtraction making it legal. Choose $n,l$ arbitrarily large with
$$
                       v+C<a^n b^{-l} w<v+C+1
$$
for a sufficiently large absolute constant $C$. This is possible by irrationality of $\log a/\log b$, since the powers of two and three in $a,b$ are independent. At descent date $j$ the index is $b^{-j}P_n+O(1)$ by contraction. Thus the endpoint is between $v$ and $v+O(1)$, and boundedly many more subtractions reach $v$. All indices exceed a fixed positive multiple of $w$. The probability at a single site on descent is $O(b^{-(l-j)\delta})$, $\delta=\log 2/(16\log a)$, since $P_n$ must belong to an interval of length $O(b^j)$. By Hölder the expected total decrease of $Z$ attributable to the subtractions on descent is bounded by a constant times the tail $\ell^p$ norm of $h$, using the geometric sum of the $1/p$ powers of those atom bounds. In the pointwise case just sum the geometric bounds on $h$. The fixed $J$ above can cover every bounded subtraction in this argument. Including the ascent cost $A(w)$, we get $Z(p_v)\ge Z(p_w)-o(1)$ uniformly at comparable indices.

For arbitrary high $w,v$ now take (3) to dates $i,j\to\infty$ with $1\le a^i w/(b^jv)<b$. The endpoints are comparable uniformly over all choices. Compare there, use the $P$ path forward and $Q$ path backward, take expectations and let the dates grow. The result is
$$
                      Z(p_w)-Z(p_v)\le A(w)+B(v).
$$
Interchanging $w,v$ gives existence of the common limit and the two estimates claimed.

## A high predecessor before any chosen unit

Every odd $u>1$ prime to three admits arbitrarily high predecessors $x=p_s$ with $Sx=u$ and valuation at least two. Indeed take arbitrarily large $j\ge2$ with $2^j u\equiv7\bmod9$, possible since two generates the units modulo nine. Then $x=(2^j u-1)/3$ is two modulo three and one modulo four.

Given a positive odd start $z>1$, its first image $u=Sz$ is prime to three. Ignore the case $u=1$. If there is a subsequent strict maximum $y$ after $u$, inserting the high predecessor above makes $y$ the next maximum after that predecessor, regardless of whether $u$ begins an increase or a decrease. Hence $Z(y)\ge d_*$ by passing to arbitrarily high predecessors. Under (1) we even have
$$
                     Z(y)\ge d_*+1/u\ge d_*+1/(2z),                  \tag{4}
$$
because $u$ occurs before $y$. These bounds pass to every later maximum, with strict increase in all three tests. At most one maximum after $z$ was omitted.

Any nonterminating orbit has infinitely many maxima. A repetition is impossible by strict increase, and distinct maxima tend to infinity, contrary to strict increase starting at $d_*$ and convergence of $Z$ to $d_*$. This proves the sufficiency for ordinary Collatz. Under (1), (4) and the $\ell^p$ bound imply $K(z)=o(z^p)$ by discarding a fixed initial segment of indices and bounding the count thereon by the tail norm times $(2z)^p$. In the pointwise case (4) gives $y=O(z^{1/\beta})$ at all such maxima. The ignored state $u$ is at most $2z$, so this bounds the entire peak.

## Necessity in all three tests

Under ordinary convergence, for the first test assign each edge departing at $x=p_s$ the positive weight $2^{-s}/(1+K(x))$. Define $Z(y)$ as the supremum of path weights ending at $y$ in the return graph, including the empty path. Appending an edge strictly increases $Z$. Moreover $\sum_y Z(y)\le\sum_s2^{-s}$ because a fixed edge can contribute only to the at most $K(x)$ subsequent maxima on its own forward path. Thus $g$ is summable.

For the other two tests take the same supremum with edge weights $C(x)$. A path now has the reciprocal sum of its ordinary odd states up to its endpoint, excluding the endpoint. By the simple-path packing in [CRITERION](CRITERION.md) its part from states at least $U$ is $O(U^{-\rho})$ for some absolute $\rho>0$. In particular $Z$ is finite, and appending an edge proves (1).

If $K(z)=O(z^\gamma)$, every path of cost exceeding the tail bound visits some ordinary state $z\le U$ before its terminal maximum. Its endpoint is one of the strict maxima after that state. Thus only $O(U^{\gamma+1})$ endpoints are possible. Grouping by dyadic $U$ gives $Z\in\ell^p$ for $p>(\gamma+1)/\rho$. If all peaks from $z$ are bounded by $Cz^\gamma$, every state before an endpoint $y$ is at least $(y/C)^{1/\gamma}$, giving $Z(y)=O(y^{-\rho/\gamma})$. Since $g(s)\le Z(p_{s+1})$ these bounds prove the two remaining necessities.
## Replay

[peaktest.py](peaktest.py) checks the return formulas and high predecessors over the first 10,000 progression inputs. It verifies the separation estimate on 261,632 pairs of finite paths by integer and rational arithmetic.
