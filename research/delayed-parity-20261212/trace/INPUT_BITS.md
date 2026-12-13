# Tensor cost of an ordinary critical-time input and its output

**PROPOSED written results.** In [RECOVERY](RECOVERY.md) take the
$L$ bits of the address U in an interval of $N=2^L$ consecutive
starts. Use either observation $Y=T^n(A+U)$ or
$Y=(Q_n(A+U),T^n(A+U))$. The incidence tensor is
$$
                  M(u,y)=\mathbf1_{Y(u)=y},
$$
with one nonzero per input. Use only attained labels as the
output alphabet. This is a tensor on the **input digits**
and the final label. See [PLACEMENT](../tensor/PLACEMENT.md)
for a different question using chronological parity blocks
conditioned on a short starting interval.

Recall the critical window
$(L-\mu n)/\sqrt L\to t\in\mathbb R$ and
$Z=t+\gamma G/(2\sqrt\mu)$ for standard normal G.
Use a fixed squared error allowance $0<\delta<1$ and put
$$
           z_\delta=\left(t+\frac{\gamma}{2\sqrt\mu}
                                     \Phi^{-1}(1-\delta)\right)_+
$$
where $\Phi$ is the standard normal distribution function.
All logarithms are binary. We claim the following.

1. With all input bits in a single register the minimum
   matrix rank r at squared Frobenius error at most
   $\delta\|M\|_F^2$ satisfies
   $$
                 \boxed{\displaystyle \log r
                         =(z_\delta+o(1))\sqrt L.}               \tag{1}
   $$
   This statement uses **no** arithmetic tensor theorem.
2. Even when every input bit is placed in a separate register,
   one can approximate M to this accuracy with complex
   tensor rank at most
   $$
                     2^{O_{t,\delta}(\sqrt L)}.                 \tag{2}
   $$
   The same holds at every later date. This also uses no
   arithmetic tensor theorem.
3. **Conditional on the OpenAI arithmetic tensor inputs** of
   [ENTROPY (2)](../tensor/ENTROPY.md), the leading cost in
   (1) cannot be reduced by simultaneously permitting
   entrywise divisible error with a sublinear denominator
   budget as specified below. The lower bound extends to
   inputs placed at arbitrary fixed points. For each
   $0<a<z_\delta$ the cost is at least the sum of the
   distances of the first $\lfloor a\sqrt L\rfloor$ most
   significant bits to the output, up to $O(\log L)$.

The point in part 3 is that the observation can forget
a positive fraction of the leading prefixes, and some
output values may have exponentially more preimages than
others. A restriction leaves many short addresses with
**no collisions**. It preserves the information in the
prefix in the entropy computation, losing only
$O(\log L)$ bits even with the two simultaneous errors.

## 1. The rank upper bounds and the ordinary matrix lower bound

With the inputs together the columns are disjoint. The
squares of the singular values after normalization by
$\|M\|_F=\sqrt N$ are exactly the output probabilities p.
Thus by the best rank approximation theorem the required
rank is the smallest cardinality carrying mass at least
$1-\delta$. For any $v>z_\delta$ the labels with
$-\log p(y)\le v\sqrt L$ suffice for large L by RECOVERY (2)
and there are at most $2^{v\sqrt L}$ of them. Conversely,
for $0<v<w<z_\delta$, any $2^{v\sqrt L}$ labels collect at
most $\Pr(-\log p(Y)\le w\sqrt L)+2^{(v-w)\sqrt L}$, with
upper limit less than $1-\delta$. This proves (1), including
the case of zero leading constant by nonnegativity.

For (2), project every column to the same Fourier list
of [MULTISCALE (1)](../renewal/MULTISCALE.md), with
$C>|t|/\mu+1$. The sum of their squared
errors divided by N is the expected mean square error on
$\sum_y \xi_y M(u,y)$ for independent uniform signs $\xi_y$.
Each realization is a permitted terminal test. Thus the
total squared error is at most $\delta N$. The projected
matrix is a sum, one term per frequency h, of an exponential
$e(hu/N)$ times a vector on the output alphabet. Since
$$
                  e(hu/N)=\prod_{i=0}^{L-1} e(h2^i u_i/N)
$$
for $u=\sum_i 2^i u_i$, every term has rank one even with
all bits separated. This proves (2). It works at all dates
$n\ge L/\mu-C\sqrt L$, independently of the output values.
For the earlier cutoff $J_*$ of [INTERVAL](INTERVAL.md)
the same argument gives $2^{O_{\epsilon,\delta}(L^{1/2+\epsilon})}$
for any fixed $\epsilon>0$.
It also works for terminal labels given by any function
of the observed pair, and in particular for the component
label of each positive starting integer.

## 2. A simultaneous-error lower bound

Fix the Euclidean placement S with the output at $x_0$.
Each bit i is placed at $x(i)\in S$, using one joint
register per point. Let $\mathcal P$ denote the spectral
cost of [CODES §1](../tensor/CODES.md), the supremum of
ordinary whole-flat spectral values with a binary shared
index priced at its length. Here we assume the results
listed in [ENTROPY](../tensor/ENTROPY.md), in particular
the proposed support inequality there based on
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).
The preprint is unverified here.

Suppose
$$
  M=X+E+F,\qquad \|E\|_F^2\le\delta N,\qquad
  X\in D^{-b_0}\mathbb Z,\quad F\in D^q\mathbb Z
                                      \quad\text{entrywise},
$$
with fixed even $D\ge2$, integral $b_0\ge0,q\ge1$ and
$b_0/q\to0$. We also permit complex X,E and zero F.
For every $0<a<z_\delta$, $m=\lfloor a\sqrt L\rfloor$,
$$
  \boxed{\displaystyle
     \mathcal P(X)\ \ge\
          \sum_{i=L-m}^{L-1}|x(i)-x_0|-O(\log L).}               \tag{3}
$$
In particular if the input is at one point at unit distance
from the output, the minimum spectral cost is
$(z_\delta+o(1))\sqrt L$ even with the divisible and norm
errors together. For the upper bound simply keep the most
probable columns as in §1. Each such column is a pure
two-register term with integral entries, and the resulting
matrix is a restriction of a shared index of size r.
The lower bound includes the case $z_\delta=0$ via
nonnegativity.

## 3. Choosing a dense graph of distinct outputs

Choose a fixed $\delta'$ with
$$
                        \delta/\Pr(Z>a)<\delta'<1 .
$$
For each input u use the decoder of RECOVERY (10) from
the *pair*, even if only the state is in the output register.
By (1) there it gives the m-bit prefix correctly with
probability $\Pr(Z>a)+o(1)$. Call a row good if decoding
is correct and its squared row norm of E is at most
$\delta'$. By Markov's inequality a positive fraction of
all rows are good. Fix the last $L-m$ least significant
bits to one common string such that at least $c2^m$ prefixes
are good, for a constant $c>0$. We can require simultaneously
that the entire squared error on this slice is $O(2^m)$.
Indeed a positive fraction of low strings have at least
half the average good fraction, and the mean whole-slice
error is at most $\delta2^m$. Apply Markov with a sufficiently
large constant. The restriction to the low string is local
at all registers.

Among good prefixes each output has multiplicity at most
$n+1$. Indeed for each of the possible grades the decoder
specifies a single prefix. The multiplicity is one in the
pair version. Drop from consideration any output occurring
on more than $L^3$ of **all** prefix rows. This loses at
most $(n+1)2^m/L^3=o(2^m)$ good rows since $n=O(L)$.
For each remaining good row z denote its true output by
$y_z$. At that entry
$$
           |1-E(z,y_z)|\ge1-\sqrt{\delta'}=:\kappa>0 .
$$

We normalize this value before applying the support bound.
In the complex case take a fixed finite net of scalars.
Partition the good rows according to a scalar $\lambda$
such that $|\lambda(1-E(z,y_z))-1|<1/40$ and
$|\lambda|\le 2/\kappa$. This is possible by compactness.
In the arithmetic case choose a finite net of **real**
scalars in $D^{-h}\mathbb Z$ for fixed h, since the values
are real. When $b_0=0$ in the arithmetic case we have
$E(z,y_z)=0$ by integrality and may take $\lambda=1,h=0$.
On indices with $b_0>0$ the assumption forces $q\to\infty$
along those indices, so multiplication by such a scalar
still gives denominator exponent $b_0+h$ and divisibility
at least $q-h$ with ratio tending to zero. Keep a largest
scalar class. This is still a positive fraction of all
prefixes. This selection is for the choice of output
columns below. It is not an unrestricted joint operation
on the inputs.

At each point of S with some varying input bits choose a
subset of its prefix alphabet by keeping letters independently
with probability $\eta=L^{-6}$. Use independent choices
across the points, also for bits co-located with the output.
These are allowed local restrictions. Write d for the number
of such points. Each prefix survives with probability
$\eta^d$. Conditional on one prefix surviving, every other
one survives with probability at most $\eta$, since at least
one letter differs.

For each row z of the scalar class, conditional on survival,
with probability $1-O(L^3\eta)$ there is **no** other
surviving input row with label $y_z$. We also need to control the error from
**all** surviving rows, including rows outside the class.
For each candidate selected column
$y_z$, conditional on its representative z surviving, the
expected sum of squared errors on all *other* surviving rows
in that column is at most
$$
                        \eta\sum_{v\ne z}|E(v,y_z)|^2.
$$
Summing the displayed bound over candidate z incurs
multiplicity at most $L^3$. Thus the expected number of
surviving candidate rows whose column error off their own
row exceeds $\kappa/100$ in Euclidean norm is at most
$O_\kappa(\eta^d L^3\eta\,2^m)$. Subtract this
and the expected number with duplicate output from the
expected size of the surviving scalar class. Some set of
local restrictions therefore gives at least $c_1 2^m\eta^d$
surviving rows with unique output in the whole restricted
box and with the above column error bound. Keep just their
output columns, another local operation. Unselected input
rows remain, with zero target on these columns.

## 4. Applying the support inequality

Write $M'$ for the resulting 0,1 tensor with one nonzero
per selected column, and use primes for restrictions of
the other tensors. Then
$$
           M'=\lambda X'+E_*+\lambda F',\qquad
           E_*=(1-\lambda)M'+\lambda E',\qquad
           \|E_*\|_F/\|M'\|_F\le1/40+2/100 .
$$
Both the support lower bound and a matching upper bound in
this restricted format come from a simple count. The support
is the graph of a bijection between the selected prefixes
and their distinct outputs. Its log size is $m-O(\log L)$.
For a cut with output on one side and r input prefix bits
on the other, the mutual information in the uniform support
law is between $r-O(\log L)$ and r. Indeed the output
determines the whole prefix and the projection to the
other $m-r$ bits has entropy at most $m-r$. Integrating
as in ENTROPY (1) gives
$$
     w=\sum_{i=L-m}^{L-1}|x(i)-x_0|+O(\log L),
$$
since a separated bit contributes its distance to the
output after the Gaussian integral. Every tensor in this
restricted format has cost at most the sum of these
distances by gathering the surviving input alphabets at
the output. Consequently the two excesses $K_{E_*}$ and
$K_{\lambda F'}$ in ENTROPY (2) are $O(\log L)$.
Its coefficient $\theta$ is bounded below by a positive
constant. That inequality gives
$\mathcal P(\lambda X')\ge w-O(\log L)$, proving (3)
by monotonicity. This argument treats co-located bits
and output as one joint register throughout.

The lower bound is on the representation of the **graph**.
Projecting its output to the one parity bit of the open
test need not preserve this bound.
