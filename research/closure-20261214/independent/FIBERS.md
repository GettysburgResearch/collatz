# Which rational binary sites can carry a joint atom?

**PROPOSED written theorem.** We work on $Z=\mathbb Z_2\times\mathbb Z_3$, with the shortcut
$$
        \mathcal T(x,z)=((3^e x+e)/2,(3^e z+e)/2),\qquad e=x\bmod2 .
$$
Its two possible inverse branches are $(x,z)\mapsto(2x,2z)$ and, only at $z\equiv2\bmod3$, $(x,z)\mapsto((2x-1)/3,(2z-1)/3)$. For fixed $t>1$ let $K_t$ be their sum on continuous tests with weights $2^{-t}$ and $(3/2)^t$, respectively. Write $T$ for the first-coordinate shortcut. In particular it acts on **all signed rationals with odd denominator**, using reduction modulo two. We say that such a path escapes when its absolute value tends to infinity.

Fix $x\in\mathbb Q\cap\mathbb Z_2$. The following conditions are equivalent.

1. There is a probability $\mu$ on $Z$ satisfying $K_t^*\mu=\mu$ with a positive atom at $(x,z)$ for some $z\in\mathbb Z_3$.
2. For Haar-almost every $z\in\mathbb Z_3$ there is such a probability with a positive atom at $(x,z)$. The probability may depend on $z$ and can be taken purely atomic.
3. The signed rational orbit of $x$ escapes or eventually enters a **negative** cycle.

In particular **every negative integer** is admissible. A positive integer is admissible exactly if it escapes. Moreover, at almost every fixed trit site $z$, a **single** probability can have atoms at $(x,z)$ for all admissible rational binary sites simultaneously, by taking a countable mixture. The projection to trits alone can therefore have atoms at almost any prescribed point, independently of positive Collatz.

These joint atoms also characterize high ordinary approximate right eigenvectors with a **peak at one site**, as proved in §4. This is stronger than weak convergence of the modular law in [PROFILES](PROFILES.md).

## 1. Necessity and preliminary reductions

For the binary marginal, $h(x)=\mu(\{x\}\times\mathbb Z_3)$ obeys
$$
                h(x)\le(3^e/2)^t h(Tx)
$$
by (1) of PROFILES. A positive value propagates forward. At a cycle of length $l$ with $q$ ones, a nonzero state has sign equal to that of $2^l-3^q$ by the positive affine offset. The only zero-offset cycle is zero. Thus the product of homogeneous multipliers is less than one for positive cycles and for zero. Neither can be reached from a positive atom. A nonrepeating orbit escapes, since the denominators always divide the initial denominator. This proves necessity.

For sufficiency we may pass to any fixed future position of the binary path. Indeed at a specified binary input the trit map after $j$ steps is affine of slope $3^{Q_j}/2^j$, where $Q_j$ counts the ones, and sends Haar to normalized Haar on a cylinder, hence preserves null exceptional sets under pullback. A joint atom at the resulting point gives one at the start by the single-site equation
$$
       \mu(\{P\})=(3^e/2)^t\mu(\{\mathcal T P\}).                  \tag{1}
$$
The relevant cases have infinitely many odd steps since a rational divisible by arbitrarily high powers of two is zero. We may thus remove all factors of three from the denominator and begin on the cycle in the periodic case. Write $x_j=T^j x$, $A_j=3^{Q_j}/2^j$, and let $d$ be a common positive denominator prime to six. We now treat either a simple escaping trajectory or a trajectory on a negative cycle.

## 2. Two estimates

**Actual signed paths.** For any finite segment of distinct nonzero sites $v_i\in d^{-1}\mathbb Z$ following $T$, the product of absolute corrections
$$
                   \prod_{i:\ e_i=1}
                          \left|1+\frac1{3v_i}\right|
$$
is bounded above and below by positive constants depending only on $d$. Indeed $\sum_i1/|v_i|$ is bounded in this way. To verify this, multiply the states by $d$ to obtain integers evolving by $w\mapsto(3^e w+de)/2$. On either signed half of $2^l\le |w|<2^{l+1}$, the length-$l$ words occur once each over all launches by the binary lifting rule, since $d$ is odd. At most $3^l2^{-3l/5}$ have more than $3l/5$ ones. The other launches on the path have $l$-step images of size at most $2\cdot3^{3l/5}+d(3/2)^l$, and these images are distinct. Allow another $l$ positions cut off by the end of the segment. Summing these bounds divided by $2^l$ proves the assertion. For the product, the finitely many possible small sites give no zero factor because $3\nmid d$, and the other log corrections are bounded by a constant times $1/|v_i|$.

**Random trit endpoints.** For a trit $y$ let
$$
            G_t(y)=\sum_{W\ {\rm legal\ into}\ y}
                            (3^{q(W)}/2^{|W|})^t
$$
over all finite inverse words, including the empty one. The trit test uses every inverse step, with no binary restriction on the initial target. Choose $0<u<1$ with $1<v=tu<2$. Then
$$
                 \int G_t^u\,d{\rm Haar}
                    \le\sum_{n\ge0}
                        \left(2^{-v}(1+3^{v-1})\right)^n<\infty .  \tag{2}
$$
Indeed each word of $q$ odd steps is legal on a cylinder of Haar measure $3^{-q}$, and the $u$-power of a positive sum is bounded by the sum of $u$-powers. The base is strictly convex in $v$ and equals one at both endpoints 1 and 2.

## 3. Cut the incoming trees when the odd counts agree

Take $z$ Haar on the trits. The forward points $P_j=\mathcal T^j(x,z)$ have coordinates
$$
                         (x_j,\ x_j+A_j(z-x)).
$$
They are pairwise distinct almost surely. Two different dates have distinct rational slopes in $z$ by binary valuation, so coincidence excludes at most a single value of $z$.

Give $P_j$ base weight $c(P_j)=1/A_j$. At each $P_j$ attach all inverse trees, omitting the preceding spine edge when $j\ge1$. Propagate base weights by multiplying by $3^e/2$ at an inverse of bit $e$. The distinct forward points and deterministic outgoing map ensure that this is an actual tree with no repeated vertices. Every point whose future meets the forward path belongs to it.

Consider a vertex reached from $P_j$ by inversions of a word of length $l$, odd count $q$, with forward formula $(3^q X+C)/2^l$. Its coordinates and weight are
$$
  w=\frac{2^l x_j-C}{3^q},\qquad
  w+2^{l-j}3^{Q_j-q}(z-x),\qquad
  c=\frac{3^q/2^l}{A_j}.                                         \tag{3}
$$
Stop each side branch upon first reaching $q=Q_j$, counting that vertex. If $Q_j=0$, cut at $P_j$ itself. Include all spine vertices in the resulting family $\mathcal F$, and include every vertex on branches that never reach the cut.

Until and including the cut, trit integrality in (3) is equivalent to $w\in d^{-1}\mathbb Z$, since the second summand is trit integral. Thus the family through the cuts is **independent of $z$** and its binary labels are genuine rational inverse paths. On the cut, the coefficient of $z-x$ in (3) is a three-adic unit, so the remaining trit endpoint is Haar. This makes it possible to use (2) without assuming independence of the different cut endpoints.

We claim
$$
                       \sum_{P\in\mathcal F}c(P)^v<\infty.         \tag{4}
$$
In the simple escaping case, the binary labels in this family are all distinct. A side word reaches the binary forward path for the first time at its attachment point, since otherwise it would have to use the omitted preceding edge. The signed estimate of §2 gives
$$
                3^q/2^l\ll_d |x_j|/|w|,
                 \qquad A_j\gg_d |x_j|/|x|.
$$
Therefore $c\ll_d |x|/|w|$, summable to power $v>1$ on distinct nonzero sites in $d^{-1}\mathbb Z$.

In the negative cycle case at each $j\ge1$ the preceding edge is exactly the cycle predecessor edge. Other inverse branches enter the cycle for the first time at $x_j$. Their labels are distinct for this fixed $j$, their paths to first arrival are simple, and the same estimate gives
$$
           \sum_{\text{vertices at attachment }j} c^v
                                      \ll_{d,x} A_j^{-v}.
$$
This includes the attachment itself. At $j=0$ the cut is immediate. The right side is summable over $j$ by the strictly expanding cycle multiplier. This proves (4).

For the full tree the sum of $t$-th powers of base weights is at most
$$
         \sum_{P\in\mathcal F} c(P)^t
                +\sum_{P\ \mathrm{on\ cut}} c(P)^t G_t(z_P),       \tag{5}
$$
where $z_P$ is its trit coordinate. The first sum is finite by (4) and $t>v$. The second has finite $u$-moment by (2), the Haar property at each cut, and (4). Thus it is finite almost surely. Normalizing the masses $c(P)^t$ on the full tree gives a probability satisfying (1), including at outside points since the tree is closed under forward and all legal inverse edges. This proves sufficiency.

## 4. A peak at one ordinary site

Fix $1\le p<\infty$ and $s=t/p$, and use the ordinary operator
$$
                         V_s f(n)=(3^{n\bmod2}/2)^s f(Tn).
$$
For any $P\in Z$, existence of a probability in (1) with a positive joint atom at $P$ is equivalent to the existence of nonnegative finitely supported unit vectors $f_k$ in $\ell^p$ and positive ordinary sites $n_k$ with
$$
 \begin{gathered}
    \min\operatorname{supp} f_k\to\infty,\qquad
    \|V_s f_k-f_k\|_p\to0,\qquad
    n_k\to P\text{ in }Z,\qquad \inf_k f_k(n_k)>0 .
 \end{gathered}                                                     \tag{6}
$$
For necessity of the atom, take a weak limit of the laws of $|f_k|^p$ on $Z$. It satisfies (1) by [PROFILES §1](PROFILES.md). Each fixed cylinder around $P$ has a uniform positive mass lower bound, so $P$ is an atom.

Conversely restrict the atomic measure to the component of $P$ and normalize. Indeed all points there are atoms by (1), and there is no periodic point there since every cycle product of homogeneous weights differs from one. Taking the $p$-th roots of the masses gives an exact vector on this countable component. The weighted operator there is bounded by the two incoming branches. Truncate to finite sets exhausting the component and containing $P$. The residual tends to zero by norm convergence.

To realize such a truncation on ordinary sites choose a sufficiently late forward point of $P$ so that its inverse tree through some finite depth contains the retained set. Record one more inverse level for the residual, choosing the root later than any retained forward point. Choose a large positive integer representing the root to arbitrarily many binary and ternary places, with extra ternary places equal to the recorded depth plus one. This realizes the entire finite tree with all required trit tests, with the binary residues likewise agreeing to the desired precision since each inverse divides by a binary unit. Different depths have different slope valuations at two as functions of this integer, so at most finitely many representatives cause identifications. At a fixed depth different branches cannot meet by determinism. As the representative increases all these ordinary sites become arbitrarily large. Copy the truncated values, with zero elsewhere. All incoming rows for the retained sites were recorded, so the norms and residuals agree. Increase both precision and the minimum size in successive truncations and normalize. This proves (6).

**Scope.** A fixed positive peak among high-support approximate right vectors does not by itself force an escape. Even the prescribed binary coordinate $-1$ admits such peaks, and the trit coordinate there may be Haar generic. To obtain a positive ordinary witness one must still control where the binary coordinates converge. The classification addresses rational binary sites, leaving irrational sites unclassified.
