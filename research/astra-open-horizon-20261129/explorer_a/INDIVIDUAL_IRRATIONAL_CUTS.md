# Common first landings at the dyadic cuts of every irrational address

**Proposed written theorem.** Fix any irrational $\alpha>0$, and put $n_j=\lfloor2^j\alpha\rfloor$. There are absolute constants $c,\epsilon>0$ and arbitrarily large **fixed** radii $H$ for which infinitely many $j$ have the following property. At least $cH$ pairwise site-disjoint pairs of odd integers, one in each shoulder
\[
 [n_j-H,n_j-\epsilon H],\qquad[n_j+\epsilon H,n_j+H],
\]
have the same first odd landing at or below $Y=\lceil4n_j/H\rceil$, with equal odd and shortcut clocks. At each of at least $c\sqrt{\log H}$ distinct odd depths the two shoulders each supply at least $cH/\sqrt{\log H}$ sites at a common target and common clocks. All earlier odd iterates exceed $Y$. The first hits when even states are included agree as well. The constants do not depend on the address. The infinite set of dates, and the radii themselves, may depend on it. This gives an individual-address result even if every cut chosen by an address belongs to the exceptional sets of a density theorem.

We use the two inverse banks proved in [Paired first landings](PAIRED_FIRST_LANDINGS_AT_CUTS.md). We also use the topological integer multiplication theorem of Furstenberg. Both dependencies have written proofs. No Lean compilation of either infinite argument is asserted. [H. Furstenberg, *Disjointness in ergodic theory, minimal sets, and a problem in Diophantine approximation*, Part IV, Lemma 2 and Theorem 1, pp. 47–49](https://math.ucsd.edu/~asalehig/F_Disjointness.pdf).

## A finite set of exceptional phases

Write $\mathbb T=\mathbb R/\mathbb Z$, and let $I$ and $M$ be the fixed arc and modulus from the two-bank construction. Choose nonempty open arcs $I_0,I_1$ with $\overline{I_0}\subset I_1$ and $\overline{I_1}\subset\operatorname{int} I$. The set
\[
 R=\{x\in\mathbb T:\ 2^a3^b x\notin I_0\text{ for every }a,b\ge0\}
                                                                    \tag{1}
\]
is finite. It is closed and forward invariant under doubling and tripling. An irrational member would have dense semigroup orbit by Furstenberg's Theorem IV.1. If instead it were an infinite compact set of rationals, it would have a rational accumulation point $u/v$. Then $vR$ has zero as a nonisolated point, so $vR=\mathbb T$ by his Lemma IV.2. The finitely many translates of $R$ by multiples of $1/v$ cover the circle. Baire's theorem gives $R$ interior, and repeated doublings of that interior cover the circle. Both possibilities contradict omission of $I_0$.

Choose an absolute $\eta>0$ so small that the $3\eta$-neighborhood of the finite difference set $R-R$ has circle length below $1/16$. The compact set of points at distance at least $\eta$ from $R$ is covered by finitely many open sets $(2^a3^b)^{-1}I_0$, say for $(a,b)$ in a fixed finite set $F$. These choices depend only on the original two banks.

## Two nearby dyadic phases force one common bank of dates

Put $\lambda=\log_2 3$, $\ell_r=\lceil\lambda r\rceil$, and let $X$ be the doubling omega-limit set of $\alpha/M$ on $\mathbb T$. This compact set is infinite. If it were finite, doubling would permute it, since the map takes an omega-limit set onto itself. A sufficiently small disjoint neighborhood of these finitely many orbit points has the property that any orbit remaining there must shadow one specified periodic orbit forever. Indeed its successive nearest points follow doubling, while their circle distances double until they are zero or leave the neighborhoods. The tail of the orbit would thus be periodic, contrary to irrationality.

Take distinct $x,x'\in X$ with circle difference represented, after exchanging them if necessary, by a positive $\delta$ arbitrarily close to zero. For a small fixed $c_1>0$ put $K(d)=\lfloor c_1\sqrt d\rfloor$. Choose the first integer $d$ for which
\[
 t=\delta\,3^d2^{\ell_{K(d)}}\ge2.
\]
For small $\delta$, $d\to\infty$ and $2\le t\le24$: eventually $K(d)$ increases by at most one per date, and $\ell_{r+1}-\ell_r\le2$. Set $K=K(d)$. For $1\le r\le K$ compare the two phases
\[
 Z_r(x)=2^{\ell_K-\ell_r}3^{d+r}x,\qquad Z_r(x')=2^{\ell_K-\ell_r}3^{d+r}x'\quad\bmod1 .
\]
Their difference modulo one, up to the fixed choice of sign, is
\[
                         t\,2^{\lambda r-\ell_r}.                    \tag{2}
\]
The increment $\lambda$ is irrational, so the discrepancies of $\ell_r-\lambda r$ on intervals of $[0,1]$ tend to zero as $K\to\infty$. Uniformly for $2\le t\le24$, at least $K/2$ of the values (2) are farther than $3\eta$ from $R-R$ for all large $K$. For details, if $V$ is uniform on $[0,1]$, the law of $t2^{-V}$ on $[t/2,t]$ has density $1/(u\log 2)$. Its reduction modulo one has density at most $2(1+t/2)/(t\log 2)<3$ for $t\ge2$. The inverse image of the specified neighborhood is a union of an absolutely bounded number of intervals, uniformly for $t\le24$. Irrational-rotation interval discrepancy transfers the resulting upper bound to the $K$ dates.

At every one of these dates, one of $Z_r(x),Z_r(x')$ has distance at least $\eta$ from $R$. Applying the finite cover, then pigeonholing, gives one $x_*\in\{x,x'\}$ and one **fixed** $(a,b)\in F$ such that
\[
                       2^a3^b Z_r(x_*)\in I_0                         \tag{3}
\]
for at least $K/(4|F|)$ dates. There are only finitely many functions in (3) in this instance. By continuity, a neighborhood of $x_*$ satisfies all the same tests with $I_1$. Since $x_*\in X$, arbitrarily late positive $k$ have $2^k\alpha/M$ in that neighborhood. Thus the **same** grades, $d$ and $b$ can be retained for infinitely many $k$.

## Transfer to the actual cut and the actual two clocks

For each such $k$, take
\[
 \begin{split}
 j&=2d+\ell_K+k+a,   & H&=(4/3)^d 3^{-b},\\
 D_r&=d+b+r,          & S_r&=2d+\ell_r .
 \end{split}
\]
Then $h_r=2^{S_r}/3^{D_r}=H\,2^{\ell_r-\lambda r}\in[H,2H)$ and $S_r=\lceil D_r\log_2 3+\log_2 H\rceil$. The favorable test for the **integer** cut $n_j$ is
\[
       \left\{\frac{3^{D_r}n_j}{M2^{S_r}}\right\}\in I .              \tag{4}
\]
Replacing $n_j$ by $2^j\alpha$ changes the argument by at most $1/(MH)$ and makes it exactly the phase $2^a3^b Z_r(2^k\alpha/M)$ of (3). The margin between $I_1$ and the complement of $I$ proves (4) for large $d$. The bounded $a,b$ and $r\le c_1\sqrt d$ give $S_r-2D_r=O(1)+(\lambda-2)r$. Taking $c_1$ small places the two retained suffixes inside Weaver's central window, just as in the two-bank proof. Equivalently $D_r=\log H/\log(4/3)+O(1)+r$ with an arbitrarily small fixed coefficient on the square-root term. Apply the construction there with $N=n_j$, so $n_j/H\to\infty$ through the recurring dates. Distinct $D_r$ force distinct first-landing depths. This proves all asserted counts and the first hits for the three clocks.

For comparison, the same proof after (3) works for a rational $\alpha$ if the eventual multiplication orbit of $\alpha/M$ after clearing factors of two and three from its denominator meets $I_0$. On this finite prime-to-six orbit the two multipliers act by permutations and generate a transitive group on the chosen orbit. Every phase can therefore be sent into $I_0$ by a member of a finite set, with constants now permitted to depend on $\alpha$. After sufficiently many doublings and triplings all phases lie on this orbit. Pigeonhole that finite set over the $K$ grades and repeat $k$ by its eventual doubling period. A prime-to-six rational orbit avoiding $I_0$ lies in the finite set (1). No general assertion about rational addresses in that exceptional case follows from this phase test.

## A physical obstruction along ternary rational and dyadic centers

Let $\alpha=A/(2^\nu3^\mu)>0$ in lowest terms, $p=2^j\alpha$ and $j\ge\nu+s$. Consider any pair of ordinary points on opposite sides of $p$, each within distance $H$, reaching the same shortcut value after $s$ steps with the same odd count. Allow $s$ and the count to vary among pairs while always retaining $j\ge\nu+s$. At most
\[
                              O_\mu((1+\log(2+H))^\mu)                \tag{5}
\]
distinct left sites can participate if $\mu\ge1$. For $\mu=0$ or $\mu=1$ there are no such pairs. Thus a linear number of such site-disjoint pairs cannot hold at these same raw clocks for all rational addresses. If an eventually all-ones address uses lower cut $2^j\alpha-1$ instead, shoulders at distance more than one still strictly straddle $p$.

Indeed $p\in2^s\mathbb Z_2$. For a start $x$ put $z=x-p$ and run the signed shortcut map on rationals of odd denominator. The first $s$ parities agree with those at $x$, so at odd count $q$ the physical output is $3^q p/2^s+T^s(z)$. A positive shadow stays positive. A participating negative shadow must become positive. While its reduced denominator contains a power of three, each odd step removes one such factor and even steps leave the denominator alone. After at most $\mu$ odd steps the shadow is an integer, where negative values stay negative and zero stays zero. A transition to positive therefore occurs from a negative value strictly between $-1/3$ and zero with denominator dividing $3^\mu$. These form a finite list, empty for $\mu\le1$. Before that crossing there are at most $\mu-1$ odd steps. If its precursor is reached in $u$ steps with $l$ odds, its absolute value is at least $3^{-\mu}$ and at most $3^l 2^{-u}H$, since the forward affine intercept is nonnegative. Thus $u=O_\mu(1+\log(2+H))$. Summing the number of words with at most $\mu-1$ odds up to this length gives (5); a word and precursor determine at most one initial shadow. This uses the rational shadow transfer developed in PR222, here counting every potential sign-changing site simultaneously. [PR222, rational root tangents](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/RATIONAL_ROOT_TANGENTS.md).

## What happens at a genuine persistent boundary

Suppose a binary invariant coloring has a persistent adjacent boundary at $n_j$ along an irrational address. At the recurring radii and dates of the theorem at least $cH$ sites disagree with the assignment of its lower endpoint color to the entire left shoulder and its upper endpoint color to the entire right shoulder. This counts sites, not distinct new boundaries. In particular, the distance to the nearest *other* boundary cannot tend to infinity along its whole refinement: pick one fixed recurring $H$. At every successful date an additional crossing must occur within distance $H$; otherwise the two shoulders would carry the opposed pure colors. Since distinct persistent addresses of preexisting edges are separated in real space unless they share a dyadic endpoint, for any fixed finite collection of other old roots the nearby crossing at sufficiently late recurring dates must come from outside that collection.

This leaves open the possibility of repeatedly created opposite crossings near the same original edge. A nonconstant basin with other low-edge behavior can obey all the mesoscopic pair statements: their large inputs reach the common growing target before any fixed low defect. The theorem targets the cut selected by the actual binary address and excludes eventual isolation there. It does not assert equality of the two central endpoint colors or settle convergence.
