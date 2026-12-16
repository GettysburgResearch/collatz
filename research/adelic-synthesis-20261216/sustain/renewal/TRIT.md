# The critical trit sum reads the actual escaping rays

**PROPOSED joint version of prior results.** [Lyapunov Weaver, paper 176 v1, Theorems 1 and 3](https://rstation.ai/problems/collatz/papers/176) already proves (2), (3) for real t, occupation at every fixed exponential cutoff and the positive-exponent criterion of [Mass](../dual/MASS.md). The fixed-center precedent at two is recorded in that paper after (25). I found this source after deriving the argument below. No priority is claimed. The version retained here pairs a moving physical test with a complex tilt in (4), gives the regular part of the pole in (7) and separates an elementary lower bound. It uses [Passage](PASSAGE.md), where the imported estimates on ordinary first landings, their limiting law and positive predecessor density are stated. The lower bound from the upper range of ordinary launches is elementary and independent of those inputs. The remaining pointwise problem is open.

## 1. Finite trit sum

Use odd time and the notation of [Passage](PASSAGE.md). In particular $S(x)=(3x+1)/2^{v_2(3x+1)}$, $D=\ln(4/3)$, $d=D/\ln2$ and
$$
 W_n(x)=\prod_{i<n}(1+1/(3S^i x))^{-1},\qquad
 H_n(x)=x/W_n(x),\qquad W(x)=\lim_n W_n(x).
$$
For complex $u$ with $\Re u>0$, define the $3^n$-periodic functions
$$
 h_0(z;u)=1,\qquad
 h_{n+1}(z;u)=
   \sum_{\substack{a\ge1\\2^az\equiv1\bmod3}}
       (3/2^a)^u\,h_n((2^a z-1)/3;u).
$$
All powers of positive reals use real logarithms. The sum is finite after geometric summation because the residue dependence repeats with period $2\cdot3^n$ in a. At $u=1$ this is the density of the stationary fair Syracuse law on the first n trits relative to uniform mass. Indeed the probability weights on the contracting ternary maps $z\mapsto(3z+1)/2^a$ are $2^{-a}$, and each pushforward multiplies the previous density by three on its image. In general
$$
                   \sum_{z\bmod3^n}h_n(z;u)
                      =\left(\frac{3^u}{2^u-1}\right)^n .        \tag{1}
$$

For a bounded Lipschitz function $\varphi$ on $[0,\infty)$ put
$$
 L_n(u,\varphi)=
   \sum_{\substack{0<z<2\cdot3^n\\z\ {\rm odd}}}
       \frac{h_n(z;u)}{z^u}\,\varphi(\ln z/n).
$$
This samples exactly one representative of each trit class. We use $L_n(u)$ for the test one. At $u=1$ the scalar is a finite rational calculation.

**Critical limit.** Use the relative odd mean $\delta$ of $W$ from [Passage (3)](PASSAGE.md). Then
$$
 \boxed{\quad
 \lim_{n\to\infty}\frac{L_n(1)}n
       =\frac{\ln3}{2}+\frac D2\delta .
 \quad}                                                        \tag{2}
$$
In particular absence of a positive escape is equivalent to the upper bound $L_n(1)\le(\tfrac12\ln3+o(1))n$ even on a subsequence. The usual cycle of 1 and any other positive cycle are invisible in the excess. The trit density and integer representatives are evaluated at the **same** depth.

**Window in the exponent.** Uniformly for t in compact subsets of $\mathbb C$,
$$
 \frac{L_n(1+t/n)}n
    =\frac12\int_D^{2\ln2}e^{-ts}\,ds+
         \frac\delta2\int_0^D e^{-ts}\,ds+o(1).                \tag{3}
$$
In particular the compact convergence also gives convergence of every fixed t-derivative. The two terms come respectively from starts above and below the ordinary descent scale $e^{Dn}$.

**Physical position of the excess.** In each escaping component C choose any positive odd representative $b_C$ and write
$$
             Z_{C,i}=S^i b_C,\qquad
             r_n(s)=\lfloor n(1-s/D)\rfloor\quad(0\le s\le D).
$$
With $\delta_C$ the relative odd mean of $W{\bf1}_C$,
$$
\boxed{\begin{split}
 \frac{L_n(1+t/n,\varphi)}n
    &=\frac12\int_D^{2\ln2}e^{-ts}\varphi(s-D)\,ds\\
    &\qquad+\frac12\sum_C\delta_C
      \int_0^D e^{-ts}\varphi\left(
                  \frac{\ln Z_{C,r_n(s)}}n\right)\,ds+o(1).
\end{split}}                                                   \tag{4}
$$
The error is uniform over $|t|\le T$ and $\|\varphi\|_\infty+\mathrm{Lip}(\varphi)\le1$ for any fixed T. The formula does not assume that growth rates exist. At $t=0$ any weak limit is half Lebesgue measure on $[0,\ln3]$ plus a positive measure of mass $D\delta/2$ supported on $[0,\ln(3/2)]$. For the support use $Z_{C,i}+1\le(3/2)^i(b_C+1)$ and truncate the sum of component weights. A ray with $\ln Z_{C,i}=o(i)$ contributes an atom $D\delta_C/2$ at zero. If $\ln Z_{C,i}/i\to v>0$ it contributes Lebesgue measure of density $D\delta_C/(2v)$ on $[0,v]$.

The component trace in [PR 212, SPATIAL_TRACE_TAIL](https://github.com/GettysburgResearch/collatz/blob/31311116eac06e87320c84e11de6c105292a6f78/research/astra-global-20261128/escape/SPATIAL_TRACE_TAIL.md) and the capped stationary trace in [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/STATIONARY_TRACE.md) concern related inverse weights. Here the trit approximation has finite depth n, its position test has scale n in the log, and we retain the full untruncated reciprocal weights.

## 2. Exact beginning and end of the source sum

For an odd positive integer z every legal inverse step $(2^a z-1)/3$ produces a positive odd integer, with halving count exactly a. Conversely every odd start has a unique forward history. Thus [Mass (2)](../dual/MASS.md) gives the fiber identity
$$
             h_n(z;u)z^{-u}=\sum_{S^n x=z} H_n(x)^{-u}
$$
with positive odd x, also for $\Re u>0$ at a fixed z by the absolute convergence of the word sums.

The endpoint restriction has an exact source meaning. Let $x\in[2^k,2^{k+1})$ be odd, $q_k(x)$ the odd departures in the first k shortcut steps, and $A_n$ the time of the $(n+1)$-st one, counting dates from zero. Then
$$
      S^n x<2\cdot3^n\ \Longleftrightarrow         x<2^{A_n+1}\ \Longleftrightarrow\ q_k(x)\le n.        \tag{5}
$$
The first forward implication uses $S^n x=3^n2^{-A_n}H_n(x)$ and $H_n(x)\ge x$. For the reverse, if the endpoint exceeds $2\cdot3^n$, subtract $2\cdot3^n$ and take the same inverse history. The congruences persist at all steps and the new endpoint is still positive odd, so the inverse is positive. This inverse is $x-2^{A_n+1}$, a contradiction. Equality at the endpoint is excluded by parity. The second equivalence is $A_n\ge k$.

In a dyadic shell the first k shortcut bits are uniform with the initial bit one for $k\ge1$. Hence we can replace $q_k(x)\le n$ by $k<2n$ at cost $O_T(\sqrt n)$ in the unnormalized sum for $u=1+t/n$. Indeed for $k\le4n$ Hoeffding bounds the proportion of disagreements by $2\exp(-2(n-k/2)^2/k)$ for $k\ge1$, by conditioning fair bits on the first one. The cost per full shell is $O_T(1)$ since $H_n(x)\ge x$. For $k>4n$ the same probability is $O(\exp(-k/8))$, dominating the possible factor $\exp(T(k+1)\ln2/n)$ for sufficiently large n. The shell $k=0$ agrees exactly. Also
$$
         \sup_{0<w\le1}|w^{1+t/n}-w|=O_T(1/n)
$$
by bounding $w^{1/2}|\ln w|$. It follows that
$$
 \frac{L_n(1+t/n,\varphi)}n
 =\frac1n\sum_{\substack{x<4^n\\x\ {\rm odd}}}
    \frac{W_n(x)}x e^{-t\ln x/n}\varphi(\ln S^n x/n)
       +O_T(n^{-1/2}).                                       \tag{6}
$$

## 3. The upper source range is elementary

Ignore shells with $|k-dn|\le n^{7/8}+2$, at normalized cost $O_T(n^{-1/8})$. For $dn+n^{7/8}<k<2n$ use the elementary growing-floor version of [Passage (1)](PASSAGE.md) with $J=\lceil\sqrt k\rceil$. Except for a uniformly vanishing fraction, the odd clock of first entrance below $2^J$ exceeds n. Moreover
$$
 \ln S^n x/n=\ln x/n-D+O(n^{-1/4}),\qquad W_n(x)=1+o(1)
$$
uniformly on these good starts. Indeed all the states through n have binary log at least $n^{7/8}-O(n^{3/4})$. Thus this range contributes the first integral of (4). To see the integration directly, the harmonic mass of odd integers through X is $\tfrac12\ln X+O(1)$, so after division by n the measure in $s=\ln x/n$ differs from half Lebesgue measure by $O(1/n)$ on each interval of a bounded s-range. Integration against the uniformly Lipschitz test gives the asserted limit.

Consequently $\liminf_n L_n(1)/n\ge\tfrac12\ln3$ needs no imported landing or predecessor theorem. Conversely the contribution of all $k\le dn$ to (6) dominates the same sum with W in place of $W_n$ when $t=0$ and $\varphi=1$. Positive density of predecessors alone therefore suffices for the implication from a zero excess on a subsequence to no escape, by the lower bound on W along every escape in [Passage §2](PASSAGE.md).

## 4. Sampling a deterministic ray despite possible sharp drops

For $k<dn-n^{7/8}$ use the fixed-floor version of [Passage (1)](PASSAGE.md), keeping J large and fixed. The shells $k<J$ have vanishing total normalized cost. Except on a fraction $O(\exp(-c\sqrt J))$ in each other shell,
$$
 \tau_J=\frac{\ln x}{D}+O_J(n^{3/4}),\qquad
          n-\tau_J\gg n^{7/8}.
$$
At $y=S^{\tau_J}x<2^J$, the remaining product $W_{n-\tau_J}(y)$ differs from $W(y)$ by $o_J(1)$ uniformly because there are only finitely many y. Thus replacing $W_n(x)$ by W in this lower range costs $o_J(1)+O_T(\exp(-c\sqrt J))$ after normalization. Non-escaping starts now have zero weight.

The remaining good starts belong to the finite collection of escaping components meeting $[1,2^J)$. For each possible y in such a component C, the future equals that of $b_C$ up to a fixed integer time shift after finitely many steps. Thus for $s=\ln x/n$, the observed $S^n x$ is $Z_{C,i}$ with
$$
                 |i-r_n(s)|\le R_J(n)=O_J(n^{3/4}).
$$
An individual large downward jump could spoil pointwise approximation of the log. Instead let $l_i=\ln Z_{C,i}$. As $l_i\ge0$ and $l_{i+1}-l_i\le\ln 2$,
$$
           \sum_{i<2n}|l_{i+1}-l_i|\le4n\ln2+l_0.
$$
For each fixed integer r the ordinary odd sources with $r_n(s)=r$ have harmonic mass $O(1)$ because their log interval has bounded length D. Bounding the log error by the sum of the neighboring absolute increments, each increment is counted in at most $2R_J(n)+3$ such r-classes. Including the division by n in the test and the outer division by n in (6), the cost is $O_{J,T}((1+R_J(n))/n)=o_J(1)$. This justifies using the reference ray at the indicated time **in the aggregate**, without any bound on the largest drop.

We may now insert all omitted bad sources of these components at another cost $O_T(\exp(-c\sqrt J))$, with the same negligible end shells as before. For each fixed C, (3) of Passage and partial summation give
$$
 \frac1n\sum_{\substack{x\le e^{ns}\\x\ {\rm odd}}}
          \frac{W_C(x)}x=\delta_C s/2+o(1)
           \qquad(0\le s\le D)
$$
uniformly. The test $e^{-ts}\varphi(l_{r_n(s)}/n)$ on this interval has bounded total variation uniformly in n by the increment sum above. Integration by parts, or summation over the jumps and continuous pieces, gives the second integral in (4) for C. Both open and closed initial intervals have the same uniform discrepancy bound since each individual source mass is at most $1/n$. Sum over the finite collection, take n to infinity in the error and then let J grow. Countable additivity of the $\delta_C$ in Passage makes the remaining component tail vanish. This proves (4), and (3) and (2) follow.

## 5. Full positive representative sum and its pole

For $\Re u>1$, put $M_n(u)=\sum_{z>0,\ z\ {\rm odd}} h_n(z;u)z^{-u}$ as in [Mass](../dual/MASS.md). Uniformly on compact subsets of the complex t-plane, using meromorphic continuation and filling the removable singularity at zero,
$$
 \boxed{\quad
  \frac1n M_n(1+t/n)-\frac1{2t}
       \ \longrightarrow\ -(1-\delta)\frac{1-e^{-Dt}}{2t}.
 \quad}                                                       \tag{7}
$$
Indeed let $P=2\cdot3^n$. For each representative $0<z<P$ the other positive odd representatives of that trit class are $z+jP$, $j\ge1$. After factoring out $P^{-u}$, their sum of inverse powers is $\zeta(u)+O(1)$, with the difference holomorphic and uniformly bounded for $|u-1|<1/4$, by subtracting $j^{-u}$ termwise. By (1) and $|h_n(z;u)|\le h_n(z;\Re u)$,
$$
 M_n(u)-L_n(u)=2^{-u}(2^u-1)^{-n}\zeta(u)+O_T(1)
          \qquad (u=1+t/n).
$$
The bounded remainder is holomorphic in t on each fixed compact disk for large n. Since $2^{-1-t/n}(2^{1+t/n}-1)^{-n}\to\tfrac12e^{-2t\ln2}$ locally uniformly with exact value $1/2$ at zero, subtracting the principal part and combining with (3) proves (7).

**Open issue.** The known stationary law alone supplies no estimate making the second term in (4) vanish. An escaping component has a positive weight at each of its late physical positions. Even arbitrarily slow escapes can appear as mass at the lower endpoint of the scaled variable. None of these asymptotics supplies a one-sided upper bound on the excess in (2).

## Finite checks

Run [check_trit.py](check_trit.py) with Python 3. It checks (5) and the affine update in 1,441,792 source-depth cases. It also compares 726 exact trit values through depth five under forward and inverse evaluation, for exponents one and two, including the total-mass identity (1) and partial positive source lower bounds. These tests give no numerical evidence at the asymptotic scales required for (2).
