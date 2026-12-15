# A single affine pair test for the critical stopped-block law

**Proposed elementary reduction.** Use the notation and elementary walk facts of [LADDER](LADDER.md). We identify its stopped-block law as the address law of a centered walk conditioned to stay negative. We then give an exact criterion for a **square-integrable density** in terms of congruences between two independently generated addresses. Only the displacement $3x+1$ is needed. A sufficient estimate for that test would resolve the square-root growth question of LADDER in the positive direction. We leave this estimate open.

Write $c=t_*\ln3$, $p=\theta$, $\pi_0=1-p,\pi_1=p$ and $v=p(1-p)$. A raw walk has increments $\xi_i=e_i-p$ with the bit probabilities $\pi_e$, starts at zero and has sums $S_n$. In this note addresses are read in **outermost-first** order. For $b\ge0$ put
$$
          u(b)=\sum_{n\ge0}\Pr\{S_i>0\ (1\le i\le n),\ S_n\le b\},
                   \qquad u(b)=0\quad (b<0).
$$
In particular $u(0)=1$. Give the bit cylinder W of length n mass
$$
             \pi(W)\mathbf1_{\max_{0\le i\le n}S_i(W)\le b}
                                  u(b-S_n(W)).                    \tag{1}
$$
This is consistent, as proved below. Let $\nu_b$ be the pushforward under the trit address $F_{e_1}F_{e_2}\cdots$, where $F_e x=(3^e x+e)/2$. Its mass is $u(b)\asymp 1+b$. For $b<0$ use the zero measure. **Then $\nu_0$ is the law $\lambda$ of LADDER.**

For a nonnegative integer j and an integer $k\ge1$ define
$$
        C_{j,k}=3^k(\nu_j\otimes\nu_j)
              \{(y,x):y\equiv 3x+1\bmod 3^k\}.
$$
These numbers use unnormalized measures. Define $\rho(z)>0$ for $0<z<1$ by
$$
                  (1-p)e^{p\rho}+pz e^{-(1-p)\rho}=1.             \tag{2}
$$
Then $\rho(z)\sim\sqrt{2p(1-z)/v}$ as $z\uparrow1$. We obtain
$$
 \boxed{\begin{gathered}
    \lambda\text{ has an }L^2(m)\text{ density}\\
             \Updownarrow\\
    \limsup_{z\uparrow1}
       (1-z)\sum_{k\ge1} z^k\sum_{j\ge0}
                             e^{-(c+\rho(z))j} C_{j,k}<\infty.
 \end{gathered}}                                                   \tag{3}
$$
For example, a uniform estimate $C_{j,k}\ll e^{(c-\epsilon)j}$ for some $\epsilon>0$ would suffice. Such a test only charges **different** first letters in the recursive overlap. No pointwise bound on the original row is required.

## 1. The walk law and the address

Reversing the n bits in the summand of $u(b)$ turns the strict prefix test into the event of a new ascending record at n. Thus $u(b)$ counts in expectation the successive ascending record heights at most b, including zero. The increments are iid, bounded by 1 and have strictly positive mean. Their first sum above b has expectation between b and $b+1$, so $u(b)\asymp1+b$ by summing over increments before that crossing. Finiteness follows also from repeated successes of increments above any fixed positive value with positive probability.

For $b\ge0$ one has
$$
                   u(b)=\pi_0 u(b+p)+\pi_1 u(b+p-1).
$$
Indeed append a step to a chronological word with all positive partial sums, including the empty word. Requiring the new sum at most b gives on the right all the nonempty words of the left plus the words stopped at first descent below zero. The latter have total probability one. This proves (1) is consistent. With its total mass divided out, each sample has infinitely many ones almost surely, since $u$ grows at most linearly and the original Bernoulli probabilities of eventually fixed zero strings decay exponentially. The addresses are thus defined almost surely. The measures $\nu_b$ increase with b.

To identify $\nu_0$, read the iid stopped blocks of LADDER in outermost-first order, thus reversed within each block. A concatenation of complete blocks has all nonempty incoming prefix scores negative, by the record decomposition. Fix a nonempty prefix W with this property. To finish its last block one can append in incoming order the reversal of a word V with all chronological partial sums positive, allowing the empty word. Its total score must be less than $-S_n(W)$. These are exactly the completions. In chronological order V stays positive, and the endpoint after the reversed W has the smallest score of the whole path, since all incoming prefixes of W are negative. Conversely any completion must end in a chronological record and V must precede its first descending record. The cuts are unique and no ties are possible. Thus the completion probabilities sum to $\pi(W)u(-S_n(W))$, exactly (1) at zero. This proves the identification.

## 2. Diagonal paths and the first differing bit

Let $D_{b,k}$ be the density of $\nu_b$ on k trits, with $D_{b,0}=u(b)$. Put $N_{b,k}=\int D_{b,k}^2\,dm$. For $b\ge0$ and $k\ge1$, peeling the outermost bit yields
$$
  D_{b,k}(y)=(1-p)D_{b+p,k}(2y)
      +3p\mathbf1_{y\equiv2\bmod3} D_{b+p-1,k-1}((2y-1)/3).
$$
Squaring and substituting $y=(3x+1)/2$ in the cross term gives
$$
 \begin{split}
  N_{b,k}
    &=(1-p)^2 N_{b+p,k}+3p^2N_{b+p-1,k-1}
          +2p(1-p) A_{b,k},\\
  A_{b,k}
    &=\int D_{b+p,k}(3x+1)D_{b+p-1,k-1}(x)\,dm(x).
 \end{split}                                                        \tag{4}
$$
In particular for $j\le b<j+1$,
$$
                     C_{j-1,k}\le A_{b,k}\le C_{j+2,k},             \tag{5}
$$
using $C_{-1,k}=0$. This follows from monotonicity since $D_{j,k}(3x+1)$ uses just $k-1$ trits of x.

Start at $b=0$ and iterate (4) along the diagonal terms. At a word W with all incoming scores negative the remaining headroom is $b_W=-S_{|W|}(W)$ and the multiplier is
$$
                  \pi(W)^2 3^{q(W)}=\pi(W)e^{-c b_W}.            \tag{6}
$$
Here $q(W)$ is its odd count. At k initial trits stop upon reaching the k-th odd bit. The total terminal contribution is bounded absolutely, uniformly in k, because
$\sup_{b\ge0}e^{-cb}u(b)^2<\infty$ and the stopped words have Bernoulli mass at most one. There is no remainder from paths with fewer than k ones at length n as $n\to\infty$. Indeed $N_{b,l}\le3^k u(b)^2$ for $0\le l\le k$, and the Bernoulli count tail tends to zero. The other terms are
$$
      2p(1-p)\sum_{W:\ q(W)<k}\pi(W)e^{-c b_W} A_{b_W,k-q(W)}
$$
over those negative-prefix words, including the empty word.

## 3. The geometric average removes the clock

Multiply by $(1-z)z^k$ and sum over $k\ge1$. In the nonterminal sum a word W now costs an extra $z^{q(W)}$, leaving $(1-z)z^l$ at $A_{b_W,l}$ with $l\ge1$. For each integer $j\ge0$, uniformly near $z=1$,
$$
   \sum_{W:\ j\le b_W<j+1}\pi(W) z^{q(W)}
                            \asymp e^{-\rho(z)j}.                 \tag{7}
$$
All words retain the negative-prefix test. To see (7), tilt the two bit probabilities to the two terms of (2). The expression there is below one at zero and strictly increasing for $\rho\ge0$, giving existence and uniqueness, and Taylor expansion gives the stated equivalent. The new walk has negative drift since its odd probability is smaller. The new word probability is $\pi(W)z^{q(W)}e^{\rho(z)b_W}$. Under this law reverse the negative-prefix test into a descending record. The expected number of descending record depths in $[j,j+1)$ is bounded above and below by positive constants. Indeed the descending depths go to infinity, each overshoot is strictly less than one, and with probability at least $1-p$ the first bit of a new record block already gives an overshoot of p. This proves (7).

Now (5)–(7) show that the nonterminal sum after geometric averaging is comparable to the expression in (3), with constants uniform near one. Shifting the j-index costs only a bounded factor, and for the lower estimate use the bands starting at $j=1$. Finally the sequence $N_{0,k}$ is nondecreasing by conditional averaging. Its geometric averages are bounded near one exactly when all terms are bounded. By the $L^2$ martingale criterion on the increasing trit partitions this is exactly the density condition in (3).

The reduction is specific to the stopped law. The original iid critical address law has much larger diagonal terms, since its walks have no imposed score bound.
