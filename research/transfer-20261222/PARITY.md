# Predicting the parity after the input length with XOR gates

**PROPOSED.** Let $T(2u)=u,\ T(2u+1)=3u+2$ and $F_n(x)=(-1)^{T^n x}$. The input is uniform among **positive n-bit integers**. Bit zero is least significant. We distinguish the two results below because their dependencies are different.

* **Linear band, source-qualified.** Assume the full-period two-toggle conclusion of [#248, Terminal (5)][T]. Take $Y=\{i:0.80n\le i\le0.95n\}$ and $m=|Y|$.
* **Logarithmic band, direct proof.** Put $m=\lfloor(\log_2 n)/3\rfloor$, $Y=\{n-1-m,\ldots,n-2\}$, the highest m free bits. This uses no proposed Collatz asymptotics. The analytic ingredients are [List](LIST.md) and the digit rank argument below.

In **either** band, after seeing every bit outside Y, a predictor may ask adaptive questions which are arbitrary polynomials modulo two of degree at most $d\ge1$ in the hidden bits. If
$$
                   d=o(m^{1/4}),\qquad
                   q=o(m/d^2),                                     \tag{1}
$$
then any predictor using q questions in expectation has success at most $1/2+o(1)$. There is no restriction on preprocessing or the selection of questions. In particular for fixed d, constant advantage costs $\Omega(m)$ questions. This includes dense XORs and arbitrary quadratic forms.

In the first case a consequence is that even **nonuniform polynomial-size constant-depth AND/OR/NOT/XOR circuits** have vanishing advantage for this parity prediction. The same argument in the second case rules out sizes polynomial in m, with unlimited preprocessing on the other bits. No analogous conclusion about polynomial size in n follows from that smaller band. These are average-case lower bounds in restricted models. They do not establish P-hardness, and prediction at the deadline is distinct from descent.

## 1. A different angle for every bit

Write $e(t)=\exp(2\pi it)$, $\|t\|$ for distance to an integer and D for the least power of two strictly larger than d. A consequence of [Anthropic 207, digit][A] and its [wave argument][W] is
$$
 \left|\mathbb E_{u\in\{0,1\}^m}(-1)^{P(u)}
                  e\left(\sum_j t_j u_j\right)\right|
 \ \le\ \prod_j\cos(\pi\|Dt_j\|/D)
 \ \le\ \exp\left(-\frac{1}{2D^2}\sum_j\sin^2(\pi Dt_j)\right).       \tag{2}
$$
The theorem there displays equal angles. Here is the justification with unequal angles. We include the rank step for clarity, using the classical Wilson formula for binary inclusion matrices as stated and referenced in [207][A].

Write $\sigma_D$ for the elementary symmetric polynomial of degree D. Multiplication by $\sigma_D+P$ on the Boolean function space over $\mathbb F_2$ has rank equal to the number of ones, by using the basis of point masses. In the monomial basis its blocks raising degree by exactly D are the inclusion matrices from j-sets to $(j+D)$-sets. Blocks raising degree by more vanish, so invertible minors on that edge combine by triangularity. For $j\le b=\lfloor(m-D)/2\rfloor$ the rank of such a block by Wilson is
$$
       \sum_{0\le i\le j,\ \binom{j+D-i}D\text{ odd}}
                      \left(\binom mi-\binom m{i-1}\right).
$$
The condition is $(j-i)\bmod 2D<D$. Summing first over fixed $t=j-i$ telescopes to $\binom m{b-t}$ for each such $t\ge0$. Complement and transpose the remaining blocks to get $\binom m{b+D+1+t}$ for the same t, with out-of-range terms zero. The result counts alternate stripes of D weights, avoiding the central stripe $b+1,\dots,b+D$. The same lower bound applies to zeros by changing P by one. The absolute bias is thus at most the expected alternating stripe sign with positive central stripe. Only D odd Fourier modes modulo $2D$ occur, each with coefficient of modulus at most one. Each mode contributes at most $\cos^m(\pi/(2D))$ by independence. For $m<D$ one may instead use the trivial bound one, which is at most $D\cos^m(\pi/(2D))$.

For odd integers $c_j$, the D-bit of $L=\sum c_ju_j$ equals $\sigma_D$ plus a lower degree polynomial. Reduce the coefficients modulo $2D$ and extract the coefficient of $z^D$ from $\prod_j(1+u_j((1+z)^{c_j}-1))$ in characteristic two. The lower bits have degrees at most their place values. Expanding the function of those lower bits in $e(L/(2D))$ in Walsh signs costs at most D, each exponent of degree at most $D-1$. Thus for odd-grid angles $c_j/(2D)$ the left side of (2) is bounded by $D^2\cos^m(\pi/(2D))$.

For general $t_j=b_j/D+\delta_j$, $|\delta_j|\le1/(2D)$, interpolate the two phases with angles $(2b_j\pm1)/(2D)$ on the two points $u_j-1/2=\pm1/2$. The coefficients sum in absolute value to $\cos(\pi\delta_j)/\cos(\pi/(2D))$. Indeed the coefficients for the residual angle are nonnegative with this sum and difference $\sin(\pi\delta_j)/\sin(\pi/(2D))$. Restoring the centers only changes phases of coefficients. Multiply over j. Apply the resulting bound to k disjoint copies with their polynomials added modulo two and take kth roots as $k\to\infty$ to remove $D^2$. The last inequality of (2) uses $\cos u\le e^{-u^2/2}$ on $[0,\pi/2]$ and $|\sin v|\le|v|$.

## 2. Reducing the question to a cyclic list

On a full period of $n+1$ bits the ordinary slice fixes the highest two bits to 0,1. We can multiply a predictor sign by the indicator of this slice and multiply correlations by four. Let $M=2^{n+1}$. Define the cost of a frequency k by
$$
              L_Y(k)=\sum_{j\in Y}\sin^2(\pi 2^j k/M).
$$
As Y is consecutive, $L_Y(Dk)\ge L_Y(k)-\log_2D$. For a binary decision tree of depth q, condition on all outside digits. Each leaf indicator expands into polynomial signs of degree at most d, with sum of absolute coefficients at most one. By (2) the correlation with a cyclic character of cost at least $m/16$ is at most
$$
                   2^q \exp(-c m/d^2)                              \tag{3}
$$
for some absolute $c>0$ and large m, uniformly in the outside bits. Conditioning also handles the slice. The same reasoning applies to a residual cyclic group on the last $m+2$ bits after fixing the lower ones.

The list of [List](LIST.md) for length $l$ costs $\exp(C\sqrt l/\epsilon)$ terms for squared error $\epsilon$. Its coefficient 1-norm is at most the square root of that size. In both applications $l=O(m)$, so for fixed $\epsilon>0$, (1) makes the list cost negligible against (3). Errors in the sign itself are charged by Cauchy–Schwarz **once**, before expanding the tree. We still have to remove the low-cost frequencies. The two ways to do this are the main distinction between the claims.

## 3. Linear band assuming a two-toggle estimate

Use [Terminal (5)][T] only through the consequence
$$
             \|\Pi_{<m/4}F_n\|_2=o(1),                              \tag{4}
$$
where the projection is in Walsh degree on Y, on the full period. Indeed, under the squared Walsh law of $F_n$ let W be the number of selected bits in Y. The mean square of $1-2W/m$ equals $1/m$ plus $2/m^2$ times the sum of the sign autocorrelations under two distinct toggles in Y. This tends to zero by the input. We have not independently established that input, including its arithmetic dependencies.

Use $l=n$. Let G be the cyclic projection of $F_n$ to just the listed frequencies of cost below $m/16$. A single character has independent Walsh inclusions on Y with probabilities $\sin^2(\pi 2^jk/M)$, by expanding each bit separately. For the low-cost characters the squared Walsh norm at levels $\ge m/4$ is exponentially small by testing $2^W$. The list has subexponential size, so $\|\Pi_{\ge m/4}G\|_2=o(1)$. It follows that
$$
 \|G\|_2^2=\langle F_n,G\rangle
     \le \|\Pi_{<m/4}F_n\|_2\,\|G\|_2+\|\Pi_{\ge m/4}G\|_2=o(1).
$$
Remove G, use (3) on the rest, and finally send $\epsilon$ to zero.

## 4. Logarithmic band by binomial randomization

Let $p=n-m-1$ and write $x=a+2^p y$ with $0\le a<2^p$. Given a, the sign on all $m+2$ remaining bits y equals
$$
              f_{m+1,1}(T^p a+3^{Q_p(a)} y)
$$
in the notation of List, where the second index denotes the constant phase vector. The distribution of $Q_p(a)$ is binomial $(p,1/2)$ since the parity map is triangular. The residual modulus is $R=2^{m+2}$. Use $l=m+1$. A list for this residual sign before the substitution is independent of a. Its frequencies k are odd. Translation does not affect coefficient magnitudes and the new frequencies are $3^{Q_p(a)} k\bmod R$.

For any odd k, the probability that the new frequency falls in a set S is at most
$$
                    4|S|/R + O(R/\sqrt p).
$$
Indeed the order of three modulo R is $R/4$ by repeated squaring, and the binomial distribution modulo that period differs from uniform in total variation by $O(R/\sqrt p)$. For the latter claim, add an independent uniform shift below the period. A shift by one costs at most the peak binomial mass $O(p^{-1/2})$ by unimodality. Here $R/\sqrt p=o(1)$.

For uniform k modulo R the cost on the m low positions of y is below $m/16$ with exponentially small probability. In each of $\lfloor m/2\rfloor$ disjoint pairs of leading fractional bits of $2^j k/R$ (take even j), differing bits give at least $1/2$ to the sum. The mismatch count is binomial with success probability one half. Apply a binomial tail bound. Thus for **each** original frequency the chance of low cost after multiplication tends uniformly to zero. Weight by squared Fourier mass, summing to one. The omitted low-cost part has mean square $o(1)$ over a and y, even though the outside bits can select the predictor. No union bound over possible predictors is involved. Apply (3) and let $\epsilon$ decrease as before.

## 5. Circuit and query consequences

Truncate an expected $o(m/d^2)$ budget at a larger but still $o(m/d^2)$ cap by Markov. Conditioning handles private random coins. This gives (1). For a depth-h size-S circuit replace each OR by the OR of t random binary linear combinations of its inputs, independently chosen. At a nonzero fixed input the failure probability is $2^{-t}$. The new OR is exactly a degree-t polynomial over $\mathbb F_2$. Use De Morgan for AND and keep NOT and XOR exactly. For each input a union bound on errors evaluated at the true gate values costs $S2^{-t}$, and the resulting polynomial has degree at most $t^h$. Take $t=\lceil\log_2(Sm)\rceil$. If $\log S=o(m^{1/(4h)})$ with fixed $h\ge1$ we get vanishing advantage by (1), using just one question. This also works if all outside digits select the circuit. The size lower bound for fixed advantage is $\exp(\Omega_h(m^{1/(4h)}))$ by subsequences, with constants also depending on the advantage.

**Open.** Remove (4) at linear scale in the direct argument, or beat the $1/4$ exponent. The latter is where the $\sqrt m$ list description cost and the $m/d^2$ exponent meet. This is a limitation of this proof. A lower bound against these circuits is not a simulation of arbitrary polynomial-time computations.

[A]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/tex/digit.tex
[W]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/tex/waves.tex
[T]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/prediction/TERMINAL.md
