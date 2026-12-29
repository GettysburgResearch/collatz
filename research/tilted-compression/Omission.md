# An entropy proof with omitted pieces

**Explore · PROPOSED, written proof.** On the ordinary shortcut
$T(x)=(3^b x+b)/2$, $b=x\bmod2$, write $J_j$ for the
number of odd departures before date $j$,
$\gamma=\log_2 3$, $\Delta(j)=\gamma J_j-j$. Logs and
entropies are binary.

We take the barrier and the idea of deleting pieces from
[GAPS][gaps], and use the classical finite-place Subspace
Theorem estimate [SEPARATED (4)][sep] as there. We replace
the two collision counts by a symmetric entropy calculation
with an exact two-point channel. The improvement is small
numerically but does not require a large moment certificate.
For comparison [LAYER][layer] gives $.08947$ at horizon
$300k$ and the original GAPS gives $.08873$ at $170k$.
The shorter $1.9k$ bound in [Tilt](Tilt.md) has a different
deadline.

## 1. Statements

Let $k$ tend to infinity and use starts $x=u+D z$,
$0\le z<2^k$, with $u\ge0$ any integer and $D$ odd,
$1\le D\le2^{O(k)}$, supported on a fixed finite set of
primes. In particular take $D=1$ for arbitrary translated
intervals. Set $\epsilon=10^{-7}$. For the following rows,
$$
 \boxed{\displaystyle
  \#\{x:\Delta(j)\ge-\epsilon k\ (0\le j\le C k)\}
                                  \ll 2^{(1-g)k}.}              \tag{1}
$$

| $C$ | $p$ | $\lambda$ | $g$ |
|---:|---:|---:|---:|
| 100 | .622 | .88761 | .08953 |
| 170 | .621 | .88935 | .08957 |
| 2000 | .6201 | .89090 | .08959 |

The constants are ineffective. Put
$$
 a=\lambda/2,\quad \rho=1/(1-a),\quad
 d=\log_3(p/(1-p)),\quad B=-\log(1-p)-d .
$$
In the middle row $\rho=1.80074731\ldots$.
Here are two forms of the estimate for use at variable dates.
The notation for pieces is specified in §2.

* **Stop on positive length.** On any fixed horizon $C' k$
  with the prefix barrier in (1), if the positive pieces
  total at least $\rho k$, stop at the first end of a
  positive piece at which their total reaches $\rho k$.
  The count up to this stopping condition alone obeys
  (1) with the same $g$, for a sufficiently fine fixed mesh.
  Only the prefix barrier through the stop is needed here.
* **Full horizon.** If positive pieces total less than
  $\rho k$ at $Ck$, retain also enough of the pieces before
  the minimum cuts with the smallest drop rates. The same
  estimate holds. These cases together give (1).

More generally the entropy calculation permits arbitrary
omissions, at a price equal to the sum of the omitted
**rises**, see (2). The prefix barrier in this argument
is at all dates. There is no single-date assertion.

## 2. The cost of an arbitrary retained list

Fix $k\le N=O(k)$ and a partition of the first $N$ letters
into a fixed bounded number of consecutive pieces. Let
$\ell_i$ be the length of piece $i$, $s_i$ its starting date,
$q_i$ its weight, $r_i$ the cumulative weight **through**
its end. Put
$$
  v_i=\gamma q_i-\ell_i,\qquad
  R_i=\Delta(s_i+\ell_i)-
               \min_{s_i\le j\le s_i+\ell_i}\Delta(j) .
$$
Freeze the partition, weights, rises and a list $A$ of
**retained** pieces. Write $G$ for the omitted ones,
$\ell(A)=\sum_{i\in A}\ell_i$ and similarly for other sums.
All frozen records cost $O(\log k)$ bits for a fixed bound
on the number of pieces. Rises can be recorded by the
position and weight of a suffix. Suppose each piece has
length at most $\delta k$, $0<\delta<1$, and all starts
in the class satisfy the prefix barrier through $N$.

For $W$ the length-$N$ word of a uniformly chosen start
in this class, we claim
$$
 \boxed{\begin{aligned}
 H(W)\le {}&(B-a)\ell(A)-d\sum_{i\in A}v_i
             +a R(A)+R(G)+\epsilon k\\
            &+[k-(1-a)\ell(A)]_+
                      +O_{N/k}(\sqrt\delta\,k)+o(k).
 \end{aligned}}                                                 \tag{2}
$$
The explicit mesh error has a bound depending only on an
upper bound for $N/k$. The final $o(k)$ is for fixed mesh
and piece count bound. Since $D$ is odd and $N\ge k$,
the length-$N$ word determines the start within the
progression. Hence $H(W)$ equals the log count.

Use the integer numerator $Z_i$ of the piece as in
[Replacement §1](../compression/Replacement.md), with
positions reset to zero. It satisfies
$0\le Z_i\le N2^{\ell_i+R_i}$ and is injective in its
word modulo $2^{\ell_i}$ at the fixed weight. Put
$M_i=\ell_i+\lceil R_i\rceil+\lceil\log(N+1)\rceil$.
For integers $z_i$ define the observation
$$
 f(z)=\left\lfloor 2^{-k}
         \left[D^{-1}\left(-u-
            \sum_i 2^{s_i}3^{-r_i} z_i\right)\right]_{2^N}
                                                        \right\rfloor ,
$$
using modular inverses and least nonnegative residues.
Then $f(Z)=0$ because the affine formula identifies the
inner residue with the launch index. Translating the
inner argument by a known amount changes the observation
by a known amount modulo $2^{N-k}$ plus one carry bit.

## 3. Skip only at the price of dependence

First replace every omitted piece $i\in G$ by a fresh
independent uniform on $[0,2^{M_i})$. The entropy of
the observation before replacement is at least the entropy
afterwards less
$$
                       \sum_{i\in G} M_i-H(W_G\mid W_A)+O(1).
$$
Indeed use the price-one argument of
[Recycling §2](Recycling.md). In each replacement the
old observation, the difference modulo the replacement
alphabet, one lift bit and one carry bit recover the new
observation. The modular difference is uniform. Its
entropy given the new observation is at least the
entropy of the removed word conditioned on the remaining
words, by also giving the replacement and all remaining
data. Sum by the reverse chain rule.

Now split $A=J\sqcup K$ by independent fair choices.
Remove $K$, setting its contributions to zero. The entropy
before removal is at least that afterwards less
$$
                         I(W_J;W_K)+1 .
$$
To see this condition on $W_K$ and undo its translation
with one bit. The information lost about the observation
without $K$ is at most the displayed mutual information
before the extra bit, since the fresh uniforms are
independent. No distributional assumption on the joint
word is used.

On $J$ apply the binary replacement argument of
[Three §§1,4](Three.md) with $b=2$, bias $p$ in the table
and probability $\lambda$ of activation independently
per piece. Here an inactive piece contributes zero,
an active one a fresh uniform on $[0,2^{M_i})$. Denote
the Bernoulli product reference on all retained pieces
by $Q_A$. The entropy cost at fixed split is at most
$$
            2D(W_J\Vert Q_J)+\lambda R(J)+O(\log k).
$$
The high-bit observation used here permits the same
translation and lift steps, and the single-bit norm
condition $(2/(1-\lambda)-1)(1-2p)^2\le1$ is checked in
[check.py](check.py). The reverse chain rule charge here
uses the **marginal** on $J$ after removing $K$.
In particular by symmetry of the split,
$$
   \mathbb E\left[I(W_J;W_K)+2D(W_J\Vert Q_J)\right]
                          =D(W_A\Vert Q_A).
$$
This equality is why the skipped pieces in the split
must be charged at their actual mutual information.
The price for the rises of the randomly selected pieces
averages to $a R(A)$.

## 4. Visible entropy of the resulting uniforms

The terminal list $I$ includes all gaps $G$, and each
retained piece independently with probability $a$.
For a fixed list, reveal the high $M_i-\ell_i$ bits of
each independent uniform. The remaining low bits are
independent and uniform, and the revealed bits contribute
a known translation. The observation has entropy at least
$$
                   \min\{\ell(I), N-k\}-\epsilon k-o(k).        \tag{3}
$$
This is the one-charge prefix argument of
[BALANCE (2)][bal] on integer boxes. We give details
including the stride.

Fix $\zeta>0$ and use integer bin exponents
$e_i\in[0,\ell_i]$ for $i\in I$. Delete the first
$\lceil(\epsilon+\zeta)k\rceil$ units of the ordered list
of lengths, then keep at most the next
$(N-k-\lceil\zeta k\rceil)_+$ units. The retained amounts
are the $e_i$. Conditional on the bin indices the unknown
low variables have consecutive ranges of lengths $2^{e_i}$.
Their total log size is at least
$\min\{\ell(I),N-k\}-(\epsilon+2\zeta)k-O(1)$.
At each $j$ with $e_j>0$ we have
$\sum_{i\le j}e_i\le\gamma r_j-\zeta k$ by the barrier.

Suppose two points of such a product box have the same
observation. Their differences $z_i$ then satisfy
$$
                Dv+\sum_{i\in I}2^{s_i}3^{-r_i}z_i
                                =0\bmod 2^N,\qquad |v|<2^k
$$
for some integer $v$. Each nonzero $z_i$ satisfies
$|z_i|<2^{e_i}$. The associated terms have distinct
two-orders below $N$, so no nonempty subsum of them
vanishes. If $v=0$ this already gives injectivity.
Otherwise apply [SEPARATED (4)][sep] with the fixed
set of places enlarged by all primes of the stride,
writing $R_S$ for the outside prime factor. That proof
is unchanged for any fixed finite set containing
$\infty,2,3$. On any nonempty subset of changed pieces,
with last index $j$, the three-adic norm of its sum
is at least
$$
            2^{-o(k)}3^{r_j}/\prod |z_i|
                               \ge 2^{\zeta k-o(k)}
$$
where the product is over that subset. Indeed the final
$|z_j|_3$ cancels using $R_S(z_j)\le |z_j|\,|z_j|_3$.
Thus no such subset can cancel $Dv$ either.
Now apply the same theorem at two to the whole nonzero
sum, using $|Dv|_2=|v|_2$ for a lower bound on the
largest term and $R_S(Dv)\le |v|\,|v|_2$. Its norm is
at least
$$
             2^{-k-\sum e_i-o(k)}
                                      \ge 2^{-N+\zeta k-o(k)},
$$
a contradiction. Here one only needs to consider a
nonempty change. All logarithmic heights are $O(k)$,
including that of $Dv$. This proves (3) after letting
$\zeta$ decrease to zero. An additional odd factor
$2^{o(k)}$ with unrestricted prime divisors in the stride
is absorbed by the same margins.

The random $\ell(I)$ has mean $\ell(G)+a\ell(A)$ and
variance at most $\delta k N$. Replacing it by its mean
in (3) thus costs at most $\sqrt{\delta kN}$ in the
lower bound. Combining with §3 and using
$$
 D(W_A\Vert Q_A)=B\ell(A)-d\sum_{i\in A}v_i-H(W_A)
$$
gives (2), since $M_i=\ell_i+R_i+O(\log k)$ and
$H(W_G\mid W_A)+H(W_A)=H(W)$.

## 5. Choosing pieces and stopping

Partition the horizon into a bounded number of pieces of
length at most $\delta k$ for small fixed $\delta$, then
cut each at its minimum of $\Delta$, including endpoints.
Use any fixed tie rule and omit empty pieces. On each
piece before its cut $v_i\le0,\ R_i=0$. On the other
pieces, called positive, $v_i\ge0,\ R_i=v_i$.

Use the two choices of §1, as in [GAPS §1][gaps].
In the positive-length case retain all positive pieces
up to the stop and omit the others. In the full-horizon
case retain all positive pieces and add pieces in order of
increasing $-v_i/\ell_i$ until reaching length $\rho k$.
Then $\rho k\le\ell(A)\le(\rho+\delta)k$,
$R(G)=0$. Let $U$ be the total rise of retained positives
and $D_-$ the total drop of retained pieces before cuts.
In the first case $D_-=0$. In the second,
$$
                    D_-\le\frac{\rho+\delta}{C}(U+\epsilon k)
$$
by total displacement and the ordering, as in GAPS (3).
Substitution in (2) gives
$$
 H(W)\le
    [1-\rho(1-B)]k-(d-a)U+dD_-+\epsilon k
                                         +O_C(\sqrt\delta\,k)+o(k)
$$
with $C'$ used in the error when applicable. The checks
verify $d(1-\rho/C)>a$ and
$\rho(1-B)-2\epsilon>g$. Thus a sufficiently small fixed
mesh absorbs the errors with strict slack. There are only
polynomially many frozen classes and possible stopping dates
at fixed mesh. This proves (1) and both versions of §1.

As in [Compression §5](../compression/Compression.md),
(1) at any fixed row implies $O(m^{1-g})$ distinct orbit
states in any interval of $m$ consecutive nonnegative
integers, using a common clock constant larger than
$2C/\epsilon$. The transfer to ordinary minima in
[FLOOR §1][floor] uses additional inputs. None of these
arguments establishes a fixed-floor contraction or excludes
an individual counterexample.

[gaps]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/GAPS.md
[bal]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/BALANCE.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/SEPARATED.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md
[layer]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/LAYER.md
