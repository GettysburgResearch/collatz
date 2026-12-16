# A volume barrier for the truncated time-sum tensor

**Proposed written theorem.** This handles a different situation from
[the full cyclic tensor](../CYCLIC.md). The first two legs are short,
with **dependent** interpolation columns. The output shifts must still
be linearly independent. The proof uses the functional axioms and
the simultaneous law from [OpenAI, December 14][O]. We invoke its
global comparison only on a family of zero-one tensors independent
of the trajectory. All logarithms are natural.

## 1. The bound

Take $a,b\ge1$, $m=a+b-1$, and
$n_s=\#\{(i,j):0\le i<a,\ 0\le j<b,\ i+j=s\}$ for $0\le s<m$.
For an integer matrix V of full column rank m, with columns $v_s$, set
$$
   D=\sum_{i,j}e_i\otimes e_j\otimes e_{i+j},\qquad
   T=(I,I,V)D=\sum_{i,j}e_i\otimes e_j\otimes v_{i+j}.
$$
Thus for $v_s(t)=x_{t+s}$ the tensor is the unwrapped time-sum
array. Let $\Delta(V)$ be the positive gcd of all m-row minors.
For **every placement** of the three legs and every $\lambda>0$,
$$
 \boxed{\quad
  \lambda^{-1}\sum_p\mathbb E[H(T)-P_{v,\lambda}(T)]\le
        \tfrac12\log m+\frac1{2m}\sum_s\log n_s
                    +\frac1m\log\Delta(V).
  \quad}                                                        \tag{1}
$$
In particular the right side is at most the log Frobenius height,
since
$$
 \Delta(V)\le\sqrt{\det(V^tV)}\le\prod_s\|v_s\|_2,\qquad
 \|T\|_F^2=\sum_s n_s\|v_s\|_2^2.
$$
Use Cauchy–Binet, Hadamard and arithmetic-geometric mean. The slack
in this estimate is at least
$$
              m^{-1}\log\frac{\prod_s\|v_s\|_2}{\Delta(V)} .
$$
This is positive for the original positive integer time-sum array
if $m\ge2$ by strict Hadamard. The volume bound also holds after
any integral unimodular output-basis change, with the same gcd
and the norms recomputed. No bound on absolute entry sizes is needed.

## 2. Why the output can have uniform index frequencies

Work first with the geometric functional H. We give details to avoid
assuming that a type maximizing a spectral functional must maximize
its entropy. The actual reason for the uniform output is a symmetry
of **binary form multiplication**.

In monomial bases the multiplication of homogeneous polynomials in
two variables of degrees $a-1,b-1$ has precisely the coefficients
of D. For each invertible substitution on the two variables the
induced map U on the degree $m-1$ space therefore satisfies
$$
                 (I,I,U)D=(A,B,I)D                                  \tag{2}
$$
for invertible A,B, by transposing the input substitutions. This
also holds for independent substitutions on each factor of a tensor
power, grouping all copies of the same leg.

On the complex degree $m-1$ space the substitutions in
$\mathrm{SU}(2)$ act irreducibly and unitarily for an inner product
in which the monomials are orthogonal. For completeness, use the
symmetric tensors in the ordinary tensor power of $\mathbb C^2$
with its unitary metric. The diagonal circle has distinct monomial
weights, so any invariant subspace is spanned by a subset of monomials
by circle averaging. Differentiating a real rotation at zero connects
each monomial to each existing neighbor of adjacent degree with nonzero
coefficients. Projecting onto individual weights shows the subset
is empty or full.

Fix $\epsilon>0$. In power k let P project the output onto words in
which each symbol has frequency within $\epsilon$ of $1/m$.
It is orthogonal in the indicated product metric. The complement
has dimension at most $M e^{-c k}$ for large k, where $M=m^k$ and
$c>0$ depends on m and $\epsilon$, by the elementary binomial tail
bound for uniform words. For a product U of k independent Haar
substitutions, the expectation of $U^{-1}(I-P)U$ is
$\operatorname{rank}(I-P)I/M$. This follows by averaging one tensor
factor at a time. On each factor the average commutes with every
substitution and is scalar by irreducibility, with scalar fixed by
trace.

There are a bounded number l of products $U_j$ such that
$$
                        \sum_{j=1}^l U_j^{-1} P U_j
                         \quad\text{is invertible}.                \tag{3}
$$
In fact, for a remaining subspace W take its orthogonal projection
$P_W$. The expected trace of $P_W U^{-1}(I-P)U$ is at most
$e^{-ck}\dim W$. That trace bounds the dimension of the intersection
of W with the kernel of $U^{-1} P U$, by computing it in an orthonormal
basis of W starting with the intersection. Successively shrink the
intersection from dimension M until $M e^{-ckl}<1$. The positive
semidefinite summands then have zero common kernel. This argument
uses continuous complex matrices only to establish existence.
Invertibility in (3) is a nonvanishing rational condition on the
substitution matrices. Approximate them by invertible matrices
over $\overline{\mathbb Q}$, preserving (3) and the identity (2).
Unitarity is no longer required.

By (2) every $(I,I,U_j^{-1} P U_j)D^{\otimes k}$ is obtained by
invertible maps from $(I,I,P)D^{\otimes k}$. Their sum recovers
$D^{\otimes k}$ by an output map using (3). If w denotes the width
of the occupied set, the direct sum rule followed by the fold maps
thus gives
$$
 H((I,I,P)D^{\otimes k})\ge kH(D)-w\log l .
$$
This works also if some legs are colocated, since separate operations
on them are allowed and the direct sum is taken at occupied points.

Split the retained tensor further into **exact marginal types** on
each of the three legs. Their number is polynomial in k for fixed
a,b. The same direct sum bound yields one nonzero zero-one tensor
$D_k$ consisting of such a triple of types with
$$
 H(D_k)\ge kH(D)-O_{a,b,\epsilon,w}(\log(k+1)),\qquad
       |q_s-1/m|\le\epsilon,                                      \tag{4}
$$
where $k q_s$ counts output occurrences of s. This tensor depends
on the geometric functional, not on any local prime.

## 3. Why triangular reduction preserves that exact type

Fix p. Integral unimodular row operations over $\mathbb Z_{(p)}$
put V into upper triangular form in its first m rows with remaining
rows zero. Keep columns in the given order. At each step a minimum
order pivot in the remaining column suffices. Write $u_{p,s}$ for
the nonnegative p-orders of the diagonal; their sum is
$v_p(\Delta(V))$ by invariance of the maximal minor ideal.

In $T^{\otimes k}$ apply these operations, then select the three
marginal types in (4). A word pair $i,j$ on the first two legs
has hidden output word $s_t=i_t+j_t$. Each output word r that
survives triangularization satisfies $r_t\le s_t$ coordinatewise.
But $\sum_t r_t=\sum_t i_t+\sum_t j_t$ since the three chosen
types coexist in a nonzero entry of $D_k$. Consequently $r_t=s_t$
at every position. This proves that the restriction is **exactly**
the tensor $D_k$ times the common scalar obtained by multiplying
the diagonal factors at their prescribed counts. No constraint on
the off-diagonal entries or on the signs of the minors enters.

The integral restriction inequality and scalar rule give
$$
       k P_{v,\lambda}(T)\ge
              P_{v,\lambda}(D_k)-k\lambda\log p\sum_s q_s u_{p,s}.
$$
The geometric value $H(T)=H(D)$ follows by the full column rank,
using a left inverse over the geometric field. Thus for each prime
the loss is bounded above by
$$
  k^{-1}(H(D_k)-P_{v,\lambda}(D_k))+
       \lambda\log p\sum_s q_su_{p,s}
           +O_{a,b,\epsilon,w}(\log(k+1)/k).
$$

## 4. Summing without accumulating a per-prime error

Sum the preceding inequality only over an arbitrary **fixed finite**
set of primes and take the prescribed expectations. The losses of
$D_k$ are nonnegative on the support by the simultaneous law. Hence
their sum over this set is at most $\lambda h_\infty(D_k)$, by
comparison on $D_k$ itself. There are at most $m^k$ output words,
each with at most $\prod_s n_s^{kq_s}$ compatible input pairs.
Consequently
$$
          k^{-1}h_\infty(D_k)\le\tfrac12\log m+
                                           \tfrac12\sum_s q_s\log n_s.
$$
Send k to infinity for this finite set, then $\epsilon$ to zero.
The determinant contribution is bounded by $m^{-1}\log\Delta(V)$
after division by $\lambda$. Now take the supremum over finite
sets, using nonnegativity for T. This proves (1). In particular
the per-prime error from selecting a geometric type was not summed
over infinitely many primes.

**Remaining issue.** The argument uses independent output shift
columns, not independent evaluation columns at the first two
sites. When $V$ loses column rank the value $H(T)$ can decrease,
but the left inverse and the positive determinant in §3 are then
unavailable. A low-cost realization deduced from non-descent is
still missing. A small exact linear recurrence on the tested
trajectory is one possible cause of rank loss and needs separate
arithmetic analysis.

[O]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L166-L247
