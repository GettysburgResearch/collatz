# An exact deadline from two odd counts on the same positive input

**PROPOSED with the reduction verified in Lean.** Let $T(2a)=a,\ T(2a+1)=3a+2$ and $Q_j(x)$ count the odd departures before date j. For **all** positive x and integers $k\ge0$,
$$
 \boxed{\quad
    [\,\exists\,i\le k+1:\ T^i x=1\,]
       =[\,x3^{Q_k(x)}\le2^{k+1}\,]\cdot
         [\,Q_{17k}(x)=Q_k(x)+8k\,].\quad}                      \tag{1}
$$
The only outside input for (1) is the following strict correction bound on a **distinct** segment all of whose inputs exceed 2,
$$
           2^d T^d x <2x3^{Q_d(x)} .                             \tag{2}
$$
[Balance, first row](../residue/BALANCE.md) gives the stronger factor 1.692 by a written proof and a finite replay. It uses no large external delay record. The theorem **exact_deadline** in [TwoCounts.lean](../lean/TwoCounts.lean) takes (2) as the explicit hypothesis SharpLoss. The same file's **later_certificate** proves a different, one-directional [two-count test](../flip_audit/GUARD.md) without this hypothesis or any conjectural input.

For example, a deadline t at least one uses counts at $t-1$ and $17(t-1)$. These are two nonadaptive queries on the **unchanged integer**. Deadline zero can be answered directly. Earlier [Clock](../residue/CLOCK.md) uses a different oracle, bounded first descent on larger encoded starts, and tests the exact first date. For the count oracle here, subtracting two deadlines takes at most four simultaneous questions to decide an exact first date. A binary search also works. This does not give a speedup if a count is evaluated by direct iteration.

## Proof of (1)

If there is a hit by $k+1$, at date k the state is 1 or 2. This includes a hit precisely at $k+1$ since the only positive predecessor of 1 is 2. Consequently
$$
       x3^{Q_k(x)}\le 2^k T^k x\le2^{k+1}.
$$
The next $16k$ bits alternate, giving precisely $8k$ ones.

Conversely assume both tests pass and no hit occurs by $k+1$. Then all states through k exceed 2. If any two of the first k states are equal, the trajectory from that point on is periodic of some period $D\le k$. Every full period contains at least $4D/7$ odd departures, by the odd multiplier at most $5/3$ and $(10/3)^4<2^7$. The $16k$ additional departures contain complete periods of total length at least $15k$. They contribute more than $8k$ odds, impossible. This comparison applies for $k>0$, with no repetition to consider at $k=0$.

Therefore (2) and the first test force $2<T^k x<4$. The last possibility, **3**, is important. No odd departure can be a multiple of 3. Tracing back through every halving gives $x=3\cdot 2^k$ and $Q_k(x)=0$, violating the first test. This proves (1). The [replay](check_counts.py) tests all 165,888 combinations of $1\le x\le2048$ and $0\le k\le80$.

## A version using only elementary products

One can remove (2) at the price of $O(\log(k+2))$ additional counts. Require both comparisons on the right side of (1). If the desired deadline was missed, the argument excluding repetitions still works. The [distinct integer product](../flip_audit/GUARD.md) then gives $T^k x\le2(k+1)$ since $\prod_{i<k}(1+1/T^i x)\le k+1$. On a hit the bound also holds because the state is 1 or 2. Thus all candidates that pass the two tests have a known small endpoint. Query the counts through $k+l$ for $l=\lceil\log_2(2k+3)\rceil$ as well. Consecutive differences give the l departure bits from that endpoint. The parity bijection determines the endpoint modulo $2^l$, and hence exactly. Accept precisely the endpoints 1 and 2. All query dates can be set in advance.

This last elementary reduction is written, with the distinct product and repetition exclusion verified in the Lean file. The finite decision equivalence does not provide an upper bound on when a first hit must occur.
