# Four parity blocks give a visit exponent below 0.941

**Proposed written theorem.** The new count uses [the p-adic Subspace Theorem, Theorem 9.2, p. 152][ST] in dimension two. Its threshold is ineffective. We use the divisibility argument at two and three of [Frequencies](../coordinator/FREQUENCIES.md) on differences of ordinary integer offsets. Four independent copies of a parity block control its fourth Fourier moment. In particular the only external arithmetic input in the visit bound is the stated Subspace Theorem.

Use the positive shortcut $T(2n)=n$, $T(2n+1)=3n+2$ and let $Q_j(x)$ count odd departures through $j$ steps. Put
$$
 \gamma=\log_2 3,\quad \rho=1/\gamma,\quad
 \beta=\rho-10^{-7},\quad \eta=10^{-5},\quad
 \zeta=0.9408 .
$$

* **Two grades.** Put $m=4L$ for a positive integer $L$. On every interval $J$ of at most $2^{3L}$ consecutive positive integers,
  $$
    \#\{x\in J: Q_L(x)\ge\beta L,\ Q_m(x)\ge\beta m\}
                            \ll 2^{3\zeta L}.                    \tag{1}
  $$
  There are no other path restrictions.
* **Multiple returns.** On any finite or infinite segment of distinct positive shortcut states, the number at most $Y$ is $O(Y^\zeta)$ uniformly in the segment. For every $s>\zeta$ the sum of $x^{-s}$ over the segment is uniformly bounded.
* **Finite or infinite survival.** With the fixed-cone input of [Floor](../coordinator/FLOOR.md), the proportion of starts through $X$ never falling below $M$ is $O(M^{\zeta-1})$. In fact the same estimate holds through the finite deadline in [Horizon (2)](HORIZON.md). With the further inputs in [Power §3](../coordinator/POWER.md), if all starts below $M$ visit one, its critical probability bound is $11/63+O(M^{\zeta-1})$.

These results leave open the fate of each fixed exceptional launch. They apply to hypothetical escapes and to one period of a positive cycle.

## 1. Integer offsets and their sizes

A word $w$ of $L$ parity bits $e_0,\dots,e_{L-1}$ has prefix counts $q_i$, with $q_0=0$, $q_L=q$. Define
$$
     C(w)=\sum_{i<L} e_i 2^i3^{q-q_{i+1}},\qquad
     V_i=\gamma q_i-i .
$$
The $L$-step affine image is $(3^q x+C(w))/2^L$. Its source residue is
$$
       X(w)=-3^{-q}C(w)\pmod{2^L}.
$$
This is the usual bijection. At the first differing bit $i$ the two residues differ at binary order exactly $i$, by the sum formula. In particular the residue modulo $2^i$ is determined by the first $i$ bits. Given these bits, position $i$ of the residue is either $e_i$ or $1-e_i$.

Let $j$ be the first minimum of $V_i$ on $0\le i\le L$. Split the block there, and partition all its words into groups by $(j,q_j,q)$. For a nonempty group put
$$
      h=V_L-V_j=\gamma(q-q_j)-(L-j)\ge0.
$$
Then every word in it satisfies
$$
                           0\le C(w)\le L\,2^{L+h}.              \tag{2}
$$
Indeed each nonzero summand has binary log $i+\gamma(q-q_{i+1})=L+V_L-V_i-\gamma$. A part of length $\ell>0$ with $k$ ones has parameter $p=k/\ell$. We use the independent bit law with this parameter throughout the part, independently over the two parts. Empty parts are omitted. Using binary entropy $h_2$ with its continuous endpoint values, each word of the group has probability $2^{-S}$ where
$$
                S=\sum_{\rm parts}\ell h_2(p).
$$
Restriction to the group gives a subprobability, so no cost for a small conditioning probability will be needed.

Take four consecutive blocks of length $L$. Fix a nonempty group for each, hence also every block-end count $Q_t$ of the full word. For the block $[s,t)$, $t=s+L$, define the phase for any integer $C$ by
$$
          \phi(C)=\frac{3^{-Q_t} C\bmod 2^{m-s}}{2^{m-s}}
                   \quad\text{in }\mathbb R/\mathbb Z .
$$
The full source divided by $2^m$ is the sum of these four phases with a minus sign. This follows by grouping the terms $-e_i2^i3^{-Q_{i+1}}$ in its residue formula. The phases are independent under the product of the four restricted laws. In what follows retain only tuples of groups satisfying the two grades in (1).

## 2. Small arcs separate nearby integer sums

For any of the four blocks and any arc of length $2^{-L}$, we claim that two distinct integers $C,C'$ whose phases lie in the arc satisfy
$$
                   |C-C'|>2^{(1-\eta)L}                          \tag{3}
$$
for all sufficiently large $L$, uniformly in the groups and the arc. Suppose $a=C-C'$ violates (3). There is an integer $d$ with
$$
       |d|\le 2^{m-s-L},\qquad
       x=3^{Q_t}d,\quad y=x-a,\qquad 2^{m-s}\mid y.
$$
Here $d\ne0$ since $0<|a|<2^{m-s}$. The **first grade** gives
$$
       |x|\ge3^{Q_t}\ge3^{Q_L}\ge2^{(1-\gamma\,10^{-7})L}.
$$
Thus $y\ne0$ and $y/x\to1$ uniformly. With the usual normalized finite absolute values, use $x,x-y$ at infinity and $x,y$ at two and three. Then
$$
   |x|\,|x-y|\,|xy|_2\,|xy|_3
         \le |d|\,|a|\,2^{-(m-s)}\le 2^{-\eta L}.
$$
The height $\max(|x|,|y|)$ is at most $2^{11L}$ since $Q_t\le4L$. These fixed pairs of forms are independent at their respective places. The [Subspace Theorem][ST] with exponent $\eta/11$ places all such integer vectors on finitely many rational lines. Since $y/x\to1$, unbounded $L$ would require $x=y$, impossible. This proves (3).

In particular the signed sums of interest,
$$
                 C=C(w_1)+C(w_2)-C(w_3)-C(w_4)
$$
from four copies of the **same block group**, lie in $[-2L\,2^{L+h},2L\,2^{L+h}]$ by (2). By (3) at most $O(L\,2^{h+\eta L})$ distinct integers in this range have phases in any arc of length $2^{-L}$. This reasoning includes the last block, where $m-s=L$. For the first block the grade restriction rules out nonzero small differences that are multiples of $3^{Q_L}$.

## 3. Fourth moments on the binary side

Define
$$
                    d_4(p)=\log_2(1+(2p-1)^4),\qquad
                    D=\sum_{\rm parts}\ell d_4(p).
$$
For four independent copies drawn from the restricted subprobability of a block group, the mass at any one signed sum $C=n$ is at most
$$
                            2^{-L+D}.                            \tag{4}
$$
Indeed the event implies
$$
       X(w_1)+X(w_2)-X(w_3)-X(w_4)\equiv -3^{-q} n\pmod{2^L},
$$
where $q$ is fixed. Retain this congruence with its fixed right side, and drop all four group restrictions. For the resulting probability law, condition on the four prefixes through bit $i-1$. The carry in the signed sum of residues is known. The four new bits are independent with probabilities $p$ or $1-p$ for a one, since each may be complemented by its own past. Either parity of the four new bits together therefore has conditional probability at most $(1+(2p-1)^4)/2$. The signed coefficients are all odd. Multiplication over the $L$ positions proves (4), including deterministic parts $p=0,1$.

Write $e(u)=\exp(2\pi i u)$ and
$$
         F(b)=\sum_{w\ {\rm in\ group}} 2^{-S} e(b\phi(C(w))),
                  \qquad K=2^L.
$$
For this block
$$
              \sum_{|b|<K}|F(b)|^4\ll L\,2^{h+\eta L+D}.         \tag{5}
$$
To prove it, majorize the sum by twice its version with the Fejér weights $(1-|b|/(2K))_+$ on all integers. Expanding yields twice the integral of the Fejér kernel at $\phi(C)$ against the four-copy subprobability. This kernel is $O(K(1+K\|u\|)^{-2})$ at $u$, where $\|u\|$ is distance to an integer. By (3)–(4) each arc of length $1/K$ has mass $O(L\,2^{h+\eta L}2^{-L+D})$. Summing the kernel bound over successive such arcs proves (5).

## 4. The source interval

The image of $J/2^m$ modulo one lies in an arc of length $1/K$. Center the Fejér kernel of order $K$ there. It is at least $4K/\pi^2$ on that arc, by the elementary sine formula. Its Fourier coefficients are in $[0,1]$ and vanish at $|b|\ge K$. Index the four groups by $r$. Each source has mass $2^{-\sum_r S_r}$ and occurs at most once in $J$. By absolute values, Hölder's inequality and (5), the count for these groups is at most
$$
 \begin{split}
   &\ll 2^{\sum_r S_r-L}
             \sum_{|b|<K}\prod_{r=1}^4 |F_r(b)|\\
   &\ll L\,2^{-L+\eta L+\sum_r(S_r+(h_r+D_r)/4)}.               \tag{6}
 \end{split}
$$

Here is the scalar estimate used to sum (6). For every $0\le p\le1$,
$$
   h_2(p)+\frac{d_4(p)}4
        +0.521(p-\rho)+\frac14\max(0,\gamma p-1)<0.95558.       \tag{7}
$$
For completeness, let $G_c(p)=h_2(p)+d_4(p)/4+c(p-\rho)$. With $w=2p-1$,
$$
 (\log 2)\,G_c''(p)=
      -\frac4{1-w^2}+\frac{4w^2(3-w^4)}{(1+w^4)^2}
       \le-\frac1{1-w^2}
$$
since $3w^2(1-w^2)\le3/4$. Thus $G_c''\le -1$, and its maximum on the closed interval is at most $G_c(u)+G_c'(u)^2/2$ for any interior $u$. Take the following two tests, with $\log$ the natural logarithm in the derivative.
$$
 G_c'(p)=\log_2((1-p)/p)+
            \frac{2w^3}{(1+w^4)\log 2}+c .
$$

| $c$ | $u$ | upper bound on $G_c(u)$ | upper bound on $\lvert G_c'(u)\rvert$ |
|---|---:|---:|---:|
| $0.521$ | $0.592$ | $0.955570$ | $0.002$ |
| $0.521+\gamma/4$ | $0.672$ | $0.955557$ | $0.002$ |

These strict comparisons use rational enclosures in the [checker](check_fourth.py). The left side of (7) is the larger of the two functions since $\gamma\rho=1$. This proves (7).

For each block its $h_r$ equals $\ell(\gamma p-1)$ for its part after the minimum, or zero if that part is empty. Consequently the sum of $h_r$ is at most $\sum\ell\max(0,\gamma p-1)$ over all parts. Also $\sum\ell(p-\rho)=Q_m-\rho m\ge-10^{-7}m$ by the **second grade**. By (7) the exponent in (6) is at most
$$
          \big[-1+\eta+4(0.95558+0.521\cdot10^{-7})\big]L
                         <3\zeta L .
$$
The strict gap absorbs $L$ and the at most $(L+1)^{12}$ group choices, proving (1).

## 5. Visits and finite survival

Let $M_0(Y)$ count states at most $Y$ on any fixed finite simple segment. Put $L=\lceil(\log_2 Y)/3\rceil$, $m=4L$. Discard the last $m$ states. If the next $m$ steps including a visit $x\le Y$ have all states at least $Y/m^4$, then for $j=L,m$,
$$
  \frac{Y}{m^4}\le T^j x
       \le Y\,3^{Q_j(x)-\rho j}\exp(m^5/(3Y)).
$$
This follows by multiplying the genuine odd corrections $1+1/(3T^i x)$. Hence $Q_j(x)\ge\rho j-O(\log m)\ge\beta j$ for large $Y$. Such visits cost $O(Y^\zeta)$ by (1). The rest cost at most $(m+1)M_0(Y/m^4)$ by shifting the date to a low state. Thus
$$
          M_0(Y)\le m+O(Y^\zeta)+(m+1)M_0(Y/m^4).
$$
For large $Y$ the last coefficient after division by $Y^\zeta$ is at most $1/2$. Induction over dyadic scales gives the claimed bound uniformly, enlarging the constant on the bounded initial range by $M_0(Y)\le Y$. Increasing finite segments and dyadic summation give the infinite-segment and moment results.

For the deadline apply [Horizon](HORIZON.md) with the present $\beta$. The record-count input there still applies since $22/35<\beta<\rho$. On $2^k\le z<2^{k+1}$ set $L=\lceil(k+1)/3\rceil$, $m(z)=4L$. Call $z$ exceptional when **both** grades in (1) hold. This costs $O(2^{k\zeta})$ per octave and hence $O(XM^{\zeta-1})$ at records of height at least $M$ by Horizon (3). At the final maximizing date in Horizon §4, survival for at least $m(z)$ further steps would imply $Q_i(z)\ge\beta i$ at **every** prefix through $m(z)$, in particular both grades. The bound $m(z)\ll1+\log z$ is unchanged. Thus (1)–(2) of Horizon hold with $M^{\zeta-1}$ in the slow error. Unlimited survival is included. Applying the same critical comparison as in Power gives the conditional bound stated at the beginning.

The [finite checks](check_fourth.py) verify the scalar inequalities with rational arithmetic and replay block phases, fourth moments and the two-grade test on small words. The Subspace Theorem and the passage to large lengths are written arguments.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
