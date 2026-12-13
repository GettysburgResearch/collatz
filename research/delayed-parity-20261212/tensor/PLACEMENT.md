# The parity test at arbitrary Euclidean positions

**PROPOSED.** Combine [ARBITRARY](ARBITRARY.md),
[ENTROPY](ENTROPY.md) and [LATTICE](LATTICE.md).
The inputs include the rational S-adic Subspace Theorem
and the indicated results of
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex).
We obtain a sharp **spectral** value after allowing errors.
An explicit preparation as a tensor network of wires at
this cost is a different question. For some placements
[BLOCKS](BLOCKS.md) gives such preparations directly.

## 1. Statement

Use the central $n/2$ grade and window of [PROFILE](PROFILE.md)
for the shortcut map, including the repeated octave copies
if desired. Take any fixed number m of chronological blocks
with fixed positive limiting lengths and endpoints
$0=t_0<t_1<\cdots<t_m=1$ as in ARBITRARY. Put block i
at an arbitrary fixed point $x_i$ in $\mathbb R^d$,
$d\ge1$. These points may coincide. Let $\mathcal P$ be
the supremum of ordinary complex spectral values at this
placement over all systems on the whole flat. Use binary
logs and $\mathcal P(0)=0$ by convention.

As before $a=(\log 3)/2,\ c=1-a$. View any selection I
of blocks as the corresponding union of time intervals,
and write
$$
 f(I)=\min_{0\le j\le m}
       \big[|I\cap[0,t_j)|+c(1-t_j)\big],
 \quad
 \mathcal W=W_x(f)
   =\frac{\sqrt{2\pi}}2\mathbb E_g\int_{\mathbb R}
                [f(I_t)+f(I_t^c)-c]\,dt,                         \tag{1}
$$
where $I_t=\{i:\langle g,x_i\rangle>t\}$ and
$g\sim N(0,I_d)$. The complement in (1) is among all
blocks. This is the Gaussian integral of the matrix rank
exponents from ARBITRARY (7). For two points at distance
one it is exactly the single rank exponent.

Let $A=A_n(E)$ be the parity test for any endpoint predicate,
and assume $\|A\|_F^2=2^{cn+o(n)}$. Use the two errors of
[PROFILE (3)](PROFILE.md), allowing any fixed even radix as
in ENTROPY, or just a vanishing relative Frobenius error
over $\mathbb C$.

**Proposed theorem.**

1. Every such approximation $A=Z+G+L$ has
   $\mathcal P(Z)\ge n\mathcal W-o(n)$. The lower bound
   permits arbitrary signs and arbitrary prior deletions
   preserving the stated exponent, using the norm after
   deletion. With only norm error it permits arbitrary
   unit phases on the retained words.
2. For A itself there are integral Z with $G=0$ attaining
   $\mathcal P(Z)\le n\mathcal W+o(n)$ at vanishing relative
   error. This also holds for signs depending on the final
   state, or for unit phases there with complex Z.
3. For any fixed $\eta>0$, the Frobenius cosine of any
   nonzero X with $\mathcal P(X)\le n(\mathcal W-\eta)$
   against A is exponentially small. This includes the
   endpoint phases of part 2. The cosine is
   $|\langle X,A\rangle|/(\|X\|_F\|A\|_F)$.

All statements may be used along subsequences. For part 1,
the entropy of each block selection in the uniform support
law is $nf(I)+o(n)$ by ARBITRARY. The same proof applies
to the repeated words with any such deletion. Typicality and
the fibre bounds there lose only a factor $2^{o(n)}$ in
counts, and the tag itself has $o(n)$ bits. Hence (1)
integrates to the uniform support value $n\mathcal W+o(n)$.
Apply ENTROPY (2). The exact inequality without either
error holds for **each** system individually by
LATTICE (2), even with arbitrary nonzero coefficients
on that support.

## 2. Making the parity condition local except for one sum

Write $s_i=\lfloor nt_i\rfloor,\ m_i=s_i-s_{i-1}$.
Use the local typical masks of PROFILE §2. Fix the block
grades $p_i=m_i/2+o(n)$, let $K_i=\sum_{j\le i}p_j$ with
$K_0=0,\ k=K_m=n/2$, and fix the tag and endpoint y.
Only $2^{o(n)}$ such boxes are needed. Here $y\le2^{o(n)}$
by typicality, and the last word determines y modulo
$3^{p_m}$ by the affine identity, hence uniquely on this
range when legal. Each block word gives an injective local
integer label $b_i$ equal to its intercept at the prescribed
grade, with
$$
                 0\le b_i\le B_i,\qquad B_i=2^{m_i+o(n)} .
$$
Take $B_i$ integral and at least $2^{m_i}$.

As in ARBITRARY §5, discard inverse starts of the last
block within $2^{o(n)}$ of the appropriately scaled window
or octave endpoints. The normalized preceding intercept
has this size bound. At each fixed grade the last word
and y determine the inverse start there. The interval test
then uses only this last word and the fixed parameters.
There are at most $2^{c t_{m-1}n+o(n)}$ removed entries
by the state multiplicity bound of PROFILE §2. The claim
also holds with one block, when the check is already local.

On the remaining local masks the test is exactly
$$
                 \sum_i 2^{s_{i-1}}3^{k-K_i} b_i
                          \equiv 2^n y\pmod{3^k}.                 \tag{2}
$$
For a nonempty box choose a solution $b^*$ and substitute
$u_i=b_i-b_i^*$. Then (2) becomes the subgroup condition
$$
 \Lambda=\left\{u\in\mathbb Z^m:
     \sum_i 2^{s_{i-1}}3^{k-K_i}u_i\equiv0\pmod{3^k}\right\}.
$$
Write $C=\Lambda\cap\prod_i[-B_i,B_i]$. The test in this
box is a local restriction and relabeling of $T_C$ as
in LATTICE. All mask projections are local even when the
points are distinct.

## 3. Counting the enlarged box

We claim
$$
          \log |C|=cn+o(n),\qquad
          \log|\pi_I C|\le nf(I)+o(n) \quad\text{for every I}.   \tag{3}
$$
For the size lower bound, some class of the sum in (2)
modulo $3^k$ occurs at least
$\prod_i (B_i+1)/3^k\ge2^{cn}$ times on the nonnegative
box. Subtract one member to obtain distinct elements of C.

For any $u\in C$, solve the recurrences
$$
      z_m=0,\qquad 2^{m_i}z_i=3^{p_i}z_{i-1}+u_i
$$
backwards. All $z_i$ are integers by the congruence.
Indeed it gives divisibility of the final intercept by
$3^{p_m}$, and after solving the final step and dividing
the congruence by $3^{p_m}$ it gives precisely the shorter
congruence for final state $z_{m-1}$. Repeat. Forward
estimates now give
$$
  |z_0|=\left|3^{-k}\sum_i 2^{s_{i-1}}3^{k-K_i}u_i\right|
              \le 2^{cn+o(n)},\qquad
  |z_j|\le2^{c(n-s_j)+o(n)} .
$$
The first bound uses $s_i-(\log 3)K_i=c s_i+o(n)$.
The second follows by iterating the recurrence with
$|u_i|2^{-m_i}\le2^{o(n)}$ and
$3^{p_i}2^{-m_i}=2^{-cm_i+o(n)}$.

Given $z_{i-1}$ there are at most $2^{o(n)}$ choices for
the next $u_i$ since its residue modulo $2^{m_i}$ is
fixed. Hence there are only $2^{o(n)}$ continuations
from any state at a boundary. The coordinates of I up
to that boundary have at most
$2^{n|I\cap[0,t_j)|+o(n)}$ choices. Counting states
and minimizing over the boundary proves (3), including
the size upper bound at I equal to the full selection.

By (3) and LATTICE (1), $\mathcal P(T_C)\le n\mathcal W+o(n)$.
The negative term of (1) uses the **lower** bound on
$|C|$. Each retained box inherits this upper bound.
Summing over them costs only $o(n)$ more by the spectral
sum rule. The resulting tensor equals A after the negligible
deletions. This proves part 2.

## 4. Cosine by translation in the enlarged lattice

Here is a general argument for the lattice box C just used.
Write $\Delta=\Delta(\{x_i\})$ and $h_C$ for its entropy
function. For any unit Frobenius norm tensor X on the
box alphabets with cosine $\gamma>0$ against $T_C$, we
have
$$
 \mathcal P(X)\ge W_x(h_C)-2\Delta\log(1/\gamma)-O_x(\log(n+2)).   \tag{4}
$$
Use $C_2=\Lambda\cap\prod_i[-2B_i,2B_i]$.
For one random local image of X take two operations.

* Multiply the value at u by the character of the sum
  defining $\Lambda$, chosen uniformly among characters
  modulo $3^k$. This multiplication factors into local
  phases. Averaging removes all entries outside C.
* Independently translate by $v\in C_2$ uniformly and
  restrict back to the original box, extending by zero.

The mean of this random tensor is $\lambda T_C$ with
$\lambda=(\sum_{u\in C}X_u)/|C_2|$. Indeed every pair of
words of C has its difference in $C_2$, and translations
are in $\Lambda$. Its norm is
$\gamma |C|/|C_2|\gg_m\gamma$ by the small box covering
of LATTICE §4. Each sample has norm at most one. Thus
the mean of $M=O_m((n+2)^2/\gamma^2)$ independent samples
can have relative Frobenius error at most $1/(n+2)$,
by the variance bound $1/M$. Divide by $\lambda$.
The spectral sum bound charges $\Delta\log M$ beyond
$\mathcal P(X)$, and ENTROPY (2) with only norm error
loses $O_x(1)$ since there are $O(n)$ bits in total.
This proves (4), enlarging constants for small n.

For part 3, suppose instead the cosine against A is
$2^{-o(n)}$ along a subsequence. Normalize X to unit norm.
Choose the masks tending to typicality slowly enough to
lose a negligible fraction of the inner product. Indeed
violations of any fixed deviation fraction have a fixed
exponential deficit by applying PROFILE (6) to a contrary
subfamily. This permits diagonalization, and the boundary
deletion already has a fixed exponential deficit. Some
retained box therefore has absolute inner product
$2^{cn/2-o(n)}$ or more. Apply its local masks and
intercept relabelings to X and absorb the fixed endpoint
phase. Put zeros at all unused local labels. By (2) this
same inner product in absolute value is obtained with
**all** of $T_C$. The masked X has norm at most one,
so its cosine against $T_C$ is $2^{-o(n)}$ by (3).

The box contains at least $2^{cn-o(n)}$ actual target
words by Cauchy–Schwarz. ARBITRARY (2) on this family,
together with injectivity of the block labels at fixed
grade, gives $\log|\pi_I C|\ge nf(I)-o(n)$ for every I.
By (3) and LATTICE (12), $W_x(h_C)=n\mathcal W+o(n)$.
Equation (4) contradicts any fixed spectral deficit
using monotonicity under the masks and relabelings.

## 5. Limitation and application

For $l=\lceil\ln\ln n\rceil$ take the short suffix event
$E_n=\{y:2q_l(y)-l>l^{2/3}\}$, with octave copies, and
measure norm error relative to the unmarked reference
of PROFILE. By [SHORT_SUFFIX §§3–4](../harmonic/SHORT_SUFFIX.md)
including the inputs there, in case of convergence zero
suffices, and in case of any failure A has a positive
lower fraction of the reference squared norm. In the latter
case the sharp exponent is therefore $\mathcal W$ for
every fixed placement. A saving for one placement with
positive value, even along a subsequence of even n, would
suffice.

The same value applies to every full-size endpoint test.
It cannot distinguish the short suffix event from the
unmarked test without exploiting additional arithmetic.
In particular the Gaussian formula does not prove an
improvement for that event. First-order entropy at the
final state costs zero in (1).
