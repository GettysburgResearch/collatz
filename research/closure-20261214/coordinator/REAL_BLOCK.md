# Reading one contiguous block at a specified real endpoint

**Proposed theorem, with the inputs of [RATIONAL_PAIR](RATIONAL_PAIR.md) and [FIBRES](FIBRES.md).** This completes the real half of [CONTIGUOUS](CONTIGUOUS.md). The scales add to one bit per step.

Let the outermost-first word have the law $P=P_x^R$ at a fixed positive integer x. Write $I_a$ for its first a letters and $B_{t,m}$ for its last m through date t, $U_m$ for m fair bits, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. For every fixed $\epsilon>0$ and integers $0\le a\le t-m$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\big(\mathcal L(I_a,B_{t,m}),\mathcal L(I_a)\otimes U_m\big)
  \longrightarrow
  \begin{cases}
   0& m\le(\gamma/2)(t-a)-\epsilon t,\\
   1& m\ge(\gamma/2)(t-a)+\epsilon t.
  \end{cases}}                                                       \tag{1}
$$
The same holds under a fixed absolutely continuous change of P. Under P, for $t-a\gg t$ and $m=(\gamma/2)(t-a)+z\sqrt{t-a}+o(\sqrt t)$, the lower limit is at least $\Phi(2z/\gamma)$.

## 1. Inversion gives a consecutive row

Set $h=\lfloor\sqrt t\rfloor,\ b=m+h$. At each date $s=t,\dots,t+h$ split the word as vu of lengths $n=s-b$ and b with counts q and r. Use $F_u(z)=B_u+A_u z$, $A_u=3^r2^{-b}$ in the real affine convention of FIBRES. In the lower range we have $n-a\gg_\epsilon t$. For fixed q, the admissible v are in bijection with positive integers l such that
$$
                  C_n(l/3^q)=(q,x).                                  \tag{2}
$$
Indeed $l=2^n x-C_v$ where $C_v$ is the affine numerator for the word. The inverse steps $y\mapsto 2y,(2y-1)/3$ on odd-denominator rationals impose the respective parity on their outputs. Thus v reads the forward parities of $l/3^q$ in reverse. In particular the indicators of (2) and all possible $I_a$ are functions of the pair at any date $j\le n-a$.

Put $W=3^q A_u$ and $\theta=3^q B_u$. For each such l the exact probability of vu is
$$
             \frac{2^{-b}}{f(x)}\,W^{-1} f((l-\theta)/W) .           \tag{3}
$$
As usual f is zero on the nonpositive axis. For fixed q each l satisfies (2) for **at most one** n, because any repeat of x would include an odd departure. Thus the sum over n of tests of (2) with arbitrary signs on the prefix cells is a single bounded test. This makes it possible to use qualitative total variation in the next step.

## 2. Room for the comparison

Keep $|q-n/2|\le D\sqrt t$ and require u to satisfy
$$
         \max_{0\le i\le b}|q(u_{1:i})-i/2|\le D\sqrt t .
$$
The losses are arbitrarily small under P uniformly in s for large D and large t, by the coupling of the counting path to a fair path in FIBRES and the maximal inequality for the latter. The u restriction also loses arbitrarily little under $U_b$. Then $B_u\le t\,2^{O_D(\sqrt t)}$ by summing the contributions of each one, $A_u\le 2^{O_D(\sqrt t)}$, $q\asymp t$, and
$$
 \log_2 W=(\gamma/2)s-b+O_D(\sqrt t)\gg_\epsilon t,\qquad
 j-2(q-\log_3 W)=t-a-2b/\gamma+O_D(\sqrt t)\gg_\epsilon t,
 \quad j=t-b-a.                                                    \tag{4}
$$
For fixed q and u, any fixed interval $J\subset(0,\infty)$ of positive finite length in the variable $(l-\theta)/W$ therefore gives a consecutive row to which [RATIONAL_PAIR (1)](RATIONAL_PAIR.md) applies at j. This includes intervals adjacent to zero with the endpoint zero excluded. Uniformly over these parameters its normalized pair law differs by $o(1)$ in TV from that for $1\le l\le3^q$.

Consequently for **any** bounded test H of that pair,
$$
      W^{-1}\sum_{l\ge1} f((l-\theta)/W) H(C_j(l/3^q))
            = 3^{-q}\sum_{l=1}^{3^q} H(C_j(l/3^q))+o(1)               \tag{5}
$$
uniformly for $|H|\le1$. First prove this for a finite step density with fixed bounded support by (4), taking account of the $O(1)$ rounding at each cut. On a compact interval f admits upper and lower step approximations with arbitrarily small integral gap by boundedness and continuity at every nondyadic point. Beyond K the integrals and shifted mesh sums are $O(1/K)$ by the $O((1+z)^{-2})$ bound. The total integral of f is one. This proves (5) without an estimate on the number of words at an individual grade.

## 3. Summing without a rate

Use the single bounded test from §1 in (5), retaining the central q condition separately at each date. Because signs may depend on n and $I_a$, the cost in sum norm over all these cells for this q and u is $o(1)$ before the multiplier $2^{-b}/f(x)$. There are $O_D(\sqrt t)$ q values across all retained dates. Sum in q and u with the multiplier and divide by $h+1$. This gives $o(1)$ average error, for fixed D. The replacement in (5) factors into a measure on $(I_a,q)$ independent of u and the restricted fair b-letter law. Its mass is bounded on average by (3) and the error estimate. Completing the uniform u law, dropping the restrictions under P and taking the prefix marginal costs arbitrarily little as D increases, just as in CONTIGUOUS §4. Every b-letter window used in the comparison contains the required m dates. Projecting and averaging proves the lower range in (1).

## 4. Separation

For the sampled prefix, $-\log_2 P(I_s)=\gamma Q_s+O_{\Pr}(\log(2+t))$ at $s=a,t$ by [WINDOWS §2](WINDOWS.md). Thus the conditional information of the final m letters given $I_a$ is at most
$\gamma(Q_t-Q_a)+O_{\Pr}(\log(2+t))$. The actual count increment differs from a fair count by a tight quantity. Use the event that conditional information is at most $m-t^{1/4}$ as in CONTIGUOUS §5. This proves the upper range and the transition lower bound. Approximation by a density on a fixed prefix gives the claimed absolutely continuous changes as there.

In particular the comparison here is **averaged over** the revealed prefix, even when its length grows linearly with t. Either conditional law may be singular on the full tape. Neither TV assertion allows an extra condition on a prescribed second coordinate of vanishing probability.

