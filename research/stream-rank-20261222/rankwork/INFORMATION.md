# A communication consequence for a finite Collatz bit

**PROPOSED, SOURCE-QUALIFIED.** This is a lower bound for a specific distributed input model. It does not prove hardness under reductions, circuit depth bounds or P-completeness. The information argument below is elementary. Its Collatz input is the weighted limit in [CENTRAL](CENTRAL.md) with its stated dependencies, together with the elementary cancellation estimate [SPARSE (6)](SPARSE.md).

## 1. Model and result

Take the ordinary four factors $U=(U_1,\ldots,U_4)$ of [the original note](../Collatz-Analytic-Rank.md) or the independent sparse factors of [SPARSE](SPARSE.md). Set $V=\prod U_i$, $L=\ln X$, $\nu=\ln2-\tfrac12\ln3$, $\sigma=\ln3/(2\nu^{3/2})$. Use the finite bit
$$
 M=[V\text{ reaches 1 within }\lfloor L/\nu+z\sigma\sqrt L\rfloor
             \text{ shortcut steps}],\qquad q=p\Phi(z),
$$
for fixed $z$, where $p$ is the ordinary hit density. Write $\tau$ for its first-hit time at 1, infinite on failure. The shortcut is $T(2n)=n,\ T(2n+1)=3n+2$ and $\Phi$ denotes the standard normal distribution function.

Use the number-on-forehead model, numbering factors and players from 1 in their listed order. Player $i$ sees every factor **except** $U_i$. They communicate on a public blackboard, with independent private random coins and independent public randomness $R$. There are no other shared secrets. Next speaker and termination are specified by the public history and $R$. A player can announce a final output bit on the blackboard. Include all public messages in the almost surely finite, binary protocol-tree transcript $\Pi$. Local computations and worst-case transcript length are unrestricted. Write $I$ for mutual information in natural units.

If $I(U;\Pi\mid R)=o(\ln X)$ then
$$
       \mathbb E\left|\Pr(M=1\mid R,\Pi)-q\right|=o(1).            \tag{1}
$$
In particular, beating the better constant guess by any fixed positive amount requires external information $\Omega(\log X)$, hence expected public communication $\Omega(\log X)$ bits. If the final output is private to one player it can be announced at an additional cost of at most one bit. At $z=0$ and assuming universal convergence, the limiting best constant success is $1/2$. More generally $0<q<1$ for every fixed $z$ using [ROOTS](ROOTS.md), with no assumption of a failure.

In particular exact prediction of this finite central bit requires order $\log X$ communication in this model, whether or not all starts converge.

The same argument applies to the eventual bit or the deadline $\lceil8\ln X\rceil$ with $q=p$ using [BIAS §2](BIAS.md) and [LATE](LATE.md). At that late deadline a low-information protocol recognizing a positive mass with vanishing false positives would imply convergence. The sufficient direction uses only the eventual upper bound on the finite bit.

## 2. From low information to an average of bounded products

Fix the public coins $r$ for the moment. For any finite transcript $\omega$,
$$
       P_r(\omega\mid u)=\prod_i g_{i,r,\omega}(u_{\ne i}),\qquad
                                0\le g_{i,r,\omega}\le1.              \tag{2}
$$
Indeed, with the proposed public history fixed, the private coins of player $i$ need only produce that player's particular messages along the history. These are independent events across players conditional on the inputs and public coins. Set $p_r(\omega)=\mathbb E_U P_r(\omega\mid U)$ and omit zero-probability transcripts. Write $\ell=P_r(\omega\mid u)/p_r(\omega)$.

For any public test $0\le a(r,\omega)\le1$ let $B(u)=\mathbb E[a(R,\Pi)\mid U=u]$. For $K>0$ use the continuous cap
$$
        h_K(t)=e^K e^{-|t-K|},\qquad h_K(-\infty)=0.
$$
It agrees with $e^t$ for $t\le K$ and lies between zero and $e^t$ everywhere. Define
$$
    \widetilde B(u)=\mathbb E_R\sum_\omega
         p_R(\omega)a(R,\omega)\, h_K(\ln\ell).
$$
Then $0\le\widetilde B\le B\le1$ and
$$
    \mathbb E(B-\widetilde B)
          \le\Pr_{\rm actual}(\ln\ell>K)
          \le\frac{I(U;\Pi\mid R)+1/e}{K}.                       \tag{3}
$$
The actual mean of $\ln\ell$ is the mutual information. Its negative part has mean at most $1/e$ because the actual law has density $\ell$ relative to the law drawing $U$ independently of $(R,\Pi)$, and $\ell(-\ln\ell)_+\le1/e$.

The cap has an economical Fourier representation
$$
         h_K(t)=\frac{e^K}{\pi}
              \int_{\mathbb R}\frac{\exp(i\xi(t-K))}{1+\xi^2}\,d\xi .
$$
This follows by Fourier inversion of $e^{-|t|}$, whose transform is $2/(1+\xi^2)$ by integration on the two half-lines. For each finite $t=\ln\ell$ the exponential is, up to a constant phase, the product $\prod_j g_{j,r,\omega}^{\,i\xi}$ by (2), where the exponent uses the imaginary unit. Set each factor to zero when its base is zero. This gives the right value zero for $\ell=0$ as well. The factors have modulus at most one and each omits its player's hidden input. Consequently, for every complex test $F$,
$$
   |\mathbb E_U \widetilde B(U) F(U)|\le e^K
          \sup_{|g_i|\le1}\left|\mathbb E_U F(U)\prod_i g_i(U_{\ne i})\right|.       \tag{4}
$$
The integral is absolutely convergent. The $p_r(\omega)$ sum to one, so this bound has no factor depending on the number of transcripts. This is the reason for capping the likelihood in its logarithmic variable.

## 3. Apply the weighted limit

Take $K=\sqrt{(I(U;\Pi\mid R)+1)\ln X}$, so that $K=o(\ln X)$ under the hypothesis. Apply (4) to the linear oscillatory tests of [SPARSE (6)](SPARSE.md). The factor $e^K=X^{o(1)}$ preserves their power saving. The nonnegative weight
$$
        w(v)=X\,\mathbb E[\widetilde B(U)[V=v]]
$$
is bounded by the unrestricted product weight and inherits its interval and binary tests. Thus [CENTRAL (1)](CENTRAL.md) gives $\mathbb E\widetilde B(U)(M-q)=o(1)$. Equation (3) allows replacement by $B$. Equivalently
$$
                  \mathbb E[a(R,\Pi)(M-q)]=o(1).
$$
Take $a$ to be the indicator of the event that the conditional probability of a hit exceeds $q$, and then the complementary indicator. This proves (1). The mutual information lower bound for fixed advantage follows by subsequence contradiction. The entropy of a binary protocol-tree transcript conditional on the public coins is at most its expected bit length times $\ln 2$, by the prefix code inequality. It bounds the external information from above.

One also gets the lower bound on the sum of individual information costs. By independence of the inputs and the chain rule,
$$
       I(U;\Pi\mid R)\le\sum_i I(U_i;\Pi\mid R,U_{\ne i}).
$$
Indeed adding the later coordinates to the observations for term $i$ increases information and those coordinates alone convey nothing about $U_i$ given the earlier ones and $R$. Giving a player their independent private coins can only increase their corresponding information about the hidden factor.

The lower bound is of the right order in this model. One player can announce a single factor to the player missing it, who then knows the full input and can compute the bit locally. This uses $O(\log X)$ bits.

## 4. Choosing a deadline after the communication

Write $Y=(\tau(V)-L/\nu)/(\sigma\sqrt L)$, with value $+\infty$ at failure. For a sequence of protocols of external information $o(\log X)$ we have the stronger conclusion
$$
    \mathbb E\sup_{z\in\mathbb R}
       \left|\Pr(Y\le z\mid R,\Pi)-p\Phi(z)\right|=o(1).
$$
Indeed, choose finitely many fixed thresholds with successive increments of $p\Phi$ at most $\eta$, including in both tails. Between thresholds use monotonicity and (1) at each endpoint. Use zero for the lower endpoint at $-\infty$ and the conditional **eventual hit** probability for the limit at the upper end. The latter differs from $p$ in mean by $o(1)$ by the eventual version of (1). The supremum is bounded by $\eta$ plus the sum of the finitely many endpoint errors. Take $X$ large and then $\eta$ small.

Thus a deadline $z$ chosen from the public transcript and coins still has conditional success probability $p\Phi(z)$ up to vanishing mean absolute error. This controls cumulative probabilities. It is not a total variation approximation to a continuous clock law.

## 5. A consequence for streams of factors

Suppose an algorithm receives the binary factors as contiguous blocks in order and makes $t$ left-to-right passes with at most $s$ bits of persistent state, including any control information needed when resuming the computation. Assume public or independently generated fresh randomness. Player 2 can simulate the first block and player 1 the remaining blocks, passing the state at the boundary and again on each reset. The transcript uses at most $2ts+1$ bits including the answer. Thus $ts=\Omega(\log X)$ is necessary for fixed advantage on these inputs.

This concerns the stream **of factors**. It does not establish the same lower bound when the stream contains the binary digits of $V$ itself. There is a precise obstruction to extending this proof simply by building $V$ out of separate blocks readable by the players. If $V=\sum_i b_i(U_{\ne i})$, then, with $e(t)=\exp(2\pi i t)$, $e(-\beta V)$ itself is a product of bounded functions missing coordinates. Taking those factors in [SPARSE (6)](SPARSE.md) would leave the entire mass of the tested interval. Some interval of length $H_*$ has mass at least a constant times $H_*/X$ by covering the range $XI$. This contradicts the power saving required there. Disjoint blocks of the output digits, each locally computable by one player, give just such a sum after inserting their place values.
