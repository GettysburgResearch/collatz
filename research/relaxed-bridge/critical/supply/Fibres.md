# The exact finite preimage tree and the integer exception

**Explore · PROPOSED.** This makes the preimages in
[AffineCoding][ac] §5 explicit, including at points where its
infinite-tape decoder has no guarantee. All finite identities use
only parity and integer arithmetic.

## 1. Every fiber, without exceptional endpoints

Use $G=\mathbb R\times\mathbb Z_3$, $K=G/\Delta\mathbb Z$ and
projection $\pi$, with $A,B$ multiplication by two and three.
Write $L_b(z)=(3^b z+b)/2$, $b\in\{0,1\}$. For a word
$w=b_1\cdots b_n$ let $L_w=L_{b_1}\cdots L_{b_n}$, first map
outermost, and set
$$
        L_w(z)=\frac{3^q z+D_w}{2^n},\qquad q=q(w)=\sum b_i .
$$
For **any** $z\in G$ the points
$$
                   X_w=B^{-q(w)}\pi(L_w(z))                     \tag{1}
$$
run over the entire preimage under $A^n$ of $\pi z$, exactly
once each. Indeed $B^n X_w$ is the projection of
$(3^n z+3^{n-q}D_w)/2^n$. The residues $3^{n-q}D_w\bmod2^n$
are distinct since
$$
                   x_w\equiv-3^{-q}D_w\bmod2^n                  \tag{2}
$$
is the startup residue with shortcut parity word **reverse** $w$.
For that parity word the affine formula on the startup residue
is exact and gives (2) by integrality. All parity words occur
once since adding $2^i$ preserves $i$ parities and changes their
endpoint by a power of three $3^{q_i}$, which is odd.
Thus the claimed bijection follows by invertibility of $B$.

In particular at $z=0$ the exact label of a positive integer $x$
at depth $n$ is
$$
          \pi(-x/2^n)=B^{-Q_n(x)}\pi(L_{w_n}(0)),                \tag{3}
$$
where $w_n$ is its reversed first $n$ parities and $Q_n$ counts
their ones. This follows by multiplying (3) by $B^n$ and using
(2). At this endpoint $B^j\pi z=\pi z$ for every $j$. Thus
the level information crucial in [AffineCoding][ac] collapses
completely at the terminal point of these fibers.

## 2. A finite gap separation

For positive gaps $g_1,\dots,g_k$ put
$S_i=g_1+\cdots+g_i$, $Z_k=\sum_{i=1}^k3^{i-1}2^{-S_i}$.
If two gap words of the same length $k\ge1$ satisfy
$$
                          Z'_k=2^d Z_k+c
$$
in the **real** coordinate, where $d\ge0$ and $c$ are integers,
then $c=0$ and the two words agree except that $g'_1=g_1-d$.
In particular $Z_k\bmod1$ determines the whole finite gap word
at known $k$.

Indeed the numerators at denominators $2^{S_k}$ and $2^{S'_k}$
are odd, so $S_k>d$ and $S'_k=S_k-d$. These numerators agree
modulo $2^{S'_k}$. Each is a sum of terms
$3^{i-1}2^{S_k-S_i}$ or the primed version. Starting at the
last term and subtracting matched terms, the binary valuation
of the remaining primed sum is less than $S'_k$, so its exponent
and then term must match on the other side. All terms match
exactly, proving the assertion. Weak limits of disjoint laws
need not be disjoint, which is why this finite statement alone
would not imply [AffineCoding][ac] (1).

## 3. Distribution of the fixed integer labels

For any nonzero integer $x$ write $a=v_3(x)$. The points on
the left of (3) are equidistributed in the limit for the image
of
$$
                   \{0\}\times 3^a\mathbb Z_3^\times
$$
with normalized restricted trit Haar measure. Indeed the real
coordinate tends to zero and multiplication by $2^{-1}$ cycles
the trit units at every fixed precision. To see the latter, the
order of $2$ modulo $3^l$ is $2\cdot3^{l-1}$ by
$v_3(4^m-1)=1+v_3(m)$, or directly by successive binomial
expansion. Approximation by trit cylinders gives the assertion.

This distribution holds identically for launches whether or
not they converge. It records no estimate of $Q_n(x)$ on that
individual sequence. In particular passing from the explicit
permutation in (1) to any probabilistic decoding of (3) would
require a further argument.

[ac]: AffineCoding.md
