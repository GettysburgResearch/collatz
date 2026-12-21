# One Hamming layer, no endpoint constraint

**PROPOSED, SOURCE-QUALIFIED.** We use [Flux](FLUX.md), [Octaves (3)](OCTAVES.md) and [Concentration (1)](CONCENTRATION.md), hence [PR 248, Renewal §7][renew]. This argument does not need the new tilted estimates. It changes the observable from [PR 248, Bridge][bridge] and [Heat][heat]. In particular the range includes the singular end near zero and all larger launch scales, there is no interval around a prescribed real ratio, and we impose no terminal trits.

For each m take every binary word of length $5m$ with exactly $3m$ ones. Write their positions as $0\le i_1<\cdots<i_{3m}<5m$ and set
$$
       x(w)=\left[-\sum_{j=1}^{3m}2^{i_j}3^{-j}\right]_{2^{5m}},
                \qquad W_m=\sum_w\frac{1}{x(w)}.                 \tag{1}
$$
The brackets give the least nonnegative residue, using ordinary modular inverses of 3. All these integers are nonzero. There is **no binomial normalization**.

## 1. Conclusions

For $T(2u)=u,\ T(2u+1)=3u+2$ on positive integers and the first hitting time $\tau$ of 1,
$$
 \boxed{\begin{split}
   \text{Every positive integer reaches 1}
     &\ \Longleftrightarrow\ \liminf_m W_m=0\\
     &\ \Longleftrightarrow\
             \lim_{N\to\infty}\frac1N\sum_{N\le m<2N}W_m=0 .
 \end{split}}                                                    \tag{2}
$$
In fact $\sum_{N\le m<2N} W_m=O(N)$ unconditionally under the inputs. Every failure forces a positive lower bound at **all sufficiently large m**. More quantitatively, with $p$ the natural density reaching 1,
$$
   c_1(1-p)\ \le\ \liminf_m W_m
     \ \le\ \limsup_{N\to\infty}\frac1N\sum_{N\le m<2N} W_m
     \ \le\ c_2(1-p).                                             \tag{3}
$$
A [moving interval version](WINDOW.md) has an exact constant.

For any fixed $0<\beta\le1$ one also has
$$
 \boxed{\quad W_m\le\exp(-\Omega(m^\beta))
         \ \Longleftrightarrow\
         \tau(x)=O((1+\log x)^{1/\beta})\text{ for all }x.\quad}  \tag{4}
$$
The equivalence with decay faster than every inverse polynomial and time smaller than every positive power of x holds as well. The upper bound needed for universal convergence is still open. Even a single finite m with very small $W_m$ does not give (2).

## 2. The exact population

The parity bijection, or the affine formula $2^t T^t x=3^j x+D(w)$, gives
$$
                 W_m=\sum_{\substack{0<x<2^{5m}\\ Q_{5m}(x)=3m}}1/x .
$$
Each parity tape occurs once. The all-zero tape is the only one giving the zero residue. In the rest of this note take $a/b=5/8,L=64$ in Flux. These parameters satisfy (4) there since $m_L=43$ and $(3\cdot43+1)^5<2^8\,43^5$. Every x through 64 reaches 1, as checked directly in [the replay](check_five.py). Their maximum first hitting time is $B=71$.

For a terminal $y\in\mathcal T$ put $r_s(y)=Q_s(y)-s/2$. If $\tau(y)>s+B$, then $\sigma(y)>s$ and $r_s(y)\ge s/8$. Indeed a first strict crossing from y would reach at most 64 and be followed by at most B steps to 1. Also $r_s\le s/2$ always, $|r_{s+1}-r_s|=1/2$, and if $\tau(y)<\infty$ then $r_s\le(\tau(y)+1)/2$ for every s by the alternating cycle.

Consider any launch above 64 with last record at time J and terminal y. If $J\le5m$ put $s=5m-J$. The count condition in (1) is exactly
$$
                 Q_J-J/2=m/2-r_s(y).                             \tag{5}
$$
This identity permits different tail lengths s at the same m, which is why one small exceptional integer can contribute on the scale of a constant.

## 3. Uniform lower bound

For $\tau(y)>5m+B$ the walk $r_s$ reaches $m/2$ at some $s_0\in[m,4m]$. Use all integer $s_0\le s<s_0+\sqrt m$. Then $J=5m-s\asymp m$ and (5) asks for an integer grade within $\sqrt m$ of its fair mean. For each **unit** y at most $2^{m/2}$, all strict record launches at this grade are below $2^{5m}$ because $x\le2^J y$. By Octaves (3) and Flux §3 the incoming harmonic mass is $\gg 1/(y\sqrt m)$ uniformly for all sufficiently large m. All of these launches count. They have last record y at date J, unique over the selected s and y. Summing yields
$$
              W_m\gg
         \sum_{\substack{y\in\mathcal T,\ 3\nmid y,\ y\le2^{m/2}\\
                                \tau(y)>5m+B}}1/y.                \tag{6}
$$
This uses a full window of length $\sqrt m$ at the *same* Hamming layer, removing the individual local factor. In particular a failed terminal cannot disappear along any subsequence. Taking finite lower sums gives the left of (3) by Flux (2).

## 4. Uniform upper bounds

The fixed starts through 64 eventually contribute nothing since their centered counts are bounded. Contributions with $J\ge5m$ have total weight $O(e^{-c_3m})$ by Concentration (1) with $u=m/2$, summed over at most $5m$ octaves. Here and below each octave's harmonic weight is at most its ordinary probability and the polynomial factor is absorbed by reducing the exponent. For $65\le x<128$ use the deterministic bound $J\le\log_2(127)/\log_2(1/\kappa)$, so a large record deviation is impossible for large m.

For $J<5m$, (5) shows that $\tau(y)\le m/2$ also costs $O(e^{-c_4m})$, since the deviation up to the last record is then at least $m/4-1$. For the remaining terms use the bound $C/(y\sqrt{J+1})$ from Octaves (3) and sum over J. Consequently
$$
                 W_m\le C e^{-c_5m}
                         +C\sqrt m \sum_{y\in\mathcal T:\,\tau(y)>m/2}1/y .
                                                                    \tag{7}
$$

To remove the factor $\sqrt m$ in the mean, fix y and s in (5) and sum over $N\le m<2N$ with $J=5m-s\ge0$. By the second bound of Octaves (3), after multiplying by y this is at most
$$
      C\sum_{J\ge0}\frac1{\sqrt{1+J}}
         \left(1+\frac{|J-(10r_s-s)|}{10\sqrt{1+J}}\right)^{-4}
               \le C'.                                          \tag{8}
$$
For the last estimate, on $J+1$ comparable within a factor two to $1+|10r_s-s|$ sum the integrable profile on its own square-root scale. Else the distance is at least a constant times $J+1$ apart from bounded J, giving a convergent series. There are at most $10N+1$ possible s. Hence
$$
    \frac1N\sum_{N\le m<2N}W_m
        \le C e^{-c_6N}+C\sum_{y\in\mathcal T:\,\tau(y)>N/2}1/y . \tag{9}
$$
The terminal sum is summable by Flux (3). Its limit is the sum over failed terminals, including nonunits. To relate this limit to the H weights in (3), we must account for nonunits even when $J=0$.

## 5. Nonunits and the upper constant

A failed nonunit terminal y has no finite crossing. It is odd, so $v=Ty$ is a unit. Regard its successive records above 64 starting at v. Since $d_1(y)=-3$ and $d_i(y)\le0$ forever, the score at v can set at most three positive strict records. It never reaches the cutoff. Its final terminal z is a failed unit, with $z\le v\le 2y$. The mapping to z need not be injective. To bound the total weight over its preimages, use Flux §2 and the same first-crossing estimate as [Tilt (4)](TILT.md). For each unit terminal z the total $1/v$ over all starts v whose record chain gets there in exactly k crossings is at most $C^k/z$. Indeed one crossing has bounded total coefficient $\sum_{v:S(v)=z}z/v$ by the exponential tail in the length, and the bound composes by positivity. The odd predecessor y of v is unique and $1/y\le 2/v$. Summing $0\le k\le3$ proves
$$
      \sum_{\mathcal U}1/y\ll \sum_{\mathcal U,\ 3\nmid y}1/y\ll1-p .
$$
This handles the entire nonunit contribution in (9), including $J=0$, and proves (3). Positivity for any individual failure follows also from Flux §5. This proves (2).

## 6. Worst-case time

Under the asserted time bound the sum in (7) is exponentially small in $m^\beta$ by Flux (3), proving one direction of (4). Conversely, an upper bound on $W_m$ gives the same form of bound on $\sum_{y\in\mathcal T,\ 3\nmid y,\ \tau(y)>5m+B}1/y$ by (6) and the exponentially small size tail above $2^{m/2}$. A single unit terminal then costs at least $1/y$. Any unit x reaches its terminal in $O(\log x)$ steps at no larger size, unless already in the finite cutoff. A multiple of three reaches a unit within $1+\log_2 x$ steps at size at most $2x$. This gives the uniform conclusion. The identical comparison for all inverse powers gives the subpower equivalence as in [Deadlines §3](DEADLINES.md).

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
[heat]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/HEAT.md
