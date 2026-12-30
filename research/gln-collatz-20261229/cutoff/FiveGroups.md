# Five groups of ordinary block tests

**Explore · PROPOSED · source-qualified.** We improve the Fourier
bias requirement in [Ordinary](Ordinary.md). The improvement
permits a power of the **bit length** in the exponent list of
[Long powers](LongPowers.md). The proof uses the projection and
supremum bound of [Sparse (F1)](../analytic/Sparse.md), with
the merger input there. We give details of the height truncation,
of multiplication inside one group, and of comparisons across
different groups. The method differs from [Alternating](Alternating.md)
because on the ordinary integers we have no exact conditional
uniformity of the low bits at separated dates.

## 1. Uniform comparison

Take one or two ordinary intervals $x_i=A_i+v_i$ of sizes
$N_i$ with $0\le v_i<N_i$ and $A_i\ge1$. For large real n put
$$
 n\le d_i=\log_2 N_i\le n^{1.001},\qquad
 \kappa=n^{-.004},\qquad
 t_i=\lfloor(1-\kappa/10)d_i/\lambda\rfloor,\qquad
 \lambda=1-\tfrac12\log_2 3.
$$
Let the reference law $\nu$ have each **individual** density
relative to its uniform interval at most $\exp(n^{.001})$.
There is no joint density hypothesis. Suppose another
probability $\mu$ on the same box satisfies
$$
 \max_{k_i\bmod N_i}
    \left|(\mathbb E_\mu-\mathbb E_\nu)
      e\left(\sum_i k_i v_i/N_i\right)\right|
                                      \le 2^{-n^{.9976}} .       \tag{G3}
$$
Then the sum norm difference between the laws of
$$
             (Q_{t_i}(x_i),T^{t_i}x_i)_i
$$
is $O(\exp(-c n^{.002}))$. We may retain the cut data of
Ordinary, every subsequent trajectory and the early-target
information of §5 there with threshold $N_i^{\kappa/20}$
in coordinate i. In particular the claim is uniform in both
translations and includes arbitrary invariant labels.

The next two sections work in one coordinate. Suppress its
subscript, use d for $d_i$, and denote the uniform law there
by u. Use the cut states and exact block tests of Ordinary
with block lengths $\ell=(1+o(1))\kappa d/1000$, keeping
the grade condition (O3) and replacing the height limits by
$$
                         0\le z\le \exp(n^{.005}).              \tag{G4}
$$
There are $O(n^{.004})$ blocks and the log of the retained
sequence count is $O(n^{.009})$.

## 2. Truncation costs for u

The bounds (O4) apply at retained cuts as before. The
following argument justifies the smaller common height
limit in (G4). At times s and prescribed grades g let
$a=3^g 2^{-s}$, $S=\log_2(Na)$. Independently of the
desired block lengths, start at $(s,g,z)=(0,0,0)$ and
use auxiliary stages of length
$$
                      l=\min(t_i-s,\lfloor S/4\rfloor).
$$
Require $|q-l/2|\le\kappa l/1000$ for the grade increment
of each stage **except the last**. At a stage start we
then have $S\ge .08\kappa d$. Each nonfinal stage reduces
S to at most $.96S$, so at most $\lceil2\log n\rceil$
stages are needed even with the full range of d.


At any such specified state the first l binary digits
of $\lfloor ax\rfloor+z$ differ from uniform in sum norm
by $O(\exp(-c n^{.996}))$ by Ordinary §2. At positive s
one has already taken the first full auxiliary stage,
so $a\le 2^{-.04d}$. Thus the grade test on nonfinal
stages costs $O(\exp(-c n^{.988}))$ per state by the
binomial bound. Let $M_j=\exp(n^{.002}1.001^j)$ at the
start of stage j, starting with zero. Then $\log M_j\le
n^{.0045}$ for large n. Require the next offset at a **nonfinal stage
end** to be at most $M_{j+1}$. At intermediate times and
at the last time require just the larger cap in (G4).

For the actual parities the offset is bounded by one plus
the branch output starting from $z+1$, by (O5). Under fair
parities the output after h steps has moment of order
$\tau=.9999$ at most $C_\tau+\chi^h(1+z)^\tau$, by
subadditivity with $\chi=(1+3^\tau)/2^{1+\tau}<1$.
At a nonfinal stage end, $h=l\gg n^{.996}$ so the
moment is bounded **independently of z**. Charging all
$1+\lfloor M_j\rfloor$ offsets costs
$O(M_j/M_{j+1}^\tau)$ plus the summed binary errors,
hence $O(\exp(-c n^{.002}))$ since $1.001\tau>1$.
At any other specified time use the weaker moment bound
$O((1+M_j)^\tau)$, which after the union costs at most
$O((1+M_j)^{1+\tau}\exp(-\tau n^{.005}))$ plus the
summed binary errors. This is negligible as
$\log M_j\le n^{.0045}$. All time and grade ranges are
polynomial. This gives (G4) for the true trajectory
throughout at the required cost.

Now apply (O3) at the desired cut schedule. At each such
prescribed state preceded by allowed grade increases the
same binary count has error $O(\exp(-c n^{.996}))$,
using $2^{-.20s}$ at positive times. The union of grade
failures is negligible even after charging all offsets
in (G4). All these discarded-mass estimates transfer to
the reference marginal by its density bound, changing c.

## 3. A product within one group

Group the blocks according to their indices modulo five,
in chronological order within each group. At a block j
let $a_j$ be its prescribed starting slope, with the
successor slope $a_{j+1}$ at its end. For a later block
k in the same group
$$
     a_k/a_j\le 2^{-1.02\ell_j},                                  \tag{G5}
$$
because $5\lambda>1.037$ and the lengths are asymptotically
equal with grade deviation fraction tending to zero.

Fix a sequence, and use exact indicators $f_j$ as in
Ordinary §3 and binary polynomials $P_j$ as in (O6),
using precision $\lfloor n^{1/4}\rfloor$ and projection
parameters $\rho=\kappa/100$, $r=\lfloor n^\xi\rfloor$
for that group, $.024\le\xi\le.159$. This is within the
range $r\le(\ell_j-\lfloor n^{1/4}\rfloor)^{1/6}$.
Here the uniform error calculation of Separation §1
applies verbatim to (F4), since $\rho^2r\to\infty$ and
$(\ell_j-\lfloor n^{1/4}\rfloor)/r^4\gg r^2$.


Write $\eta=\exp(-c n^{\xi-.008})$. On **any** subinterval
I of the v range, with unnormalized counting measure, we have
$$
  \begin{split}
    \sum_I |P_j-f_j|^2 &\le \eta^2 |I|+E_j,\\
    \sum_I |P_j|^2 &\le(1+\eta)^2 |I|+E_j,\\
    E_j&=2^{1.005\ell_j}/a_j.                                    \tag{G6}
  \end{split}
$$
Indeed on I the binary residue bound on $\ell_j$ bits
costs $O(a_j|I|+2^{\ell_j}/a_j)$ in count by the same
floor estimate as in Ordinary. Drop the first term if
$a_j=1$. At the end of the block the two endpoint
neighborhoods of width h in fractional part cost
$O((h+a_{j+1})|I|+1/a_{j+1})$. The projection and
ceiling errors under fair bits are bounded exactly as
in Ordinary, taking $h=\exp(-c' n^{1/4})$, since
$\log(1+z)\ll n^{.005}$. The preceding count estimates
apply to these error tests without any conditioning on
the actual grade. The binary projection has supremum
$\exp(O(r\log n))$ by (F1), negligible against the
decay of every positive-time slope. Moreover
$1/a_{j+1}\le2^{\ell_j}/a_j$. Thus the displayed E
absorbs the endpoint and binary errors even after
squaring and summation. For the second estimate one
may use the binary projection's uniform squared norm
at most one. This proves (G6).

For any subset of one group, take its product of
$|P_j|^2$, optionally replacing one factor by
$|P_j-f_j|^2$. The expectation under u is at most
$$
      (1+\eta)^{2K}\eta^{2b}+\exp(-c n^{.996}),                 \tag{G7}
$$
where K is the block count, and b is one if there
is a replacement, zero otherwise. Here is why the
boundary terms of (G6) do not accumulate. Integrate
the earliest remaining factor first. The later factors
are constant on a partition of at most $O(1+K N a_k)$
intervals with k the earliest later index. Indeed at
a given block the two prescribed floors determine its
entire exact test and the first floor determines its
polynomial. Their slopes decrease. Over the partition
sum the bound (G6), charging the boundary term times
the supremum of the remaining product. After division
by N this costs at most
$$
  O\left(K \exp(O(Kr\log n))\,2^{1.005\ell_j}
              ((Na_j)^{-1}+a_k/a_j)\right).
$$
Omit the second term if there is no later index. Use
(G5) and $N a_j\ge N^{.08\kappa}$ to get the stated
exponential error even after K iterations.


## 4. Comparing the two laws

Multiply (G7) by $\exp(n^{.001})$ for the reference law.
This upper estimate holds also for the sampled law up to
an additive $2^{-n^{.9976}/2}$. To see this, (O6) and
submultiplicativity give the following logarithmic
Fourier costs on the original cyclic groups.

* For all polynomial factors together, even squared, the
  cost is $O(\kappa(d_1+d_2)+K(n^{1/4}+r\log n))=O(n^{.997})$,
  omitting the second coordinate if absent and taking the
  largest r used.
* At most one exact indicator is needed in (G7).
  Its cost before taking logarithms is at most
  $O(2^{\ell_j}(1+d)^4)$. Indeed prescribe the binary
  residue of the starting floor plus offset, determining
  all parities. On the correct grade the ceiling test in
  (O5) cuts out an interval of the starting fractional
  part. Use Ordinary §3 on each factor and sum over
  residues. Squaring still costs $O(n^{.997})$ in logarithms.

Thus (G3) suffices. In particular on either law, writing
$P_G,f_G$ for the products within a group,
$$
        \mathbb E|P_G-f_G|\ll \exp(-c n^{\xi-.008}).             \tag{G8}
$$
Telescope in the individual factors, using (G7) with
one replacement and Cauchy–Schwarz on each term, with
all unreplaced exact tests bounded by one. This step
needs a joint second moment only **inside** one group.

Now order the at most ten groups, five per coordinate.
On group h, starting with one, choose
$$
                     \xi_h=.024+.015(h-1).
$$
Replace each $f_G$ by $P_G$ in this order, with any
bounded joint test of modulus at most one of the final
states and grades on the prescribed sequences. For
$h>1$ the earlier polynomial factors together have
log supremum $O(n^{.004+\xi_{h-1}}\log n)=o(n^{\xi_h-.008})$.
Thus (G8) bounds the total replacement cost by
$O(\exp(-c n^{.016}))$ per prescribed pair of sequences.
The joint terminal table costs $O(n^{.997})$ in log
Fourier norm by the rectangle argument of Joint. Apply
(G3) again and sum over $\exp(O(n^{.009}))$ pairs.
Using the constant test also transfers the total retained
mass. The early-visit estimate of Ordinary applies since
the discarded short initial interval has reference mass
$O(\exp(-c n^{.996}))$ by the density bound, and (G3)
transfers this estimate. This proves §1.

## 5. A one-coordinate consequence

In (O2) one may therefore require only (G3) with $n=d$.
The pointwise bounds (S5) of [Sandwich](Sandwich.md)
then have mean error $O(\exp(-c d^{.002}))$ and Fourier
cost $O(2^{d^{.9976}})$ with at most $\exp(O(d^{.9976}))$
frequencies, by the identical minimax and sampling
argument. In [Separation §2](Separation.md) a deterministic
sample length $H=\lceil\exp(d^{.9993})\rceil$ suffices at
this error, since $3(.9993)-2=.9979>.9976$. All claims
are asymptotic, with no small onset implied.
