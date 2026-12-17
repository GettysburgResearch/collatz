# A shortcut clock obstruction and bounds on uninterrupted visits

**Proposed written proof, elementary.** Let $T(x)=(3^e x+e)/2$
for $e=x\bmod 2$, and $x_i=T^i x_0$. In this note an escape
has $x_i\to\infty$. Its states are distinct, and no tail can be
periodic. For an escape the following bounds hold on any segment
of $N$ steps confined to $[Y,DY]$, $Y\ge2$, with fixed D.

| Shortcut factor D | Corresponding odd-state factor C | Bound for N |
|---|---|---|
| $D<6$ | $C<4$ | $O_D(Y^{2/3})$ |
| $D<9/2$ | $C<3$ | $O_D(Y^{1/2})$ |
| $D<4$ | $C<8/3$ | $O_D(Y^{2/9})$ |
| $D<27/8$ | $C<9/4$ | $O_D(Y^{1/128})$ |
| $D\le3$ | $C\le2$ | $O(\log Y)$ |

In the middle column count consecutive odd-to-odd steps. Indeed
the intermediate shortcut states between such odd terms are
at most $(3CY+1)/2$ and at least Y. Use a fixed factor D just
above $3C/2$ for the strict ranges. Section 5 treats the endpoint.

The main ingredients are a lower bound on ordinary matrix rank
forced by escape, and an upper bound from the number of distinct
integer sums. They meet because exact collisions propagate across
the observed trajectory. The comparison works without the
multiplicative independence conjectures on offsets. A bound for
arbitrarily many **separate** visits is still missing.

## 1. An elementary clock-rank obstruction

Let $Q_i=\sum_{j<i}(x_j\bmod 2)$ and put
$$
     W_i=2^i/3^{Q_i},\qquad V_i=(4x_i+1)W_i.
$$
Directly from the shortcut,
$$
          V_{i+1}=V_i+W_i,\qquad W_{i+1}/W_i\in\{2,2/3\}.         \tag{1}
$$

**Lemma.** Start at any positive integer $x_0=X$. Write S for
the forward shift on sequences. If a rational polynomial f of
degree $d\ge1$ with $f(0)\ne0$ satisfies
$$
    (f(S)V)_i=0\quad(0\le i<L),\qquad
    L\ge 30(d+1)^2+\log_2(4X+1),                                \tag{2}
$$
then the actual future from X is periodic. The conclusion also
holds if only $f(S)W$ is required to vanish in (2).

This is a local statement about rational linear recurrences of the
clock, related to the low-rank and periodic-word arguments in
[PR 244, Fixed][fixed] and [Subdivision][sub]. We need neither a
fit modulo a prime nor a restriction on the span of the clock.
The proof handles a possible root at one in f.

**Proof.** In either case the observed $W_0,\ldots,W_{L+d-2}$
obey $f(S)W=0$ on all contained windows by (1). Extend the clock
to all integer indices using this recurrence in both directions.
The quadratic identity
$$
                    (W_{i+1}-2W_i)(3W_{i+1}-2W_i)=0               \tag{3}
$$
holds throughout the extension. Indeed the $d(d+1)/2$ pair
products of the coordinates of the recurrence state evolve by
an invertible linear map. By Cayley–Hamilton the left side of
(3), a linear combination of those products, obeys a recurrence
of that order with nonzero constant term. There are enough
observed zeros for it to vanish identically.

The extension stays positive, with all successive ratios in
$\{2,2/3\}$. The recurrence state divided by its first entry now
takes finitely many values. Its evolution is reversible and
deterministic, so these normalized states are periodic. Thus
$W_{i+P}=\alpha W_i$ for all i, some $P\ge1$ and
$\alpha=2^P/3^q\ne1$ with $0\le q\le P$.

Take an annihilator g of least degree r of the two-sided clock.
Then $1\le r\le d$, $g(0)\ne0$, and g divides $T^P-\alpha$
by polynomial division, where T here denotes the polynomial
variable. In particular $g(1)\ne0$. We can choose integer
coefficients with maximum modulus $\le2^{7r^2}$. Indeed
$(W_{i+j})_{0\le i,j<r}$ is nonsingular. A dependency would
give a polynomial of degree $<r$ annihilating r consecutive
rows, hence the whole sequence by the order-r recurrence.
Use those rows to solve for column r, after clearing the entries
by $3^{2r}$. The resulting integers have size at most $6^{2r}$
by (1). The minors have size $\le r!6^{2r^2}\le2^{7r^2}$.

Continue V from $V_0$ using (1) with the extended W. Now
$B=(g(S)V)_i$ is constant. At $i=0$, $3^r B$ is an integer
of absolute value at most
$$
              (r+1)2^{7r^2}3^r(4X+1+2^r).
$$
This uses $V_j=4X+1+\sum_{i<j}W_i$ and $W_i\le2^i$ for
$i\ge0$. At $i=L-1$ all entries in the same relation are
observed, since (1) gives V through $L+d-1$.
There $v_2(B)\ge L-1$ since each $V_j$ has two-order j.
By (2) the displayed bound is below $2^{L-1}$. Thus $B=0$.

Consequently $V_{i+P}-\alpha V_i$ is a constant annihilated by
g and therefore zero. Put $y_i=(V_i/W_i-1)/4$ throughout the
extension. These are periodic rational numbers with $y_0=X$.
With $e_i$ defined by $W_{i+1}/W_i=2/3^{e_i}$, equation (1)
gives $2y_{i+1}=3^{e_i}y_i+e_i$. Running once around the period
shows all denominators divide the odd integer $|2^P-3^q|$.
From any integer value, the next value therefore has to be
integral and the branch must be the actual parity. Induction proves
the lemma.

## 2. A ternary lift

Let $\rho=\log_3 2$. Given $0<\sigma<1$, first suppose
$$
                 D\exp(N/(3Y))<3^{1+\sigma}.                     \tag{4}
$$
Whenever $D<3^{1+\sigma}$ is fixed we can truncate at
$\lfloor c_D Y\rfloor$ steps for a sufficiently small constant
(depending also on $\sigma$). Any sublinear bound then rules
out this truncation for large Y.

Set $w_i=x_0/W_i$, $Y_*=Y\exp(-N/(3Y))$. As
$x_i/w_i=\prod_{j<i,\ x_j\ {\rm odd}}(1+1/(3x_j))$, we have
$Y_*\le w_i\le DY$. Choose $b_i\in\{0,1\}$ with
$3Y_*\le3^{b_i}w_i<9Y_*$ and put
$$
    \theta_i=\log_3(3^{b_i}w_i/(3Y_*)),\qquad
    s_i=\mathbf1_{\theta_i<\rho}.
$$
Then $\theta_{i+1}=\{\theta_i-\rho\}$ and
$s_i=e_i+b_{i+1}-b_i$ with $e_i=x_i\bmod2$.
Also $b_i=1$ when $\theta_i>\sigma$.

For $1\le l\le m=\lfloor N/3\rfloor$ write
$q_l=\lfloor l\rho\rfloor$, $\eta_l=\{l\rho\}$. Use only shifts
with $0<\eta_l<1-\sigma$. For $0\le i\le T=N-m$ put
$$
   R_i(l)=3^{b_{i+l}-\mathbf1_{\theta_i<\eta_l}},\qquad
   K_i(l)=R_i(l)(4x_{i+l}+1).
$$
For $\theta_i<\eta_l$ the shifted phase
$1+\theta_i-\eta_l$ is greater than $\sigma$, so $R_i(l)=1$.
For $\theta_i>\eta_l+\sigma$ it equals three. In the intervening
arc it belongs to $\{1,3\}$.

Subtracting the phase expressions at $i+l$ and i gives
$$
 R_i(l)=\frac{3^{b_i}}{W_i}\frac{3^{q_l}}{2^l}W_{i+l},\qquad
 K_i(l)=\frac{3^{b_i}}{W_i}\frac{3^{q_l}}{2^l}V_{i+l}.             \tag{5}
$$
Hence all these integral paths share the same exponents,
$$
                   2K_{i+1}(l)=3^{s_i}(K_i(l)+R_i(l)).          \tag{6}
$$

## 3. Exact propagation of k-term collisions

Fix an integer $h\ge0$, let
$\tau_h=\min_{1\le j\le h}\|j\rho\|_{\mathbb R/\mathbb Z}$,
and set $\tau_0=1$. Choose a fixed $v$ with
$$
                          \sigma<v<\tau_h.
$$
Take the shifts l with $\eta_l\in(1-v,1-\sigma)$. There are
$\gg_{\sigma,v}N$ such shifts by bounded gaps for an irrational
rotation. Their marks are all identical outside the arc
$J=[1-v,1)$. Visits of $\theta_i$ to J are separated by more
than h steps.

Subtract two k-term sums of these paths, with the same signs
used for the marks. Write $P_i$ for the difference of K sums
and $2E_i$ for the difference of R sums. Then
$$
      |E_i|\le k,\quad P_i\equiv2E_i\pmod4,\quad
      2P_{i+1}=3^{s_i}(P_i+2E_i),\quad
      E_i=0\text{ if }\theta_i\notin J.                           \tag{7}
$$
In particular $P_i$ is always even.

**Forward.** For $k<2^{h+1}$, a zero at $i=0$ propagates at
least through $T-h$. Indeed if $P_i=0$ at a visit to J, the
next h marks cancel. Iterating through $i+h+1$ and using the
evenness there gives $2^{h+1}\mid E_i$, so $E_i=0$. The
assertion follows by induction while $i+h+1\le T$.

**Backward.** Put $a=\lfloor1-v+(h+1)\rho\rfloor$.
For $k<3^a$, a zero at $i=T$ propagates back through $i=h+1$.
Indeed $P_{i+1}=0$ implies $P_i=-2E_i$. At a visit to J the
preceding h marks cancel. Hence $P_i$ is divisible by three to
order at least
$$
               \sum_{j=i-h-1}^{i-1}s_j
                  =\lfloor\theta_i+(h+1)\rho\rfloor\ge a
$$
by (7) when $i\ge h+1$. Thus $E_i=0$.

In either direction a collision of k-term sums at one endpoint
forces equality of the sums of the **entire vectors**
$$
               B_l=(K_i(l))_{h+1\le i\le T-h-1}.                 \tag{8}
$$
All constants in this argument may depend on the fixed parameters.

## 4. Many sums from a single linear rank bound

For an escape the $B_l$ are distinct. At a given i,
$K_i(l)\bmod4$ determines $R_i(l)\in\{1,3\}$, then $K_i(l)$
determines the actual $x_{i+l}$. By (5) the matrix of vectors
(8) equals a submatrix of $(V_{i+l})$ multiplied by invertible
row and column scalars.

Take the permitted shifts $l\le\lfloor \sqrt N/20\rfloor$.
Their columns are linearly independent over the rationals
for all sufficiently large N with $N\ge 10\log_2(4DY+1)$.
Indeed, a nonzero dependency would give (2) starting at date
$h+1+l_0$, with $l_0$ the smallest index used. Its degree is
at most $\sqrt N/20$, the end coefficients are nonzero, and
there are $T-2h-1$ consecutive rows. A one-column dependency
is impossible by positivity. The lemma contradicts escape.
Thus the affine dimension d of the vectors $B_l$ satisfies
$d\gg_{\sigma,v}\sqrt N$ by the same bounded gaps argument.

Here is the elementary sumset bound used to exploit this rank.
For n distinct points of affine dimension d over the reals,
the number of distinct sums of k different points is at least
$$
                       \frac n k\binom{d}{k-1}.                  \tag{9}
$$
Triangulate their convex hull using all the points as vertices.
One construction first triangulates using the extreme points
and then inserts remaining points, subdividing the simplices
through their minimal containing face. Each vertex belongs to
a d-simplex and hence belongs to at least $\binom d{k-1}$ faces
of dimension $k-1$. Count incidences. Sums of the k vertices of
different such faces are distinct because their averages are
in the disjoint relative interiors of those faces.

The vectors are rational, so their affine dimension is unchanged
over the reals. Apply (9) with $n\gg N$. Every distinct sum must
give a distinct integer at the comparison endpoint by §3. This
integer is positive and at most $3k(4DY+1)$. Consequently
$$
                     N\ll_{D,h,\sigma,v,k}Y^{\,2/(k+1)}
         \qquad\text{for }k\le\max(2^{h+1},3^a)-1.               \tag{10}
$$
The logarithmic or bounded ranges set aside above satisfy (10)
as well. Truncating as explained after (4) is legitimate for $k>1$.

For $D<6$ take $h=0$, $v<\rho$ and $k=2$ by backward propagation.
For $D<9/2$ take $h=1$, $v<1-\rho$ and $k=3$ by forward propagation.
For $D<4$ take $h=1$, $v<2\rho-1$ and $k=8$ by backward propagation.
For $D<27/8$ take $h=7$, $v<2-3\rho=\tau_7$ and $k=255$ by
forward propagation. In each case choose $\sigma<v$ large enough
for $D<3^{1+\sigma}$. These calculations give the first four
rows of the table.

## 5. Width three and its boundary

For every fixed $\delta>0$ we have
$$
              D\le3+O(Y^{-\delta})\quad\Longrightarrow\quad
                           N\ll_\delta\log Y
$$
with dependence also on the constant in the width bound.
Indeed first use (10) with a fixed $D'<4$ and $k=8$, so
$N=O(Y^{2/9})$. In §2 the alternative $b_i=0$ now requires
$\theta_i$ in $[0,O(Y^{-\epsilon})]$ with
$\epsilon=\min(\delta,1/2)>0$.

Put $L=\lceil\log_2 Y\rceil$. In any L-step rotation word there
are only $O_\epsilon(1)$ visits to this shrinking arc. To see
this, $\|j\rho\|\gg2^{-j}$ follows from the integer separation
of $2^j$ and its nearest power of three on the log scale.
Split the word into intervals of length
$\lfloor(\epsilon/2)\log_2 Y\rfloor$. Each has at most one
visit for large Y. Partition the initial phase by all translates
of the arc endpoints and of the rotation cut through L steps.
There are $O(L)$ cells, counting isolated endpoints separately.
In each, the mechanical word of $s_i$ is fixed and the $b_i$
can vary at only $O_\epsilon(1)$ positions. Hence there are only
$O_\epsilon(L)$ actual shortcut parity words of length L since
$e_i=s_i+b_i-b_{i+1}$.

A parity word fixes the starting residue modulo $2^L$ by
iterating the shortcut and using the odd coefficient of the
initial state. It has $O(1)$ representatives in $[Y,DY]$.
The states are distinct, so counting starts and allowing the
last L positions proves the logarithmic bound.

## Scope and checks

The companion [checker](check_shortcut.py) audits the transformed
clock, lag alignment, divisibility tests and determinant bounds.
The period extension and the rank-to-sums deduction are written
arguments. None of these statements restricts visits separated
by arbitrary excursions. The broader critical-date modulo-nine
upper bound and the existence of multiplicative offset relations
on a general escape remain open.

[fixed]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/audit/FIXED.md
[sub]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/bridge/SUBDIVIDE.md
