# Quantitative multiplicative independence of the periodic points themselves

**PROPOSED.** The denominators in [Two blocks](BLOCKS.md) can be used without granting a rational algorithm access to denominator extraction. In fact the signed **values** $Z$ of the periodic points satisfy a lower bound stable under multiplication by small-height errors. The same argument handles the [one-start family](DENOMINATORS.md).

Write $h(a/b)=\log_2\max(|a|,b)$ in lowest terms with $b>0$. This is logarithmic rational height. It bounds the number of bits up to rounding, and is not the size of a real approximation error.

**Theorem.** Use the large-$N$ hypotheses of either of the following families for one fixed positive source.

| Family | Hypothesis | $m$ |
|---|---|---|
| [One start](DENOMINATORS.md) | $x_N\notin\{1,2\}$ | $F=\max(\sqrt N,N/W)$ |
| [Two blocks](BLOCKS.md) | $x_{4N}\notin\{1,2\}$ | $NW$ |

Use the respective definitions of $W$. There is an absolute $c>0$ and a set $I$ of at least $cm$ nonzero points in the family such that, for **all** integers $e_i$,
$$
             h\left(\prod_{i\in I} Z_i^{e_i}\right)
                          \ge cN\sum_{i\in I}|e_i|.                 \tag{1}
$$
One can use the same set for their reduced denominators $D_i$ in place of $Z_i$. In the first family the original allowance of $N/100$ deletions remains valid. In the second family the set is drawn from distinct pairs of clocks.

## 1. A useful subfamily

In each case there is a list $J$ of at most $C_0 m$ nonzero points with
$$
             \log_2\operatorname{lcm}_{i\in J}D_i\ge c_0 N m.
$$
Here and below $c_0,C_0$ and other fixed positive constants are absolute.

* For two blocks use the retained representatives in [Two blocks §3](BLOCKS.md#3-reuse-of-prime-powers-in-two-dimensions). The strip gives the cardinality bound and the packing estimate gives the lcm bound.
* For one start use (4)–(6) of [Denominators §2](DENOMINATORS.md#2-how-often-can-one-prime-power-be-reused). At least $N^2/30$ of the weighted occurrences come from layers of minimum gap greater than $G=\lfloor F/1000\rfloor$. Partition $[N,2N]$ into $O(N/F)$ intervals of width at most $G$. In one interval those occurrences carry weight $\gg NF$. No layer among them occurs twice in it. Take its retained points.

All retained points are nonzero because their denominators exceed one. For a length $t\le8N$ the affine constant of any word is between zero and $3^t-2^t$, by comparison with the all-odd word. Also $|2^t-3^q|\le3^t$. Hence $h(Z_i)\le16N$ throughout.

## 2. Assigning primes and selecting rows

For each prime $p$ occurring in the denominators of $J$, assign it to an index $j$ maximizing $v_p(D_j)$, with ties broken arbitrarily. Write $P_j$ for its bucket of assigned primes. Form a nonnegative matrix
$$
             A_{ij}=\sum_{p\in P_j}|v_p(Z_i)|\log_2 p .
$$
In the diagonal bucket of row $i$, all nonzero valuations are negative. Its diagonal weight therefore stays the same if we replace $Z_i$ by $D_i$, and all off-diagonal weights can only decrease. We have
$$
 \sum_i A_{ii}=\log_2\operatorname{lcm}_{i\in J}D_i,
 \qquad \sum_j A_{ij}\le 2h(Z_i)\le32N.
$$
Thus for some absolute $a>0$ at least $a m$ rows satisfy $A_{ii}\ge aN$. Keep this candidate set. Independently select each candidate with probability $\delta=\min(1,a/128)$. Conditional on its selection, the expected sum of a row's selected off-diagonal entries is at most $32N\delta\le aN/4$. With conditional probability at least one half that sum is at most $aN/2$. Drop the rows that fail. Some choice leaves at least $a\delta m/2$ rows, and the off-diagonal sums on this final set $I$ have only decreased.

For a product $R=\prod_{i\in I}Z_i^{e_i}$ use the triangle inequality at each prime, counting only those buckets indexed by $I$. This gives
$$
  2h(R)\ \ge\ \sum_{j\in I}\sum_{p\in P_j}|v_p(R)|\log_2 p
  \ \ge\ \sum_{i\in I}|e_i|\left(A_{ii}-\sum_{j\in I\setminus\{i\}}A_{ij}\right)
  \ \ge\ \tfrac12 aN\sum_{i\in I}|e_i|.
$$
This proves (1), including its denominator version. The proof uses prime valuations to certify separation. It makes no algorithmic claim about recovering prime factors.

## 3. Rational arithmetic consequence

If nonzero outputs $R_i$ obey $h(R_i/Z_i)\le cN/2$, then subadditivity of height and $h(z^{-1})=h(z)$ give (1) with constant $c/2$ for the $R_i$. Even allowing arbitrary failures at fewer than $cm/2$ indices leaves a multiplicatively independent output set of size at least $cm/2$. The same conclusion holds for $D_i$ as targets.

Consider a straight-line computation over the rationals with $k$ nonzero rational inputs or constants, allowing multiplication, division and integer powers for free. Every addition or subtraction can introduce at most one more generator of the group of all nonzero values encountered, modulo signs. Indeed products, quotients with nonzero denominator and integer powers stay in the old group whenever the result is nonzero. Zero registers create no additional generator. Thus a computation producing this family to the specified height tolerance must satisfy
$$
                k+\#\{\text{additions and subtractions}\}\gg m .
$$
On a convergent source, eventually the values are just one or two and the denominators one. This separation concerns many rational outputs and a restricted set of operations. It gives no time lower bound for computing a single iterate, or for Boolean circuits, or for programs with arbitrary digit extraction. A free list of rational constants of unbounded cardinality would also invalidate the cost interpretation.

[check_height.py](check_height.py) verifies the bucket identity on small actual families, selects strictly dominant subsets and checks their product inequalities for small signed exponent vectors by exact arithmetic.
