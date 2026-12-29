# Many errors even with long rational memory

**Explore · PROPOSED, using [General](../cycle-count-dec29/General.md).**
Use [TwoBlock](TwoBlock.md) and binary logs. Fix $0<\delta<1$
and let $F$ be sufficiently large depending on $\delta$.
Put $K=F^{1-\delta}$. Suppose $2\le M_0\le 2^K$ has $F$
good binary digits $e_i$ in the aligned problem.
For **every** nonzero integer polynomial $P$ of degree $d\le K$
and $\log\|P\|_1\le K$,
$$
       \#\{0\le i<F-d:P(S)e_i\ne0\}
                        \gg (\delta\log F)^{10/9}.                \tag{1}
$$
Thus for the rational prediction rule
$e_{i+d}=\sum_{j<d}r_j e_{i+j}$ the bound holds for exact
equality, under the displayed size restriction after clearing
denominators. The inputs to the rule are the true previous
digits. No rounding of the output is permitted. This is different
from [Predict](../two-block/Predict.md) where arbitrary deterministic
finite-state rules are covered but a full memory of past bits
costs exponentially many states.

## 1. Stripping a resonance even in the presence of errors

As in TwoBlock factor $P=(9-8t)^m Q$ with $Q(9/8)\ne0$,
$Q\in\mathbb Z[t]$, $\log\|Q\|_1\le K$. Write $v_i=Q(S)e_i$,
$Y_i=Q(S)M_i$. Thus $8Y_{i+1}=9Y_i-v_i$.
If $P(S)e_i=0$ on an interval of $l$ dates, then the first
$v_i$ in that interval is divisible by $8^l$, by the backward
induction in TwoBlock applied to $(9-8S)^m v$.
When $m=0$ the conclusion is immediate.
As $|v_i|\le2^K$, every nonzero $v_i$ is therefore within
$\lceil K\rceil$ dates **before or at** some error, whenever
that many further dates are available.

Put $\lambda=9/8$, $g=\log\lambda$ and
$\xi=M_F/\lambda^F\in[M_0-1,M_0]$. We have
$$
              |Y_i-\xi\lambda^i Q(\lambda)|\le2^K,
                \qquad |Q(\lambda)|\ge 8^{-d}.
$$
In particular $|Y_A|>2^K$ for $A\ge100K$, within range.

## 2. One dyadic scale

Take a large integer parameter $r$, a power of two $A$
with $10^4 rK\le A\le F/4$, and suppose fewer than $r$ errors
occur on $[A,3A)$. Within $[A,2A)$ the nonzero $v_i$ lie in
at most $r$ intervals each of length at most $\lceil K\rceil+1$.
Disjointify by truncating overlaps, so the total length is
at most $3rK$. All indices are available, including the look-ahead
in §1. The integer identity is
$$
   9^A Y_A-8^A Y_{2A}
       -\sum_{u=0}^{A-1}8^u9^{A-1-u}v_{A+u}=0.                  \tag{2}
$$
Group each interval $u\in[l,l+s)$ into a term
$8^l9^{A-l-s}z$ where $|z|\le s9^s2^K$.
Delete zero terms. A zero subsum containing the first term
must also contain the second, since the absolute sum of the
interior terms is at most $(9^A-8^A)2^K<9^A|Y_A|$.
Take a minimal zero subsum containing the first term, which
therefore contains both endpoints and has no nonempty proper
zero subsum.

Use [General (1)](../cycle-count-dec29/General.md) with its
dyadic parameter $8A$, dimension cap $r+2$ and fixed loss
$1/8$. The absolute values of all terms are at most $2^{8A}$
since $|Y_t|\le 2^{2K}\lambda^{t+d}$ and each grouped term
is bounded by the sum before grouping. Put the pure powers of
two and three in the unit factors, leaving $Y_A,-Y_{2A}$
and the signed $z$ as coefficients. The endpoint unit factors
are coprime. Outside the exceptional scales, with the first
endpoint as the numerator and the other as the comparison,
the lemma gives
$$
           9^A<2^A\,|Y_{2A}|\prod|z|.
$$
But $\log|Y_{2A}|\le2K+g(2A+d)<A/2$ and
$\sum\log|z|\le 16rK<A/2$. This is impossible.

## 3. Many scales

Take $r=\lfloor c(\delta\log F)^{1/9}\rfloor$ with a sufficiently
small absolute $c>0$. There are $\delta\log F-O(\log r+1)$
allowed dyadic $A$ and at most $O((r+2)^9)$ exceptional
ones, uniformly in the data. Each error belongs to at most
two of the intervals $[A,3A)$. This proves (1).

The strip argument in §1 avoids paying for the order once
per individual date. No lower bound on the fraction of errors
is obtained.
