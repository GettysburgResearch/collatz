# Weighted displacement via a prescribed closing word

**PROPOSED.** Let $T(u)=(3^e u+e)/2$ for $e=u\bmod2$ on positive integers. Let $F(X)=T^{\ell(X)}X\bmod2$ at the actual binary length. Fix $p\ge1$, $0\le r\le k$, encoded in unary, and a signed binary integer $h$. Consider
$$
                      3^r T^p(u)-2^k u=h,\qquad u\ge1.         \tag{1}
$$
There are $(p+k+1)^{O(1)}$ solutions, independently of $h$. The **whole list** can be computed by a polynomial nonadaptive batch of ordinary $F$ queries with deterministic logspace pre- and postprocessing. The coefficients in (1) can have exponential magnitude. A second argument removes the condition $r\le k$ for polynomial-time inversion.

This extends [Displacement](Displacement.md). The additional step is to prescribe a whole word after the unknown portion, so that the rational trajectory closes **exactly**. This is a reduction *to* ordinary parity. We have no reduction of circuit value to (1), no uniform single-query compiler for the batch, and no inference about convergence.

## 1. Closing any one count class

Choose **any** word $w$ of length $k$ with $r$ ones, for example $1^r 0^{k-r}$. Its intercept numerator $C_w$ obeys
$$
             2^kT^k(y)=3^r y+C_w
$$
on that parity cylinder. Given the word, start at numerator zero and at position $j$ replace the running numerator by $3^{w_j}$ times itself plus $w_j2^j$. As usual, all rational computations use odd denominators with the parity of the reduced numerator.

For a proposed count $q$ in the unknown portion let
$$
     N=p+k,\quad Q=q+r,\quad D=2^N-3^Q,\quad
     \beta=\frac{2^p(h+C_w)}{D}.
$$
Then $D$ is odd and nonzero. A solution with that count gives $v=u+\beta$ with the same first $p$ steps in parity as $u$, and
$$
         3^r T^p(v)=2^k v-C_w .
$$
This follows by substituting (1) and the lift identity. Conversely this last equation implies (1) if the shift results in a positive integer $u$ with count $q$. The displayed identity forces the next $k$ departures of $v$ to be exactly $w$, by the parity-cylinder bijection modulo $2^k$. Hence $T^N(v)=v$. The inverse implication requires the final word $w$, not only the total count.

## 2. Finding the right phase without knowing the word

Write $v_i=T^i(v)$ and $q_i$ for its prefix count. By the small-phase argument of [Displacement §1](Displacement.md) with $c=1$, for some $0\le i<N$,
$$
          |v_i|\le U=
             \frac{N}{2(1-\min(3^Q/2^N,\,2^N/3^Q))}.
$$
One can take a date minimizing $q_i\log_2 3-i$. The formula for $U$ is exact rational arithmetic. Its polynomial size in $N$ as a **value** uses the fixed-base logarithm bound in that proof. The case $Q=0$ is included.

The fractional part at that date is known after guessing $(q,i,q_i)$, even when $i>p$. Indeed $Dv_i$ is an integer, and
$$
 D v_i\equiv 3^{q_i} 2^{-i} (D\beta)\pmod {|D|}.                \tag{2}
$$
This follows by clearing the odd denominator in the affine prefix identity. Thus there is one fractional class modulo one, with spacing one. If $|D|=1$ take that class to be the integers. Enumerate every $y$ in the class satisfying $|y|\le U$. For example, choose the residue $a$ in (2) in $[0,|D|)$ and test $y=(a+j|D|)/D$ for $|j|\le\lceil U\rceil+1$.

For each trial use the entire length-$N$ parity word starting at $y$. Require $T^N(y)=y$, count $Q$, and the following after rotating the starting point forward by $N-i$ dates:

1. The rotated word ends in $w$.
2. The rotated starting value $v=T^{N-i}(y)$ satisfies $v-\beta\in\mathbb Z_{>0}$.

Report $u=v-\beta$, removing duplicates. The tests imply the first $p$ count is $q$ and the closing equation holds. The lift back to $u$ proves soundness. Every solution gives one of the enumerated small phases, proving completeness. The number of candidates before deduplication is polynomial in $N$ alone.

All candidates are specified before observing any parity answers. Formula (2) uses an inverse power of two modulo an odd number, computable directly by powering $(|D|+1)/2$ for $|D|>1$. Obtain the requested trajectory bits from ordinary $F$ by the six-step padding and modular lifts of [Displacement §2](Displacement.md). Then use the affine sum for a known word to check states and rotate. These are uniform integer products, divisions, exact arithmetic on signed fractions and polynomial scans, with the same deterministic logspace bounds. Arithmetic sizes are polynomial in $N$ and the length of $h$. No hypothetical nontrivial integer cycles are used.

## 3. Arbitrary exponent imbalance in polynomial time

An independent estimate avoids the factor of the real slope in (3) of [Displacement](Displacement.md). For $p\ge1$, $0\le q\le p$, $a\ge1$ and odd $b\ge1$, consider
$$
                 b T^p u-a u=h,\qquad c=a/b,\qquad M=3^q/2^p .
$$
The shift $\beta=2^ph/(2^pa-3^qb)$ retains the first $p$ parities. Now $v=u+\beta$ obeys $T^p(v)=cv$. Write $M_j=3^{q_j}2^{-j}$ and choose $0\le i\le p$ minimizing $M_i$. From
$$
          (c-M)v=\frac M2 \sum_{j<p} e_j/M_{j+1}
$$
we get $|M_i v|\le p/(2|1-c/M|)$. Also the prefix through $i$ has additive intercept at most $p/2$ because each of its suffix multipliers is at most one. Therefore
$$
                      |v_i|\le\frac p2\left(1+\frac1{|1-c/M|}\right).
$$
The right side has no loss from $c$ being huge. Take $a=2^k,\ b=3^r$ for **arbitrary** $k,r\ge0$. The distance factor is polynomially bounded in $p+k+r+1$ by the same two-base estimate, since $c/M=2^{p+k}/3^{q+r}\ne1$. The known fractional class at fixed $i,q_i$ again suffices. Iterate $p-i$ steps from a trial and divide the result by $c$ to obtain a proposed $v$. Test integrality, positivity and the original equation by direct iteration. This proves the polynomial cardinality and polynomial-time enumeration for all these exponents, and gives two successive nonadaptive batches of $F$ queries, one batch per trajectory evaluation stage.

If $r-k$ is bounded by a **fixed positive constant** $d$, even one batch suffices. Assume $r>k$ and set $d'=r-k$. Partition the possible length-$p$ parity words by the initial segment through their $d'$-th zero. There are polynomially many such segments since only the zero positions need be specified. Words with fewer zeros can be enumerated in full, solving the resulting affine equation and checking the word directly. For a segment of length $l$ and count $s=l-d'$, write $z=T^l u$ and $2^l z=3^s u+C$. Substitution gives
$$
             3^{r+s}T^{p-l}z-2^{k+l}z=3^s h-2^k C .
$$
Here $r+s=k+l$, within the first two sections. If $p=l$ the equation is linear with nonzero slope. Keep only positive integers $u=(2^l z-C)/3^s$ obtained exactly from a solution. The defining congruence guarantees the segment by the parity-cylinder bijection. All these subqueries are fixed in advance.

## 4. Verification

Run **python3 -B check_weighted.py**. The script tests the closing word, the rational rotation with all trial phases, the larger-imbalance bound and reconstruction, and an independent enumeration of the solution set by parity words. The workspace claim is a property of the algorithms above, not of Python's memory use.
