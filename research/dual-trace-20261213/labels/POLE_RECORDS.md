# Pole records in the maximal deformation

**Proposed written theorem.** Under the hypotheses of
[MAXIMAL](MAXIMAL.md), no such maximal deformation exists.
This uses [the negative bound](MAXIMAL_POLES.md),
[the positive-cycle argument](POSITIVE_CYCLES.md),
[finite generation](FIRST_UNKNOWN.md),
[the pole estimates](EIGENHEIGHT.md) and
[the sliding comparison](SLIDING.md). The point of this last
comparison is to locate large pole values within **bounded
additive errors** in their spatial indices. We show here why this
precision contradicts the finite transcendence degree of rotations.

## 1. Inputs in one phase

Use the notation of [FIRST_UNKNOWN §1](FIRST_UNKNOWN.md), in
particular its integer phases, $\Xi_{i,x}$, $P=2^p$, $\ell=3^h$,
m prime to six, and the coefficient shift $\theta$. A supported
positive address with an escaping trajectory exists by
[POSITIVE_CYCLES](POSITIVE_CYCLES.md). The perfect coefficient
field is the perfect closure of a finitely generated field by
FIRST_UNKNOWN. Thus by [EIGENHEIGHT §4](EIGENHEIGHT.md) we have
a shift factor $\eta>0$ with $P\eta\ne\ell$ and, for arbitrarily
small $\epsilon>0$, a measurement $H=H_\epsilon$ as in (2) there
positive on some escaping coefficient. Extending the coefficient
field as in that lemma is harmless. We continue to use k for
$\overline{\mathbb F}_2$, on which H is zero.

Set $z_n=\Xi_{N,n/m}$ when n is odd, and $z_n=0$ otherwise.
The series $Z_N(W)=\sum_n z_n W^n$ has a bounded negative tail.
For each H there is some positive odd n with $H(z_n)>0$
on an escaping trajectory. Indeed the shift inequalities preserve
strict positivity in both directions, as does taking any binary
power or root. We can thus move an escaping coefficient to phase
N as in FIRST_UNKNOWN §1 and finish at an odd address. Moving
along legal edges preserves eventual escape from every finite set.
Here an unbounded trajectory on the positive lattice escapes every
finite set because a repetition would make it eventually periodic.

Use a minimal dependent sublist of the dilation family in
FIRST_UNKNOWN §1 and take the separate binary powers there.
We obtain a relation $Q(Y)=0$ as in [SLIDING §1](SLIDING.md)
with
$$
 D_j=\ell^j 2^{b_j},\qquad B_j=P^j2^{b_j},\qquad
 Y_j=\sum_{n\ge1}(\theta^j z_n)^{B_j} W^{D_j n}.
$$
Indeed the omitted negative terms are finite and translating them
into Q preserves the nonvanishing of all evaluated first partials.
It also gives precisely the finite-span condition of SLIDING.

## 2. Lower bounds for spatial growth

Write
$$
                  A_\epsilon^0=\limsup_{n\to\infty}
                         \frac{\log(1+H(z_n))}{\log n} .
$$
We prove a lower bound $A_\epsilon^0\ge1+c$ with $c>0$ independent
of sufficiently small $\epsilon$.

First let $P\eta>\ell$. From an escaping positive odd index n
with $H(z_n)>0$ take $qh$ forward odd steps, including all
halvings to reach the next odd address each time. Use integer
indices, so the odd rule is $n\mapsto(3n+m)/2$. Write a for
the total number of steps and $n_q$ for the resulting odd index.
Then
$$
 \begin{aligned}
      n_q&=n\,\ell^q 2^{-a}\exp(o(q)),\\
      H(z_{n_q})&\ge (P\eta e^{-\epsilon})^q 2^{-a} H(z_n).
 \end{aligned}                                                     \tag{1}
$$
For the first formula the extra factor is the product of
$1+m/(3v)$ over the odd departure indices v. Their logarithms
tend to zero by escape. For the second use (1) of FIRST_UNKNOWN
to write $z_{n_q}=(\theta^q z_n)^{P^q 2^{-a}}$, then use the
shift and power laws. All binary roots here are taken in the
perfect field. In particular $\log n_q\le qh\log(3/2)+o(q)$
by $a\ge qh$. Thus
$$
        A_\epsilon^0\ge 1+
              \frac{\log(P\eta/\ell)-\epsilon}{h\log(3/2)}
                 \qquad(P\eta>\ell)                               \tag{2}
$$
for small $\epsilon$.

If $P\eta<\ell$, take one forward odd step and then $qh+1$
inverse odd steps with bounded doublings as in FIRST_UNKNOWN §1.
These choices make the final odd index $n_q$ tend to infinity
and use $a+1=O(q+1)$ inverse steps in total. We obtain
$$
        n_q\le C_n 2^a/\ell^q,\qquad
        H(z_{n_q})\ge 2^a(P\eta e^\epsilon)^{-q} H(z_n).
$$
Indeed every inverse odd step on indices is $v\mapsto(2v-m)/3$,
and $z_{n_q}=(\theta^{-q}z_n)^{2^a/P^q}$. The growth of
$\log n_q$ is at most linear with a constant independent of H
since the number of doublings per odd step is bounded in terms of
m alone. The ratio $H(z_{n_q})/n_q$ grows at least exponentially
at a rate bounded away from one for small $\epsilon$.
This proves the asserted uniform lower bound in this case too.

## 3. A uniform upper exponent

Here we give the upper bound for (1) of SLIDING. Let k in
subscripts temporarily denote the index minimizing $D_k$.
This index is unique. Set
$$
        h_n=H((\theta^k z_n)^{B_k}),\quad
        c=\operatorname{ord}_W Q_k(Y),\quad
        a=[W^c]Q_k(Y)\ne0 .
$$
For every j the measurement of $(\theta^j z_n)^{B_j}$ is at
most $C_0 h_n$ with $C_0$ independent of n and sufficiently
small $\epsilon$, by the shift bounds. Also $h_n$ is comparable
to $H(z_n)$ with fixed positive constants. Scalar coefficients
of Q have uniformly bounded measurement for each H since they
lie in a fixed finite-dimensional space over the constant field.
These scalar bounds and the measurement of $1/a$ may depend on H.

Choose a large fixed real T. Suppose $h_n/n^T$ is unbounded
and take n tending to infinity at successive records. In the
coefficient of $W^{D_k n+c}$ in Q each individual monomial term
uses a bounded number of positive indices u with
$$
                       \sum D_j u\le D_k n+O(1).
$$
A term with no factor from $Y_k$ at $u>3n/4$ has measurement
at most $h_n/2+O_H(1)$ if T is large enough. Indeed every
other j has $D_j>D_k$, so every u in such a term is at most
$\tau n$ for some fixed $\tau<1$ and large n. Use
$h_u\le h_n(u/n)^T$ and the bounded number of factors.

There is at most one factor from $Y_k$ with $u>3n/4$. Group all
terms containing it. Its multiplier is exactly
$[W^{D_k(n-u)+c}]Q_k(Y)$ by formal differentiation. Thus $u>n$
cannot contribute, and $u=n$ has nonzero multiplier a.
If $u=n-d$ with $1\le d<n/4$, the whole group has measurement
bounded above by
$$
       h_n\left((1-d/n)^T+C_1((d+C_2)/n)^T\right)+O_H(1).
$$
In fact all other factors have indices at most $d+C_2$ by
the same sum constraint. The constants $C_1,C_2$ are independent
of T and H. Choose T sufficiently large that the second summand
inside the parentheses is at most $d/(2n)$ for all such d
and large n. This is possible since $(d+C_2)/n\le1/3$
eventually and $(d+C_2)/d$ is bounded. The first summand is at
most $1-d/n$. Consequently every group except the target has
measurement at most $h_n(1-1/(2n))+O_H(1)$. The target has
measurement at least $h_n-H(1/a)$ by the product inequality.
This contradicts the relation at the records since $h_n/n$
tends to infinity there. We have proved $A_\epsilon^0\le T$
uniformly.

## 4. Only finitely many 3-adic limits at the largest values

Apply [SLIDING](SLIDING.md) and keep its notation
$$
  \Lambda=(P\eta/\ell)^{1/(A_*-1)},\qquad
  G(x,u),\qquad \nu=\frac{2\epsilon}{|\log\Lambda|},\qquad
  W_n=\frac{G(n,z_n)}{n^{A_*}} .
$$
Fix one sufficiently small $\epsilon$ from the sequence there.
In particular $\nu<A_*-1$. We have $W_n\le M+O(1/n)$ with
$M>0$. We prove that for each fixed L the set
$$
                   \{n\ge1: W_n\ge M-L/n\}                         \tag{3}
$$
has only finitely many 3-adic limit points as $n\to\infty$.

Choose $0<a<A_*-1-\nu$. For n in (3), let y maximize
$G(y,z_y)/y^{A_*-a}$ for $1\le y\le n$. Then
$$
                    n-y=O_L(1),\qquad W_y\ge W_n .
$$
Indeed $(M-L/n)n^a\le (M+O(1/y))y^a$, first giving $y/n\to1$
and then the bounded difference by the mean value theorem.
It is therefore enough to bound the 3-adic limits of such y.
Write $g=G(y,z_y)$, so $g\sim M y^{A_*}$. For $1\le u\le y$,
by the maximizing property and (4) of SLIDING,
$$
                  G(y,z_u)\le g (u/y)^B,\qquad
                         B=A_*-a-\nu>1 .                           \tag{4}
$$
Each fixed scalar and each fixed nonzero scalar's inverse has
measurement $O(y^\nu)=o(g/y)$ in this comparison.

Project $Z_N$ to residue classes modulo an arbitrary power of
three. As in [FIRST_UNKNOWN §2](FIRST_UNKNOWN.md), the
projections in classes visited infinitely often by y are
algebraically independent over $k((W))$. We give the proof
for this different measurement. Suppose a minimal dependent
list has a polynomial relation on the separate binary powers
$d_i=2^{b_i}$ of its projections, with nonzero evaluated
partials. Absorb the negative terms into its coefficients.
Let $c_i$ be the orders of the evaluated partials and choose
an index v minimizing first $d_i$, then $c_i$. Take y in its
residue class and consider the coefficient at $d_v y+c_v$.

In a monomial contribution each factor at a positive index u
in projection i is $z_u^{d_i}$, and
$\sum d_i u\le d_v y+O(1)$. The scalar coefficients have
measurement $O(y^\nu)$ uniformly by the finite-span property.
For fixed small $\tau>0$, terms with every $u\le(1-\tau)y$
have measurement bounded by
$$
      g(1-\tau)^{B-1}\sum d_i u/y+o(g/y)
                           \ \le\ d_v g(1-\tau)^{B-1}+o(g)
$$
by (4). A larger index can occur only once and must have
$d_i=d_v$, since a larger binary power is at least $2d_v$.
Group by this factor. Its multiplier is the coefficient of
the corresponding partial at $d_v(y-u)+c_v$, so $u\le y$
by the choice of $c_v$. The only factor with $u=y$ is from
projection v, with fixed nonzero multiplier. Its group has
measurement at least $d_v g-o(g/y)$ by using the inverse of
that multiplier.

For $u=y-d$, $1\le d<\tau y$, the entire group has measurement
bounded by
$$
          d_v g(1-d/y)^B+C_1 g ((d+C_2)/y)^B+o(g/y).
$$
Indeed the derivative coefficient uses a bounded number of other
factors, all at indices at most $d+C_2$, as in §3. The constants
$C_1,C_2$ are independent of $\tau$. Since $B>1$ we can choose
$\tau$ small enough to make the middle term at most
$d_v g\, d/(2y)$ for all these d and large y. The whole group
then has measurement at most $d_v g-d_v g/(2y)+o(g/y)$.
All error estimates here are uniform over d. Addition satisfies
the maximum inequality, so the target cannot cancel. This proves
the claimed independence.

There are thus at most d possible 3-adic limits of these y by
the rotation dimension bound. Adding the finitely many possible
integer offsets $n-y$ proves the assertion about (3).

## 5. The bounded errors force an impossible denominator

By SLIDING there are arbitrarily long descending chains of
indices in (3) for one fixed L, with steps shrinking by a factor
bounded away from one and of the form
$$
                       v'=\Lambda^r v+O(1)
$$
for r in a fixed finite set of nonzero integers, with bounded
errors independent of the length. The construction continues
down to a fixed bounded range. Equivalently, reversing at the
bounded end gives an infinite increasing chain of such indices
$n_i\to\infty$, with
$$
              n_{i+1}=\Lambda^{r_i} n_i+O(1),\qquad
                    \Lambda^{r_i}>1,\qquad
                    \Lambda^{r_i}=D_j/D_k                          \tag{5}
$$
for tied indices j,k with $r_i=j-k$. To see the infinite-chain
assertion directly, among the finite choices at the bounded end
select one that begins arbitrarily long reversed chains. Each
successor has finitely many possibilities by the step formula,
so continue inductively.

The rational factors in (5) have a **common prime in their
denominators**. If $P\eta>\ell$, (2) gives
$\Lambda\le(3/2)^h<\ell$, and $r_i>0$. Thus
$\Lambda^{r_i}=\ell^{r_i}2^{b_j-b_k}$ has even denominator.
If $P\eta<\ell$ then $r_i<0$, so the denominator is divisible
by three.

Choose $\alpha_i$ in the finite set of 3-adic limits from §4
nearest to $n_i$. Then $n_i-\alpha_i\to0$ 3-adically.
As in [FIRST_UNKNOWN §5](FIRST_UNKNOWN.md), the bounded
errors $n_{i+1}-\Lambda^{r_i}n_i$ range over a finite set of
rational numbers. Their differences from
$\alpha_{i+1}-\Lambda^{r_i}\alpha_i$ tend 3-adically to zero
and range over a finite set as well. Thus eventually
$$
                 n_{i+1}-\alpha_{i+1}
                       =\Lambda^{r_i}(n_i-\alpha_i).
$$
A recurring $\alpha_i$ is rational by this identity since every
factor exceeds one. All subsequent $\alpha_i$ are rational, hence
their denominators are bounded. This is impossible by the common
denominator prime unless $n_i=\alpha_i$ eventually, contrary to
$n_i\to\infty$. This proves the theorem.
