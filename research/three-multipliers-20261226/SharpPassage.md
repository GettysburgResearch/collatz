# Optimal exponents for sparse changes during one bit-length

**Proposed.** The exponent $\delta/(2-\delta)$ in [SparsePassage](SparsePassage.md) is a genuine obstruction. On the range where it governs that note's unbounded-time upper bound, no larger exponent can work, even for permutations of the odd departures by bounded displacements. We also give the optimal power for **every** support exponent over a single bit-length above a floor. All lower bounds and the finite-time upper bound here are elementary and independent of the imported analytic estimates. The final section gives two-sided peak probabilities for **ordinary** Collatz before the first strict drop, including a transition at a rise by the factor $R^{0.1887218\ldots}$.

## Statement

Write $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. Fix $0<\delta<1$. A set $E$ of possible edits is allowed if $|E\cap[1,Y]|=O(Y^{1-\delta})$. In the shell $R=2^m$, $R\le x<2R$, count launches for which some $T^j x\in E$ with $0\le j\le m$ and $T^i x\ge R$ for every $0\le i\le j$. Thus the departure can influence one of the first $m+1$ steps.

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

The refinements below improve the lower bound for stopped paths to $\Omega(R^{1-\rho})$ on every sufficiently large shell for $b\le u$. For $b>u$ they determine the exact logarithmic correction as well as the power, with the corrected lower bound realized even for parity disagreement on a subsequence.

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
by expanding $\prod_{j=1}^i (1+(v-1)\mathbf 1_{\{\text{bit } j=0\}})$, since any $k$ specified positions are all zero with probability at most $0.30^k$. As $g/\lambda>0.30$, the chance that $ig-\lambda Z_i<0$ is at most $r^i$ for some $r<1$ by taking $v$ slightly above one. Every nonempty prefix or suffix consisting only of forced bits has gain at least $g$. A prefix or suffix including $J$ forced bits and $i$ interior bits cannot have gain below $g$ when $i\le (J-1)g$, even if all interior bits are zero. Beyond this length the two geometric tails have sum less than $1/2$ if $J$ is large. Adding any further forced bits can only help. Hence all nonempty prefixes and suffixes have gain at least $g$ with conditional probability at least $1/2$, sufficient for (1).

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

[check_sharp.py](check_sharp.py) tests the finite construction and the recovery test. The finite examples use individual bands and exact integer parameters. The script also checks the multiplicity argument of refinement A and the affine identity of refinement B.


## Refinement A. No square-root loss for stopped paths at $b\le u$

If the goal is disagreement before the floor rather than parity at a common date, the lower bound can be raised to $\Omega(R^{1-\rho})$ for **all sufficiently large shells** when $b\le u$. Take
$$
 \lfloor sm\rfloor-6-\lfloor\sqrt m\rfloor\le\ell\le\lfloor sm\rfloor-6,
 \qquad q=\left\lceil\frac{\ell+bm}{\lambda}\right\rceil .
$$
Use (1) and the same launches. Then $S_\ell\in[bm,bm+\lambda)$ and $q/\ell=3/4+O(1/\sqrt m)$. The tangent of $1-H_2(z)$ at $3/4$ is $\lambda z-1$, so
$$
       \ell(1-H_2(q/\ell))=S_\ell+O(1)=bm+O(1).
$$
Consequently each length contributes $\asymp R^{1-b}/\sqrt m$ witnesses, and each launch is counted at most $\lceil\lambda/g\rceil$ times. Indeed successive selected prefix gains are separated by at least $g$ by applying (1) at the later date. Use the union of all these target pairs, now including all sufficiently large $m$. The total cost per shell is $O(R^{1-b})$, and target heights are comparable to $R^{1+b}$. Summing the resulting geometric series gives the same support exponent. An earlier edit can only help the stopped-path discrepancy, since every ordinary state through the selected target is at least the launch. This also works for truncated first descent times by the reset construction. It does not promise synchronized parity disagreement. For rational $\delta$ in this range, bounded rounding of $\ell$ endpoints and a constant-width gain interval in the selection of $q$ preserve the polynomial-time version.

## Refinement B. The exact logarithmic factor at $b>u$

For the upper branch $u<b<g$, even the logarithmic order in the finite-time count can be matched. Keep $\theta$ and $B=B(\theta)>1$ from the upper bound. Put
$$
 \kappa=\frac{1}{2(\theta+1-\delta)},\qquad
 L=bm-\kappa\log_2 m,\qquad
 V=(R2^L)^{1-\delta}
    =R^{1-\rho}m^{-\kappa(1-\delta)}
    =R B^m 2^{-\theta L}m^{-1/2}.
$$
The count is $O(V)$ for every allowed support. The single-band construction can attain $\Omega(V)$ witnesses on infinitely many shells, including parity disagreement at the actual bit-length under its bounded swaps.

For the lower bound use $\ell=m-6$ and $q=\lfloor(\ell+L)/\lambda\rfloor$. The derivative of $1-H_2(z)$ at $a$ is $\lambda\theta$. Taylor expansion gives
$$
  \ell(1-H_2(q/\ell))=m\rho-\theta\kappa\log_2 m+O(1),
$$
since the quadratic remainder costs $O((\log m)^2/m)$. Thus (2) becomes $\asymp V$ by Stirling. The target band has scale $\asymp R2^L$ and $O(V)$ pairs. The separation and parity arguments apply unchanged. Rounding $q$ within $O(1)$ again suffices for effectiveness.

For the upper bound group the paths by $j=m-k$ and by the unique integer $d$ with
$$
                  L-d-1\le S_j<L-d .
$$
Write $D_j=\sum_{i=0}^{j-1}2^{-S_i}$. For paths above the floor through $j$ we first claim the following count, uniform in $d,k$ and $w\ge0$,
$$
 \#\{x\text{ in group with } D_j\ge w,\ T^i x\ge R\ (i\le j)\}
       \le C V\,2^{\theta d} B^{-k/2}\exp(-c w).                  \tag{3}
$$
All constants may depend on $\delta$.

Indeed tilt the first $j$ parity bits from fair to independent Bernoulli $a=3^\theta/(1+3^\theta)$, with likelihood ratio $2^{\theta S_j}B^{-j}$. Under the tilted law, any specified unit interval for $S_j$ has probability $O((j+1)^{-1/2})$ by the binomial point bound. The tilted drift is $b>0$. For any $i$ the probability of $S_i<bi/2$ is $O(e^{-c_0 i})$ by the exponential moment bound, since $\mathbb E\,2^{-v(S_1-b/2)}<1$ for small $v>0$. On the floor paths $2^{S_i}\ge \tfrac12 e^{-m/(3R)}\ge1/3$. If $S_i\ge bi/2$ for all $i\ge n$ up to $j$, then
$$
                    D_j\le3n+\sum_{i\ge0}2^{-bi/2}.
$$
Thus for large $w$ the event in (3) requires a bad $i\ge\lfloor w/6\rfloor$. For $i\le j/2$ combine its exponential bound with the unit-interval bound on the independent remaining $j-i$ steps. For $i>j/2$ its exponential bound alone suffices, absorbing the factor $\sqrt{j+1}$ by reducing the exponential rate. Summation gives $O((j+1)^{-1/2}e^{-cw})$ under the tilted law. Here one only needs the implied prefix constraints on $S_i$, so no independence assumption on the unexposed launch bits is involved. Returning to fair bits and multiplying by $R$ proves (3) because $\sqrt{m/(j+1)} B^{-k}\ll B^{-k/2}$.

Sum (3) with $w=0$ for all $d<0$, and for $d\ge0$ with $k\ge C_1(d+1)$ for sufficiently large $C_1$. Both contributions are $O(V)$ by geometric series. For the remaining $d\ge0$, the paths with $D_j\ge C_2(d+1)$ also contribute $O(V)$ for sufficiently large $C_2$.

Finally at fixed $j,d$ there is at most one $q_j$, since $\lambda>1$. The exact affine identity is
$$
           2^{-S_j}T^jx=x+\frac13\sum_{0\le i<j,\ T^ix\ {\rm odd}}2^{-S_i}.
$$
Thus the remaining starts give at most $O(d+1)$ choices per target. All such targets satisfy $T^jx\le 3R2^{L-d}$ by the floor estimate. By the support bound and the $O(d+1)$ choices of $k$, this contributes at most
$$
 O\left(V\sum_{d\ge0}(d+1)^2 2^{-(1-\delta)d}\right)=O(V).
$$
This proves the refinement. The strict condition $b>u$ matters here because the summation used $B>1$.

## Ordinary Collatz corollary. Probability of a large rise before the first drop

There is a direct consequence for the unaltered map. For a uniform $x$ in $[R,2R)$, let
$$
 G_m(x)=\max\{T^j x/x: 0\le j\le m,\ T^ix\ge x\ \text{for }0\le i\le j\}.
$$
For any fixed $0<b<g$, independent of any edits, the two-sided estimates are
$$
 \Pr(G_m\ge R^b)\asymp_b
 \begin{cases}
       R^{-b} & 0<b\le u,\\
       m^{-1/2}R^{-I(b)} & u<b<g .
 \end{cases}
$$
The lower bound in the first range follows from the multiple-length witnesses in refinement A, with $s=b/u$. In the second range choose $\ell=m-6$, $q=\lceil(\ell+bm)/\lambda\rceil$ in (1)–(2). All these witnesses stay at least as high as their launches through the peak test and satisfy $S_\ell\ge bm$. For the first upper bound apply the martingale at $bm-O(m/R)$ to allow for the affine error. For the second, take $L=bm$ and $V=R B^m2^{-\theta L}m^{-1/2}$ in the proof of (3), which uses no sparsity assumption. A hit requires $S_j\ge L-O(m/R)$, so sum (3) with $w=0$ over $d\le0$ and all $k$. This is a finite-horizon estimate. It places no restriction on peaks attained after the first drop.

At the endpoint $b=g$ there is exactly one qualifying launch for large $m$, the all-odd word from $2R-1$. More generally, for every fixed integer $h\ge1$,
$$
 \#\{x\in[R,2R):G_m(x)\ge (3/2)^m/3^h\}
       =\binom{m}{h}+O_h(m^{h-1}).
$$
Indeed at date $j=m-k$ with $r$ even departures the multiplicative loss from the all-odd maximum is $(3/2)^k3^r$. The affine correction is at most $\exp(m/(3R))$ on these paths. Hence $k$ is bounded in terms of $h$, with $r\le h$ for $k=0$ and $r\le h-1$ for $k>0$ for large $m$. Counting prefixes and their $2^k$ possible completions gives the upper bound. Conversely, among words with exactly $h$ zeros, all except $O_h(m^{h-1})$ begin with at least $\lceil h/g\rceil$ ones. Their gain cannot fall below one even if all zeros come next, so they qualify at date $m$. The same loss argument handles $h=0$ exactly.
