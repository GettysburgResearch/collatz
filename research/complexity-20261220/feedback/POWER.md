# A polynomial estimate for the frequency argument

20 December 2026. **Proposed proof for independent review.** This is an alternative to the sparse-date lemma in [CORRELATION](../programs/CORRELATION.md). It uses the signed transitions of [SENSITIVITY](../programs/SENSITIVITY.md). The additional steps are to choose a scale by sorting the gaps, to let the next time interval depend on the current integer, and to average the reciprocal number of transitions.

**Claim.** Let $s_d$ count changes between successive binary bits at positions $0$ through $d-1$, including the change against an initial zero below bit zero. For every $d\ge H\ge1$ and every odd $v\bmod 2^d$,
$$
          \frac1H\sum_{q=0}^{H-1}\frac1{s_d(3^q v)}
                      \le C H^{-\gamma},\qquad \gamma=1/100.          \tag{1}
$$
The constant is absolute. In particular the fraction of dates with $s_d\le S$ is at most $CS H^{-\gamma}$. Section 5 explains how (1) gives polynomially small correlation with AC⁰.

## 1. Finite signed expansions

For any nonzero ordinary signed integer $u$, use its infinite binary expansion, eventually all zeros or all ones as appropriate. Put $b_{-1}=0$. Then
$$
                    u=\sum_{i\ge0}(b_{i-1}-b_i)2^i.
$$
Only finitely many terms are nonzero. The identity follows by telescoping modulo every power of two. The nonzero digits alternate in sign, starting with $-1$. Conversely **any** such finite list on distinct increasing positions is the transition expansion of its integer sum. Indeed the prescribed transitions determine valid bits starting at zero, and telescoping verifies the represented value. Write $s_\infty(u)$ for the number of these digits. Dividing by the full power of two in $u$ leaves this count unchanged.

If the outer indices are $A,B$, the valuation is $A$ and
$$
                         2^{B-1}\le |u|\le2^B.
$$
This follows by alternating signs from the top down. The sign of the top digit is the sign of $u$.

## 2. Separated groups evolve independently for a while

Split the ordered support into consecutive groups at gaps of at least $g$ positions, where the gap is the difference of the two indices. A group may start with $+1$. Multiply its digits by a sign $\sigma$ to make the first digit $-1$, and call the resulting integer $u_i$. Its expansion is precisely the oriented group by Section 1.

For $0\le t<g/8$, multiply each $u_i$ by $3^t$ and restore the orientation $\sigma$ to the resulting transition digits. Their lowest index is unchanged by oddness of 3. Their highest index is at most $B+2t+1$ for a group originally ending at $B$, by the two magnitude bounds. For $t\ge1$ this is strictly below $B+g$. For $t=0$ use the original digits. Thus no groups overlap. Both first and last signs after reorientation are unchanged, since the first canonical sign is fixed and multiplication preserves the integer's sign. Concatenating the groups therefore gives an alternating list starting with $-1$. It represents $3^t u$, hence is the actual transition expansion. In particular the counts add exactly.

## 3. Induction on the length of a time interval

We first prove, for every nonzero signed integer $u$,
$$
              \sum_{q=0}^{H-1}\frac1{s_\infty(3^q u)}
                      \le C_0 H^{1-\gamma}.                          \tag{2}
$$
Take $C_0$ large enough for $H<1000$. Use strong induction on $H$, dividing out powers of two so $u$ is odd. Put $h=\lfloor H/8\rfloor$. Reserve the first $h$ dates. Starting at $q=h$, repeatedly apply the following operation while $q<H-h$.

The expansion of $3^q u$ starts at index zero and has highest index at least $q$, since $|3^q u|\ge3^q$. The gaps between consecutive support points thus sum to at least $h$. Cap each gap at $h$ and sort the resulting numbers as $g_1\ge g_2\ge\cdots$. Their sum is still at least $h\ge H/9$. Some $i\ge1$ satisfies
$$
                (i+1)g_i^\gamma\ge\tfrac32(H/9)^\gamma .           \tag{3}
$$
Otherwise their sum would be less than $(H/9)\sum_{i\ge1}(3/(2(i+1)))^{100}< H/9$, using the first term and the integral bound for the tail.

Split at those $i$ gaps to get $J=i+1$ groups. Take an interval of length $L=\lceil g_i/8\rceil$ starting at $q$. We have $1\le L\le h$, so it fits. Furthermore
$$
                         J L^\gamma\ge\frac{3/2}{72^\gamma}H^\gamma
                                       >1.4H^\gamma .
$$
For each of its dates $q+t$ the new transition count is the sum of $J$ counts from Section 2. For positive $s_i$, Cauchy–Schwarz gives $1/\sum_i s_i\le J^{-2}\sum_i 1/s_i$. Apply (2) at the smaller length $L$ to each oriented group. The interval contributes at most
$$
                       C_0 L^{1-\gamma}/J
                                 \le (C_0/1.4)L H^{-\gamma}.
$$
Advance $q$ by $L$ and repeat, recomputing all gaps at the next starting date.

The remaining final interval has length at most $h$. Apply the induction hypothesis to it and to the initial interval separately, with their respective starting integers. The full sum is at most
$$
    C_0 H^{1-\gamma}\left(2(1/8)^{1-\gamma}+1/1.4\right)
                 < C_0 H^{1-\gamma}.
$$
This proves (2).

## 4. Keeping only the low bits

Start at date zero and let $R$ be the number of dates left. At the current date $q$ use the positive representative of $3^q v\bmod 2^d$ and its full signed expansion. Within the first $d$ positions take all gaps between consecutive nonzero digits and **include the gap from the last such digit to position $d$**. Their sum is $d$, since the first digit is at position zero.

Cap each gap at $R$ and sort them in decreasing order. Their sum is at least $R$. Some $i\ge1$ has $i g_i^\gamma\ge R^\gamma/2$ since $\sum_{i\ge1}(1/(2i))^{100}<1$. Cut at the selected $i$ gaps. A cut at the last boundary means separating off everything at positions at least $d$, if present. The first $i$ groups are all below a selected gap. On taking $L=\lceil g_i/8\rceil\le R$, every digit of those groups remains below $d$ throughout the next $L$ dates by Section 2, regardless of the remaining uncounted top group. Their count is therefore a lower bound for the truncated count.

Use (2) on these $i$ groups with the same reciprocal inequality. The contribution is at most $C_0 L^{1-\gamma}/i\le 2\cdot 8^\gamma C_0 L R^{-\gamma}$. Advance by $L$ dates. The sum of $L R^{-\gamma}$ over these intervals is at most $\int_0^H x^{-\gamma}\,dx$, by integrating on $[R-L,R]$ at each step. This proves (1).

## 5. Consequence for ordinary bit-length parity

Use the definitions and Fourier identities of [CORRELATION §§2–4](../programs/CORRELATION.md#2-small-fourier-mass-of-the-true-residual-on-sparse-frequencies), with $p=\lfloor N/2\rfloor$ and $d=N-p+1$. Put $H=\lfloor\sqrt p\rfloor$. For a fixed odd Fourier frequency $k$, partition the binomial range into consecutive intervals of length $H$, extending the final one if needed. On each interval, (1) bounds the unweighted sum of $1/s_d(3^q k)$ by $C H^{1-\gamma}$. The sum of the maxima of the binomial point probabilities on the intervals is $O(1/H)$. Indeed for a unimodal sequence this sum is at most the sum of interval averages plus its total variation, at most $1/H$ plus twice the largest point mass. Thus
$$
            \mathbb E_Q[1/s_d(3^Q k)]\ll N^{-\gamma/2}.
$$
All spectrum of $A_x$ is at odd frequencies. Hence after averaging over the low bits $x$, the sum of $|\widehat A_x(k)|^2/s_d(k)$ over odd $k$ is $O(N^{-\gamma/2})$. The predictor estimate of CORRELATION §3 bounds the sum of $s_d(k)|\widehat B_x(k)|^2$ by $\operatorname{polylog}(N)$ for every $x$. Weighted Cauchy–Schwarz in Parseval, with the same leading-bit factor four, now gives
$$
     |\mathbb E\, C_N(X)(-1)^{T^N X}|
                \ll N^{-1/400}\operatorname{polylog}(N)
$$
for every fixed nonuniform AC⁰ predictor family. This concerns uniform positive $N$-bit inputs and does not give a lower bound against threshold gates. $\square$
