# Boundedly many bad dates after arbitrary prime deletions

**Proposed, conditional on [Forest](FOREST.md), hence on the December 11
truncated Vojta theorem.** Use the same fixed distinct odd orbit and
notation. Write $M_i=C_{0i}$. All constants may depend on the launch.
The statements concern individual positive integer trajectories at
every large time scale. No density assumption on exponent words is used.

## 1. Results

Fix $L\ge0$ and $\eta>0$. At any time scale $N$ choose **any** finite
prime set $P$, possibly after observing the orbit, with
$\sum_{p\in P}\log p\le LN$. For $B\in\mathbb Z_{>0}$ put
$$
   S_P(B)=\prod_{p\notin P,\ p\parallel B}p,\qquad
   e_P(B)=\log(B/S_P(B)).
$$
Then
$$
 \boxed{\quad
   \#\{1\le i\le N:e_P(x_i M_i)>\eta N\}=O_{L,\eta}(1).
 \quad}                                                       \tag{1}
$$
For all other dates,
$$
     \log S_P(x_i M_i)\ge i\log3+\log x_i-\eta N-O(1),
$$
since $M_i\ge3^{i-1}$. In particular the loss is additive, measured
on the scale of the time horizon. On $N/2\le i\le N$ it can be taken
arbitrarily small relative to the log of the product. Both the states
and the intercepts have the corresponding separate upper bound on loss.

There is also a joint result. For $1\le i<j\le N$ set
$$
          B_{ij}=x_ix_j M_i M_j C_{ij}.
$$
The pairs with $e_P(B_{ij})>\eta N$ are covered by $O_{L,\eta}(1)$
affine lines
$$
                   a i+b j=c,\qquad
                0<|a|+|b|=O_{L,\eta}(1),                         \tag{2}
$$
with integer coefficients. **The offsets may vary** with $P,N$ and the
orbit. The same exceptional pairs also lie in a union of boundedly many
lines $a'T_i+b'T_j=c'$ in the binary clock, with the same kind of
bounds. In particular at most $O_{L,\eta}(N)$ pairs are bad. After
deleting a bounded number of dates to dispose of horizontal and vertical
lines, each remaining date has only boundedly many bad partners.
The assertions allow exponential growth without regularity of the rate.

More generally fix $d\ge1$ and consider any $d$ selected dates in
$[1,N]$. Multiply **all** edge labels of [Forest §1](FOREST.md)
on these dates to obtain $B$. Then the tuples with $e_P(B)>\eta N$
are covered by a bounded number of proper affine hyperplanes with bounded
integer normals, separately in the two clocks. Bounds may now depend on
$d$ as well. The number of exceptional tuples is $O_{d,L,\eta}(N^{d-1})$.

## 2. A bound independent of configuration size in the leading term

For any fixed $r$ selected dates $i_1<\cdots<i_r\le N$ in (1) of
[Forest](FOREST.md), the log-height term minus the archimedean
subtraction is at most
$$
           \log x_0+N\log(3/2)+O_{x_0}(1)+(r-1)\log N.         \tag{3}
$$
Indeed for consecutive selected dates $i<j$,
$$
 x_i\frac{z_j-z_i}{z_j}
       \le \frac{j-i}3\frac{x_i}{\min_{i\le h<j}x_h}.
$$
So the log cost at $i$ is at most $\log N$ plus the downward variation
of $\log x$ on $[i,j]$. The intervals have disjoint steps. Adding their
downward variations to $\log x_{i_r}$ costs at most $\log x_0$ plus
the total upward variation. The latter is at most
$$
 \#\{k<N:a_k=1\}\log(3/2)+\sum_{k<N}\log(1+1/(3x_k)),
$$
and the last sum is bounded by [Forest §4](FOREST.md).
This proves (3).

It follows, for instance, that outside finitely many fixed affine
hyperplanes in $r$ dates the following bound holds for sufficiently
large $N$ (depending on $r$):
$$
                        \sum_{p>3}(W_p-1)_+\log p\le 2N.       \tag{4}
$$
Use tolerance $1/2$ in Forest. The same is true outside finitely many
hyperplanes in the $r$ numbers $T_{i_a}$ by using the minimum
**2-order** tie in the same exceptional polynomial, since
$v_2(z_i)=T_i$. No uniformity of the exceptional lists in $r$ is used.

## 3. Adding many small configurations

Fix $m$ disjoint groups of $d$ dates each, disjoint as sets of vertices.
The groups need not be separated in time. Let $w_{s,p}$ be the local
forest maximum in group $s$ and $W_p$ that on the union. Then
$$
                         W_p\ge\sum_{s=1}^m w_{s,p},             \tag{5}
$$
because the local forests join at their two common roots and still
have exactly one root per tree. For $K=d(d+3)/2$ the group product
$B_s$ has $v_p(B_s)\le K w_{s,p}$. If $p\nmid x_0$ and $w_{s,p}=1$
then $v_p(B_s)=1$ by [Forest §3](FOREST.md).

At $p\notin P$ with $p\nmid x_0$ the sum of lost orders over the groups
is at most $2K(W_p-1)_+$. This holds since for $W_p\le1$ no order is
lost, and for $W_p\ge2$ one has $W_p\le2(W_p-1)$. At a prime in
$P$ or dividing $x_0$ bound the lost orders by $K W_p$. Consequently
$$
    \sum_{s=1}^m e_P(B_s)
       \le 2K\sum_{p>3}(W_p-1)_+\log p+K(LN+\log x_0).           \tag{6}
$$
The cost of the deleted pool occurs **once** in this formula.
If every group is bad, choose a fixed $m$ so large that
$m\eta>K(5+L)$. For sufficiently large $N$, (4) is impossible.
Thus every disjoint list of $m$ bad groups must lie on one of the
fixed hyperplanes in the $md$ date coordinates, and also on one of
the fixed hyperplanes in their binary clocks. Include all permutations
to handle sorting. Include equations equating two coordinates in
different groups so the statement holds even when groups intersect.

## 4. From lists to a cover of the individual groups

Here is the finite combinatorial fact used twice. If a set
$A\subset\mathbb Z^d$ has $A^m$ covered by a fixed finite list of
proper affine hyperplanes, it is covered by at most the length of that
list of proper affine hyperplanes, whose normals are among the
nonzero blocks of the original normals. To see this, assign each
equation to the last of its $m$ blocks with nonzero coefficient.
Pick successive blocks in $A$ avoiding the equations assigned to that
block, with previous choices fixed. Completing all $m$ choices is
impossible, so at the first failed stage the assigned equations cover
$A$ and have the claimed normals.

Apply this to the bad date tuples, then separately to their clock
tuples. This proves (1), (2) and the higher-dimensional conclusion.
Finitely many smaller horizons can be absorbed by enlarging the bounds.

## 5. Consequences and limits

* Uniformly over the permitted pools,
  $\sum_{i\le N}e_P(x_iM_i)=o(N^2)$ and
  $\sum_{i<j\le N}e_P(B_{ij})=o(N^3)$. Indeed each individual loss
  is $O(N)$, since $T_N=O(N)$ and each label has log size $O(N)$.
  Send $\eta$ down to zero after taking the limit in $N$.
* For any fixed $\eta>0$, in every interval of dates of length tending
  to infinity one can choose a fraction bounded below, after deleting
  $O_{L,\eta}(1)$ dates, with $e_P(B_{ij})\le\eta N$ on every pair.
  Color the graph of bad pairs greedily after deleting the exceptional
  rows and columns.
* These estimates control multiplicities and overlaps, including on
  exponential escapes. They permit a supply of fresh primes at every
  date. A bounded exceptional count at fixed relative tolerance does
  not show that there are only finitely many exceptions over all scales.
  Nor do pairwise estimates imply that one can union an unbounded
  number of prime supports with negligible total loss.
