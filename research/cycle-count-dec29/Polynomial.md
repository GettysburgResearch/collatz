# An auxiliary polynomial with a gain in one exterior coordinate

**PROPOSED, written proof.** The point of [Balance](Balance.md) is to
make a single special coordinate visible when the dimension of the
exterior power is exponential. We prove the auxiliary polynomial result
separately from its arithmetic application. Logs are binary.

Let $d$ be sufficiently large and choose $1\le r_h<d$ for each block,
with $N_h=\binom d{r_h}$.
Fix $t=\lceil C_0 d^{13}\rceil$ for a sufficiently large absolute
$C_0$. For each $1\le h\le t$ take positive real $M_h$, with
$M_*/M_h$ a positive integer for a common $M_*$. Put
$$
 L=100 d^4 2^{2d} M_*,\qquad Q_h=N_h L/M_h,\qquad g=1/(100d^3).
$$
The variables in block $h$ are the $N_h$ coordinates $X_{hI}$ of a
formal exterior vector. At each $v\in\{\infty,2,3\}$ use coordinates
$F_{hIv}$ given in this block by an invertible exterior change. Assume
the matrices of the changes **and their inverses**, on exterior
coordinates, have integer entries of absolute value at most one. At
infinity use the identity. In each block fix an arbitrary $r_h$-set $I_h^*$.
Take real coefficients $c_{hav}$ for $1\le a\le d$ with
$|c_{hav}|\le5 M_h$, and put
$$
                 w_{hIv}=\sum_{a\in I} c_{hav}.
$$

## Statement

There are degrees $Q_h\le R_h\le2Q_h$ and a nonzero integer polynomial
$P$ homogeneous of degree $R_h$ in each block, with
$\log\|P\|_1\ll d^2\log(d)\sum_h R_h$. Here $\|\cdot\|_1$ counts
absolute values of coefficients in the initial coordinates.

For each $v$, every monomial $\prod F_{hIv}^{b_{hI}}$ in its expansion in
those forms satisfies
$$
    \sum_{h,I} b_{hI} w_{hIv}
       \le \sum_h\frac{r_hR_h}d\sum_a c_{hav}+
                          \frac{g t L}{10^4}.                  \tag{1}
$$
At infinity every monomial also satisfies
$$
                  \sum_h M_h b_{h I_h^*}\ \ge\ \frac{t L}{400}. \tag{2}
$$

## 1. Choosing a space in each block

Work first with one block. Drop $h$ from $Q_h,N_h,r_h$ and write
$p=Q/(100N)$, an integer. We choose a subspace $B$ of degree $R$
with the following three features.

* It is stable under exterior changes and has an integral basis of
  $\ell^1$ norms at most $(d!)^{rR}$.
* A subspace of at least half its dimension is divisible by $X_{I^*}^p$.
* Count the weights $m$ of [Balance](Balance.md) with their dimensions
  in $B$, normalized to a probability. For $|c_a|\le5 M_h$,
  $Z=\sum_a m_a c_a$ has mean $(rR/d)\sum_a c_a$ and
  $$
                       \operatorname{Var} Z
                          \ll d^7 L^2.                        \tag{3}
  $$

For $N<10^6 d^5$ take all degree-$Q$ polynomials. The fraction divisible
by the specified power is
$$
 \prod_{j=1}^{N-1}\frac{Q-p+j}{Q+j}
           \ \ge\ (1-1/(100N))^{N-1}\ge 1/2.
$$
Here $Z$ is the sum of the monomial exponents times the weights
$w_I=\sum_{a\in I}c_a$. For a uniform composition of $Q$ into $N$
parts its variance is
$$
      \frac{Q(Q+N)}{N+1}
             \left(\frac1N\sum_I w_I^2
                      -\left(\frac1N\sum_I w_I\right)^2\right).
$$
For example first draw uniform simplex probabilities and draw $Q$
independent letters given these probabilities. The monomial integral
in Balance §3 gives the uniform composition law and its second moments.
Since $|w_I|\le5dM_h$ and $Q\ge N$, the bound is
$O(d^2 N L^2)$, sufficient for (3).

Otherwise take $J=\lceil C_1 d^3\rceil$ for a sufficiently large absolute
$C_1$. In particular $J\le N$ at sufficiently large $d$.
Use the spaces of Balance
$$
              B_s=B(Q+s p,\ Q/N+s p),\qquad 0\le s\le J .
$$
Multiplication by $X_{I^*}^p$ sends $B_{s-1}$ injectively into $B_s$.
On the other hand, with $C$ from Balance,
$$
    \frac{\dim B_J}{\dim B_0}
       \le 2^{Cd^3}\prod_{j=1}^{N-1}\frac{Q+Jp+j}{Q+j}
       \le 2^{Cd^3}\exp(J/100)<2^J .
$$
Thus at some $1\le s\le J$, the image has at least half the dimension
of $B=B_s$. Here $R=Q+s p\le2Q$.

The diagonal changes of basis give a decomposition into weight spaces.
Their multiplicities are invariant under permutations of the $d$ indices.
In particular each coordinate has mean $rR/d$ and variance at most
$(Q/N+Jp)^2\ll d^6 Q^2/N^2$. Distinct coordinates have covariance
equal to $-1/(d-1)$ times that variance since their sum is constant.
Consequently (3) follows by multiplying the variance by at most
$\frac{d}{d-1}\sum_a c_a^2\ll d M_h^2$.

## 2. Intersection of the restrictions

Take the tensor product of the spaces from §1. For a given place the
weight decomposition works in its own basis of forms, since the change
preserves the space. Specifically, one can first work in the original
coordinates, keep only the allowed weight spaces and then make the
invertible substitution. Each weight space consists of monomials of
that one weight or their linear combinations. Relative codimension
lost by (1) is therefore at most the probability of exceeding the
threshold under independent weight counts. By (3) and Chebyshev this
is
$$
          O\left(t d^7 L^2
                       \left(\frac{10^4}{g t L}\right)^2\right)
                   =O(d^{13}/t)<1/10 .
$$
Increase $C_0$ as needed, after fixing $C_1$.

For (2) take a basis in each block adapted to its subspace of divisible
polynomials. In a uniformly chosen tensor of basis vectors the number
coming from the indicated subspaces has mean at least $t/2$ and variance
at most $t/4$. Except for a fraction at most $4/t$, there are at least
$t/4$ such blocks. Each of them contributes at least
$M_h p_h=L/100$ to the left side of (2) in every monomial.
Take the span of the good tensors. Thus all four conditions together
leave at least half the original tensor dimension. No simultaneous
choice of the four adapted bases was assumed.

## 3. Integer coefficients

Set $S=\sum_h R_h$, $N=\max_h N_h$ and $r=\max_h r_h$. In the integral tensor basis from the first feature,
of size $A\le N^S$, impose the vanishing of each forbidden coefficient,
using the inverse changes of variables to express the polynomial in
the forms. At most $A/2$ equations are independent by §2. Entries
are integers of magnitude at most $H=(N(d!)^r)^S$. This is where
the integral generators in Balance avoid any dependence on the
codimension in the full polynomial space.

Evaluate these independent equations on all vectors of integers in
$[0,U]^A$ with $U=(4AH)^2$. Each value has at most $2AHU+1<(U+1)^2$
possibilities. Two distinct vectors agree by pigeonholing. Their
difference gives a nonzero polynomial with $\|P\|_1\le AUH$.
This proves the claimed height bound.

