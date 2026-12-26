# Optimal exponents for sparse changes during one bit-length

**Proposed.** The exponent $\delta/(2-\delta)$ in [SparsePassage](SparsePassage.md) is a genuine obstruction. On the range where it governs that note's unbounded-time upper bound, no larger exponent can work, even for permutations of the odd departures by bounded displacements. We also give the optimal power for **every** support exponent over a single bit-length above a floor. All lower bounds and the finite-time upper bound here are elementary and independent of the imported analytic estimates.

## Statement

Write $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. Fix $0<\delta<1$. A support $E$ is allowed if $|E\cap[1,Y]|=O(Y^{1-\delta})$. In the shell $R=2^m$, $R\le x<2R$, count launches for which some $T^j x\in E$ with $0\le j\le m$ and $T^i x\ge R$ for every $0\le i\le j$. Thus the departure can influence one of the first $m+1$ steps.

Use base-two logs, binary entropy $H_2$, and
$$
  \lambda=\log_2 3,\qquad g=\lambda-1,\qquad u=3\lambda/4-1=0.1887218\ldots .
$$
Define
$$
 I(b)=\begin{cases}
 b & 0\le b\le u,\\
 1-H_2((1+b)/\lambda) & u\le b\le g .
 \end{cases}
$$
Let $b$ be the unique root in $(0,g)$ of
$$
 I(b)+(1+b)(1-\delta)=1,\qquad \rho=I(b).
$$
The two formulas agree at $u$, and the left side increases continuously across 1. For $\delta\le 2u/(1+u)=0.3175206\ldots$ we have $b=\rho=\delta/(2-\delta)$.

* Every allowed support has count $O((m+1)^3 R^{1-\rho})$.
* A single allowed support has count $\Omega(R^{1-\rho}/\sqrt m)$ on infinitely many shells. It can be the full support of $W=T\circ\pi$, where $\pi$ is a product of disjoint swaps of odd arguments at distance 128. The map keeps every even step, every odd predecessor count, every initial odd-run length, and the low six bits of every output. It fixes the ordinary cycle as a set.
* On the same witnesses the parity of $W^d x$ differs from that of $T^d x$ at a **common** deadline $d=\lfloor sm\rfloor+1$, $s=\min(1,b/u)$. For $b\ge u$ this is the actual bit-length. For general $b$ the lower bound counts disagreements before either path falls below the floor. As a separate variant with unrestricted edit size, sending the support to 1 gives the same lower bound for disagreement of the first strict descent times truncated by the actual bit-length.
* For rational $\delta$ we may take polynomial-time membership and step evaluation, with $d=sm+O(1)$ and $d=m+1$ exactly when $s=1$. These are worst-case constructions. No assertion about the particular supports used for P-completeness is intended.

In particular take $M=R-1$, $X=2R$. The stopped paths of $T$ and $W$ disagree before reaching $[1,M]$ on at least $\Omega(X M^{-\rho}/\sqrt{\log M})$ starts along this sequence. When $\rho=\delta/(2-\delta)\le 1-H_2(\log_3 2)$, this matches the source-qualified exponent of [SparsePassage](SparsePassage.md) up to subpowers. We leave the unbounded-time exponent for larger $\delta$ open.

## Upper bound

The first $m$ parity bits are uniform over the shell. Write $q_j$ for the number of odd departures in the first $j$ steps and $S_j=\lambda q_j-j$. On paths above the floor, equation (2) in [SparsePassage](SparsePassage.md) gives
$$
             x2^{S_j}\le T^jx\le x2^{S_j}\exp(m/(3R)).
$$
The fraction with $\max_{j\le m} S_j\ge bm$ is at most $R^{-I(b)}$. For $b\le u$ use the nonnegative mean-one martingale $2^{S_j}$. For $b>u$ use
$$
 2^{\theta S_j} / B(\theta)^j,\qquad
 B(\theta)=\tfrac12(2^{-\theta}+(3/2)^\theta),\qquad
 \theta=\lambda^{-1}\log_2\frac{1+b}{\lambda-1-b}>1 .
$$
Here $B(\theta)\ge1$, so at the first crossing the martingale is at least $2^{m(\theta b-\log_2 B(\theta))}=R^{I(b)}$. In either case stop at the crossing or $m$, whichever comes first. The mean remains one by conditioning on successive bits.

The remaining targets have size at most $3R^{1+b}$. Each has $O((m+1)^3)$ eligible starts by equation (3) of that note, or simply by fixing $j,q_j$ and using the displayed interval of possible $x$, of length $O(m)$ inside the shell. The support exponent gives $(1+b)(1-\delta)=1-\rho$ as required.

## A concentrated family of rising paths

Put $a=3/4$ for $b\le u$ and $a=(1+b)/\lambda$ otherwise. Then
$$
       s(\lambda a-1)=b,\qquad s(1-H_2(a))=\rho .
$$
For a large $m$ let $\ell=\lfloor sm\rfloor-6$, $q=\lfloor a\ell\rfloor$. Take every length-$\ell$ word of weight $q$ for which
$$
        0\le S_j\le S_\ell-g\qquad (0\le j<\ell).             \tag{1}
$$
In particular the last departure bit is one. A constant fraction of the weight-$q$ words satisfy (1). Here is one justification to control the loss.

Force the first and last $J$ bits to one for a sufficiently large fixed $J$, at constant cost. The remaining bits are uniformly drawn without replacement and their zero proportion is at most $0.30$ for all large $m$. For any $i$ of these bits, let $Z_i$ be the zero count. For $v>1$,
$$
 \mathbb E v^{Z_i}\le (1+0.30(v-1))^i
$$
by expanding the product of $1+(v-1)$ times the zero indicator in each factor, since any $k$ specified positions are all zero with probability at most $0.30^k$. As $g/\lambda>0.30$, the chance that $ig-\lambda Z_i<0$ is at most $r^i$ for some $r<1$ by taking $v$ slightly above one. Every nonempty prefix or suffix consisting only of forced bits has gain at least $g$. A prefix or suffix including $J$ forced bits and $i$ interior bits cannot have gain below $g$ when $i\le (J-1)g$, even if all interior bits are zero. Beyond this length the two geometric tails have sum less than $1/2$ if $J$ is large. Adding any further forced bits can only help. Hence all nonempty prefixes and suffixes have gain at least $g$ with conditional probability at least $1/2$, sufficient for (1).

Choose $x\in[R,17R/16)$ with this departure word and $p=T^\ell x\equiv1\bmod4$. Each word specifies one residue modulo $2^\ell$. Advancing by $2^\ell$ in it adds the odd number $3^q$ to $p$, so the extra test leaves exactly $R/2^{\ell+6}$ launches per word. Stirling's estimate now gives
$$
            \#\{x\}\asymp R^{1-\rho}/\sqrt m .               \tag{2}
$$
All ordinary states through $p$ are at least $x$, and with $A_m=R2^{S_\ell}\asymp R^{1+b}$ we have
$$
 A_m\le p\le (17/16+o(1)) A_m,\qquad
 T^j x\le (17/24+o(1))A_m \quad(j<\ell).
$$
Indeed (1) separates the final state by the factor $2^g=3/2$, and the accumulated affine error is a multiplicative $1+o(1)$.

## The edits

Use $m$ running through sufficiently large powers of two. For each selected $p$ swap $p$ with the result of toggling the bit of value 128, including the pair only once. This is an involution, and both partners are $1\bmod4$. They have ordinary odd-run length exactly one, and their ordinary images differ by 192. All other odd arguments follow the ordinary rule, so a run reaching an edited state also keeps its length. The entire support in this band has size at most twice (2), hence $O(A_m^{1-\delta})$, and summing the separated bands preserves the support bound. As $1+b<2$, all earlier bands are $o(R)$ and all later bands are arbitrarily far above $A_m$ in ratio.

Thus the first edit on each witness is exactly at $p$. No new edit is possible at the next six departures. In fact the ordinary state at lag $i=1,\ldots,6$ from $p$ is $p3^k/2^i+O(1)$ for some $0\le k\le i$. The perturbed state, provided it has met no further edit, has the same form with possibly different $k$, as the initial displacement is bounded. All those ratios lie outside $(7/8,9/8)$ by direct inspection. They cannot return to the band $[(1-o(1))A_m,(17/16+o(1))A_m]$. All these states and the deadline state are well above $R$ for large $m$. At lag one the difference has 2-adic valuation six. Each common parity step reduces the valuation by one, so at lag seven, date $d=\ell+7$, parity differs. In the reset variant $p$ instead maps to $1<x$, while $T(p)>x$, proving the claim about truncated descent times.

## Effective version

For rational $\delta$, approximate $s$ and $a$ to error below $1/(4m)$ using rational arithmetic. Use $\ell=\min(m,\lfloor m\widetilde s\rfloor)-6$ and $q=\lfloor\ell\widetilde a\rfloor$, setting $\widetilde s=1$ exactly in the upper branch. Bounded rounding errors change none of the estimates. The branch test compares a rational with $2u/(1+u)$, irrational since $\log_2 3$ is irrational. To locate the root use bisection, stopping on sufficiently small function residual since the slope is at least one. All required log evaluations to inverse-polynomial accuracy take polynomial time by range reduction and the series for $\log((1+z)/(1-z))$ with $|z|\le1/3$. The constants are fixed and $b<g$.

For a proposed target $p$ try the permitted $m$ up to its bit-length. The displayed affine bounds force $x$ within $O(m)$ of $p2^\ell/3^q$ since $x<2R$. Test integers in that short interval by forward iteration and exact rational comparisons, including (1). Membership of either $p$ or its prospective partner suffices to enable the swap. This gives a polynomial-time test even though enumerating all launches is exponential.

[check_sharp.py](check_sharp.py) tests the finite construction and the recovery test. The finite examples use individual bands and exact integer parameters.
