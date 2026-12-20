# A linear entropy cost for two independent clocks

**Proposed theorem.** Keep the notation of [Beyond](BEYOND.md). Write $h=h_2(\alpha)$. There are absolute constants $C>0$ and $\varepsilon_0>0$ such that for every fixed $0<\varepsilon<\varepsilon_0$, with $N=n+\lfloor\varepsilon n\rfloor$, at least
$$
                     2^{(h-C\varepsilon-o(1))n}                    \tag{1}
$$
positive integers $x<2^n$ satisfy
$$
\begin{split}
   T^i(x)&>x &&(1\le i\le N),\\
   T^i(x)&\ne T^j(m) &&(0<m<x,\quad 0\le i,j\le N).
\end{split}
$$
For the restricted test $j\le i$ this bound holds on the top octave $[2^{n-1},2^n)$. The estimate improves the $O(\sqrt\varepsilon)$ loss from a single bias in [Quadratic](QUADRATIC.md). We use only its elementary observation (3) about the initial translation. The quadratic first-failure estimate for a single bias is independent of this proof.

## 1. Estimate at the end of a higher-bias segment

Use independent symbols with fixed bias $p\in(\alpha,P)$ for the first m steps and a fixed higher bias $P=3/4$ thereafter. At $t=m+D$, $D\ge2$, we claim
$$
    \Pr(\text{first failure at }t)\le C_0(t+1)^4 e^{-c_0 D} .       \tag{2}
$$
Here $c_0,C_0>0$ are absolute, **uniform in p**. The test and coupling are exactly those of [Beyond §§1–2](BEYOND.md#1-quantifiers-and-first-failure).

Write the first failing word as $zu$, $|z|=d$, $|u|=s=t-d$ and take the competing v, count excess $\ell$ and translation k as there. For each d condition on z. By [Quadratic (3)](QUADRATIC.md#1-only-polynomially-many-translations), for each $0\le\ell\le d$ there are at most $4t+1$ possible k fixed by this conditioning. For each such possibility the exponent $e_i$ of the coupled trajectories on u starts at $-\ell$. With $\theta=\alpha/(1-\alpha)>1$,
$$
                  \mathbb E[\theta^{e_i}\mid z]\le\theta^{-\ell}
                    \qquad(0\le i\le s).                           \tag{3}
$$
Indeed a mismatch is known before the next symbol. At that step the increment is $+1$ with probability at most $1-\alpha$ and $-1$ otherwise. The expected factor is at most $(1-\alpha)\theta+\alpha/\theta=1$. At a match the increment is zero.

Put $r=\lfloor D/2\rfloor$. If $s<r$, z contains at least the first half of the high-bias segment. Its part of length m has nonnegative score by first failure. Except with probability $O(e^{-cD})$ the rest has score at least $(\lambda P-1)D/4$ by Hoeffding for each d. Hence $\ell\ge S(z)/\lambda\gg D$. For $s>0$, (3) makes $e_s=0$ exponentially unlikely. For $s=0$ the positive score already excludes failure against the empty word.

If $s\ge r$, expose the first $s-r$ symbols of u. By (3), $e_{s-r}>\kappa r$ costs at most $\theta^{-\kappa r}$ for any fixed $\kappa>0$. For the remaining cases condition on the exposed symbols. The final r symbols are still independent with bias P before the witness test.

The first-visit proof in [Beyond §2](BEYOND.md#2-a-uniform-collision-estimate) on these r symbols gives cost $O(e^{-cr})$ for a first visit to $(0,0)$ at the end, provided $\kappa$ is sufficiently small. We give the modifications explicitly.

* For at least $\delta r$ mismatches, the sum of their increments must be at least $-\kappa r$ to reach zero. Choose the same sufficiently small fixed $\delta>0$ as in the swap argument for bias P, then $0<\kappa<(2P-1)\delta/2$. For any $l\ge\delta r$ mismatches the required sum exceeds its independent mean $(1-2P)l$ by at least $(2P-1)l/2$. The predictable mismatch sampling bound and Hoeffding give the exponential cost after summing over l.
* For fewer mismatches the logarithmic telescoping argument applies from the first exponent-zero date in the last r steps. The translation at every exponent-zero date is integral by the original coupling. If no such date occurs before the end, all r positions are counted by the nonzero-exponent test. Thus the score estimate and the resulting requirement of many nonzero-exponent matches are unchanged.
* For the swaps use blocks within the last r steps and the original global $P_i=\lambda\min(V_i,U_i+\ell)-i$ of Beyond, with counts including the exposed past. Only its increments enter the block selection. Identity (5) there has a fixed contribution from the exposed past, and the changes (6) retain their global values. Their ratios on separated scales and the conditional independence of pair orientations are unchanged. Thus the same exponential bound holds.

Combining cases and summing over d, $\ell$, k proves (2).

## 2. Ordinary input digits and the entropy cost

Take $D=\lceil A\varepsilon n\rceil$ with a large fixed A, $m=n-1-D$ and $\varepsilon_0$ small enough that $m\ge n/2$ for large n. The probability of passing through $n-1$ under the two biases is bounded below for each fixed p. Indeed, passing through m already has probability bounded below by [Records §2](RECORDS.md#2-proof-of-the-first-assertion). In the first $b_p n$ further steps the probability of first failure is exponentially small in n. To see this, at date $m+j$ compare with the constant-p law. The likelihood ratio is at most $(P/p)^j$, while the constant-p first-failure probability is at most $C_p e^{-c_p(m+j)}$ by [Beyond (2)](BEYOND.md#1-quantifiers-and-first-failure). Choose $b_p>0$ sufficiently small. At later dates through $n-1$, (2) above gives a total probability tending to zero.

For each passing prefix at $n-1$ prescribe the continuation through N that forces the top digit of x to one and all later input digits to zero. It has conditional probability at least $(1-P)^{N-n+1}$. The mass of passing prefixes whose prescribed extension fails is bounded by
$$
             (1-P)^{-(N-n+1)}\sum_{t=n}^N C_0(t+1)^4
                                              e^{-c_0(t-m)}.
$$
This tends to zero provided $c_0 A>\log(1/(1-P))$, a choice independent of p.

Both segment counts through $n-1$ lie within $n^{2/3}$ of their means except with probability tending to zero. Every such prefix has weight $2^{-m h_2(p)-D h_2(P)+o(n)}$. The prescribed launches are distinct and pass, so there are at least $2^{m h_2(p)+D h_2(P)-o(n)}$ of them. With $\varepsilon_0$ small enough, the last paragraph of [Beyond §3](BEYOND.md#3-exponential-first-failure-and-ordinary-inputs) gives the ordinary earlier-clock exclusion and then the full cumulative exclusion at polynomial loss.

Finally take $p\downarrow\alpha$ **after** the lower exponential limit. The resulting rate is at least
$$
          (1-A\varepsilon)h + A\varepsilon h_2(P).
$$
This proves (1). It does not assert a sharp linear coefficient or a lower bound on the full test in each exact octave.

**Finite replay.** Run `python3 -B check_linear.py` with assertions enabled in this directory. It enumerates the first-failure tree through length 18, using the helper functions of [check_beyond.py](check_beyond.py). It checks (3) of Quadratic for each selected nonempty witness and the zero-exponent score estimate for every possible final segment. There are 4,600 passing words at length 18 and 1,086 first failures over all these lengths. Seven witness and suffix choices have positive entering exponent, illustrating why the first bullet in §1 allows this case. These finite counts do not estimate the constants in (1).
