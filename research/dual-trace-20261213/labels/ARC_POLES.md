# From algebraic relations to additive relations on the negative part of an arc

**Proposed written lemma for [algebraic slopes](ALGEBRAIC_SLOPES.md).**
We work with formal t-series over Laurent series in $W=X^{1/m}$.
The polynomial relations can have arbitrary Laurent coefficients.
The conclusion will give a linearized relation with *rational*
coefficients, on just one odd chain of t-indices, up to errors
of sublinear pole order. The reduction has two separate parts,
using Hasse derivatives in t and then the binary digits of the
pole orders in W.

Write $k=\overline{\mathbb F}_2$, $L=k((W))$, and denote the
nonnegative pole order $\max(0,-\operatorname{ord}_W f)$ by $B(f)$,
with $B(0)=0$. Use $\tau$ for the square map. For $f\in L[[t]]$
let $f_n=[t^n]f$. Put
$$
          \mathcal O=\{ f\in L[[t]]:B(f_n)=o(n)\},\qquad
          D_0=\operatorname{Frac}(\mathcal O)\subset L((t)).
$$
This is a ring and its fraction field. For example the condition
on a series is equivalent to $\operatorname{ord}_W f_n+\epsilon n
\to+\infty$ for every $\epsilon>0$, which gives closure under
products by the Cauchy product formula.

## 1. A derivative criterion

Suppose $Z_1,\ldots,Z_s\in L[[t]]$ are algebraically dependent
over L and satisfy
$$
      \partial_t^{[q]} Z_i\in\mathcal O\qquad(q\ge1),               \tag{1}
$$
where the operator is the coefficient of $u^q$ after replacing
t by $t+u$. Then some nontrivial finite combination
$$
                    \sum_{i,a} A_{ia} Z_i^{2^a}
                    \in\mathcal O,\qquad A_{ia}\in L              \tag{2}
$$
exists, with $a\ge0$.

For the proof, the Taylor map preserves $\mathcal O$ coefficient
by coefficient in u, since the binomial coefficients cannot
increase pole orders. It therefore maps $D_0$ into $D_0[[u]]$.
Its fixed elements in $L((t))$ are exactly L. In fact a nonzero
term of degree $n\ne0$ contributes to the Hasse derivative of
order $2^{v_2(n)}$ with a nonzero binomial coefficient, also
for negative n, by expansion of $(1+z)^n$ in characteristic two.

Take a polynomial relation $P(Z)=0$ over $D_0$ with smallest
possible leading monomial in graded lexicographic order,
normalized to have leading coefficient one. Write $P^+$ for
the Taylor change of its coefficients, and
$H=Z(t+u)-Z(t)\in u\mathcal O[[u]]^s$. Then as polynomials
in independent variables Y with series coefficients,
$$
                          P^+(Y+H)=P(Y).                          \tag{3}
$$
Indeed at $Y=Z$ the difference vanishes. At each positive
u-order it has strictly smaller leading monomial if nonzero.
Minimality proves the identity.

Each positive Hasse derivative Q of P in one of the Y variables
satisfies the same transformation law (3). Thus $Q(Z)$ is
Taylor-invariant, hence in L. Minimality applied to
$Q(Y)-Q(Z)$ shows Q is constant in Y. It follows that P is a
sum of single-variable powers of two and a constant term.
Mixed monomials would survive differentiation by the full
exponent of one of their variables, and a pure power other
than a power of two has a nonzero intermediate binomial
coefficient. Different monomials cannot cancel after a fixed
such derivative. Comparing nonconstant monomials in (3) shows
that their coefficients belong to L.

We have obtained $f=\sum A_{ia}Z_i^{2^a}\in D_0\cap L[[t]]$.
Passing from this statement to $f\in\mathcal O$ needs care.
All positive Hasse derivatives of f are in $\mathcal O$ by
(1). Choose nonzero $d\in\mathcal O$ with $df\in\mathcal O$.
The derivative product rule gives
$(\partial_t^{[q]}d)f\in\mathcal O$ for every $q\ge0$.
Fix $\epsilon>0$ and choose the **last** index q minimizing
$\operatorname{ord}_W d_q+\epsilon q$. In
$\partial_t^{[q]}d$ the constant term $d_q$ then has strictly
smaller weighted order than all later terms, with a positive
gap. Its inverse converges in the same weighted series ring.
Indeed divide by $d_q$ and sum a geometric series, whose
successive powers have minimum weighted orders tending to
infinity. For any fixed bound on weighted order only finitely
many coefficients in those powers lie below the bound.
It follows that $\operatorname{ord}_W f_n+\epsilon n\to+\infty$.
This works for every $\epsilon>0$ and proves (2).

## 2. Sparse positions force exact cancellation

For the next lemma use the ordinary binary digit sum $s_2$ on
nonnegative integers. Suppose a sequence of finite sums has terms
$$
                         W^{-e} C(W)
$$
where e is a positive integer and C ranges over a fixed finite
set in L. At a given e assume a bounded number of summands.
Suppose throughout the sums $s_2(D e)\le K_0$ for one fixed
positive integer D and one fixed bound $K_0$.

Remove nonempty subsets summing to **exactly** zero until none
remain. Along any sequence where the largest remaining exponent
E tends to infinity, the order in W of the remaining sum is
$$
                               -E+O(1).                           \tag{4}
$$

To prove this, if the claim fails take a subsequence with
unbounded excess tending to infinity. Write $D E$ as the sum
of at most $K_0$ distinct powers of two and pass to a further
subsequence with fixed number of terms, each exponent either
fixed or tending to infinity. Thus $D E$ converges 2-adically
to a **nonnegative ordinary integer** B. For any fixed offset
$l\ge0$ with $Dl>B$, the integers $D(E-l)$ have digit sums
tending to infinity since their 2-adic limit is negative.
Such an offset is therefore eventually absent. For the finitely
many offsets with $Dl\le B$ pass to a subsequence fixing all
summands. After multiplication by $W^E$ the terms at these
offsets form a fixed nonzero Laurent sum by the removal rule
and the presence of a term at offset zero. All other terms
have orders tending uniformly to infinity, because any bounded
offset outside the list is eventually absent. This contradicts
the alleged unbounded excess and proves (4).

Here is a useful consequence. Suppose that at indices $j\to\infty$
we have finite sums
$$
          B\left(\sum_{\ell=1}^r A_\ell Q_{\ell,j}\right)
                    =o(2^j),\qquad
          Q_{\ell,j}\in k[W^{-1}],\quad A_\ell\in L,               \tag{5}
$$
where all coefficients in the Q belong to a fixed finite subset
of k. For each $\epsilon>0$ suppose there are fixed $D,K_0$
depending on $\epsilon$ such that every exponent $-e$ occurring
with $e\ge\epsilon 2^j$ satisfies $s_2(D e)\le K_0$.
Then (5) still holds after applying **any** $k(W)$-linear
map on the $k(W)$-span of the $A_\ell$ to those coefficients.

Indeed split the sums at $e=\epsilon 2^j$. The part below the
cutoff has pole order at most $\epsilon 2^j+O(1)$, so the higher
part has that bound too. Remove exactly zero subsets of the
higher part as in (4). They remain zero after the map because
the multiplying monomials, including their scalar coefficients,
are in $k(W)$. All remaining exponents are at most
$\epsilon 2^j+O(1)$ by (4), and contribute at most this pole
order up to an additive constant even after the change.
Let $\epsilon\downarrow0$. In particular a nontrivial list
of Laurent coefficients giving (5) can be replaced by a
nontrivial list of rational coefficients by a coordinate
projection on a basis.

## 3. Application to the negative addresses

Use the phases $R_i$ and $g_{i,j}$ of
[algebraic slopes §5](ALGEBRAIC_SLOPES.md#5-the-resulting-family-of-series).
Assume $\lambda=p/h<\log_2 3$. Suppose at each of the first h
phases $N\le i<N+h$ and for each fixed odd b we have
$$
    B([t^{b2^j}]R_i)\le C_b 2^j\qquad(j\ge0).                      \tag{6}
$$
Condition (6) follows from [the growth estimate](ARC_GROWTH.md).
For a nonzero coefficient $g_{i,j}(x)$ at $x<0$ let
$w=j-\lambda(i-N)$ and $z=|x|2^{-w}$. Reduce phases to this
interval by the periodic rule. By (6) z is bounded for each b.
On following T, w changes by $-1$ on an even step and
$\lambda-1$ on an odd step, and $w\ge-p$. Thus z is unchanged
by an even step and at an odd one satisfies
$$
                z'\ge (3/2^\lambda)z-2^{p-\lambda}.
$$
If z exceeds a sufficiently large fixed threshold, it increases
by a factor bounded away from one at every odd step and stays
above that threshold. The path stays negative and has infinitely
many odd steps, since indefinite halving is impossible for a
nonzero element of this lattice. This contradicts the bound
for the **fixed** b of the path. Hence there is the stronger
bound
$$
                        |x|\le C 2^w                              \tag{7}
$$
at all negative addresses, with C independent of b.

Fix any phase i. For $Z_\xi=R_i(\xi W,t)$, rotating the
W-variable by a root of 3-power order, we obtain (1).
Indeed at a t-degree $n=b2^j$ the derivative of fixed order q
can see the term only if $2^j\le q$, so (7) uniformly bounds
the pole orders in that derivative. Any algebraic dependence
among finitely many $Z_\xi$ over L now gives a nontrivial
combination (2).

Fix b and examine the negative part in W of
$[t^{b2^j}] Z_\xi^{2^a}$ for the finitely many indices a.
The coefficient at $W^{-e}$, $e>0$, is
$$
      \mathbf1_{2^a\mid e}\,\xi^{-e}\,g_{i,j}(-e/m),               \tag{8}
$$
by repeated even steps. We verify the digit hypothesis below
(5) and the finite alphabet for these coefficients.

Start from $x=-e/m$ with $e\ge\epsilon 2^j$.
Follow the trajectory through exactly r odd steps, stopping
immediately after the last one, with l even steps in all.
Write $y=T^{l+r}x$. The accumulated correction in
$$
                2^{l+r}y=3^r x+C_*,\qquad
                0<C_*\le 2^l(3^r-2^r)                           \tag{9}
$$
is a sum of r terms $3^{s-1}2^{r-s+k_s}$, $0\le k_s\le l$,
as in [VECTOR_ROTATIONS](VECTOR_ROTATIONS.md). If y is
nonnegative then $|x|\le 2^l$. Otherwise (7) gives
$$
      |x|\le C 2^j(2^\lambda/3)^r+2^l ,
$$
since the order at y is $w+\lambda r-l-r$.
Choose r fixed making the first term smaller than
$\epsilon 2^j/(2m)$. Then $l\ge j-O_\epsilon(1)$.
The lower bound on w along the path also gives
$l\le j+O_\epsilon(1)$. Thus y belongs to a finite list.
For negative y use (7), and for nonnegative y use (9),
which bounds y by $(3^r-2^r)/2^r$.
The phase and reduced t-index at y range over finite sets.
All the initial coefficients in this range are obtained from
finitely many field elements by Frobenius, hence lie in a
finite subfield of k.

In (9) for negative y, $3^r e=mC_*+2^{l+r}|my|$ has bounded
binary digit sum. For nonnegative y the same formula has a
subtraction of $2^{l+r}my$, so one must check borrowing.
Here $m C_*$ has bounded digit sum and all its exponents are
at most $l+O_{r,m}(1)$. Subtracting a multiple of $2^{l+r}$
leaves all lower digits unchanged, and only a bounded number
of higher digits can remain. This proves the required bound
in both cases, with $D=3^r$.

The finite alphabet just proved was for $e\ge\epsilon 2^j$.
That is sufficient in §2: the low part uses only its pole bound,
and in the high part the alphabet may depend on the cutoff.
Thus (2), (5) and (8) yield, for any fixed b, a nontrivial
rational combination of the same rotations and square powers
whose coefficient at $t^{b2^j}$ has pole order $o(2^j)$.
The nonnegative W-parts do not affect this conclusion, as their
products with any fixed Laurent coefficients have bounded pole
orders.

## 4. No negative ternary unit

**Conclusion.** Under (6) with $\lambda<\log_2 3$, assume each
$R_i$ has a polynomial dependence among some finite set of
distinct rotations over L. Then there is no supported negative
address $y=a_0/m$ with $3\nmid a_0$ at any phase.

Suppose otherwise. Fix the phase i and odd chain b, and let
$j_0$ be a nonzero level at y, meaning $g_{i,j_0}(y)\ne0$
(the index itself may be zero). By §§1–3, clearing ordinary
denominators gives polynomials $A_{\xi,a}(W)$, not all zero,
for $\xi^L=1$ with L now denoting a power of three, such that
$$
         B\left([t^{b2^j}]\sum_{\xi,a}A_{\xi,a}(W)
                           R_i(\xi W,t)^{2^a}\right)=o(2^j).       \tag{10}
$$
Fix a multiple r of h larger than every index a.
For any integer c prime to three, and any residue v modulo L,
take arbitrarily large l with
$$
              N_l=(2^{l+r}a_0-c)/3^r\equiv v\pmod L,\qquad
              j=l+J,\qquad J=j_0+r-pr/h .
$$
Such l exist because two generates the units modulo $3^r L$.
The coefficient at $W^{N_l}$ in (10) must vanish for large l,
since $N_l<0$ with magnitude comparable to $2^j$.

Here is the exact adaptation of [the vector rotation test](VECTOR_ROTATIONS.md).
For any fixed shift d coming from a monomial in $A_{\xi,a}$,
set $x_l=(N_l-d)/m$ and $z=-(c+3^r d)/(m3^r)$.
If $g_{i,j}(x_l)\ne0$ infinitely often, then for each fixed u
the first u decisions agree with those of z for all large l.
The final address at date u is still negative for all large l,
since it differs from $T^u z$ by
$3^{Q_u(z)}2^{l+r-u}a_0/(m3^r)$. Apply (7) there with the
weight $j-\lambda(i-N)+\lambda Q_u(z)-u$, where N is the
initial phase in algebraic slopes. Dividing by $2^{l-u}$ and
passing to the limit bounds $(3/2^\lambda)^{Q_u(z)}$ by a
constant independent of u. Thus z reaches zero and has exactly
r odd departures by the argument in VECTOR_ROTATIONS §1.
It follows that
$$
           c+3^r d=m C_*,\qquad
           C_*=\sum_{s=1}^r3^{s-1}2^{r-s+k_s},\quad
                       k_1\ge\cdots\ge k_r\ge0 .                 \tag{11}
$$

Conversely each such offset gives a legal reverse path from y
to $x_l$ with l doublings and r odd steps for all sufficiently
large l in the progression. The leading $l-k_1$ doublings
supply the varying part. Reducing the phase $i+r$ back to i
subtracts $pr/h$ from the index. Thus the coefficient at
level j is $g_{i,j_0}(y)^{2^{l+r}}$, the same nonzero element
in every contributing term. The condition $2^a\mid N_l-d$
is $k_r\ge a$. By (8), canceling the common coefficient gives
$$
       [Z^c]\sum_{\xi^L=1}\xi^v
            \sum_a A_{\xi,a}(\xi^{-1}Z^{-3^r})H_r(Z^m)^{2^a}=0.
$$
Here $H_r$ is the Cartier series of [ROTATIONS §1](ROTATIONS.md).
Every exponent in the sum is prime to three, so this proves
the identity of Laurent series for each v. Fourier inversion
and [independence of the first r powers](ROTATIONS.md#3-independence-of-the-first-r-squares)
give the contradiction just as in VECTOR_ROTATIONS §2.

Consequently negative **odd** addresses can only lie in the
finite interval $-1/3<x<0$, since any other such departure
produces a negative ternary unit (and $-1/3$ is off the lattice).
Even addresses are obtained by doubling. In particular
$D R_i=R_i+R_i^2$ has just finitely many possible negative
X-exponents, so it may be viewed as a Laurent series in W with
coefficients in $k[[t]]$. There must be positive support: an
odd address in this remaining negative interval moves at once
to a positive address. This does not dispose of positive support.
