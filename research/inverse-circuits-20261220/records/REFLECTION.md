# The other end of exactly the same residue list

**PROPOSED, SOURCE-QUALIFIED.** Use the words and representatives of [Ballot](BALLOT.md). Assume the translated comparison [PR 248, Renewal (14)][renew] including uniformity in arbitrary integer translates. With $t=m^3,h=m^2,N=2^t$, the positive rule has success density p and
$$
 \begin{aligned}
 \sum_w \frac{1}{N-x(w)} &= \log(4/3)+O(1/m),\\
 -\frac{\pi}{N}\sum_w\cot\left(\frac{\pi x(w)}N\right)
                                  &\longrightarrow p\log(4/3).  \tag{1}
 \end{aligned}
$$
Thus the list has a full nonzero reciprocal contribution at its upper endpoint, independent of the ordinary conjecture. Any putative small-residue proof insensitive to reflection would also wipe out that contribution. In particular, absolute values of all Fourier coefficients of the list, even with multiplicities, agree for it and its reflection.

## 1. Why the opposite singularity is computable

For this proof only, consider
$$
          T_-(x)=x/2\ \ (x\text{ even}),\qquad
          T_-(x)=(3x-1)/2\ \ (x\text{ odd}),\qquad x\ge1 .
$$
On the signed integers this is $-T(-x)$ where T is the positive-sign formula extended by parity. The representatives of the same departure words are $N-x(w)$, since x is nonzero and reflection preserves parity. Write $Q_i^-$ for the corresponding count. Every launch of the minus rule satisfies
$$
            1\le T_-^i x\le 3^{Q_i^-}2^{-i} x,\qquad
                2Q_i^--i\ge(2/\gamma-1)i-2\log_2 x/\gamma .
$$
Thus every fixed launch eventually crosses **every** positive centered height. No classification of the cycles of this map is needed.

Here are the necessary modifications of Flux, Octaves and Concentration, to ensure the difference of sign is covered by the inputs.

* Use score $11i-20Q_i^-$ and **no lower cutoff** ($L=0$). At any strict record y a suffix of length s starts at $v\ge y\kappa^{-s}$ with $\kappa=3^{11/20}/2<1$. The record chain of every launch therefore stops, and every terminal has no positive crossing. There is no lower boundary term.
* The enclosing interval is now $Ry\le z\le R(y+C)$ and $1\le z/(Ry)\le\exp(C'/y)$. For the second estimate sum $-\log(1-1/(3v))\ll1/v$ over odd inputs and use the preceding geometric bound. The even predecessor is unchanged. The odd one is $(2z+1)/3$ on class 1 modulo three. Its weight multiplier is $3z/(2z+1)$ in the harmonic recurrence.
* The translated comparison for $(Q_l^-,T_-^l x)$ on an arbitrary interval follows from the positive one. Reflect in a multiple D of $2^l$ larger than every integer of this interval. On the reflected interval the positive count is the same and $T^l(D-x)=3^{Q_l^-}D/2^l-T_-^l x$ by the parity affine identity. This transforms an arbitrary test on the pair into a test on the positive pair. Congruence classes are permuted. The positive comparison is uniform in the location of the reflected interval.
* Thus Flux (7) holds for the minus rule and $y\ge1$. In Octaves (2) the real coordinate belongs to $[0,M]$ instead of $[-M,0]$. The threshold moves by half a unit in the other direction, with the same one-integer error. This proves the additive local estimate, including its summable grade tails, for the minus rule. The upper bounds and time concentration in Flux §4 give $\sum_y H^-(y)=c$ over its terminal set, using the same disjointness and harmonic cutoff proof. The terminal summability argument uses the no-crossing condition at all dates. Neither the unit lower bound nor a natural mean theorem is needed. Concentration §1 uses the envelope and an enclosing interval of bounded ratio, both just verified, and the remaining argument uses only contraction and the identical parity bijection.
* Now use Ballot §§2–3. Every terminal has $b_s^-\ge s/10$, so every positive level k has $k\le s_k\le10k$ and $M^-(y)=\infty$. Its contribution to the smoothed formula is always the full one. Its total is $2c+O(1/m)$ as claimed.

## 2. Odd Fourier information

The function $\pi\cot(\pi u)-1/u+1/(1-u)$ extends continuously to both endpoints of the unit interval. Consequently the cotangent sum in (1) differs from the upper-end sum minus the lower-end sum by $O(\#\{w\}/N)$. The error is at most $O(\exp(-h^2/(2t)))$ by the fair binomial tail. This proves (1) by Ballot (2). Equivalently, its finite left side is
$$
 -\frac{\pi}{N}\sum_{a=1}^{N-1}
            \left(1-\frac{2a}{N}\right)
              \sum_w\sin(2\pi a x(w)/N).                          \tag{2}
$$
Indeed sum $z^a$ and $az^a$ at $z=e^{2\pi i x/N}\ne1$ by the finite geometric series and its derivative. Taking the imaginary part gives the identity. The symmetric frequency magnitudes disappear entirely from the comparison between the two ends. No lower bound reaching $\log(4/3)$ for (2) is proved here.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
