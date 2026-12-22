# Why the fourth derivative test stalls on the ordinary decision bits

**PROPOSED.** Use $T(2z)=z$, $T(2z+1)=3z+2$. Denote the uniform law on positive $n$-bit integers by $U$. For *every* four disjoint blocks of the free bits, and every list length $m$, the box average $\Delta_m$ of [SPARSE §3](SPARSE.md) satisfies

$$
\begin{array}{ll}
 \Delta_m(T^n X\bmod2)^{1/16}\ge \exp(-O(\sqrt n))
                   & \text{by the direct argument of [List]},\\[3pt]
 \Delta_m(T^n X\bmod2)^{1/16}\gg n^{-1/2}
                   & \text{assuming a full-period peak of this size as in PR 237},\\[3pt]
 \Delta_m(\mathbf1_{\min_{1\le j\le n}T^j X<X})^{1/16}\ge 1/2
                   & \text{directly for }n\ge 3.
\end{array}
$$

All other free bits may be public. In that case $\Delta_m$ here is the mean over public bits. The same lower bounds hold for the **mean of the sixteenth roots** conditional on those bits. Thus the factor $2^{rS}p^{-4m}$ in [SPARSE (2)](SPARSE.md) alone makes the directly averaged estimate vacuous for polynomial space $S=n^a$ with fixed $a>0$ under the second hypothesis. The first bound already suffices for $S\gg\sqrt n$ with a sufficiently large constant. This addresses that particular unmodified estimate on the uniform law. It does not rule out canceling the structured part, truncating estimates separately on restrictions, or using a different input distribution.

## 1. Characters of the ordinary integer

For any Boolean $f$ on this input domain and any real $\theta$ one has

$$
  \Big|\mathbb E_U (-1)^{f(X)}e(\theta X)\Big|
       \le \mathbb E_{\rm public}\Delta_m(f\mid\text{public bits})^{1/16}
       \le \Delta_m(f)^{1/16},\qquad e(t)=\exp(2\pi i t).
$$

Fix the public bits. Start with a uniform word on the remaining blocks and apply four independent lists of $m$ flips to obtain $X$. Conditional on the starting word, $e(\theta X)$ is a product of four functions, one for each list, of absolute value one. This uses the **disjoint positions** of the four blocks and the ordinary place values of their final bits. Assign each factor to the next list cyclically, which it omits. Apply the four Cauchy–Schwarz steps of SPARSE §4 and average the starting word. Jensen and the triangle inequality give the displayed bounds. In fact this works with any independent distributions of the lists when each direction in the box average is formed by combining two independent samples of the respective list law.

For descent take $\theta=0$. All even inputs descend immediately and all inputs $X\equiv1\pmod4$ in the range have $T^2X=(3X+1)/4<X$. These cases already have probability $3/4$.

For parity write $F(X)=(-1)^{T^n X}$, $M=2^{n+1}$ and $P(h)=\mathbb E_{x\bmod M}F(x)e(-hx/M)$. By [List](../LIST.md), $L=\sum_{h\in H}P(h)e(hx/M)$ with $|H|\le\exp(C\sqrt n)$ can have mean squared error at most $1/16$ on the full period. On the positive $n$-bit quarter this becomes at most $1/4$. Hence $|\mathbb E_U F\overline L|\ge1/2$, while $\sum_{h\in H}|P(h)|\le\sqrt{|H|}$ by Parseval. Some frequency gives correlation at least $1/(2\sqrt{|H|})$.

## 2. Keeping a large Fourier coefficient inside the positive input range

Assume the following claims as in [PR 237, Terminal][T], including its profile nonvanishing input.

* There is a fixed positive $c$ prime to six for which $h_n=c3^{\lfloor n/2\rfloor}$ has $|P(h_n)|\gg n^{-1/2}$.
* Uniformly $\sup_h|P(h)|\ll n^{-1/2}$. For each $\eta>0$, every frequency of magnitude $|P(h)|\ge\eta n^{-1/2}$ is congruent modulo $M$ to $b3^k$ with $|b|=O_\eta(1)$ and $|k-n/2|=O_\eta(\sqrt n)$.

It would be insufficient simply to take a coefficient of the full period and restrict the range. We localize with a triangle instead. For $n\ge2$ let $a=M/8$, $I=\{0,\ldots,a-1\}$, $s=3M/8$ and define the periodic weight

$$
 W(x)=a^{-1}\#\{(u,v)\in I^2:u-v=x-s\bmod M\}.
$$

It is supported on the positive $n$-bit quarter. Its Fourier coefficients are

$$
 \widehat W(j)=\frac{e(-sj/M)}{aM}
                     \left|\sum_{u\in I}e(-ju/M)\right|^2.
$$

Their absolute values sum to one by orthogonality, $\widehat W(0)=1/8$, and $|\widehat W(j)|\ll(1+|j|)^{-2}$ for centered representatives by a geometric sum.

For every fixed nonzero integer $j$, $\sqrt n P(h_n-j)\to0$. Otherwise the second hypothesis would force a subsequence of $h_n-j$ to equal $b3^k$ as integers, since both representatives have size $o(M)$. This forces $j$ to be divisible by unbounded powers of three. By summability of the triangle coefficients and the uniform maximum bound,

$$
 \mathbb E_{x\bmod M}W(x)F(x)e(-h_nx/M)
      =\sum_j\widehat W(j)P(h_n-j)
      =P(h_n)/8+o(n^{-1/2}).
$$

The left side equals one quarter of the average under $U$. Expand $W$ again, this time in **that** restricted average. Its Fourier absolute sum is one, so some single character on the positive $n$-bit inputs has correlation $\gg n^{-1/2}$, as required. The very same proof works for any fixed positive-length subarc of the full period using a smaller translated triangle.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TERMINAL.md

## 3. A finite comparison dispensing with the inverse theorem

The covering device of [Peak §3](../PEAK.md) gives a second argument. Define $P_l$ by the full-period convention of §1 at date $l$ and $C_n$ by maximizing the absolute parity correlation over single characters on ordinary positive $n$-bit inputs. One has for all sufficiently large $n$

$$
                        C_n\ \ge\ 2^{-11}\max_j|P_{n-6}(j)|.
$$

This is an elementary finite inequality. In particular, for the polynomial-size lower bound on the box derivative one can assume **only** a lower bound on the largest full-period coefficient, without any inverse theorem or control of adjacent coefficients.

Put $l=n-6$, $D=2^{l+1}$. Use all six-letter words with three ones. Each corresponds to a low residue $A\bmod64$ and, writing $X=A+64y$,

$$
     (-1)^{T^n X}=H(y+s_A),\quad
     H(z)=(-1)^{T^l(27z)},\quad
     s_A=27^{-1}T^6 A\pmod D .
$$

Conditionally on that residue, $y$ is uniform on $[D/4,D/2)$. The translated quarters have start points with maximum circular gap at most $(6/27+o(1))D$, by Peak §3. Multiplication by 27 permutes the full-period characters, so $\max_j|\widehat H(j)|=\max_j|P_l(j)|$.

Partition unity on the period by 128 triangular hats of height one with centers spaced $D/128$ and radii $D/128$. Each is a normalized autocorrelation of an interval of length $D/128$, translated, with Fourier absolute sum one. Each support fits inside some translated quarter, since $6/27+1/64<1/4$. For one hat $W$ and such a quarter, the term in the coefficient of $H$ equals

$$
 \mathbb E_{z\bmod D} W(z)H(z)e(-jz/D)
      =16\,\mathbb E_U \mathbf1_{X\equiv A\bmod64}
          W((X-A)/64+s_A)(-1)^{T^n X}
                        e(-j((X-A)/64+s_A)/D).
$$

On the right use the ordinary Fourier expansion of $W$ (defining its extension off the selected residue if necessary). The congruence indicator also has Fourier absolute sum one. Every resulting phase is a character of $X$ up to a constant, so the magnitude costs at most $16C_n$. Sum over the 128 hats. This proof also works when $C_n$ maximizes only over multiples of $2^{-n-1}$ in the phase angle.
