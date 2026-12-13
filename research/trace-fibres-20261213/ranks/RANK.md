# Matrix rank forced by any failure, allowing norm and divisibility errors

**PROPOSED written theorem, source-qualified.** The target below is a
finite Boolean matrix. It uses no oracle for convergence. Its entries
are obtained by first landing at an integer, then testing a finite
number of ordinary steps. We use the determinant idea of
[OpenAI, Arithmetic tensor geometry, Theorem 2.1][A] directly on a
sampled minor. The target is dense when failures exist, so the
identity-block hypothesis there would be inappropriate. The proof
of the required variant is included. It does not need a conjectural
property of the arithmetic spectrum.

The analytic inputs are [CURVATURE](../angle/CURVATURE.md),
[SIGNED (7)](../angle/SIGNED.md) and [LAW (1)](../angle/LAW.md)
with their stated dependencies. We use base-two logs, except for
explicit other bases.

## 1. The finite test and result

Use $G_n=(\mathbb Z/3^n)^\times$ and $Y_n$ of
[MIXING](../angle/MIXING.md). In particular $Y_n(u)$ is the positive
odd integer landing after n odd steps of the unique representative
of u with positive odd numerator below $2\cdot3^n$, divided by
$3^n$. Write T for the positive shortcut Collatz map. Define
$$
 F_n(y)=1_{\{T^j y\ne1\ \text{for }0\le j\le n\}},\qquad
             M_n(u,v)=F_n(Y_n(uv)),\quad u,v\in G_n.               \tag{1}
$$
Let p be the $\pi_*$-mass of positive odd starts failing forever,
and $V=p(1-p)$. Every positive odd integer has positive mass, as
in [PRODUCTS §2](../angle/PRODUCTS.md). Thus $V>0$ exactly when
the conjecture fails. Put $N=|G_n|$.

Assume for the moment $0\le\delta<\sqrt V$. There are
$c,c'>0$ depending on the gap to this threshold, such that for
all sufficiently large n the following hold.

* If $\|M_n-B\|_F\le\delta N$ for a complex matrix B, then
  $\operatorname{rank} B\ge 2^{cn}$.
* Suppose entrywise, for integers $b\ge0,\ q\ge1$,
  $$
      M_n=Z+G+L,\qquad Z\in2^{-b}\mathbb Z,\quad
       G\in2^q\mathbb Z,\quad \|L\|_F\le\delta N .
  $$
  There is no size bound on G. Then
  $$
    \boxed{\displaystyle
       \operatorname{rank}_{\mathbb Q} Z
            \ge c'\max\left\{\frac n{1+b},
                      \frac q{b+q}\,2^{\min(q,cn)}\right\}.}     \tag{2}
  $$
  In particular the lower bound is exponential if the tolerated
  divisibility is by $2^{\Omega(n)}$ and $b=O(q)$. Even at q
  equal to one it is linear for bounded denominator bits.
  No structure of the entries of the approximant in u and v
  is imposed here.

The rank threshold in the first statement is sharp as a
**distortion threshold**. At every $\delta>\sqrt V$ even
a constant suffices eventually. Indeed the mean of (1) tends
to p by the total variation convergence of the landing law,
then dominated convergence under $\pi_*$. In particular if
Collatz holds, even the zero approximant has $o(N)$ error.

Thus to close the problem it would suffice to construct, along
any unbounded sequence of n, complex approximants of rank
$2^{o(n)}$ and Frobenius error $o(N)$. For integral approximants
with an arbitrary even error G it would suffice to have rank
$o(n)$ and the same separate norm error. The upper constructions
are **open**. This also describes the cost of approaches using
one or more intermediary registers to represent the multiplication
table of trit addresses.

## 2. A bounded matrix with small large-scale correlations

Use a general fixed indicator f of odd integers with
$\pi_*(f)=p$ and set $H_n=f\circ Y_n$. For (1) take f
to be eternal failure. Then
$\|H_n-F_n\circ Y_n\|_2\to0$ by total variation and dominated
convergence. All function norms on $G_n$ use probability measure.
Let $E_j$ average over lifts of each unit modulo $3^j$ and choose
a fixed $0<\theta<1$. Put $k=\lfloor\theta n\rfloor$.
The field $H_n-E_k H_n$ has limiting squared norm
$$
              w=V\left(1-\frac2\pi\arcsin\sqrt\theta\right)        \tag{3}
$$
by LAW (1). Its inner product with $H_n$ has the same limit.

There are real functions $D_n$ with
$$
  \|D_n-(H_n-E_k H_n)\|_2=o(1),\quad
  \|D_n\|_\infty\le C_\theta,\quad
  \max_\chi|\widehat D_n(\chi)|\le2^{-c_\theta n}.                \tag{4}
$$
It is important here to allow a vanishing norm error **in the
witness**. A coefficient estimate with an inverse-power error
at each individual character would not suffice.

Partition $(k,n]$ into a bounded number of integer blocks
$(a,b']$ with $b'-a\le a/400$. For example start with
$b'=\min(n,a+\lfloor a/400\rfloor)$ and iterate. Put
$l=\min(n,b'+\lfloor a/400\rfloor)$ on this block. By
SIGNED (7), with the compact uniform density used in LAW,
$$
  (E_{b'}-E_a)H_n=
       K^{n-l}(E_{b'}-E_a)H_l + O_{L^2,A,\theta}(n^{-A}) .
$$
If $l=n$ use equality. Otherwise the two buffers $l-b',l-a$
are at least a fixed positive multiple of n. View all lower
functions as lifted to $G_n$. Here K averages rotations by
$2^{-g}$ with probabilities $2^{-g}$, $g\ge1$. Sum the
right-hand main terms to define $D_n$. Each is bounded by
two and the Fourier supports in the characters are disjoint.
At conductor $3^r$ in this block, $r\le l\le1.01r$, so by
CURVATURE the coefficient of $H_l$ is exponentially small.
K has multipliers of modulus at most one. This proves (4).

Take the matrix $D(u,v)=D_n(uv)$. Its singular values are
$N|\widehat D_n(\chi)|$, by Fourier inversion and
orthogonality. In particular
$$
 \begin{aligned}
     N^{-2}\langle D,M_n\rangle&\to w,\qquad
     N^{-2}\|D\|_F^2\to w,\\
     N^{-4}\operatorname{tr}((DD^*)^2)&\le C_\theta 2^{-2c_\theta n}.
 \end{aligned}                                                     \tag{5}
$$
Choose $\theta$ sufficiently small that $w>\delta^2$.
For B in the first assertion,
$|\langle D,B\rangle|/N^2\ge w-\delta\sqrt w-o(1)>0$.
But the left side is at most
$\|D\|_{\rm op}\sqrt{\operatorname{rank}B}\,\|B\|_F/N^2$
and $\|B\|_F\le(1+\delta)N$. This proves the exponential
rank assertion.

## 3. All denominator bits at low precision

Let $R=\operatorname{rank}Z$ and apply the scalar function
$\psi(x)=\operatorname{dist}(x,2\mathbb Z)$ entrywise.
It is one-Lipschitz, even-periodic, and fixes 0 and 1.
Thus $\|M_n-\psi(Z)\|_F\le\delta N$. The integer matrix
$2^b Z$ has at most $2^{(b+1)R}$ distinct rows modulo
$2^{b+1}$. Indeed the lattice generated by its rows has
a basis of size R. Reduce the coefficients in that basis
modulo $2^{b+1}$. Hence $\operatorname{rank}\psi(Z)$ is
at most this same bound by counting distinct rows. The
first assertion gives $R\gg n/(1+b)$. This step would
fail for a general target with many different entries.

## 4. Sampling before taking the determinant

Set $B=M_n-L=Z+G$ and fix $\delta<\delta'<\sqrt w$.
For each sufficiently large integer
$K\le2^{c_\theta n}$ there is a restriction to K rows and
K columns, allowing repeats, with
$$
       \|B_0\|_F\le(1+\delta')K,\qquad
                     \operatorname{rank} B_0\ge c_0 K            \tag{6}
$$
for a fixed $c_0>0$. Here subscripts zero denote the same
restriction for all matrices. In fact sample both sets
independently with replacement. The probability of
$\|L_0\|_F>\delta' K$ is at most $\delta^2/(\delta')^2$.
The two averages in the first line of (5) for the samples
have variance $O_\theta(1/K)$, since pairs sharing no row
or column index are independent and the summands are bounded.
Taking expectations of the four-entry trace expansion yields
$$
        \mathbb E \operatorname{tr}((D_0D_0^*)^2)
                      \ll_\theta K^4 2^{-2c_\theta n}+K^3 .
$$
Use the full trace average in (5) for four independently
drawn slots and boundedness when either row slots or
column slots agree. Thus for sufficiently large K one
can satisfy all the following simultaneously:
$\|L_0\|_F\le\delta'K$, both averages within any prescribed
small fixed tolerance of w, and trace at most $C K^3$,
for a sufficiently large fixed C. On this sample
$|\langle D_0,B_0\rangle|\gg K^2$. On the other hand,
projecting $D_0$ to a subspace of dimension $\operatorname{rank}B_0$
on the left and using Cauchy–Schwarz twice bounds this by
$$
      \|B_0\|_F(\operatorname{rank}B_0)^{1/4}
               \operatorname{tr}((D_0D_0^*)^2)^{1/4}.
$$
These bounds imply (6).

Take $K=\lfloor2^{\min(q,c_\theta n)}\rfloor$ when q is
sufficiently large. For a nonzero minor of $B_0$ of size
$s=\operatorname{rank}B_0$, the row expansion of
[Arithmetic tensor geometry, Theorem 2.1][A] gives
$$
                 |\det|\ge 2^{q(s-R)-bR}\qquad(R\le s).
$$
Indeed more than R rows from Z make a term zero, and each
remaining term is divisible by this power of two in the sense
of an ordinary integer multiple, even if the exponent is negative.
The Frobenius bound and arithmetic-geometric mean of the
squared singular values give
$$
                |\det|\le ((1+\delta')K/\sqrt s)^s .
$$
Hence $R(b+q)\ge s(q-\tfrac12\log K-O(1))\gg Kq$ by (6)
and $\log K\le q$. If $R>s$ this conclusion holds directly.
The finitely many smaller values of q are covered by §3
on reducing the absolute prefactor. This proves (2) after
taking a common smaller c.

The minor proof uses only the indicated elementary step of
the preprint. It does not require the planar comparison
theorem. The critical feature is the bounded witness in (4),
which permits the sample scale to track precision independently
of the dimension of the original array.

[A]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex

**Lean coverage.** [Minor.lean](Minor.lean) checks the full
determinantal divisibility over any commutative ring when the low
rank part is given as a sum of outer products. For this application
multiply the minor by $2^b$ entrywise, take the ring to be the
integers and $p=2^{b+q}$. The scaled Z has an integral outer
product decomposition of length at most R by the same row lattice
argument as §3. Dividing out the determinant scaling $2^{bs}$
gives the power in §4. The lattice argument, sampling and
asymptotic inputs are written proofs.
