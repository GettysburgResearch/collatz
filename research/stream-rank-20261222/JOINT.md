# Both original decisions on the same family of random odd products

**PROPOSED.** This gives an elementary communication result at the actual binary-length deadlines, using the product idea of [DYADIC](rankwork/DYADIC.md). There is no asymptotic Collatz input. The main two differences are the incomplete interval for the parity test and an odd prefix which puts the first descent near its critical date. The representation by **two input factors** is essential in this statement. The contiguous-digit result in [BLOCKS](BLOCKS.md) uses another law.

Use $T(2u)=u,\ T(2u+1)=3u+2$, $b_i=T^i\bmod2$ and $Q_j=\sum_{i<j}b_i$. Put $\nu=\ln 2-\tfrac12\ln 3$, $a=\ln(3/2)$. For any sufficiently large $n$ choose
$$
 r=\operatorname{round}\left(\frac{\nu(n-1)}{a+\nu}\right),\qquad t=n-1-r .
$$
Thus $ar-\nu t=O(1)$ and $r,t$ are both of order $n$. Let $U,V$ be independent uniform odd residues modulo $2^t$ and let $z$ be the least nonnegative residue of $UV$ there. Make the ordinary positive launch
$$
              X=2^r(2^t+z)-1 .
$$
It has exactly $n$ bits. Write $F=b_n(X)$ and $G=[\exists 1\le i\le n:T^i(X)<X]$.

**Claim.** The pair $(F,G)$ tends to the uniform law on two bits. More strongly, after any public blackboard protocol on $U,V$ with independent private coins and public coins $R$, let $\Pi$ be the transcript including the answer. If $I(U,V;\Pi\mid R)=o(n)$ then
$$
  \mathbb E\big\|\mathcal L((F,G)\mid R,\Pi)-{\rm Unif}(\{0,1\}^2)\big\|_{\rm TV}=o(1).
$$
Consequently fixed advantage on either bit, or on their XOR, requires $\Omega(n)$ external information. A Boolean predictor table on $(U,V)$ with fixed advantage on any of the three tests must have $\mathbb F_2$ matrix rank $\Omega(n)$. This is an input distribution and an average-case claim about the factors. The raw integer $X$ itself is given by a very simple circuit from them.

## 1. Move the descent to a count threshold

The first $r$ steps are odd and increasing and lead to $Y=3^r(2^t+z)-1$. The first $t$ parities of $Y$ are a zero and $t-1$ independent fair bits by bijectivity, since $Y$ is uniform on even residues modulo $2^t$. For $0\le j\le t$ the log of the multiplier through $r+j$ steps is
$$
       L_j=ar-\nu j+(\ln3)(Q_j(Y)-j/2).
$$
Up to time $n$ the height divided by $X$ exceeds or equals its multiplier and differs from it by at most $(3/2)^n/X=o(1)$. Also $L_t-\min_{0\le j\le t} L_j$ is tight. Indeed it is the maximum of reversed suffix sums of independent bounded increments of negative mean with one additional deterministic negative increment. An exponential moment at a sufficiently small positive parameter is below one, so summing the geometric tail over all suffix lengths bounds the probability of exceeding $K$ by $O(\exp(-cK))$. The one remaining step changes the log multiplier by at most $\ln 2$.

It follows by binomial anti-concentration that
$$
     G=G_*:=[Q_t(Y)<t/2]\qquad\text{except with probability }o(1).
$$
For example take $K=t^{1/4}$. Outside the reverse-maximum exception, if $L_t>K+\ln2$ all multipliers through the deadline exceed one after the initial run. If $L_t<-K$ there is a drop by $r+t$. The intermediate band has probability $O((K+1)/\sqrt t)$. We have $\mathbb E(-1)^{G_*}=o(1)$. The parity test is exactly $F=b_{t+1}(Y)$. It includes an additional departure relative to a full residue word, so treating all arguments as uniform modulo $2^{t+2}$ would give the wrong model.

## 2. All three signs have small high-conductor coefficients

On the odd group $\mathcal G=(\mathbb Z/2^t)^\times$ let
$$
          f(z)=(-1)^{\alpha F+\beta G_*},\qquad
          (\alpha,\beta)\in\{(1,0),(0,1),(1,1)\}.
$$
For a multiplicative character $\chi$ of conductor $2^s$, $2\le s\le t$, we claim
$$
                |\mathbb E_z \chi(z)f(z)|
                    \ll (1+t)^2\, 2^{-s/4}.                         \tag{1}
$$
Set $k=\lceil s/2\rceil$, $m=t-k$, $J=2^{m+2}$. Write $z=u+2^k v$ with $u$ odd below $2^k$ and $v$ uniform in $[0,2^m)$. Since $2k\ge s$, for some odd $c$,
$$
          \chi(z)=\chi(u)e(cu^{-1}v/2^{s-k}),\qquad e(x)=\exp(2\pi i x).
$$
This is the principal-unit calculation in [DYADIC §2](rankwork/DYADIC.md). Let $Y_u=3^r(2^t+u)-1$, $q=Q_k(Y_u)$ and $y_u=T^k Y_u$. The affine lift gives
$$
       f(z)=D_q(y_u+3^{q+r}v),\qquad
       D_q(y)=(-1)^{\alpha b_{m+1}(y)+\beta[\,q+Q_m(y)<t/2\,]} .
$$
Here $D_q$ is a well-defined function on all residues modulo $J$. Only $q$ specifies which test to apply, despite the entire previous trajectory. With additive Fourier normalization by the uniform measure, $\sum_l|\widehat D_q(l)|^2=1$.

For a residue $j$ modulo $J$ write
$$
  K(j)=\left|2^{-m}\sum_{v<2^m}e(jv/J)\right|
       \le\min(1,2/|j|_J)
$$
using least absolute residue and taking $K(0)=1$. Its sum is $O(1+t)$. On expanding $D_q$ into Fourier modes and changing the frequency variable, the absolute value of the conditional average at $u$ is bounded by
$$
 \sum_{j\bmod J} K(j)
       \left|\widehat D_q\!\left(3^{-q-r}(j-2^{m+2-s+k}cu^{-1})\right)\right|.   \tag{2}
$$
For each $j$ and fixed $q$, a specified argument of the coefficient forces $u\bmod 2^{s-k}$, so has probability at most $2^{1-(s-k)}$ before conditioning on $q$. Cauchy–Schwarz over $u$ and Parseval for each of the at most $k+1$ values of $q$ therefore bound its average absolute coefficient by $\sqrt{(k+1)2^{1-(s-k)}}$. Summing against $K$ proves (1). The incomplete interval costs a logarithmic factor.

## 3. Low conductors and the additional parity bit

For fixed $0<\delta<1/4$ put $d=\lfloor\delta t\rfloor$ and $f_0(z)=\mathbb E[f\mid z\bmod 2^d]$. We claim
$$
                 \mathbb E|f_0|\ll\sqrt\delta+o(1).                 \tag{3}
$$
When $\alpha=0$, the first $d$ departure bits of $Y$ are fixed and the remaining $t-d$ are fair. Moving the binomial threshold by $Q_d-d/2$ changes the conditional mean sign from zero by at most $O((1+|Q_d-d/2|)/\sqrt{t-d})$. Its expectation gives (3).

For $\alpha=1$ repeat the decomposition of §2 with $k=\lfloor t/2\rfloor$, $m=t-k$, $J=2^{m+2}$, this time without a character. The function $D_q$ changes sign under $y\mapsto y+J/2$, so its Fourier transform is supported on odd indices. Equation (2) now concerns only odd $j$ and the coefficient argument is $3^{-q-r}j$. As $0\le q\le k$ varies, these indices are distinct, since the order of three modulo $J$ is $2^m$ for large $m$.

We need a bound even though the count test may vary with $q$. In fact
$$
           \sum_{l\bmod J}\max_q|\widehat D_q(l)|^2
                         \ll (1+\log(t+1))^2 .                      \tag{4}
$$
For $\beta=0$ this is Parseval. Otherwise set $A_h(y)=(-1)^{b_{m+1}(y)}[Q_m(y)=h]$ for $0\le h\le m$. These functions have disjoint supports and total squared norm one. Each $D_q$ is their full sum minus twice an initial partial sum. Pad the list to a power of two. Any initial segment is a disjoint union of $O(1+\log(t+1))$ dyadic ranges. At each frequency, Cauchy–Schwarz bounds the squared maximum partial sum by that factor times the sum of squared Fourier coefficients over **all** dyadic range sums. Summing in the frequency variable, each dyadic level contributes exactly one by Parseval and disjointness. This proves (4).

Conditional on $z\bmod2^d$, $q$ is a fixed contribution plus a binomial with $k-d$ fair trials. Each value has probability $O(t^{-1/2})$ uniformly. For each odd $j$, Cauchy–Schwarz over $q$, distinctness and (4) now bound the averaged coefficient in (2) by $O(t^{-1/4}(1+\log(t+1)))$. For this step we need a sharper summation over $K$ than its $O(t)$ bound. By Parseval for the interval, or the displayed pointwise bound on $K$,
$$
            \sum_{|j|_J>T}K(j)^2\ll 1/T .
$$
For every fixed $u$ the coefficient vector in (2) has norm one since multiplication by the odd slope permutes frequencies. Thus the tail costs $O(T^{-1/2})$ uniformly. For $|j|_J\le T$ the sum of $K$ is $O(1+\log T)$. Taking $T=t$ gives $o(1)$ uniformly in the first $d$ digits. This proves (3).

## 4. Apply to the product and to protocols

Conditional expectation on $z\bmod2^d$ is averaging over cosets of the kernel of reduction. Hence $f_0$ is exactly the projection onto multiplicative characters of conductor at most $2^d$. By (1) and multiplicative Parseval, for all $|g|,|h|\le1$,
$$
 \left|\mathbb E g(U)h(V)(f-f_0)(UV)\right|\ll (1+t)^2 2^{-d/4}.       \tag{5}
$$
Indeed the Fourier expansion at $UV$ separates into characters at $U$ and $V$, and the sum of absolute products of the two test coefficients is at most one by Cauchy–Schwarz.

Let $I=I(U,V;\Pi\mid R)$ in natural units. Apply the likelihood cap of [INFORMATION §2](rankwork/INFORMATION.md) to any transcript test of absolute value at most one, with $K=\sqrt{(I+1)t}$. The same proof applies to signed tests by linearity and the pointwise absolute error bound. It bounds the contribution against $f-f_0$ by
$$
        O\left((I+1)/K+e^K (1+t)^2 2^{-d/4}\right)
$$
since $\|f-f_0\|_\infty\le2$. Under $I=o(t)$ this vanishes at every fixed $\delta>0$. The contribution of $f_0$ is bounded by (3). Let $\delta\downarrow0$. Taking the sign of the posterior mean as test gives $\mathbb E|\mathbb E[f\mid R,\Pi]|=o(1)$. The three nonconstant signs determine the law on the four outcomes. Replacing $G_*$ by $G$ costs only $o(1)$ in probability by §1. The same conclusion with an empty transcript gives the joint uniform limit.

A rank-$j$ Boolean matrix over $\mathbb F_2$ has a deterministic $j+1$ bit protocol by sending one side of a rank factorization and announcing the result. This proves the rank consequence. The information lower bound for fixed advantage follows by contradiction on any subsequence with $I/t\to0$.

One can additionally reveal either one input after communication. For a public test now depending on $(U,R,\Pi)$, absorb its section at fixed coins and transcript into the $U$ factor of each product in the cap integral. Its modulus is still at most one. The same pointwise error bound for capping applies. The argument for $V$ is identical. Both the conclusion and the rate below hold when conditioning on $(U,R,\Pi)$ or on $(V,R,\Pi)$, with $I$ still charging the original transcript alone.

## 5. An explicit rate in terms of information

The proof gives, with absolute implicit constant,
$$
 \mathbb E\big\|\mathcal L((F,G)\mid R,\Pi)-{\rm Unif}(\{0,1\}^2)\big\|_{\rm TV}
 \ll ((I+1)/t)^{1/3}+t^{-1/4}(1+\ln t)^2 .
$$
Indeed §1 loses $O(t^{-1/4})$. In §3 the count contribution is $O(\sqrt{(d+1)/t})$ and the two parity contributions are $O(t^{-1/4}(1+\ln t)^2)$ uniformly for $d\le t/4$. Take $d=\lceil t^{1/3}(I+1)^{2/3}\rceil$ and cap height $d(\ln 2)/8$ in §4. The high-conductor term decays exponentially in $d$ up to the polynomial prefactor. If this choice of $d$ exceeds $t/4$, a constant multiple of the right side already bounds one.

## Scope and checks

All the mixing here uses the product of two independently chosen odd factors **modulo** $2^t$. The highest launch digit and low run are prescribed. The proof yields no claim of hardness of predicting a uniformly random unrestricted first descent, nor an independence statement for all unbounded orbit events. It is elementary and separate from the proposed weighted central-limit arguments for reaching 1.

[The finite replay](joint.py) counts the four decisions exactly at small sizes. It also checks the character expansion, the frequency permutation and an interval completion on small rings. Its finite counts are not used to infer any limit.
