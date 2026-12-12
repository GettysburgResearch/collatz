# The order of a cyclic shift forces valuation disagreements

**PROPOSED.** Let
\[
        2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1
\]
be a primitive positive ordinary odd cycle of period p. For
$0<h<p$ put
\[
 r=\frac{p}{\gcd(p,h)},\qquad
 K=\#\{0\le i<p:a_i\ne a_{i+h}\},\qquad
 W=\#\bigcup_{i:\,a_i\ne a_{i+h}}\{a_i,a_{i+h}\}.
\]
The indexing is periodic. Use base-two logs. We prove
\[
           \boxed{\quad \log\log(4r)\ll K\log(2W) .\quad}           \tag{1}
\]
In particular $W\le2K$ gives
\[
                     K\gg\frac{\log\log r}{\log\log\log r}
                           \qquad(r\to\infty).
\]
This applies even if the individual changes have size comparable
to the period, and includes coprime shifts near half a lap. The
estimate [LIFT (14)](LIFT.md#6-consequences-and-limits) remains
much larger for sublinear power bounds on the largest valuation.
[SPACING §3](SPACING.md#transferring-counts-without-dividing-by-the-multiplier)
and [PIECES](PIECES.md) concern one exceptional approximation
of h by multiples with small residues. Here there is no such
hypothesis. We use a **different multiple at each scale**, but
all the changed letters use the same small set of values.

In particular (1) supplies a rate in the order r for one
consequence of [PR 229, BINARY_BASES](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/BINARY_BASES.md).
It gives no growth in p at bounded r. The external inputs are
the finite irrationality exponent in SPACING and the theorem of
[Evertse and Ferretti, abbreviated EF](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
Theorem 2.3 and Proposition 17.5 in the form used by LIFT.

## 1. A finite set of possible changes

For this section fix **any** finite set $\mathcal D$ of integers
and $k\ge1$. Consider the two odd tracks X,Y with valuations a,b
in [LIFT](LIFT.md). At their first n dates, require all pre-states
distinct on each track separately and $X_t\ne Y_t$ at aligned
dates. Suppose
\[
   \log(X_0+1)+\log(Y_0+1)\le n/8,\qquad
   \#\{t<n:a_t\ne b_t\}<k,\qquad
   a_t-b_t\in\mathcal D\cup\{0\}\quad(0\le t<n).
\]
As the tracks and n vary, the number of dyadic scales
$2^j\le n<2^{j+1}$ admitting any such data is at most
\[
                     \big(C(1+|\mathcal D|)\big)^{Ck}                \tag{2}
\]
for an absolute C. In particular there is no dependence on
the **magnitudes** of the elements of $\mathcal D$. The same
set must work across all the scales being counted.

We give the changes to LIFT §§1–5 in detail. Split at the end
of each mismatching departure and at n, into $s\le k$ nonempty
blocks. Use cut positions $0=t_0<\dots<t_s=n$, lengths $L_i$,
cumulative clocks $A_i,B_i$, and
$\Delta_i=A_{i-1}-B_{i-1}$ as there. Fix the ordered list of
differences at the final departures of all s blocks, so every
$\Delta_i$ is **fixed**. This costs at most
$(2+|\mathcal D|)^{2k}$ possible lists including lengths. Set
\[
        D=2s,\qquad \ell=1+\max_{1\le i\le s}|\Delta_i|.
\]
The clocks are at most $3n$, so $\ell\le 1+3n$ and the scales
with $n<2^{100D^5}\ell$ number $O(D^5)$ for this fixed list.
This elementary discard is important when a change is very large.

### A single copy in the descent

Use (5)–(8) of LIFT with **only** the shift set $\{0\}$, hence
the initial column has dimension D. The paired row for block i
has the two coefficients
\[
              2^{\max(0,-\Delta_i)},\qquad
                          -2^{\max(0,\Delta_i)} .
\]
The equal carries through the penultimate positions give its
value
\[
           2^{\max(A_{i-1},B_{i-1})}3^{n-t_{i-1}}
                                (X_{t_{i-1}}-Y_{t_{i-1}})\ne0 .
\]
Each pair therefore contributes rank one after any restriction
containing the actual point. No simultaneous independence of rows
for different i is needed in LIFT §3.

For precision, write $Pz=qW'$ for the current integral coordinate
chart, with $W'$ the original column and q positive. Use
$H_j=2^{4D(j+1)}\ell$ as the bound on coefficient bit logs of
$P,q$ at depth j. LIFT §4 applies with this $\ell$, since all
ambient coefficients have magnitude at most $2^\ell$ and
$n\ge2^{100D^5}\ell$. In particular the restricted rows have
coefficients of magnitude at most $2^{2H_j}$ for $j<D$.
For the EF exceptional subspace, Proposition 17.5 gives integral
Plücker coordinates bounded by $2^{3H_j4^D}$. Projection at a fixed
nonzero minor thus updates the height bound to $H_{j+1}$ as there.
The argument uses rational subspaces and nonzero points throughout.

Choose the same greedy bases as in LIFT §3, breaking all ties by
a fixed order of ambient rows. At infinity and two, take terminal
coordinates and extend backwards by consecutive differences on
one track. The latter use the carries $C_i$ of the blocks, with
\[
      C_i\le 2^{A_i-A_{i-1}-L_i}3^{L_i}
\]
and the analogous bound using B. At three retain independent
rows as they are offered, first through stage i the coordinates
of blocks strictly before i and paired rows through i, with
coordinate completion after the last stage. The estimates (9)
and (10) in LIFT now have $m=m_i=1$. In particular, with
$\gamma=\log 3,\ \beta=\gamma-1$, the sum of upper bounds on
the logs over all three places, **before** charging q, is
at most
\[
           n/8+2(1+\log n)+(2\beta-\gamma)n\le -n/5.                \tag{3}
\]
Indeed the right-to-left rank increments have the same total
cost and saving in those two formulas, and the extra saving
$\gamma\sum L_i$ comes from the single nonzero paired row in
each stage. The distinct pre-states give the harmonic bound on
the two clock corrections. The last numerical inequality uses
$\gamma<8/5$ and the retained size of n.

### Reusing the rounded data

We spell out why the chart descent does not cost a factor in the
exponent of k in (2). Fix $M=1000D$. Before the descent record
the floors, in units of $n/M$, of all the following nonnegative
numbers:
\[
 \begin{split}
 &t_i,\quad \gamma t_i,\quad A_i,\quad B_i\quad(0\le i\le s),\\
 &\log X_n,\quad\log Y_n .
 \end{split}
\]
There are $2^{O(D)}$ choices, since the first four lists are
nondecreasing with entries in $[0,3M]$ after rounding, and
the other two have $O(M)$ possible entries each. This uses
$\binom{3M+s+1}{s+1}\le 2^{3M+s+1}$ for each ordered list.

All ambient upper log bounds used by the bases are fixed linear
combinations of these quantities with sum of absolute coefficients
at most eight. At infinity a nonterminal X difference uses
$A_i-L_i+\gamma(n-t_{i-1})$ and the terminal row uses
$A_s+\log X_n$. At two use $-A_{i-1}$ or $-A_s$ respectively.
Use B and Y on the other track. At three use
$-\gamma(n-t_{i-1})$ for rows added at stage i and zero for
completion. Replacing by the floors and adding $10 n/M$ per
bound covers rounding and the factor q since
$\log q\le H_j<n/M$ at every step. The total additional
cost over the exact bounds in (3) is at most
$3D\cdot18 n/M<n/16$.

Thus in every restriction of dimension $d\ge2$ the weights
given by the preceding bounds divided by n have sum
$S\le-1/8$ and absolute values at most $16D$. At all other
places take coordinate forms with zero weights. As in LIFT
§4 subtract the mean per place and divide by $128D$, and
take $Q=2^{128Dn}$, $\delta=1/(4096D^2)$, $R=4D$.
These satisfy EF (2.4)–(2.10). Each determinant has magnitude
at most $2^{3D H_j}$ and basis determinants are nonzero
integers. Thus
$\Delta_{\mathcal L}\ge2^{-6D H_j}$,
$\mathcal H_{\mathcal L}\le2^{3D H_j}$ and the twisted height
bound $2^{nS/d}$ meets the threshold
$\Delta_{\mathcal L}^{1/d}Q^{-\delta}$. Also Q exceeds both
initial cutoffs in Theorem 2.3. In dimension one the same
negative sum is already impossible by the product formula,
since the nonzero integer coefficients at two and three can
save at most $4H_j$ additional bits together.

For fixed recorded data, the starting system and every next
restriction are **determined**. At each step points outside
the EF exceptional subspace are accounted for in the theorem's
intervals. All remaining points pass to the same next chart,
using the uniquely specified subspace and a fixed first
nonzero minor. The ties in the greedy selections are fixed,
and no new log data need be chosen. The chain has length at
most D. Theorem 2.3 gives at most
\[
              1+10^5\,4^d d^{10}\delta^{-2}\ln(3R/\delta)
\]
intervals per step. Each has the form $[Q_i,Q_i^\omega)$ with
$\omega=\delta^{-1}\ln(3R)$ and meets at most
$2+\log\omega$ dyadic n-scales. The resulting cost is
$2^{O(D)}$ per ordered list of differences, including the
rounded data and discarded scales. This proves (2).

## 2. Many scales on one lap

Rotate the cycle to a minimum $x_0$. Its bit length
$B=\lceil\log(x_0+1)\rceil$ is $O(\log p)$ by the clock
identity and the finite irrationality exponent of $\log_2 3$,
as in [SPACING](SPACING.md). Put $g=\gcd(p,h)$.
For every power of two n with
\[
                        64\max(B,g)\le n\le p
\]
take $D=n/64$. Let m be the least positive integer with
\[
                         0<d=\|mh\|_p\le D ,
\]
using distance to multiples of p. Such m exists and $m<r$
because g is attained among these distances. Earlier positive
multiples have distance greater than D.

Compare the first n departures with those d positions later.
The aligned states differ by primitivity. Their starting costs
are at most $2B+d<n/8$ since each odd step increases
$\log(x+1)$ by at most one. There are at most $64K$
disagreements. Indeed split into 64 intervals of length D.
Within one interval connect each disagreeing pair by m steps
of h in the cyclic index set, starting from the later endpoint
if the sign of the small residue is negative. Each chain
contains a bad h-edge. The origins of edges on distinct
chains are disjoint, since the translates of a length-D
interval by $0,h,\ldots,(m-1)h$ are disjoint. This proves
the count with no factor m.

Moreover, in a chain with unequal endpoint letters, each
endpoint value is incident to a bad h-edge. Follow the chain
until the first change, and from the other end until the
last change. Thus all nonzero valuation differences on
these two tracks belong to a **fixed** set $\mathcal D$ of
size at most $W^2$, independently of m and n.
Apply (2) with $k=64K+1$.

Since $p/\max(B,g)\gg\min(\sqrt p,r)\ge\sqrt r$, there are
at least $\tfrac12\log r-O(1)$ powers used. Therefore
\[
              \tfrac12\log r-O(1)
                      \le\big(C(1+W^2)\big)^{C(64K+1)} .
\]
One has $K\ge1$ since an unchanged word would force an
unchanged state by agreement to all binary precisions.
Taking logs proves (1).

## Checkable statements and gap

[Order.lean](Order.lean) imports [Spacing.lean](Spacing.lean).
It checks the bound $W\le2K$, the claim about both endpoints
for either sign of a multiple, and the bound $CK$ on C
consecutive intervals with the required spacing. Its transfer
uses both incident values explicitly. The scale argument and
the existence of the chosen multiples are written proofs.
[test_order.py](test_order.py) checks the transfer directly
on finite cyclic words, without assuming that they are realized
by a Collatz cycle.

At bounded order this argument runs out of scales. For instance
when $2h=p$ there is only one nonzero distance. The unrestricted
conclusion $K\to\infty$ of PR 229 still applies as $p\to\infty$,
without a rate here. The estimate (1) is a constraint on
hypothetical cycles, with no exclusion of an additional cycle.
