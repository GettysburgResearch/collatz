# A prescribed lag for a ninefold ascent on every hypothetical escape

**PROPOSED written theorem with a Lean-checked crossing argument.**
Use an ordinary positive odd trajectory with distinct states
\[
        2^{g_i} y_{i+1}=3 y_i+1,\qquad g_i\ge1.
\]
This is exactly the odd part of an unbounded trajectory. Write
\(\beta=\log_2 3\). For every pair of positive integers p,q with
\(p/q>\beta\) set
\[
       \lambda=p\log2-q\log3,\qquad
       X=\frac1{2^{p/q}-3}=\frac1{3(e^{\lambda/q}-1)} .
\]
Unsubscripted logarithms are natural. There is no requirement that
p and q be coprime.

## 1. Threshold crossing

Take any date a. One of the following holds.

* The block from a through \(a+q-1\) has a value above X.
* There is an \(n\ge a\), an integer \(d\ge3\) and
  an odd integer \(v>0\) with
  \[
     y_{n+q}=2^d y_n+v,\qquad 3v+1<2^d.                          \tag{1}
  \]
  Some value in the block from n through \(n+q-1\) lies strictly
  below X, and some value in the block from \(n+1\) through \(n+q\)
  lies strictly above X. Moreover,
  \[
               \max(y_{n+q},y_{n+q+2})\ge9y_n+2 .              \tag{2}
  \]

For comparison, the multiple-clock cycle arguments
[SHEETS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/SHEETS.md)
and [HIGH](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/HIGH.md)
use a pair like (1) on a closed orbit at a multiple of the reduced
period. The new assertion on an injective path permits prescribing
the exact lag q through a rational approximation and locating the
pair at the last crossing of its threshold.

**Proof.** Put \(b_n=\sum_{i=n}^{n+q-1}g_i\) and
\[
    F_n=\prod_{i=n}^{n+q-1}(3+1/y_i)
          =2^{b_n} y_{n+q}/y_n .
\]
The equality \(F_n=2^p\) would imply \(y_n=y_{n+q}\) by oddness.
If the first alternative fails, \(F_a>2^p\). Since \(y_i\to\infty\),
there is a last \(n\ge a\) with \(F_n>2^p\), and \(F_{n+1}<2^p\).
The two blocks therefore have the stated visits on opposite sides
of X. Put \(x=y_n\), \(z=y_{n+q}\). The two strict comparisons are
\[
      2^{b_n}z>2^p x,\qquad 2^{b_n}(3z+1)<2^p(3x+1) .
\]
It follows that \(b_n<p\). Put \(d=p-b_n\) to get (1).
In particular \(d\ge3\) since v is positive and odd. For \(d\ge4\)
the upper member already gives (2). At \(d=3\) one has \(v=1\) and
the two subsequent odd values are \(6x+1\) and \(9x+2\).

## 2. A growth consequence

Subquadratic growth forces a ninefold ascent in a window of
vanishing relative length. In formulas,
\[
 \boxed{\quad
  y_i=o(i^2)\quad\Longrightarrow\quad
  \exists\ n_j<m_j,\ n_j\to\infty,\quad m_j/n_j\to1,\quad
  y_{m_j}\ge9y_{n_j}+2\quad\text{for every j}.
 \quad}                                                         \tag{3}
\]
Thus an escape bounded above and below by positive multiples of
\(i^\alpha\) with \(\alpha<2\) must have ratio at least 9
between its upper and lower limiting coefficients.

Here are details. Take any upper continued fraction convergents
\(p/q\to\beta\), with \(0<p/q-\beta<1/q^2\). They exist
infinitely often since \(2^p=3^q\) is impossible. For completeness,
in the usual continued fraction algorithm consecutive convergents
are separated by \(1/(q_j q_{j+1})\) by the determinant recurrence,
and the next complete quotient is positive, so the irrational lies
strictly between them. The determinant alternates in sign and the
denominators eventually strictly increase.
By convexity \(2^u-1\le u\) for \(0\le u\le1\), so \(X>q^2/3\).
If \(y_i=o(i^2)\), for every fixed K all states through \(Kq\)
are less than X once q is sufficiently large. In §1 take \(a=0\).
The visit above X implies \(n+q>Kq\). Thus \(n/q\to\infty\).
Choose \(m=n+q\) or \(m=n+q+2\) by (2), proving (3).

## 3. Many different upper partners at multiples of the lag

There is a related count using all multiples of q at once. Put
\[
 e_i=\log(1+1/(3y_i)),\qquad
 L=\#\left\{j\ge1:\ \sum_{i=a}^{a+jq-1}e_i > j\lambda\right\}.
\]
This is finite since \(e_i\to0\). It is at least h if the first
\(hq\) states from a are at most X.

There are at least L **distinct** upper partners z in (1), now
allowing the two dates to differ by any nonzero multiple of q,
in either order. Both dates are at least a. To see this put
\(s_i=\sum_{k=a}^{i-1}g_k\), and for each \(r=0,\ldots,q\)
form the infinite list
\[
 z_{r,j}=2^{s_{a+r+jq}-jp} y_{a+r+jq},\qquad j\ge0.
\]
Each list tends to zero because
\[
       z_{r,j}=3^r y_a
          \exp\left(\sum_{i=a}^{a+r+jq-1}e_i-j\lambda\right).
\]
There are no ties by oddness and injectivity. Sort each list
in decreasing order. At \(r=0\) the entry with index zero has
rank \(L+1\). The list at q is the initial list with index zero
removed, the remaining indices decreased by one and the labels
multiplied by \(2^p\).

Fix \(1\le k\le L\). The top k indices change between the
first and last lists, since decrementing the members of a finite
nonempty subset of positive indices by one changes the subset.
There must be a transition between adjacent lists in which a
top-k index loses its place to one outside. The label update
at each fixed index is \(z\mapsto (3+1/y)z\), with y the actual
odd state. Even when the lost index had rank less than k,
the selected upper partner will use **rank k** in the old order.
If u is the overtaking label and
w is any top-k label it overtakes, and b is the old label of
rank k, then
\[
              3u<3b\le3w<(3+1/y_w)w<(3+1/y_u)u .
\]
Divide by the dyadic power on b to give
\(3\cdot2^d x<3z<2^d(3x+1)\) for the states x on u and z on b,
where d is the difference of their dyadic exponents. This requires
\(d>0\), by multiplying through by \(2^{-d}\) if \(d\le0\).
Then \(v=z-2^d x\) is positive and odd, and \(3v+1\le2^d\).
Equality would force identical updated labels on b and u, hence
is impossible. This proves (1) for the pair.

The choices for different k have distinct b slots, hence distinct
upper partners by injectivity. This argument extends the descending
rank count to a half-infinite list with a deleted initial term.
There is also a bound on the corrections at the top ranks.
Let \(J_r(k)\) be the set of indices in the top k of row r.
For each \(1\le k\le L\),
\[
      \sum_{r<q}\sum_{j\in J_r(k)}e_{a+r+jq}< k\lambda .
\]
Indeed the product of the top k labels at the next row is at
least the product of the k updated labels, with strict inequality
at some transition by the change of index sets just proved.
The product at row q is exactly \(2^{kp}\) times the initial
product. Taking logs gives the claim.

All these top-rank slots are confined to a finite interval. Put
\(E_a=\sum_{i\ge a}e_i\), finite by [Reciprocal.lean](Reciprocal.lean).
The kth label in row zero exceeds \(y_a\). At each transition
the kth largest grows by at least a factor of three, by the
update rule. Thus each selected slot has \(z_{r,j}>3^r y_a\).
The display for this label gives \(j<E_a/\lambda\). This
also bounds the index of each upper partner b. These necessary
conditions do not exclude escape.

## 4. Formal status

[Rotation.lean](Rotation.lean) proves §1 in
`OddRotation.Path.inversion` including the final crossing,
the visits on either side, and the arithmetic and ninefold
conclusions. It assumes the odd recurrence and injectivity.
The threshold parameter is supplied by the equivalent relation
\((3+1/X)^q=2^p\). Sections 2 and 3 are written arguments.

Use Lean 4.36.0 with Mathlib and run

```bash
lean -DwarningAsError=true Rotation.lean
```

The three printed axiom checks use only `propext`,
`Classical.choice` and `Quot.sound`.
