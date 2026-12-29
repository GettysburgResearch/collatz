# Arithmetic progressions and cubes of odd dates

**PROPOSED.** Keep the notation and height hypothesis of
[Rotation](Rotation.md), $0<a<b$, $\eta>0$ fixed. All tests
are on a **single** given segment. The sample is over dates.
Intervals in this note may be half open with arbitrary endpoints.

Take a fixed finite nonempty set $V\subset\mathbb Z^r$ of distinct
vectors. Let $\mathcal D$ consist of the integer tuples $(n,h)$
with $n\in[0,N)$ and $h\in[-N,N]^r$, for which
$$
                    i_v=n+v\cdot h\in[0,N)\qquad(v\in V).
$$
For every $v$ choose a depth $a\log_2 N\le d_v\le b\log_2 N$.
Then for any intervals $U_v\subset[0,1)$,
$$
 \#\{(n,h)\in\mathcal D:\{2^{d_v}m_{i_v}\}\in U_v\ (\forall v)\}
     =|\mathcal D|\prod_{v\in V}|U_v|+O(N^{r+1-c})                 \tag{1}
$$
for fixed $c>0$ depending on the parameters and vectors.
Additional fixed-number interval restrictions on the variables or
on the dates are allowed. Thus moving binary readings at arbitrary
fixed-length arithmetic progressions of odd dates have the fair
product law with a power saving. Here the common difference is
sampled too. We do not assert this for every prescribed difference.

For $V=\{0,1\}^r$ and one depth $d$, it follows in particular that
the sequence
$$
    i\longmapsto 1_{\{\{2^d m_i\}\in U\}}-|U|,
                         \qquad 0\le i<N
$$
extended by zero to $\mathbb Z/(4N)\mathbb Z$, has $U^r$ Gowers
norm $O(N^{-c/2^r})$ for every fixed $r\ge2$, uniformly in $U$.
Indeed expand the normalized $2^r$-fold cube product and use (1)
for the subsets of tested corners while keeping all date
restrictions. The main terms cancel. A cube inside the support
lifts uniquely to an ordinary integer cube with steps in $(-N,N)$.
All differences in one direction lie in this interval and agree
modulo $4N$, hence agree exactly. This justifies the integer
calculation on the finite group.

## 1. Localizing the rotations

It suffices to bound by $O(N^{r+1-c_1})$ the sums of
$$
                     e\left(\sum_{v\in V}\xi_v m_{i_v}\right)    \tag{2}
$$
when $N^a\le X=\max|\xi_v|\le N^{b+\eta/4}$, allowing zeros.
All constants are uniform in the real coefficients. Indeed use
the interval discrepancy inequality in fixed dimension with
frequency cutoff $N^{\eta/4}$, or approximate each interval
above and below by trigonometric polynomials. In the latter
argument one can use convolution with a Fejér kernel of order
$\lfloor N^{\eta/4}\rfloor$ after enlarging or shrinking by
$N^{-\eta/8}$, adding or subtracting $O(N^{-\eta/8})$ for the
tail. Each Fourier 1-norm is $O(\log N)$ by the interval
coefficients. To bound the product from below one can subtract
from the product of nonnegative upper bounds a sum using the
upper-minus-lower approximation for one factor and upper bounds
for the others. This proves (1) upon reducing the power saving.

Fix $0<\kappa<\min(1,\eta)/4$. Partition into boxes of side
$H=\lfloor N^\kappa\rfloor$ in all $r+1$ integer variables.
Drop boundary boxes at cost $O(HN^r)$, since the boundary
consists of a bounded number of fixed-direction hyperplanes.
For each $v$ the dates from one box lie within an interval of
length $O_V(H)$. Drop the whole box if the enclosing date
interval contains a state below $N^{b+\eta}$, for any $v$.
The cost is $O_V(HN^{r+1-\eta})$, since each tuple from it
puts some $i_v$ within $O_V(H)$ of a low date, and the
coefficient of $n$ in $i_v$ is one.

Translate a remaining box to $0\le n,h_j<H$, updating the
constant phase for each $v$. Modulo one its phases are
$$
           \theta_{i_v}=\alpha_v+\beta(n+v\cdot h)
                                      +O_V(HN^{-b-\eta}),
$$
where $\alpha_v\in[0,1)$ and $\beta=\log_2 3-1$.
Away from phase wraps the error in (2) is a power saving.
For fixed $h$ only a power-small fraction of $n$ can be near
a wrap. We use here and below that on length $H$ the rotation
by $\beta$ has interval discrepancy $O(H^{-c_2})$ for some
$c_2>0$, uniformly in initial phase. This follows from the
short progressions in Rotation §2 without the perturbation,
taking $H$ as the length parameter.

## 2. No persistent cancellation of the frequency

Put $\psi_j=\{\beta h_j\}$ and $u=\{\beta n\}$. Splitting
the $u$ interval at a bounded number of wraps, the reference
phase of (2) on each piece is
$$
        X\, 2^u\, Q(2^{\psi_1},\ldots,2^{\psi_r}),\qquad
        Q(Y)=\sum_{v\in V}(\xi_v/X)\,2^{\alpha_v-l_v}Y^v ,
$$
where $l_v$ are integers bounded in terms of $V$. There are
only boundedly many choices of $l_v$. For **each** such
choice the Laurent polynomial has uniformly bounded coefficients
and at least one coefficient bounded away from zero. This is
where the distinct vectors are used.

For some $c_3>0$ the measure in $\psi\in[0,1]^r$ of
$|Q(2^\psi)|\le z$ is $O_V(z^{c_3})$ for $0<z<1$.
To see this multiply by a common monomial to clear negative
powers, and use the bounded change of density to $[1,2]^r$.
In one variable of degree at most $D\ge1$, a sublevel set of
length $R$ supplies $D+1$ points spaced by $\gg_D R$.
Interpolation on them bounds every coefficient by $O_D(z R^{-D})$.
For the inductive step choose a coefficient polynomial in the first
$r-1$ variables containing one of the large coefficients. The
region on which it has magnitude below $\sqrt z$ is small by
induction. On all other fibers use the one-variable estimate
with relative threshold $\sqrt z$. Constant polynomials present
no difficulty.

Take $z=H^{-c_4}$ for sufficiently small fixed $c_4>0$ and
cover the sublevel set in $\psi$ by grid cubes of side comparable
to $z$. Their union lies in a constant enlargement of the
sublevel bound by uniform Lipschitz continuity. The independent
integer variables $h_j$ have product empirical distribution
in the box. Thus the fraction of exceptional tuples $h$ is
$O_V(z^{c_3}+z^{-r}H^{-c_2})$, a power saving, by the one-dimensional
discrepancy bound and a union over all the bounded choices of
the $l_v$.

## 3. Summing over the base date

For every remaining $h$, on each piece the coefficient of
$2^u$ has absolute value between $Xz$ and $O_V(X)$.
Choose $c_4$ also small enough that $Xz\ge N^{a/2}$.
These are frequencies between fixed positive powers of the
box length $H$. Apply the pure rotation estimate in
[Rotation §§2–3](Rotation.md), now on length $H$ without
perturbation. It applies to every fixed upper power, since
there is no accumulated error to control in the pure rotation.
The $n$ sum on each piece has a power saving uniformly in $h$.
Adding the preceding losses proves the bound on (2), hence (1).
