# The cost of a long prescribed input prefix

**PROPOSED written theorem.** This gives a one-sided estimate far beyond the relative-error regime of [Log](LOG.md). For sublinear prefix lengths the loss is subexponential in the prefix length. At a small fixed linear fraction the loss in the exponent is exponentially small in the reciprocal of the fraction. The proof uses separate intervals of pair sums and a carry code. For the main probability estimate we do not condition on survival and do not use a meeting theorem. We work with **tilted parity symbols** and the unique ordinary launch realizing them.

## 1. Bounds

Fix $p=\log_3 2$, $H=h_2(p)$, $\lambda=\log_2 3$. Draw a word of length $t$ from independent Bernoulli-$p$ symbols. The ordinary shortcut launch $X\in[0,2^t)$ has this word as its first $t$ parity symbols, and $Y=T^t X$, with $T(2x)=x,\ T(2x+1)=3x+2$. Choose nonnegative integer parameters $b,s,K$ and put
$$
 m=2^{b+s}3^K,\qquad r=\lceil\log_2 m\rceil,\qquad L=r+10 .
$$
Consider an arbitrary prescribed triple
$$
 \left(\lfloor 2^b X/2^t\rfloor,\quad Y\bmod2^s,\quad X\bmod3^K\right).
$$
The prescription can depend on the total odd count $q$. There are absolute constants $C_0,C_1,c>0$ with the following property. Fix any integer $J\ge1$. For all sufficiently large $t$ and $JL\le t/C_0$, the probability of the prescribed triple is at most
$$
       \frac{C_1(t+1)}{m}\,(1+12e^{-cJ})^L .                   \tag{1}
$$
The threshold in $t$ depends ineffectively on $J$. The next $s$ parity symbols can replace the binary residue. The probability is unconditional under this tilted word law, including when the requested triple depends on $q$.

In particular for any interval of length $2^n$ in $[0,2^t)$, $k=t-n$, consider one of the following two tests on the launch $x$.
* The odd count is at least $pt$.
* The positive launch stays above or at $x/2$ through $t$ steps.

For either test the number of qualifying launches in the interval satisfies
$$
 \#\le C_2(t+1)2^{Ht-k}(1+12e^{-cJ})^{k+10}                     \tag{2}
$$
whenever $J(k+10)\le t/C_0$ and $t$ is sufficiently large for the fixed $J$. In the second test the factor $1/2$ can be any fixed positive floor ratio at most one, adjusting $C_2$. In particular (2) holds if a least-ancestor condition is added. No lower bound at these scales is asserted.

To see the translation, cover the interval by at most two dyadic cells. A word of nonnegative terminal score $S=\lambda q-t$ has counting weight $2^{Ht}\rho^{S/\lambda}$ relative to its tilted mass, with $\rho=(1-p)/p<1$. The same bound up to a constant holds if $S$ is bounded below. For $x\ge t$ in the second test the logarithmic correction is $O(1)$ since all states are at least $x/2$. The $O(t)$ small launches are absorbed in (2).

**Consequences.** For every $k$ with $\log t=o(k)$ and $k=o(t)$, (2) is at most $2^{Ht-k+o(k)}$. Indeed first choose $J$ arbitrarily large but fixed. Equivalently the survival count below $2^n$ through $n+k$ steps, compared with its order $2^{Hn}(1+n)^{-3/2}$ at $n$, pays at least
$$
           (1-H-o(1)) k
$$
bits. For the strict growth and least-ancestor populations the corresponding upper bound on the ratio holds for **every** $k\to\infty$, $k=o(n)$, using [Log (2)](LOG.md) for bounded $k/\log n$ and its stated dependencies. This follows by the subsequence principle, splitting off subsequences on which that ratio tends to infinity. The estimate for strict growth alone has no least-ancestor input.

If $k/t\to\delta>0$ is sufficiently small and fixed, one can take $J=\lfloor 1/(2C_0\delta)\rfloor$ and obtain
$$
       \limsup\frac1t\log_2\#\le H-\delta+O(\delta e^{-c'/\delta}).   \tag{3}
$$
The limit in $t$ comes first. This is an upper bound tangent to the independent leading-bit prediction. Extrapolation to $\delta$ near $H$ would be required for the proposed full exclusion and is unsupported.

## 2. Good positions for reading a frequency

Use the pair notation of [Scales](SCALES.md), with $N=t+s$, $a_i=N-2i$, $b_i=1+K+Q_i$ and $Q_i$ the count before the pair. Fix the pair sums for the moment. At frequency $h$ with $|h|\le 2^r$ let
$$
 g_i(h)=[h2^{-a_i}]_{3^{b_i}}^{\rm centered}.
$$
We use bands entirely between positions $t/4$ and $3t/4$, with the count at the first date at least $t/16$. Call date $j$ good if **no** integers $U,d$ satisfy
$$
 0<|d|\le 2^{r+1},\qquad
 2^{a_j+2L}\mid U,\qquad 3^{b_j}\mid U-d,\qquad
 |U|\le2^{a_j}3^{b_j}.                                           \tag{4}
$$
With $C_0$ large, $U=0$ is impossible in (4).

**Sliding argument.** Every consecutive interval of at least $\eta t$ pair dates in the band contains a good date for all sufficiently large $t$, for each fixed $\eta>0$. This adapts the proportionality argument of [PR 248, Tail §1](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md) to the frequency variable. If all are bad, choose $(U_i,d_i)$ at each. For adjacent dates the determinant $U_i d_{i+1}-U_{i+1}d_i$ is divisible by $2^{a_i-2+2L}3^{b_i}$. Its absolute value is at most
$$
       2^{a_i}3^{b_i}(1+9/4)2^{r+1},
$$
strictly smaller than that modulus. Thus $U_i/d_i$ is constant throughout. At the final date $j$, if the first date is $i$, then
$$
 v_2(U_j)\ge a_i+2L-r-1.
$$
Apply the [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) to $(U_j,d_j)$, with $X,Y$ at infinity and 2 and $X-Y,Y$ at 3. The product is bounded by
$$
  2^{a_j}3^{b_j}2^{r+1}2^{-a_i-2L+r+1}3^{-b_j}
     =2^{-2(j-i)-2L+2r+2}.
$$
This saves an exponential in $t$ while height is at most $2^{O(t)}$. The finitely many lines are impossible as $|U_j/d_j|\ge2^{a_j+2L-r-1}\to\infty$. In particular the interval length in this argument can be a small fixed fraction of $t$ even when $r$ grows.

## 3. Encoding frequencies by small carries

For each transition define the integer
$$
          z_i(h)=\frac{g_{i+1}(h)-4g_i(h)}{3^{b_i}} .
$$
It belongs to $[-6,6]$ since $3^{b_{i+1}-b_i}\le9$. If neither endpoint is active, then $z_i=0$. Here we may use activity threshold $|g_i|>3^{b_i}/14$, since $(9+4)/14<1$.

At a good date $j$, the list of $L$ successive carries ending there, from $z_{j-L}$ through $z_{j-1}$, determines $h$ injectively in the full frequency range. Indeed matching lists give $\Delta g_j=4^L\Delta g_{j-L}$. For distinct frequencies take $U=2^{a_j}\Delta g_j$ and $d=\Delta h$. These satisfy (4), a contradiction.

In a band of at least $t/16$ pairs take $J$ disjoint windows of $L$ transitions each, with disjoint endpoint sets and each ending at a good date. For example split the band into $J$ consecutive pieces and take an ending in the last third of each by §2. One may take $C_0=1000$ for this and the count and size requirements above. Let $m_h$ count active **dates** in the band. For any fixed $\beta>0$,
$$
        \sum_{|h|\le2^r}e^{-\beta m_h}
                         \le(1+12e^{-\beta J/2})^L .               \tag{5}
$$
Indeed if $d_{v,h}$ counts nonzero carries in window $v$, then $\sum_v d_{v,h}\le2m_h$. Apply Hölder across the windows, summing over $h$. Each factor before the $1/J$ power is bounded by the sum of $e^{-\beta J d/2}$ over **all** length-$L$ lists in the alphabet of 13 symbols, by injectivity. This proves (5) pointwise in the frozen pair sums. The selection of the windows is allowed to see all sums but is independent of $h$.

## 4. From activity to Fourier mass using two bands

Take two successive disjoint bands of at least $t/16$ pairs each between positions $t/4$ and $3t/4$, aligned to whole pairs. Expose the prefix before both. The event that it has fewer than $t/16$ ones is $O(e^{-0.05t})$ for all sufficiently large $t$ if the first band starts at the first even position at or after $t/4$, by the binomial exponential bound (or Hoeffding). This error is smaller than $1/m$.

On either band, given its starting count, put
$$
 F_h=\prod_{i\ \mathrm{active,\ mixed}}\cos(\pi/14).
$$
This dominates the modulus of the conditional Fourier factor of the orientations, including after all pair sums are exposed. With
$$
 \beta=-\log(1-2p(1-p)\sin^2(\pi/14))>0 ,
$$
predictability gives $\mathbf E[F_h^2 e^{\beta m_h}]=1$ on the unconditioned band. The individual conditional multiplier has expectation one given the past. Consequently, if $u$ is the total count on the band, then for each specified value $u_0$,
$$
 \sum_{|h|\le2^r}(\mathbf E[F_h{\bf1}_{u=u_0}])^2
 \le\sum_h\mathbf E[e^{-\beta m_h}{\bf1}_{u=u_0}]
 \le(1+12e^{-\beta J/2})^L .                                    \tag{6}
$$
The first inequality is Cauchy–Schwarz with opposite exponential weights. The same bound holds without any count indicator. It would not suffice to estimate only the first moment of the activity factor before summing over the frequencies.

Let $F_h^1,F_h^2$ be the factors in the two bands. Conditional on the prefix, split by the total $u_0$ of band one. This fixes the starting count of band two. The bands are adjacent, so no other intervening count is needed. Sum the product of the restricted first expectation and the unrestricted second expectation over frequencies by Cauchy–Schwarz, then over at most $t+1$ counts. Thus
$$
          \sum_{|h|\le 2^r}\mathbf E[F_h^1 F_h^2\mid\text{prefix}]
                     \le(t+1)(1+12e^{-\beta J/2})^L .              \tag{7}
$$
In particular nothing conditions an iid future on its own count and subsequently treats its bits as iid.

## 5. Small intervals and ordinary integers

Use the phase $\theta=[2^{-N}D(w)]_{3^{q+K}}/3^{q+K}$ from the first note. Identity (6) there applies without positivity. For any word, $0\le R(w)<2^{t-q}$ since the $a$th one in one-based order has position at most $t-q+a-1$. Thus $R/2^t<2^{-q}$, negligible relative to $1/m$ on the good prefix. The prescribed event is contained in a circular interval of length at most $2/m$ with location fixed once $q$ is known. This follows by taking the integer part modulo $2^s3^K$ in that identity, allowing for a shift by $R/2^t$ before taking fractional parts. Equivalently the integer $d$ there is fixed modulo $2^s3^K$ by the two prescribed residues, and $X/2^t$ lies in a specified cell of length $2^{-b}$.

Such an interval is majorized by a nonnegative trigonometric polynomial of degree at most $m$ with coefficients $O(1/m)$. For example use a bounded number of translates of the Fejér kernel of order $m$ divided by $m$, multiplied by an absolute constant, since the normalized kernel is bounded below on $[-1/(2m),1/(2m)]$. Condition on the two sets of pair sums and all outside letters. The location of the interval is fixed. Integrating the polynomial over the orientations costs at most $O(1/m)\sum_h F_h^1F_h^2$ by the single-pair calculation. Apply (7), restore the discarded prefix probability, and take $c=\beta/2$. This proves (1).

## 6. What the estimate does not cover

The middle band must accommodate $J$ windows of length $L$. And the proof of a good date in each window uses $J$ fixed before taking $t$ large. Even if we improved this threshold, $J$ could not be large from this construction when the prescribed prefix accounts for nearly the whole input. A fixed number of near-critical tests does not by itself imply descent of every launch.
