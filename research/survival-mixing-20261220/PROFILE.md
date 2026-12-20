# What the observer can keep about all arrivals

[Guess §2](GUESS.md) and [Late](LATE.md) strengthen (2) by permitting the cell to depend on the original coarse parity record and low trits.

**PROPOSED written result.** The upcoming bits remain relatively uniform if the observer keeps a table of counts of small incoming launches at *each exact clock*, with trits. This is useful for imposing a reciprocal sum along all competing histories at once. The two length ranges in [Ancestors](ANCESTORS.md) put different restrictions on what the table may reveal.

## 1. Table and statement

Use the notation of Ancestors. For a strict growth survivor $X<2^n$, $Y=T^n X$, fix $B,C_*>0$. For every
$$
   0\le l\le n+\lfloor B\log n\rfloor,\qquad
   t=a/b'\quad (1\le a,b'\le n^{C_*},\quad a,b'\in\mathbb Z)
$$
record the number of positive integers $u$ with
$$
               T^l u=Y,\qquad u<tX.                             \tag{1}
$$
Also record the same numbers with equality instead of strict inequality. Subdivide all counts by the number of odd departures on the $l$-step arrival and by $u\bmod 3^K$. Call the full table $I$. Define $D_*=(Z,X\bmod3^K,I,1_{A_n})$ where $Z$ is the coarse pair record and $1_{A_n}$ indicates least ancestry without an incoming deadline.

For uniform $X$ in $G_n$ and every $A>0$ there is $\delta>0$ depending only on $A,B,C_*$ such that for $b+s+K\le\delta n$,
$$
 \boxed{\quad
 \max_c \sum_d
     |2^{b+s}\Pr(C=c,D_*=d)-\Pr(D_*=d)|\ll_{A,B,C_*} n^{-A},
 \quad C=(\lfloor2^b X/2^n\rfloor,\ Y\bmod 2^s).
 \quad}                                                         \tag{2}
$$
As in Ancestors the output residue is equivalent to the next $s$ parities. The proof needs no lower bound for $|A_n|$. All trits in the record have their actual joint law. The statement is simultaneous over the table, with no cost for the number of possible tables. It does not reveal the full incoming parity histories, which include the original path itself.

For events depending just on $Z$, trits and the finite table, one may omit the unlimited flag. As in [Relative §5](RELATIVE.md) one can also keep a fixed larger prefix and later suffix by putting the pair interval in any fixed interior location. We use only the original interval below.

## 2. A common lower bound and polynomial lists

Use the negligible error convention of Ancestors §2, both globally and in each fixed cell. Work as there on $x\ge 2^{0.8n}$ with a positive word $w$ and $0<S(w)\le H_0\log n$. We may assume that **every** positive arrival through the table horizon is at least $x n^{-C_1}$ for a sufficiently large fixed $C_1$.

To verify this, choose the smallest arrival through that horizon, including $x$. If it is less than $x$, apply the estimates of Ancestors §§3–5 to this smallest launch. Those estimates for the score only use minimality through the chosen horizon to ensure positivity, and cover every $l$ in this range. Thus outside negligible errors its score is at most $J_0\log n$ and its intercept is $O(n)$. Inverting from $Y\ge x$ gives the assertion. This argument also bounds all *intermediate states* of every tested path from below, since they arrive sooner.

For any path $v$ counted anywhere in the table, now of length $l$ from $u\le n^{C_*}x$, all the following hold with a sufficiently large fixed $C_2$:
$$
  |S(v)|\le C_2\log n,\qquad
  S_i(v)\ge -C_2\log n\quad (0\le i\le l),\qquad
  R(v)\le n^{C_2}.                                                \tag{3}
$$
Indeed the cumulative logarithmic correction is at most $O(n^{1+C_1}/x)$ by the common lower bound. The terminal ratio $Y/u$ is between inverse polynomial and polynomial bounds. Every prefix state divided by $u$ has an inverse polynomial lower bound. The intercept bound follows by summing the contributions of odd dates, or from $R(v)/u\le\exp(O(n^{1+C_1}/x))-1$.

For $l\le n$ write $w=zw_1$, $|z|=d=n-l$. As in Ancestors §5 put
$$
         g=q(v)-q(w_1)=(S(z)+S(v)-S(w))/\lambda .
$$
The lower bound $g\ge-O(\log n)$ is immediate. We can again exclude $g>L\log n$ for a sufficiently large fixed $L$. Here are the changes from that section.

* When $q(v)>q(w)$, trim the excess as there and delete negative prefixes. The reduced eligible word has score at least $S(w)+d+q(v)-q(w)$, so the high-gap exclusion of Ancestors §5 applies to it. Its gap is at least $g/\lambda$.
* When $q(v)\le q(w)$ and $g>0$, the same congruence (6) there holds. The list now has polynomial size because $R(v)\le n^{C_2}$ and $R(w_1)\le 2^{S(z)}R(w)\le n^{O(1)}3^g$ by (3). In the final half of the tape use the enlarged deterministic bound $|c'|\le n^{C_3}3^g$ in that congruence to form the list, which thus needs only the last $g$ ones before the cut. In the first two thirds the list is chosen after reading the prefix. The two probability bounds and exposure directions are unchanged. Choose $L$ large enough to pay for the enlarged list.

We have $S(z)\le C_4\log n$ at every remaining cut, with a fixed $C_4$. Choose clean windows with threshold exceeding $C_4+3$, as in Ancestors §6. For $l>n$ the additional prefix of the other path has length at most $B\log n$. No test needs a cut in the hidden portion.

## 3. Reading the full table

All estimates above were for the occurrence of **any** omitted arrival, before imposing the finer labels of (1). We construct a single table, correct outside those errors.

**Cut after the selected window.** The suffix after the hidden bands supplies at least $q(v)+K$ ones since the margin has a fixed positive fraction of $n$ ones except at exponential cost, $g=O(\log n)$, and $\delta$ is chosen small enough. Thus $Y\bmod3^{q(v)+K}$ is known from the suffix. Enumerate the words satisfying (3) and the cut restrictions, test eligibility as in Ancestors, and recover
$$
                   u=(2^lY-D(v))/3^{q(v)}\pmod{3^K}
$$
for eligible words. They give actual integral launches, positive since $Y$ is large and the score and intercept bounds hold. Their slope as functions of $x$ is $2^{-d}3^{q(w)-q(v)}$. The additive term is polynomial. There can be no equality of the slope with $t$ here since the reduced binary denominator is at least $2^d$ and $d\gg n$. The separation argument below thus decides all the required comparisons.

**Cut before the window or a longer arrival.** Align as in Ancestors §6, with $w=zw_1$, $v=z'v_1$, $d'=|z'|$, $\min(d,d')=0$. The bounds on $g=q(v_1)-q(w_1)$ and on magnitude and denominator of $c'$ in that section remain logarithmic and polynomial respectively, by (3), the cut bound and $d'=O(\log n)$. Use the same polynomial list and buffer, increasing the error exponents. All genuine arrivals fuse by the buffer except at negligible cost by Ancestors §4. For each listed candidate check fusion and compute the inverse formula there. It supplies $u\bmod3^K$ from $x\bmod3^{K+O(\log n)}$ by allowing for any divisions by three. The $z'$ test uses exposed binary parities as before. The slope and the additive term are known **exactly** here, since they use only $z,z',g,c'$. A fused, compatible candidate with an integral launch gives a true arrival, with total count $q(z')+q(w_1)+g$ by the final gap zero. There is no double counting: the actual trajectory determines $z'$, then $g$ by its count, then $c'$ by the aligned state identity. Enumerate each tuple only once. We can include any valid candidate that passes the actual size comparison, even without checking all of (3).

**Separation.** The slope always has form $2^{l-n}3^{q(w)-q(v)}$ and polynomial upper and inverse polynomial lower bounds on the lists (restrict to those bounds). Uniformly over the rational thresholds $t$, its difference from $t$, if nonzero, has magnitude at least $2^{-o(n)}$. Indeed clear denominators to compare two positive integers $U,V$ each a product of a polynomially bounded integer and powers of two and three of exponent $O(n)$. If their ratio tends to one with exponentially small error, the forms $X-Y,Y$ at infinity and $X,Y$ at 2 and 3 have product at most $n^{O(1)}|U-V|/U$. By the Subspace Theorem the ratios are on finitely many lines, impossible for unequal ratios converging to one. Thus the polynomial additive error cannot affect a strict slope comparison on the retained launches. When slopes agree in the early case use the exact additive term, including for equality.

This verifies the table. For the additional unlimited flag use Ancestors §3 with $B_0$ as large as needed, enlarging the internal table to that horizon if necessary, and compare to $t=1$. With these fixed choices, the approximate record for each selected window is a function of its exposed parity data and $x\bmod 3^{K+O(\log n)}$. Apply Relative (6) and sum over the trits, then forget extra data exactly as in Ancestors §6. The use of $|G_n|\asymp M_n$ finishes (2).
