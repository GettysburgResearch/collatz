# A count on the binary prefixes of one real number

**Explore · PROPOSED.** The congruence in [Aliases §3](Aliases.md)
suggests separating a fixed low word from a random high word in
the original permutation. This note gives two elementary
consequences. Neither needs a stationary density, a conditional
mixing estimate or a stopping-time bound.

For positive integers use $T(2u)=u$, $T(2u+1)=3u+2$, and write
$Q_t(x)$ for the number of odd departures before date t. Use
$Q_t(0)=0$ as a harmless convention on a zero prefix.
For $r\in[0,1)$ always take the terminating binary expansion at
dyadic rationals.

## 1. A probability-one test at a moderate deviation scale

Take
$$
 N_j=2^{2^j},\qquad L_j=N_j^{3/4},\qquad v_j=2v_2(j)+1
                          \qquad(j\ge2).
$$
Draw r by fair independent bits except that the last $L_j$
bits of the first $N_j$ are set to the $L_j$-bit expansion of
$v_j$, padded on the left by zeros. The prescribed intervals are
disjoint. Call the law $\mu$. Use just the one positive integer
$X_j=\lfloor 2^{N_j}r\rfloor$ at each selected length. Form
$$
       C_J(r)=\frac1J\sum_{j=2}^J
                     \frac{Q_{N_j}(X_j)-N_j/2}{L_j}.             \tag{A7}
$$
Then for $\mu$ almost every r,

* under ordinary convergence $C_J(r)\to0$,
* under any failure $\liminf_J C_J(r)>0$.

In the second case the lower limit is at least
$2^{-i-1}\delta$ for **any** positive odd failure $2i+1$, with
$\delta=(\log 2)/\log(10/3)-1/2>0$. The measure $\mu$ is
singular, has full Hausdorff dimension and gives probability one
to absolute normality. Thus failure would force a set of
**absolutely normal** numbers of dimension one with positive
lower limit in (A7). For comparison $C_J(r)\to0$ for Lebesgue
almost every r unconditionally.

### Proof

If $0<v<2^L$, $N=L+h$ and $0\le b<2^h$, the affine formula is
$$
 Q_N(v+2^L b)=Q_L(v)
             +Q_h\left(T^L v +3^{Q_L(v)} b\right).                \tag{A8}
$$
Under uniform b the second term is exactly binomial with h fair
trials. Indeed its input is uniform modulo $2^h$ since the
coefficient of b is odd, and h shortcut parities permute this
grid. To check the permutation, two inputs first differing at
bit i have identical parities before date i, at which their
difference has become odd.

At $L=L_j$ the integer b consists of the first $N_j-L_j$ bits
of r. Relative to uniform b our construction costs at most a
factor $2^{\sum_{i<j}L_i}=2^{O(N_j^{3/8})}$, with the sum
starting at two. By Hoeffding, for every fixed $c>0$ the
probability that the second term in (A8) differs from $h/2$
by more than $cL_j$ is at most
$$
       2^{1+O(N_j^{3/8})}\exp(-2c^2 N_j^{1/2}).
$$
These bounds are summable. Borel–Cantelli with a countable
sequence $c\downarrow0$ proves that (A7) differs by $o(1)$
from the same mean of $Q_{L_j}(v_j)/L_j-1/2$.

For a fixed v reaching 1, $Q_L(v)=L/2+O_v(1)$.
For a failed v all states are at least 3 and
$2^L\le v(10/3)^{Q_L(v)}$. Thus the normalized deviation has
nonnegative lower limit in either case, and lower limit at
least $\delta$ in the latter. The indices $v_j=2i+1$ have
density $2^{-i-1}$. The union of the indices with $i\ge k$
has density $2^{-k}$. Truncate at k and use that the deviations
in the preceding paragraph are bounded by $1/2$. Then increase
k to get both conclusions. For ordinary Lebesgue r the same
binomial estimate on the **entire** prefix with no prescribed
bits proves the comparison.

### Size and normality

Only $o(N)$ of the first N bits are prescribed, since
$\sum_{i\le j} L_i=O(N_j^{3/4})$ and the j-th prescription
starts after $N_j-N_j^{3/4}$ bits. Thus every binary cylinder
of length N has $\mu$ mass at most $2^{-N+o(N)}$, uniformly.
Covering an arbitrary interval I by two comparable binary
intervals gives $\mu(I)\le C_s |I|^s$ for every $s<1$.
The mass distribution bound gives dimension one for every
set of full $\mu$ measure. The prescribed infinitely many bits
make $\mu$ singular with respect to Lebesgue measure.

For any fixed integer base $b\ge2$, finite block and tolerance
$\epsilon>0$, the proportion of length-N strings in that base
violating the tolerance for the frequency of the block is
$O(e^{-cN})$ for some $c>0$. Split positions by residue modulo
the block length so the tests in each group use disjoint digits,
then apply the binomial bound in each group. The violating
cylinders have total $\mu$ mass at most
$O_s(e^{-cN} b^{(1-s)N})$. Take $s<1$ close enough to one and
apply Borel–Cantelli, then exhaust the countably many bases,
blocks and rational tolerances. This proves absolute normality.

## 2. A sharp dimension distinction with a fixed block proportion

Here is a second test using all lengths and a Hausdorff dimension.
Take $0<\theta<1$. Write $h=\lfloor\theta t\rfloor$, $L=t-h$.
For $r\in[0,1)$ let
$$
  b=\lfloor 2^h r\rfloor,\qquad
  B_t(r)=\sum_{i=0}^{t-1}2^{-i-1}
        \left(\frac{Q_t(2^L b+2i+1)}t-\frac12\right).
$$
For $c>0$ form $E_c$ of those r for which, infinitely often,
the first t bits end in L zeros **and** $B_t(r)>c$.

* Under ordinary convergence $\dim_H E_c<\theta$ for each fixed c.
* Under failure $\dim_H E_c=\theta$ for all sufficiently small
  fixed $c>0$.

The distinction uses a dimension for a fixed threshold. It does
not assert a gap uniform as c decreases to zero.

### Proof

Set
$$
   b_t^*=\sum_{i=0}^{t-1}\frac{2^{-i-1}}t
                  (Q_L(2i+1)-L/2).
$$
For large t, $2t+1<2^L$. By (A8) and a union bound, for each
fixed $u>0$ at most $2^h\cdot 2t\exp(-2u^2t^2/h)$ choices of
b satisfy $|B_t-b_t^*|>u$. Each choice specifies a single
length-t cylinder after appending L zeros. Under convergence
$b_t^*\to0$ by dominated convergence. With $u=c/2$ the
exceptional cylinders alone suffice to cover $E_c$ in the
limsup. Their s-content is summable in t for some $s<\theta$,
giving the strict bound. In all cases the bound $\theta$
follows by counting all $2^h$ cylinders.

If $2i+1$ fails, $\liminf_t b_t^*\ge
(1-\theta)2^{-i-1}\delta$ by the same tail truncation as in §1.
Take $0<c<(1-\theta)2^{-i-1}\delta/2$. Now all but an
exponentially small fraction of the b work. For completeness
one can use a probability argument on the lengths $t=N_j$.
Choose all bits fair except for appending the prescribed block
of L zeros at these lengths, beginning with j so large that
the blocks are disjoint. Earlier prescriptions at each stage
cost $2^{o(t)}$ relative to uniform b. Thus by Borel–Cantelli
the new measure gives $E_c$ probability one. At every length
n the number of free bits is at least $\theta n-o(n)$, since
the lowest proportions occur at ends of the prescribed blocks.
The cylinder mass bound as in §1 yields dimension at least
$\theta$. This proves the assertions.

## 3. The missing estimate

All concentration here applies to the free high word.
Normality alone cannot control the prescribed part. For example,
in §1 replacing $v_j$ by $2^{L_j}-1$ keeps the proof of
absolute normality unchanged and makes the first $L_j$ departures
all odd, so (A7) tends to $1/2$ almost surely for that law.
The identity for the odd branch is $T(x)+1=3(x+1)/2$.
A general principle asserting that absolute normality forces a
zero limit would therefore be false. The unresolved estimate in
§1 concerns the **specific small prescribed integers** in the
test. Equivalently one can try to prove the strict dimension
bound of §2 for any fixed $\theta$ and every $c>0$.
