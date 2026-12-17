# An effective interval exponent from overlapping carry blocks

**Proposed written theorem, using Bugeaud–Laurent.** The stronger numerical exponent in [Frequencies](../coordinator/FREQUENCIES.md) uses the Subspace Theorem. Here a determinant propagates a common rational line along overlapping blocks. The effective gap bound on one such line uses [Bugeaud–Laurent, Theorem 3][BL]. This gives very small but fully specified constants.

Use the shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod 2$. For $m$ independent Bernoulli bits with parameter $p\in[1/2,3/4]$, let $X$ be their unique starting residue modulo $2^m$, and write $\widehat\mu(b)=\mathbb E\exp(2\pi i b X/2^m)$. Put
$$
          \epsilon=2^{-10^{12}},\qquad m\ge 10^6/\epsilon .
$$
Then
$$
 \boxed{\displaystyle
      \sum_{1\le b\le 2^{\epsilon m}}|\widehat\mu(b)|
           \le 2^{0.02\epsilon m}, \qquad
      \Pr(X\in J)\le 100\,2^{-0.98\epsilon m} .}                   \tag{1}
$$
Here $J$ is any interval of at most $2^{(1-\epsilon)m}$ consecutive residues. The scale is far beyond computation. The proof controls a sum over ordinary frequencies, which allows exceptional individual frequencies. [Weaver–Wren 90][WW90] and [91][WW91] give individual bounds on a conditioned survivor law. Their use of a valuation estimate with a height in the denominator of the auxiliary parameter is relevant here. The proof below uses no Fourier estimate from those papers.

## 1. A fixed path

Put $\Delta=2\lceil\epsilon m/2\rceil$, so
$$
       \epsilon m\le\Delta\le1.000002\,\epsilon m .
$$
For each even $i$, let $Q_i$ count the ones before time $i$. At a full pair put $g_i=Q_{i+2}-Q_i$. Follow [Frequencies §1](../coordinator/FREQUENCIES.md) and set
$$
 \theta_i(b)=d_i(b)/2^{m-i}\in[-1/2,1/2),\qquad
             3^{Q_i+1}d_i(b)\equiv b\pmod{2^{m-i}},\qquad
 c_i(b)=3^{g_i}\theta_{i+2}(b)-4\theta_i(b).
$$
Define $\theta_i$ at all even endpoints and $c_i$ on full pairs. Each $c_i$ is an integer of absolute value at most six. Mark a pair date if $|\theta_i|\ge1/16$. Then $c_i=0$ when both phases have size below $1/16$. Write $R(b)$ for the total number of marked dates.

Fix a path satisfying
$$
                   Q_t\ge t/4\quad(16\Delta\le t\le m).
                                                                    \tag{2}
$$
We claim that the set
$$
             B=\{1\le b\le2^{\epsilon m}: R(b)<400\Delta\}
$$
has at most $2^{0.01\Delta}$ elements. Suppose it has more. Use all blocks $[s,s+4\Delta)$ with $s$ a multiple of $\Delta$, $s\ge16\Delta$, $s+4\Delta\le m/2$. Call a block good if at least half of $B$ have at most $\Delta/10000$ marked dates in it. All other blocks are bad. Each date occurs in at most four blocks, so there are at most
$$
                  4\cdot400\cdot20000=32\,000\,000
$$
bad blocks.

Every good block admits a pair of distinct $b,b'\in B$ having the same carry list throughout the block. Indeed, among the $2\Delta$ carries there are at most $2\Delta/10000+1\le 2\Delta/8000$ nonzero entries for each of the indicated frequencies, allowing the last endpoint. The number of such lists is at most
$$
       2^{2\Delta(h_2(1/8000)+(\log_2 12)/8000)}
                       <2^{0.006\Delta}<|B|/2
$$
by the binomial entropy bound, with $h_2$ binary entropy.

## 2. Propagating a line

For each good block $[s,t)$, $t=s+4\Delta$, choose any such collision. Write $d=b-b'$ and $D_i=d_i(b)-d_i(b')$. Equality of the carries gives
$$
  D_s=3^{Q_t-Q_s}D_t,\qquad
  x=3^{Q_t+1}D_t,\qquad y=x-d,\qquad
  2^{m-s}\mid y,\qquad |D_t|\le 2^{m-t},\qquad 0<|d|\le 2^\Delta.
                                                                    \tag{3}
$$
The divisibility follows from $x=3^{Q_s+1}D_s$. We have $x\ne0$ since $2^{m-s}>|d|$, and $y\ne0$ by (2) and the size of a nonzero $x$.

Consecutive good blocks in the list, with $s_2=s_1+\Delta$, give
$$
        2^{m-s_2}3^{Q_{t_1}+1}\mid x_1y_2-x_2y_1 .
$$
But $x_1y_2-x_2y_1=x_2d_1-x_1d_2$. By (3) its absolute value divided by this divisor is at most
$$
     2^{\Delta+s_2-t_1}
      +2^{\Delta+s_2-t_2}3^{Q_{t_2}-Q_{t_1}}
          \le 2^{-2\Delta}+2^{-3\Delta}3^\Delta<1.
$$
Thus all collision vectors along any uninterrupted string of good blocks lie on the same rational line. The two frequencies producing the collision may change at every block.

Let $s$ start the first block of that string and $t$ end the last block. Take a primitive integer vector $(U,V)$ on the line. Every chosen $(x,y)$ equals $g(U,V)$ for an integer $g$ with $1\le |g|\le2^\Delta$, by (3). It follows using the first and last block separately that
$$
  V=2^{m-s-\Delta}v,\qquad
  v_3(U)\ge Q_t+1-\Delta,\qquad
  U=d_*+2^{m-s-\Delta}v,\qquad d_*=U-V,\quad 0<|d_*|\le2^\Delta.      \tag{4}
$$
Here $v_3$ is the additive valuation with $v_3(3)=1$. In particular $3\mid U$, so $v,d_*$ are units at three. Also $U$ and $d_*$ are odd, since $V$ is even and the vector primitive. Set $H=s+\Delta$. From the first block,
$$
      |V|\le3^{s+4\Delta+1}2^{m-s-4\Delta}+2^\Delta,
           \qquad \log_2 |v|\le4H.                              \tag{5}
$$

## 3. The effective gap bound

We show that
$$
                           t<2^{100}H.                           \tag{6}
$$
Put $D=m-s-\Delta>0$ and $\alpha=-d_*/v$. Thus $v_3(U)=v_3(2^D-\alpha)$. If $2,\alpha$ are multiplicatively independent, apply [Bugeaud–Laurent, Theorem 3, pp. 3–5 of the author PDF][BL] in the rational field at $3$. The field parameter is one, the common order modulo three is two, and the exponents are $D,1$. For natural logs use the allowed height parameters
$$
          \log A_1=\log 3,\qquad \log A_2=4H,
$$
since the logarithmic height of $\alpha$ is at most $4H$ by (4)–(5). The auxiliary parameter $b'=D/(4H)+1/\log 3$ satisfies
$$
       \max\{\log b'+\log\log 3+0.4,\ 10\log 3,\ 10\}\le10^{12}
$$
by $m/H\le1/\epsilon$. The theorem gives
$$
       v_3(U)\le
            \frac{24\cdot3\cdot2}{2(\log 3)^4}
            (\log 3)(4H)10^{24} < 3\cdot10^{26}H .              \tag{7}
$$
Compare the same specialization in [Weaver–Wren 90, Appendix A][WW90].

For dependent bases, rational factorization and the odd numerator give $\alpha=\pm2^{-k}$ for some $0\le k\le4H$. In this case $v_3(U)\le 1+\log_3(D+k)$ by factoring $2^{2(D+k)}-1$ and using $v_3(4^j-1)=1+v_3(j)$ for $j\ge1$. This is smaller than the right side of (7), again by $m/H\le1/\epsilon$. Thus (7) holds in both cases. Now (2) and (4) prove (6).

Read the block starts in order, advancing by a single bad block or by a maximal string of good blocks. An advance from $s$ to $s'$ satisfies
$$
                 s'+\Delta\le2^{101}(s+\Delta)
$$
by (6), including the first unused start beyond the list. There are at most $64\,000\,001$ advances. Starting at $16\Delta$, the final $s'+\Delta$ is therefore at most
$$
              17\Delta\,2^{101\cdot64\,000\,001}<m/3.
$$
But the maximality of the block list requires $s'>m/2-4\Delta$, a contradiction. This proves the fixed-path claim.

## 4. Averaging

Conditional on the pair totals and a possible last bit, mixed pairs have independent fair orientations. The two possible source residues when flipping the orientation of a mixed pair at $i$ differ up to sign by $2^i3^{-Q_i-1}\bmod2^m$. This follows from the parity formula
$$
       X=-\sum_{j<m}e_j2^j3^{-Q_{j+1}}\pmod{2^m}.
$$
Thus $|\widehat\mu(b)|\le\mathbb E\prod_{i:g_i=1}|\cos(\pi\theta_i)|$. At a marked date the factor is at most $0.99$. The mark is determined before drawing that pair and the conditional probability of mixing is at least $3/8$. If $M_i$ denotes its mark indicator then
$$
    \mathbb E\prod_i
      \frac{0.99^{M_i\mathbf1_{g_i=1}}}{(1-0.00375)^{M_i}}\le1
$$
by successive conditional expectations. Hence the cost for $R(b)\ge400\Delta$ in this bound is at most $e^{-1.5\Delta}$. Failure of (2) costs at most $\sum_{t\ge16\Delta}e^{-t/8}<9e^{-2\Delta}$ by Hoeffding's inequality. Summing these error bounds over at most $2^\Delta$ frequencies costs less than one. Apply the fixed-path count to the rest to get the first bound of (1).

For $K=\lfloor 2^{\epsilon m}/4\rfloor$, the Fejér kernel
$K^{-1}|\sum_{j<K}\exp(2\pi i j u)|^2$ is at least $4K/\pi^2$ for $|u|\le1/(2K)$, and has coefficients bounded by one, supported on $|b|<K$. Center this arc on $J/2^m$ and use the first inequality of (1) and conjugate symmetry. This proves the second.

## Scope and checks

The [checker](check_effective.py) verifies the collision and determinant identities over short overlapping blocks and checks the numerical inequalities in the proof on reduced inputs. It does not test the theorem at its onset. The argument is effective at the Fourier level. Downstream inputs with unspecified or ineffective thresholds keep their own status. In particular the result below the counting exponent in [Power](../coordinator/POWER.md) still permits a single positive escape.

[BL]: https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf
[WW90]: https://rstation.ai/problems/collatz/papers/90
[WW91]: https://rstation.ai/problems/collatz/papers/91
