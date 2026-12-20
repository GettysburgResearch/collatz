# Vanishing correlation against AC⁰ on uniform positive inputs

**PROPOSED.** This strengthens [SENSITIVITY](SENSITIVITY.md). For any nonuniform AC⁰ family of sign-valued predictors $C_N$, on uniformly random $N$-bit positive integers $X$ with leading bit one,
$$
      \left|\mathbb E C_N(X)(-1)^{T^N(X)}\right|
                   \le \exp(-\Omega(\sqrt{\log N})).                 \tag{1}
$$
In particular their success probability is at most $1/2+\exp(-\Omega(\sqrt{\log N}))$. No threshold circuit, general time or arbitrary algorithm lower bound is claimed. The proof only needs the signed-digit split and the carry estimate in SENSITIVITY, plus Boppana's theorem cited there. It does not require a switch compiler, a prefix padding identity or a Collatz orbit conjecture.

A stronger polynomial correlation estimate follows from [POWER](../feedback/POWER.md), replacing §1 below by an adaptive estimate of the mean reciprocal number of binary transitions. The proof here provides a separate route to vanishing correlation.

## 1. Few sparse dates

Use the transition count $s(z)$ on $d$ bits from SENSITIVITY §1. For integers $H$ tending to infinity, $d\ge H$, put
$$
       S=\lfloor2^{\sqrt{\log_2 H}/10}\rfloor,\qquad
       r=\lceil\log_2(S+1)\rceil.
$$
Uniformly for odd $v$ modulo $2^d$,
$$
 \#\{0\le q<H:s(3^q v)\le S\}\le H/S                              \tag{2}
$$
for all sufficiently large $H$.

Indeed the split proof in SENSITIVITY applies to **any** sequence of $r+1$ sparse dates with successive positive gaps $t_1,\ldots,t_r$ satisfying
$$
 t_1\le H/(10000 S),\qquad
 t_{i+1}\le t_i/(1000S),\qquad t_r\ge1000S.
$$
Set the unused final scale $t_{r+1}=1$. Each cut estimate needs only these inequalities. The repeated split is impossible since it would give $2^r>S$ nonzero signed digits.

Suppose the dates in (2) have density greater than $1/S$. Partition $[0,H)$ into $20000S$ integer intervals of nearly equal size (lengths differ by at most one). Choose one of at least the original density. Its length is at most $H/(10000S)$. We now repeatedly choose a sparse date and a much shorter later interval of almost the same density.

Given the current interval of length $M$ and density $\rho$, partition into $S^4$ consecutive intervals of nearly equal size. Put $a=\lfloor M/S^4\rfloor$. Choose the earliest sparse date in the current interval. Discard all subintervals before the one containing this date, that subinterval itself and the next $3000S$ subintervals. This discards at most $(3000S+1)(a+1)$ sparse dates since all preceding subintervals were empty. Thus some remaining subinterval has density at least
$$
             \rho-(3000S+1)(a+1)/M\ge\rho-7000/S^3.
$$
Use it as the new interval. Its length is at most $a+1$ while its distance from the chosen date is at least $3000Sa$. Therefore after selecting any next date there, all later dates in the new interval have mutual distances at most $1/(1000S)$ times this next gap.

Perform $r$ refinements and choose one final sparse date in the last interval. The density stays positive since $7000r/S^3=o(1/S)$. All lengths including the smallest are at least $H^{1/2}$ for large $H$, since the logarithmic loss is at most
$$
       \log_2(40000S)+r\log_2(2S^4)
                    =0.04\log_2 H+O(\sqrt{\log H}).
$$
This justifies the partition and rounding estimates throughout. The $r+1$ chosen dates have the impossible gap conditions above, proving (2).

## 2. Small Fourier mass of the true residual on sparse frequencies

Take $p=\lfloor N/2\rfloor$, $j=N-p$, $d=j+1$. Fix the low $p$ bits $x$ of the input and let $z$ be the remaining $j$ bits. Over all $z\bmod 2^d$ define
$$
    A_x(z)=(-1)^{T^j(T^p(x)+3^{Q(x)}z)},
$$
where $Q(x)$ counts the first $p$ odd departures of $x$. This gives the required sign for $X=x+2^p z$. Over uniform $x$, $Q$ has law $\operatorname{Binomial}(p,1/2)$ by the triangular parity bijection. For $f_j(z)=(-1)^{T^j(z)}$, the squared Fourier masses of $A_x$ are those of $f_j$ with frequencies multiplied by $3^{Q(x)}$ modulo $2^d$. The additive shift contributes only phases. All original masses are on odd frequencies since $f_j(z+2^{d-1})=-f_j(z)$.

Take $H=\lfloor p^{1/4}\rfloor$ and the threshold $S$ of §1. For any fixed odd $k$,
$$
               \Pr_Q(s(3^Q k)\le S)=O((1+\log p)/S).
$$
To see this, partition the central range $|Q-p/2|\le\sqrt p\log p$ into intervals of length $H$, extending the last one if necessary. In each interval absorb its starting power into $v$ and apply (2). Each integer has probability $O(1/\sqrt p)$ by the central binomial bound. Outside the range Hoeffding's bound gives $\exp(-\Omega(\log^2 p))$. Using Parseval and summing the masses of $f_j$ therefore yields
$$
             \mathbb E_x \sum_{s(k)\le S}|\widehat A_x(k)|^2
                          =O((1+\log p)/S).                          \tag{3}
$$

## 3. Most Fourier mass of the predictor is sparse

On the same group let $B_x(z)$ equal the predictor evaluated at $x+2^p z$ for $2^{j-1}\le z<2^j$, and zero elsewhere. As a function of the $d$ bits this is a difference of two Boolean AC⁰ functions with size polynomial in $N$ and fixed depth. Use the indicator of the two leading bits 01, intersected with the predictor or its negation. Both have total influence $\operatorname{polylog}(N)$ by [Boppana (1997)](https://www.sciencedirect.com/science/article/pii/S0020019097001312), uniformly in the restriction $x$. The carry estimate in SENSITIVITY §4 and the triangle inequality for squared differences up to a factor two imply
$$
  \sum_{i=0}^{d-1}\mathbb E_z |B_x(z+2^i)-B_x(z)|^2
                       \le\operatorname{polylog}(N).
$$
By Parseval the weight of $|\widehat B_x(k)|^2$ on the left is
$$
       2\sum_{i=0}^{d-1}(1-\cos(2\pi k2^i/2^d))\ge2s(k).
$$
As in SENSITIVITY §2, each change between adjacent bits contributes at least two. The bottom bit against the initial zero is covered by the last translation. Hence
$$
              \sum_{s(k)>S}|\widehat B_x(k)|^2
                       \le \operatorname{polylog}(N)/S.               \tag{4}
$$

## 4. Comparison

The desired correlation is $4\mathbb E_{x,z} A_x(z)B_x(z)$ with $x,z$ independent uniform on their full residue systems. The factor four is the reciprocal of the fraction in the true leading-bit interval. Apply Parseval and split the frequency sum at $s(k)=S$. Both functions have squared norm at most one. Cauchy–Schwarz over $x,k$ and (3)–(4) bound the absolute correlation by
$$
             O\left(\sqrt{\operatorname{polylog}(N)/S}\right)
                    =\exp(-\Omega(\sqrt{\log N})).
$$
This proves (1) on the ordinary positive input distribution itself.

### Two extensions

The same estimate holds for **arbitrary predictors of polylogarithmic total influence**, replacing the circuit hypothesis. In §3 the restriction after fixing $x$ may have high influence, but its expected influence over $x$ is at most the total influence on the free bits. For each of the two zero-extended indicators, the two leading bits add at most two to the influence, and lower-bit influences are at most their original conditional values. Apply the carry estimate and then average (4) in $x$ before Cauchy–Schwarz. No circuit theorem is needed in that version.

Also take $j=\lceil N^{1/4}\rceil$, $p=N-j$. Still $d=j+1\ge H$, and all estimates hold unchanged. The low $p$ bits may even select an **arbitrary** circuit on the remaining $j$ bits, provided the high-bit circuits have a common fixed depth and polynomial size. The proof only uses their influence after fixing all low bits. This permits unbounded preprocessing of all but the highest $\lceil N^{1/4}\rceil$ bits.

[check_sensitivity.py](check_sensitivity.py) checks the signed-digit identity, Fourier weights, padding coverage and the translation formula for small parameters. These finite checks do not verify the asymptotic sparse-date bound.
