# Concentration and entropy at the first entrance below a threshold

**PROPOSED written theorem, conditional on the cited record and translated-interval estimates.** The question here is how much a sparse set of small integers can change the answer at a much larger scale. The arguments use ordinary positive starts, with no independent random parities after inspecting the launch.

Use $T(x)=(3^b x+b)/2$, $b=x\bmod 2$. Write $Q_i$ for the first $i$ odd departures. For an integer $M\ge2$ define
$$
 t_M(x)=\min\{i\ge0:T^ix\le M\},\qquad
 Y_M(x)=T^{t_M(x)}x,
$$
using a separate outcome $\infty$ if there is no entrance. When $x>M$ any finite answer lies in $J_M=(M/2,M]$ since the last step must halve. We also consider the map $U(x)=(3x+1)/2^{v_2(3x+1)}$ on odds and its first landing at most $M$, including the initial date.

## 1. Results

Take $\eta=.08873$, $b_*=2-\eta$, and use natural logarithms unless a base is specified. Let $\mu$ be any of the following probability laws.

* The law of $Y_M$ for a uniform positive integer at most $X$, $X\ge M$.
* Its law for a uniform integer in $(X/4,X]$, or a uniform **odd** integer there, $X\ge4M$.
* The analogous odd-map law on the odd sources of the preceding item.
* The limits at fixed $M$ as $X\to\infty$, whose existence follows below.

For any $A\subset[1,M]$ of integer labels, set $\delta=|A|/M$. Then, with the first term taken as zero at $\delta=0$,
$$
 \boxed{\quad \mu(A)+\mu(\{\infty\})
    \ll \delta \log^{b_*}(e/\delta)+M^{-\eta}.\quad}                 \tag{1}
$$
This treats the whole set at once. In particular the Shannon entropy is $\log M-O(1)$ and the same is true for Rényi entropy of each fixed order $1<p\le 1/(1-\eta)$. The [limiting profile](PROFILE.md) gives an actual limit for the entropy deficit as both $M$ and $X/M$ grow. The limit statement there for powers uses strict inequality in the upper endpoint.

For comparison, [Weaver 102, Theorem 1](https://rstation.ai/problems/collatz/papers/102) gives an odd-map estimate with $\exp(O(\sqrt{\log M}))$ multiplying the set term and a power saving below $.053$ in the remaining term, giving a Shannon deficit $O(\sqrt{\log M})$. [Weaver 12, Theorem 15](https://rstation.ai/problems/collatz/papers/12) supplies a logarithmic obstruction to a flat atom estimate in that setting. Here (1) has an exceptional mass term even for one atom. Our proof uses different, proposed inputs and its constants are ineffective.

**What this does for convergence.** Let $p$ be the natural density of positive starts never reaching one. Write $A_M=\{y\in J_M:y\text{ never reaches one}\}$. In the limiting law on the shortcut,
$$
          p=\mu(A_M)+\mu(\{\infty\}).
$$
Thus (1) gives a uniform restriction on how failures could be distributed, even before the empirical mean in this particular interval is close to its limit. For instance, if $p>0$ and $M\ge C p^{-1/\eta}$ then $|A_M|/M\gg p/\log^{b_*}(e/p)$, for a sufficiently large absolute $C$. This follows by inverting (1), since substituting a sufficiently small constant times that lower bound would make the right side less than $p$. The exponent in the error term alone does not force $p=0$. See [the record flow and a one-bit calculation](FLOW.md) for the distinction between first entrances and eventual components.

## 2. Inputs and the cut before the final halving

Fix $1/2<\beta<\alpha=\log_3 2$ sufficiently close to $\alpha$. Use a score $D_i=\beta i-Q_i$ and put $\gamma=1-\beta\log_2 3>0$. The following are the exact inputs for the finite bound.

1. [PR 237, Floor §1, (3)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md) with its [Gaps certificate](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/GAPS.md). In any interval of $2^k$ positive integers the number having $Q_i\ge\beta i$ for every $i\le170k$ is $O(2^{(1-\eta)k})$. Choose $\beta$ so $170\gamma<10^{-7}$, which suffices for the slack in Gaps.
2. [Floor §2, (4)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md) with its analytic input on translated intervals. For each $z$ put
$$
   A_z^\beta=\{x:T^t x=z,\ D_t(x)>D_i(x)\text{ for every }0\le i<t
                       \text{ at some }t\ge0\}.
$$
The count of such starts at most $X$ is $O(X/z)$. The same input gives the minimum estimate $\Pr(t_M=\infty)\ll M^{-\eta}$ in the first sampling law by Floor (1).

One may instead take any $0<\eta<1-H_2(\alpha)$, where $H_2$ is binary entropy. Replace $170$ by $1$, choose $\beta$ with $1-H_2(\beta)>\eta$ and $\gamma$ sufficiently small, and use the binary parity bijection and binomial tail for input 1. Input 2 still requires the fixed record-cone argument. With either choice the proof below applies unchanged, using the chosen horizon coefficient $C_0=170$ or $1$.

For $x>M$ with $t_M(x)<\infty$, put $v=T^{t_M(x)-1}x=2Y_M(x)$. Cut the path at the **first maximum** of $D_i$ over $0\le i\le t_M(x)-1$, giving a vertex $z>M$ and a remaining word of length $j=t_M(z)-1$ to $v$. Then $x\in A_z^\beta$ and
$$
              Q_i(z)\ge\beta i\qquad(1\le i\le j).                \tag{2}
$$
In particular $j$ is determined by $z$ and the threshold. We keep the whole segment above $M$ until $v$, even if the path went much higher in between.

Conversely for all sufficiently large $M$, every member of $A_z^\beta$ gives that very cut whenever $z>M$ has such a remaining word. Indeed the defining prefix for $A_z^\beta$ has all nonempty suffix multipliers at most $2^{-\gamma l}$ at suffix length $l$. The additive term on each suffix is at most $C_\beta=1/(2(1-2^{-\gamma}))$ by the affine formula. Every preceding state is at least $2^{\gamma l}(z-C_\beta)>z$ for large $z$. Thus the prefix never crossed the threshold and its end is the first maximum by (2). This also gives uniqueness of the strict prefix ending at $z$. For the finite upper bound only the forward implication is needed. Bounded $M$ can be absorbed into the constants.

## 3. Multiplicity at a short distance from the cutoff

At fixed $v\in(M,2M]$, $j\ge0$ and $q=Q_j(z)$ put
$$
                a=3^q2^{-j},\qquad R=1/a,\qquad v=az+B .
$$
Every suffix multiplier of the word from $z$ to $v$ is **less than two** by positivity and $T^i z>M$ for $0\le i\le j$. This includes the empty suffix. Consequently $0\le B\le j$, since each odd step adds one half times the subsequent suffix multiplier. Thus all candidates lie in
$$
                         R(v-j)\le z\le Rv.                       \tag{3}
$$
Here $1/2<R\le2^{\gamma j}$ by (2). Take $k=\lceil\log_2(2+(j+1)R)\rceil$. The interval fits in $2^k$ consecutive positive integers after intersecting with positive arguments. Crucially $C_0 k\le j$ for all sufficiently large $j$, since $k\le\gamma j+O(\log(j+2))$. Hence the translated bound in §2 also applies on **this short interval**, regardless of its location. With bounded $j$ absorbed, the number of possible $z$ is
$$
                        O(((j+1)R)^{1-\eta}).
$$
For $j\le M/2$ every such $z$ is at least $RM/2$. Summing the resulting $1/z$ bounds over $q$ gives
$$
 \sum_{z\text{ at }v,j}\frac1z\ll \frac{(j+1)^{1-\eta}}M
          \sum_{q:R>1/2}R^{-\eta}
     \ll \frac{(j+1)^{1-\eta}}M .                                 \tag{4}
$$
The last sum is geometric with ratio $3^{-\eta}$ when read backwards. This is where the width estimate in (3) and a **translated** barrier count improve the power of the logarithm.

## 4. One long-tail cost across every endpoint

For $L\ge1$ sum $1/z$ over the eligible $z$ with $j\ge L$, choosing **all** possible endpoints. This sum is
$$
                   O(e^{-c L}+M^{-\eta})                          \tag{5}
$$
with $c>0$. To see it, use octaves $2^k\le z<2^{k+1}$. If $j\ge C_0 k$, use the translated bound directly and sum $O(2^{-\eta k})$. Each $z$ counts once because the endpoint and $j$ are fixed by the first entrance. Otherwise $L\le j<C_0 k$, and the bound $z\le2M\,2^{\gamma j}$ forces
$$
             j\ge H_k=\max\left(L,\left\lceil
                             (k-\log_2(2M))/\gamma\right\rceil\right).
$$
Apply the parity bijection for the first $\min(k,H_k)$ steps and use the binomial tail at $\beta>1/2$. As $H_k\le j<C_0 k$, the reciprocal cost on the octave is $O(e^{-c_1 H_k})$. There are $O(1+\gamma L)$ octaves with $H_k=L$, and the rest form a geometric tail. This proves (5) after reducing $c$.

By the cone count, (4) through $j<L$ and (5) give
$$
      \Pr(Y_M\in A,\ x>M)
                   \ll \delta L^{2-\eta}+e^{-c L}+M^{-\eta}
$$
for $1\le L\le M/2$ in the first sampling law. For $\delta>0$ take $L=\lceil c^{-1}\log(e/\delta)\rceil$, adjusting the fixed constants if necessary. This is $O(\log M)$ for nonempty $A$. Starts already at most $M$ cost at most $|A|/X$. The missing outcome has the stated bound by Floor. Conditioning on either indicated interval or the odd starts in it costs at most an absolute factor. For odd starts above $M$ the odd-map answer equals the odd part of $Y_M$, with unchanged missing outcome. Taking odd parts bijects $J_M$ with the odd integers at most $M$, since each such odd integer has a unique power-of-two multiple in $J_M$. This proves (1) for the finite laws.

## 5. Entropy and limiting laws

In decreasing order, the atom masses $p_i$ including the missing outcome obey
$$
 p_i\ll M^{-1}\log^{b_*}(eM/i)+M^{-\eta}/i\qquad(1\le i\le M+1).
$$
Indeed apply (1) to the $i$ largest atoms, increasing the constant near $i=M$ where $u\log^{b_*}(e/u)$ need not be increasing. For fixed $p>1$ this yields
$$
                 M^{p-1}\sum_i p_i^p\ll_p 1+M^{p-1-\eta p}.         \tag{6}
$$
This proves the Rényi bound and hence the Shannon bound by monotonicity of the entropies, or by Jensen's inequality.

To take the limits at fixed sufficiently large $M$, instead use $\beta_0=22/35$. [PR 231, Record cones (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) supplies the density $u(z)=\lambda_z/(\nu z)$ of $A_z^{\beta_0}$, the bound $O(X/z)$ and $\lambda_z\asymp1$ on units modulo three, zero on multiples of three. Here $\nu=\log 2-\tfrac12\log3$. The convergence is uniform as $X/z\to\infty$. For this slope one can use the elementary $C_0=1$ tail estimate in (5) with any $0<\eta_0<1-H_2(\beta_0)$. The octaves with $j\ge k$ contribute a summable $O(2^{-\eta_0 k})$ and the total tail as $z\to\infty$ is summable too. Thus the disjoint cut in §2 and dominated convergence give
$$
 \boxed{\displaystyle e_M(y)=\lim_{X\to\infty}\Pr(Y_M=y)
          =\sum_{z>M:\ (2),\ t_M(z)<\infty,\ Y_M(z)=y} u(z)}
                        \qquad (y\in J_M).                        \tag{7}
$$
The score in (2) is now taken at $\beta_0$ and $j=t_M(z)-1$. Even the single term $z=2y$ shows $e_M(y)\gg1/M$ if $3\nmid y$. The missing mass is determined by subtraction. If $M$ is smaller, first land at any sufficiently large fixed threshold and apply the deterministic remaining rule. For odd input intervals, remove even starts by subtracting the corresponding counts at half the scale, since $Y_M(2x)=Y_M(x)$ when $2x>M$. Thus all natural limits used above exist. In particular $p=\Pr(Y_1=\infty)$ is well-defined. Bounds (1) and (6) pass unchanged to the limits.

For a guide to the inverse prediction results see the [overview](README.md). The comparison of the **whole** first-entrance law with a finite computation from ternary residues is given in [Profile](PROFILE.md). All finite and limiting conclusions above assume the stated analytic inputs. The proof does not verify them formally.
