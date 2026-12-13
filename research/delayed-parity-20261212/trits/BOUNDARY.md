# A Hilbert description and a failure of universal tails

**PROPOSED written theorem.** We use [GRAM](GRAM.md),
[WEAK](WEAK.md), [SHAPE](SHAPE.md), [DISPERSION](DISPERSION.md),
[MAXIMUM](MAXIMUM.md) and [SPECTRUM](SPECTRUM.md), including
their inputs. Write $\|h\|_w=\sup_{x>0}x\,m\{|h|>x\}^{1/2}$
on ternary Haar probability m. The Banach norm
$\sup_S m(S)^{-1/2}\int_S |h|\,dm$ on weak $L^2$ lies
between $\|h\|_w$ and $2\|h\|_w$. Use the complex inner
product linear in the first argument and the gap adjoint
$P h(z)=\sum_{g\ge1}2^{-g} h((3z+1)2^{-g})$.

## 1. Conclusions

Fix any $|\zeta|=1$. Let $\mathcal X$ be the space of
mean-zero weak-$L^2$ functions satisfying
$P h=\zeta h+c$ for some constant c, and $\mathcal X_0$
its subspace with $c=0$.

* The Gram form gives a Hilbert space $\mathcal B$ with a
  continuous injective map from $\mathcal X$ having **dense
  proper** range. There is an exact criterion on a vector in
  $\mathcal B$ for belonging to this range, by uniform weak
  norms of its finite trit sums. The same assertions hold
  for $\mathcal X_0$ in the corresponding hyperplane.
* For the finite vectors of this Hilbert space the measure
  $x^2\mathbf1_{|h|>x}\,dm$ converges to
  $\|h\|_{\mathcal B}^2\Lambda/d$ by [SHAPE](SHAPE.md).
  **For general $h\in\mathcal X_0$ even the total mass
  can fail to have a limit.** The space $\mathcal X_0$
  contains a closed copy of the Banach space of bounded
  sequences with supremum norm. The examples can be
  real-valued for $\zeta=1$ or $-1$.
* Every $h\in\mathcal X$ satisfies
  $$
      \boxed{\displaystyle
      \|h\|_{\mathcal B}^2\le
        \liminf_n\frac{\|\mathcal E_n h\|_2^2}{n}
                    \le(\log3)\limsup_{x\to\infty}x^2m\{|h|>x\}.} \tag{1}
  $$
  Here $\mathcal E_n$ is conditional expectation on
  the first n trits.

The results concern equivalence classes modulo Haar null
sets. In particular the constructions impose no values
at the countable set of ordinary integers.

## 2. Compatible trit layers

Recall the trit difference layers $E_l=V_l\ominus V_{l-1}$,
$l\ge1$, and write
$$
    \mathcal H_l=E_l/\ker(A|_{E_l}),\qquad
          \|[f]\|_{\mathcal H_l}^2=\langle f,A f\rangle .
$$
The map $[f]\mapsto[\zeta K f]$ is an isometry from
$\mathcal H_l$ into $\mathcal H_{l+1}$ because $P A K=A$.
Identify each space with this image. Take $\mathcal B$
to be the Hilbert completion of their increasing union.
Its orthogonal projection to $\mathcal H_l$ will be
written $[f_l]$ for an input vector $\xi\in\mathcal B$.
The associated trit layers are $h_l=A f_l$. They obey
$$
                    P h_{l+1}=\zeta h_l .                        \tag{2}
$$
Indeed the projection condition gives
$\langle h_{l+1},\zeta K f\rangle=\langle h_l,f\rangle$
for $f\in E_l$. This also proves the converse. A sequence
$h_l\in A E_l$ satisfying (2) represents a vector in
$\mathcal B$ precisely when
$\sup_l\|[f_l]\|_{\mathcal H_l}<\infty$, with this supremum
the norm of the vector. The projections are then Cauchy
by orthogonality.

The linear functional
$$
                     c(\xi)=P h_1=\langle h_1,\Delta_0\rangle
$$
identifying constants with scalars is continuous and nonzero.
In fact $\Delta_0=K1-1$ belongs to $E_1$ and
$\|[\Delta_0]\|_{\mathcal H_1}^2=\kappa>0$ by GRAM (1).
Write $\mathcal B_0=\ker c$. The finite vectors in
$\mathcal B$ are those lying in some $\mathcal H_l$.
For $\xi=[f]\in\mathcal H_l$, the sum of its layers is
$$
 h=\sum_{r=1}^{l-1}\zeta^{-r}P^r A f
                      +\sum_{r\ge0}\zeta^r A K^r f.              \tag{3}
$$
The second series gives the layers starting at l, by the
isometries. The result belongs to $\mathcal X$ by WEAK.
The finite lower layers are bounded, so SHAPE gives
$$
          x^2\mathbf1_{|h|>x}\,dm
                        \longrightarrow \|\xi\|^2\Lambda/d       \tag{4}
$$
where $\|\xi\|$ here denotes the Hilbert norm. Finite vectors
are dense, including in $\mathcal B_0$ by using projections
of order at least one.

## 3. The image of the weak space

Take $h\in\mathcal X$ and its trit differences $h_l$.
They satisfy (2), by the mapping of layers under P in GRAM.
For $f\in E_l$ and $r\ge0$ we have
$$
        |\langle h_l,f\rangle|
                      =|\langle h_{l+r},K^r f\rangle| .
$$
The 2-norm of $K^r f$ tends to $\langle f,A f\rangle^{1/2}$.
Squaring the inequality of Cauchy–Schwarz and averaging in
r shows
$$
    |\langle h_l,f\rangle|^2\le
       \langle f,A f\rangle\,\liminf_n
                       n^{-1}\|\mathcal E_n h\|_2^2 .             \tag{5}
$$
For precision, the liminf is finite. If
$T=\limsup_x x^2m\{|h|>x\}$, truncate h to $|h|\le3^{n/2}$.
Its squared 2-norm is at most
$(T+\epsilon)n\log3+O_{h,\epsilon}(1)$ by tail integration.
The remainder has 1-norm $O_h(3^{-n/2})$, giving 2-norm
$O_h(1)$ after projection. Thus the limsup of the projected
second moment divided by n is at most $T\log3$.
In averaging for (5), use $l+r\le n$ and bound the factor
$\|K^r f\|_2^2$ by its limit plus an arbitrary positive
constant outside finitely many r.

In particular $h_l$ vanishes against the kernel of A on
$E_l$, hence $h_l=A f_l$ there. The dual norm bound of
(5) gives $\|[f_l]\|_{\mathcal H_l}^2$ at most the liminf.
This proves the embedding, (1), and the identification of c.
The embedding is injective by convergence of the trit
martingales. Conversely, for any Hilbert vector, its trit
sums $\sum_{l\le n}h_l$ form a martingale. They represent
a function of $\mathcal X$ if and only if their weak
second norms are uniformly bounded. Necessity follows by
conditional expectation in the equivalent norm of §1.
For sufficiency the trit sums are bounded in $L^{3/2}$,
so they converge in that space and almost everywhere.
The limit is weak-$L^2$ by the uniform bound and satisfies
the equation by (2), or by testing its projections and
using adjointness on cylinder functions.

## 4. Finite vectors with small eventual tails

There is a sequence of finite vectors in $\mathcal B_0$
whose functions u satisfy
$$
                 \|u\|_w=1,\qquad
         \|u\|_1+\|u\|_{\mathcal B}\ \longrightarrow\ 0 .         \tag{6}
$$
We prove this using the individual test sets of
[SPECTRUM §§3–4](SPECTRUM.md).

Let j increase to infinity. Take $m_0'=\lfloor\delta j\rfloor$
as the parameter called m in SPECTRUM, shrinking $\delta$
further if necessary, and take one of the sets S of (9)
there. Let $v=\mathbf1_S/\sqrt{m(S)}$, using m again
for Haar measure. This has
$$
 \langle v,A^{(j)}v\rangle\gg j,\qquad
       \|v\|_1\le\exp\big((-\tfrac12\log3+\epsilon)j\big)          \tag{7}
$$
with $\epsilon>0$ as small as desired, fixed before choosing
$\delta$. Here $A^{(j)}$ includes zero on constants.
Indeed the number of j-trit cells of S is
$(2m_0'+1)2^{6m_0'}$. For a fixed large J the cells can
be chosen distinct already through $j-J$ trits.
As $\|\mathcal E_{j-J}v\|_2^2=3^{-J}$, the contribution of
these lower levels to the quadratic form is $O(j3^{-J})$.
The choice of J may be made after fixing $\delta$ since
the construction is uniform for $j\ge2J+2$. Thus for
some $j-J<l\le j$, the test
$$
 f=(\mathcal E_l-\mathcal E_{l-1})v
        \quad\text{satisfies}\quad \langle f,A f\rangle\gg j .
$$
Its 2-norm is at most one. Let h be (3) for f. Then
$\|h\|_{\mathcal B}\ll\sqrt j$ by SPECTRUM, whereas
$$
                \|h\|_w\gg |\langle h,f\rangle|
                             =\langle f,A f\rangle\gg j.         \tag{8}
$$
Indeed the pairing tests the trit difference of h against
a normalized indicator, bounded by $4\|h\|_w$ by §1.

We check that neither the 1-norm of h nor the constant
$c(h)$ is large. For the lower layers use
$$
       \|A f\|_1\ll e^{\epsilon j}\|f\|_1+e^{-2j}.
$$
Truncate A after $\lceil e^{\epsilon j}\rceil$ terms,
use the bounded column sums of $B_r$ on the initial part
and [GRAM (4)](GRAM.md) on the remainder with
$\|f\|_\infty\le3^{j/2}$. This is valid for the whole
tail with the constant in the depth condition of GRAM (4)
depending on $\epsilon$. Use a large enough inverse power
there. By [MAXIMUM (1)](MAXIMUM.md),
$\|P^r\|_{1\to1}=\|W_r\|_\infty\ll(3/2)^r$.
Since $\|f\|_1\le2\|v\|_1$, (7) and
$\log(3/2)<\tfrac12\log3$ show
$\sum_{1\le r\le l}\|P^r A f\|_1=o(1)$ for small
$\epsilon$. This includes $|c(h)|$ at $r=l$.

For the upper layers, truncating A on $K^r f\in E_{l+r}$
after $C(l+r)$ terms gives
$$
         \|A K^r f\|_1\ll
           (l+r)\|K^r f\|_1+(l+r)^{-4}\|K^r f\|_2 .
$$
Indeed take [DISPERSION (1)](DISPERSION.md) at $N=5$
with sufficiently large C. We have
$\|K^r f\|_2\ll\sqrt{1+r}$ by the row bound on $P^r K^r$.
Use 1-norm contraction for $r<C' l$ and DISPERSION (4)
with H equal to five and suitable $C'$ thereafter.
Summing proves $\sum_{r\ge0}\|A K^r f\|_1=o(1)$.

Finally subtract $c(h)/\kappa$ times (3) for the fixed
vector $[\Delta_0]$ at the same $\zeta$. This sets the
constant to zero and changes the weak norm by at most a
negligible amount in the equivalent Banach norm. The
corrected function still has weak norm $\gg j$ and
Hilbert norm $O(\sqrt j)$. Normalize by its weak norm
to obtain (6).

Both $\mathcal X$ and $\mathcal X_0$ are Banach spaces
in the equivalent weak norm of §1. They are closed since
this norm controls $L^1$, on which P is bounded.
Consequently (6) and the open mapping theorem show that
both dense ranges in §1 are proper.

## 5. A copy of the bounded sequences

We give a direct construction to show the scope of (4).
Choose a small $\epsilon>0$ and put
$\beta_i=2^{-i-4}$, $\delta_i=\epsilon\beta_i^2$ for
$i\ge1$. We can choose successively
$$
                 1=a_1<t_1<a_2<t_2<\cdots
$$
tending to infinity, and finite vectors $u_i$ of (6),
so that
$$
 \begin{aligned}
      \|u_i\|_w&=1,\qquad
                         \|u_i\|_1\le\delta_i^2/a_i,\\
      t_i^2 m\{|u_i|>t_i\}&\ge1/2,\\
      x^2 m\{|u_i|>x\}&\le\delta_i^2
                                  \qquad(x\ge\beta_i a_{i+1}).
 \end{aligned}                                                     \tag{9}
$$
Given $a_i$, use (6) to make the bound on the 1-norm hold
and the eventual limit in (4) smaller than $\delta_i^2/2$.
A threshold $t_i$ with the indicated property exists by
the weak norm, and must exceed $a_i$ by the 1-norm bound.
Then take $a_{i+1}>2t_i$ large enough for the last line.

For any bounded sequence of complex coefficients
$z=(z_i)$ let $U(z)=\sum_i z_i u_i$ in $L^1$. It has
mean zero and satisfies $P U(z)=\zeta U(z)$. Normalize
$\sup_i|z_i|=1$. For $a_i\le x<a_{i+1}$, the union
bound at thresholds $\beta_j x$ gives
$$
     x^2 m\left\{\sum_{j<i}|u_j|>x/8\right\}
                    \le\sum_{j<i}\delta_j^2/\beta_j^2
                    \ll\epsilon^2.
$$
Indeed $\beta_j x\ge\beta_j a_{j+1}$ there. For $j>i$
use Markov's inequality at $x/8$ for their absolute sum
with $x\sum_{j>i}\|u_j\|_1\le\sum_{j>i}\delta_j^2$.
The same two bounds hold at $x=a_i$ with the second sum
including $j=i$. This gives
$$
        \|U(z)\|_w\ll1,\qquad
              a_i^2m\{|U(z)|>a_i\}\ll\epsilon^2 .
$$
For the weak upper bound use the single remaining term
at threshold $x/2$, and the probability bound one for
$x<1$. At any i with $|z_i|\ge1/2$ use $x=t_i$ in the
two bounds and the middle line of (9). This gives
$$
        (t_i/4)^2m\{|U(z)|>t_i/4\}\ge (1/2-O(\epsilon^2))/16 .
$$
Taking $\epsilon$ small proves the bounded inverse on the
image and thus a closed copy of $\ell^\infty$. Taking all
$z_i=1$ gives a weak-$L^2$ eigenfunction whose normalized
tail has distinct liminf and limsup, as asserted.
