# A fixed height, Catalan words and the missing density

**21 December 2026 · PROPOSED, SOURCE-QUALIFIED.** The map is $T(2z)=z,\ T(2z+1)=3z+2$ on positive integers. We use [Killed](KILLED.md), [PR 251, Flux §§1–5][flux], [Concentration (1),(3)][conc] and [Ballot (5)][ballot] including the inputs there. This is a written argument. At fixed height the unrestricted ballot sum has a leading term even if Collatz is true. We compute and remove that term.

## 1. One excess odd step

Let $t=2n+1$. Take every Dyck word $w$ of length $2n$ with zeros opening and ones closing, and append a final one. Equivalently the excess $b_i=2Q_i-i$ of ones over zeros stays nonpositive through $2n$ and becomes $+1$ at $t$. Write
$$
 x(w)=\left[-\sum_{j=1}^{n+1}2^{i_j}3^{-j}\right]_{2^t},
$$
with $i_j$ the zero-based positions of the ones in the enlarged word. Use modular inverses and the least nonnegative residue, necessarily positive. Put $p$ equal to the ordinary density reaching 1, $L=\log(4/3)$, and $M=\lceil(\log(2+t))^2\rceil$. Write $v(w)$ for the **first** date maximizing $i-10b_i$ on $0\le i\le t$, including zero. Then
$$
 \boxed{\displaystyle
 \begin{aligned}
 \sqrt{\pi t/2}\sum_w {1\over x(w)}
                  &\longrightarrow \log\sqrt3+L(1-p),\\
 \sqrt{\pi t/2}\sum_{v(w)\le t-M}{1\over x(w)}
                  &\longrightarrow L(1-p).
 \end{aligned}}                                                    \tag{1}
$$
In particular an upper bound of $\log\sqrt3+o(1)$ on the first normalized sum along one subsequence would settle Collatz under the cited inputs. No endpoint test, growth rate on a failed path, or classification of cycles is used to form the sum.

There is an exact small-launch alternative to the word filter. For any fixed $\beta$ with $1/2<\beta<1$, put $\rho=1-(\log_2 3)/2$. Then
$$
 \sqrt{\pi t/2}\sum_{x(w)\le 2^{\rho t+t^\beta}}{1\over x(w)}
                                   \longrightarrow L(1-p).        \tag{2}
$$
The same conclusions for the filtered **measures on endpoints** are described in §4. In particular if the conjecture fails, the excess in (1) cannot be explained by a change in the distribution on the long range of larger launches.

## 2. Early last records

By the parity bijection we sum exactly the weights $1/x$ for $0<x<2^t$ first reaching centered height 1 at $t$. Take $t>1$. All states through $t$ are above 2. In fact a launch at most 2 cannot contribute, and first entry into these two states from outside is an even departure to 2. No new positive record of $b$ can occur on the alternating cycle after that entry. The score in (1) is precisely $11i-20Q_i$. Hence $v$ is the last strict score record through $t$.

Write $J$ for the last strict record above 2 on the **whole** path, with $y=T^J x$ in the terminal set $\mathcal T$ of [One grade §2](ONEGRADE.md). If $J\ge t$ but $t-v=s\ge M$, then $T^v x\ge 2^{\ell_0s}$ by Flux (5), where $\ell_0>0$. From $v$ the next $s$ score increments have all partial sums nonpositive. By Concentration (3) applied to the first $\lfloor\min(1,\ell_0)s\rfloor$ steps and the binomial upper tail at density $11/20$, this costs $O(e^{-c_1s})$ in probability per ordinary input octave. The harmonic cost over $t$ octaves and all such $s$ is $O_A(t^{-A})$ for every $A$. Here and below constants may depend on $A$.

Thus for the filtered sum we can take $v=J$ up to this error. Let $k=1-b_J$ and $s_k$ be first passage to $k$ from terminal $y$ in the centered count. The unique possible incoming row is
$$
              J=t-s_k(y),\qquad U_J(1,k;y) .                      \tag{3}
$$
Use [Killed §2](KILLED.md) with the constraint on **every** prefix. The suffix has length $s_k\ge M$ and ends at $z_y(k)$. Conversely every such incoming row with $x<2^t$ gives a unique counted word. There are no repeated explanations, since $J$ is uniquely determined. By Ballot (5), $k\le s_k\le10k+2$ whenever attained. In particular $J\equiv1-k\bmod2$ automatically.

Terms with $s_k>t/2$ have $k\gg t$ and cost less than any power by (3) of Killed and summability of $1/y$ on $\mathcal T$. On $J\ge t/2$ that bound gives a summable majorant $C/y$ after summing $k$ and multiplying by $\sqrt t$. It permits restriction to $\delta\sqrt t\le k\le B\sqrt t$, with an error tending to zero in the scaled sum as $\delta\downarrow0,\ B\uparrow\infty$. For each fixed terminal there the length exceeds $M$, $J/t\to1$ uniformly, and $x\le 2^J y<2^t$. In fact the affine formula gives
$$
  \log_2 x\le \rho J+\tfrac12(\log_2 3)(k-1)+\log_2 y
                                  \le \rho t+O_B(\sqrt t)+\log_2 y.
$$
Thus the same main term survives the cutoff in (2). Successful terminals attain only finitely many levels. Each failed terminal attains them all. By Killed (4) its contribution to the sum times $\sqrt t$ tends to
$$
       4 H(y)\int_0^\infty u\varphi(u)\,du
                   =2\sqrt{2/\pi}\ H(y).
$$
Every integer $k$ occurs without a parity factor. The harmonic sum of $H$ over failed terminals is $L(1-p)/2$ by Flux. This proves the second line of (1).

## 3. The universal term from late records

We compute the complementary sum without any terminal assumption. For $s=t-v<M$ the last $s$ letters, from $y=T^v x$, have all score partial sums nonpositive and first reach centered level $k=1-b_v\ge1$ at $s$. We have $s\ge1$ since the last departure is odd and reduces the score. Denote the test of this suffix by $B_{s,k}(y)$. It depends only on $y\bmod 2^s$ and its uniform mean is the probability of that test on fair letters. For each $s$, at most one $k$ is possible for a given $y$. The incoming row is $U_v(1,k;y)$ with grade $j=(v+1-k)/2$, at compatible parity. For this calculation $y$ ranges over **all** integers above 2.

The sum over $y\le Y_0=2^{t^{1/4}}$ costs $O(t^{-3/2}M^3(1+\log Y_0))=o(t^{-1/2})$ by Killed (3), even dropping the suffix test. For larger $y$ the cutoff $x<2^t$ may be replaced by
$$
               y\le Y_1=2^t/R_v,\qquad R_v=2^v3^{-j},
$$
up to an interval of bounded length by Flux (6) and its affine enclosure. The harmonic cost is exponentially small there. Replace $U_v$ by $V_v/y$ using Killed (2) with summable error $O(1/y^2)$. Denote the uniform average of $V_v(1,k;\cdot)$ over a full trit period by $\overline V_v(1,k)$.

We claim that uniformly here, with $\overline B_{s,k}$ the uniform mean,
$$
 \sum_{Y_0<y\le Y_1}{V_v(1,k;y)B_{s,k}(y)\over y}
   =\log(Y_1/Y_0)\ \overline V_v(1,k)\ \overline B_{s,k}
                                               +O_A(t^{-A}).     \tag{4}
$$
The full period of $V_v$ could exceed the interval. Instead write $V_v=\sum_{i\le v}P^{v-i} F_i$ from Killed §2. Truncating at $i=\lfloor t^{1/8}\rfloor$ gives any inverse power of uniform accuracy by the error estimate and the contraction of $P$. The truncated function has trit period dividing $3^{\lfloor t^{1/8}\rfloor}$, and is uniformly bounded. Its product with the suffix test has mean equal to the product of means by coprimality. The harmonic error for a bounded function of period $D$ is $O(D/Y_0)$ by partial summation. Here $D\le 2^M3^{t^{1/8}}$, which proves (4) on restoring the tail both in the sum and in the trit mean.

The factor $\log(Y_1/Y_0)$ equals $t\log\sqrt3+O(M+t^{1/4})$ uniformly. The sum of the products of means is exactly the fair probability of first passage at $t$ with $t-v<M$, by Killed §2 and independent concatenation at the specified date. The dropped part of this fair probability is $O(e^{-c_2 M})$ by the suffix score constraint and a binomial tail, summed over $s\ge M$. The full fair probability is
$$
    2^{-t}\frac{1}{t}\binom t{(t+1)/2}
                  \sim \sqrt{2/\pi}\ t^{-3/2}.
$$
For example delete the last letter and count Dyck words by reflection. This proves the first line in (1) when added to §2. For (2) the extra upper launch cutoff changes $Y_1$ to $2^{\rho t+t^\beta}/R_v$ with the same bounded endpoint error. Its log is $O(t^\beta+M)$, and it exceeds $Y_0$ for large $t$. Thus (4) gives $o(t^{-1/2})$ from this part. This proves (2).

## 4. The addresses in the extra term

For either filtered sum in (1)–(2) put the normalized mass on the actual endpoint $T^t x$. In sum norm the measure is within $o(1)$ of
$$
  L\sum_{C\ \mathrm{failed}} d_C
       \sum_{k\ge1}{k\over t} e^{-k^2/(2t)}\delta_{z_C(k)} .       \tag{5}
$$
Use a fixed failed terminal per component to give its reference sequence $z_C(k)$. Indeed the uniform approximation and tail control in §2 are in sum norm before summing on coincidences. A fixed shift of the level changes this sampled Rayleigh density by $o(1)$ in sum norm. Compare the references as in [One grade §4](ONEGRADE.md), truncating the terminal list first. On a cycle the mass is asymptotically uniform on its distinct recurrent record addresses. On escape it is spread on distinct integers with the displayed profile, without assuming a speed.

One consequence uses just two odd lengths $t,t'$ with $t'/t\to a>1$. If $M_t$ denotes this normalized filtered measure, then
$$
     \lim\|M_t-M_{t'}\|_1=2L\,p_E(1-1/a)a^{-1/(a-1)} .
$$
Indeed cyclic parts cancel, and on each escaping component the two densities in the coordinate $k^2/(2t)$ are $e^{-u}$ and $a^{-1}e^{-u/a}$. They cross at $a\log a/(a-1)$. This comparison has fixed ballot height at both lengths.

[flux]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
[conc]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/CONCENTRATION.md
[ballot]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/BALLOT.md
