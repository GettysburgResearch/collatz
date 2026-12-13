# Spectrum of the limiting Gram form on one trit layer

**PROPOSED written theorem.** This uses [GRAM](GRAM.md)
and [DISPERSION](DISPERSION.md) with their stated inputs.
Let $A=\lim_n P^n K^n$ on mean-zero trit functions. Let
$A_j^\flat$ denote the restriction of A to
$E_j=V_j\ominus V_{j-1}$, with empirical eigenvalue law
$\omega_j$ counting multiplicities and normalized by
$\dim E_j=2\cdot3^{j-1}$.

## 1. Statement

**Theorem.** There are $c,C>0$ such that for large j,
$$
 \boxed{\begin{aligned}
       c j\le\|A_j^\flat\|_{2\to2}&\le C j,\\
       c\,e^{-C x}\le\omega_j([x,\infty))&\le C e^{-c x}
                                         \quad(1\le x\le c j).
 \end{aligned}}                                                    \tag{1}
$$
In particular $\dim A E_j\gg3^j$. By GRAM and WEAK, the
weak-$L^2$ eigenspace of P at each complex unit eigenvalue
has mean-zero projections through j trits of dimension
$\gg3^j$. This sharpens the exponent-only lower bound in
GRAM.

The laws $\omega_j$ converge weakly and in all moments to a
single probability $\omega$ on $[0,\infty)$ with mean one,
variance strictly positive, and tails bounded above and below
by exponentials. To specify it, take the countable group of
affine maps $z\mapsto2^a z+h$ for integer a and dyadic h.
For $r\ge0$ let $\lambda_r$ be the positive measure of affine
coefficients of $B_r$ in [DISPERSION §2](DISPERSION.md).
Put $\lambda_{-1}=\delta_{\rm id}$. Then for integers $p\ge1$,
$$
      \int x^p\,d\omega(x)=
          \sum_{r_1,\ldots,r_p\ge-1}
            (\lambda_{r_1}*\cdots*\lambda_{r_p})(\{\mathrm{id}\}).
                                                                    \tag{2}
$$
All sums in (2) converge. In contrast
$\sum_{r\ge-1}\lambda_r$ has infinite total mass.

## 2. The upper bound and the limit

Write $A^{(j)}$ for A on $V_j^\circ$, extended by zero on
constants in $V_j$. Take $n=\lceil C_0j\rceil$ with $C_0$
large and fixed. Let $G_n=I+\sum_{r<n}B_r=P^n K^n$. By
DISPERSION (1) with $N=3$ we have
$$
       \|G_n-A^{(j)}\|_{V_j^\circ\to V_j^\circ}\ll j^{-2},
                 \qquad \|A^{(j)}\|\ll j                           \tag{3}
$$
in 2-norm, the latter by the bounded row and column sums
of each $B_r$. The distinction between $G_n$ and the extension
on constants matters since $G_n1=J_n1$ with $J_n\asymp n$.

For a product of p factors from $I,B_0,\ldots,B_{n-1}$ use
the index $-1$ for I and let h be the largest index. In
the cell basis of $V_j$ all entries of the product are
$$
                           \le C_1^p e^{-c_1 h}.                   \tag{4}
$$
Indeed use DISPERSION (2) for a factor with index h and
the row or column sum bound for all the others, with
$h\le C_0j+1$. Thus (4) holds also for the trace divided
by $3^j$. In particular
$$
                3^{-j}\operatorname{tr}_{V_j} G_n^p
                              \le (C_2 p)^p
$$
by summing (4) with at most $(h+2)^p$ tuples per h.
The matrices are positive semidefinite when combined as
$G_n$. Restrict to $V_j^\circ$, use (3) on the ordered
eigenvalues and restore a zero on constants. This gives
$$
           3^{-j}\operatorname{tr}_{V_j} (A^{(j)})^p\le (C_3 p)^p. \tag{5}
$$
The same holds on $E_j$ with its normalized trace and a
larger constant. Taking p proportional to x with a small
constant proves the exponential upper tail, for both
spaces. We will use the consequence
$$
         \sum_{i=1}^N\langle u_i,A^{(j)}u_i\rangle
                          \ll N(1+\log(3^j/N))                    \tag{6}
$$
for every orthonormal list of length N in $V_j$.
Indeed the sum is bounded by the sum of the largest N
eigenvalues, so integrate the minimum of N and the
exponential upper bound on the counting function.

For any fixed tuple in (4), the normalized trace tends to
the corresponding identity coefficient in (2). Composition
operators on cell functions have normalized trace equal to
the fraction of fixed cells. This fraction tends to zero
except for the identity, since a nonidentity affine map
has at most one fixed point in $\mathbb Z_3$. Use bounded
convergence in the finite product of coefficient measures.
The order of multiplication is harmless, by symmetry under
inversion in each factor. By (4) one can also sum over tuples
for each fixed p. Equation (3), or the ordered-eigenvalue
comparison with (5) and Hölder, gives the same limiting
moments for $A^{(j)}$. In detail the normalized $p$-norm
of the eigenvalue difference is $O(j^{-2}+j3^{-j/p})$
on listing the constant separately. Subtract the traces at
$j-1$ from those at j to obtain (2) for the limiting moments
on $E_j$. Exponential tails give tightness, convergence of
moments on convergent subsequences and uniqueness of the
resulting law by its moment generating function.

No $\lambda_r$ for $r\ge0$ has an identity term. Equal
maps $F_v,F_w$ would have equal clock by their slopes and
equal numerators, so would require identical words by
DISPERSION §2. Hence the mean in (2) is one. The second
moment exceeds one by using also a nonzero positive atom
and its inverse from $\lambda_0$.

## 3. Finite sets with many overlaps

We construct large quadratic forms for A on normalized
indicators. All constants below can be fixed uniformly in
the integer J used to separate the trit levels, provided
$j\ge 2J+2$.

Take an integer $m_0\le m\le\delta j$ with $m_0$ sufficiently
large and $\delta>0$ sufficiently small. Consider the list
$\mathcal F$ of affine maps
$$
       L_{a,k}(z)=2^a(z+2^{-2m}k),\qquad
            -m\le a\le m,\qquad 0\le k<2^{6m}
$$
with integral labels. Write $N_0=(2m+1)2^{6m}$ for its size.
If $U(z)=2^e z+h$ with
$$
       |e|\le m/5,\qquad |h|\le2^{m/5},
               \qquad 2^{\lfloor m/5\rfloor}h\in\mathbb Z,       \tag{7}
$$
at least half of the list is sent back to the list under
left composition by U. Indeed its new labels are
$a+e,\ k+2^{2m-a-e}h$. Once the first label stays in range,
the second changes by an integer of size at most $2^{3.2m}$.

For fixed $r_0$ large and $\delta'>0$ small, every
$r_0\le r\le\delta' m$ has a total mass $\gg1$ of terms
of $B_r$ obeying (7). By DISPERSION §2 we may restrict
the two clock lengths to $D(r+1)$ at exponentially small
cost in r, and $b_r$ is bounded below for large r. On
this restriction both the slope exponent and the base-two
logarithms of one plus the absolute translation and of
its denominator are $O(r+1)$ by the word formula there.
This proves the assertion on shrinking $\delta'$.

Put $j_0=j-J$. For at least half the z modulo $3^{j_0}$,
the $N_0$ images of z in the list are distinct at this
precision. For equal a this follows since $2^{6m}<3^{j_0}$.
For distinct a, a collision equation has at most $O(m)$
solutions since
$v_3(2^u-1)\le 1+\log_3|u|$ for nonzero integral u, by
factoring off its odd part and cubing or by lifting the
exponent. Use a union bound and take $\delta$ small. By a
greedy choice one can find at least
$$
                  N\ \ge\ 3^{j_0}/(2N_0^2)                       \tag{8}
$$
such residues $z_i$ with all the lists disjoint, since
each chosen list rules out at most $N_0^2$ choices.
Lift each $z_i$ arbitrarily to precision j. Let $S_i$ be
the union of j-trit cells given by its list of images and
put $u_i=\mathbf1_{S_i}/\sqrt{m_{\rm H}(S_i)}$, using
$m_{\rm H}$ for Haar probability to distinguish it from
the parameter m.

By (7), every indicated U carries at least half of each
$S_i$ into itself. Thus
$\langle u_i,B_r u_i\rangle\gg1$ throughout
$r_0\le r\le\delta'm$, while all other $B_r$ have
nonnegative quadratic forms on these indicators. Use (3)
and positivity of the entries of the partial sum. Removing
the constant mode costs only $J_n N_0/3^j=o(1)$, uniformly
in the allowed m. Hence for an absolute $c_0>0$,
$$
               \langle u_i,A^{(j)}u_i\rangle\ge c_0 m.           \tag{9}
$$

## 4. Concentrating the lower bound on one layer

The low projections $\mathcal E_{j_0}u_i$ still have
disjoint supports, and squared norm $3^{-J}$ by the
distinct images at precision $j_0$. Thus by (6) their
total quadratic form for A with the constant deleted is
$$
              O\big(3^{-J}N(1+\log(3^{j_0}/N))\big)
                                      \ll 3^{-J} N m
$$
by (8). Fix J large enough for this to be at most
$c_0 N m/4$. By (9), among the top J trit layers
$E_{j_0+1},\ldots,E_j$, eigenvalues of A at least
$c_0m/4$ must account for total trace at least $c_0 N m/2$.
Indeed all the lower eigenvalues there contribute at most
$c_0 N m/4$ on the orthonormal list. This uses that the
layers reduce A. For some l in this range the indicated
eigenvalues on $E_l$ therefore account for at least
$c_0 N m/(2J)$.

Their count M is $\gg N$. To see this apply (6) to
their eigenvectors. If $M\le N$, then
$$
           c N m\le M(1+\log(3^j/N)+\log(N/M))
                      \le C M (m+\log(N/M))
$$
by (8) and the fixed J. This forces $M/N$ bounded below
since $s\log(1/s)\to0$ at zero. In particular
$M\gg3^j e^{-C m}$.

Now send their span to $E_j$ by $K^{j-l}$. By $P A K=A$
the quadratic form is preserved, so the map on this span
is injective. Its operator norm in $L^2$ is bounded by a
constant depending only on J. Thus the new subspace has
all Rayleigh quotients at least $c' m$, giving the same
count lower bound at $c'm$ on $E_j$ by the min-max principle.
Choosing m up to $\lfloor\delta j\rfloor$ proves (1),
including bounded x by taking a sufficiently large fixed m.
The lower bound passes to $\omega$ by weak convergence
on the closed sets $[x,\infty)$. This finishes the proof.

The lower bound uses a finite version of the Følner sets
for the dyadic affine group. The law in (2) need not be
identified at zero to obtain the stated rank estimate.
