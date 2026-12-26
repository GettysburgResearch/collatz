# What an ordinary launch reveals about a simulated ring

**Explore · PROPOSED.** The experiment is to realize a whole cellular
automaton computation in the departures of the ordinary shortcut
$T(2v)=v$, $T(2v+1)=3v+2$. Can nonconstant odd counts, or even
nonconstant physical times per symbol, hide a hard computation in a
launch that is easy to prepare?

For the following class the answer is **only if L = P**. The decoder
uses no Collatz calls. It takes a nonadaptive polynomial list of
launches and recovers the target bit by deterministic logarithmic-space
arithmetic. The trick is to repeat the *same input* on larger circles.
Different amounts of repetition reveal the intermediate rows even
though we have no access to the launch encoder's intermediate work.

This extends the interpolation idea of
[PR 262, Padding §§1–3](https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/Padding.md)
to **unknown clocks and unknown odd counts** in a circular model. That
note uses a specific fixed-weight open stream. The boundary conditions
here matter.

## 1. Statement

Use a fixed deterministic cellular automaton on circles. For a row $u$
of width $w$ let $C(u)$ be a nonempty string of **departure bits**,
earliest first. Impose the following conditions for one fixed $k$.

* $w\le |C(u)|\le kw$, and $C(u^d)=C(u)^d$ for positive repetition
  counts $d$. No formula for the number of ones is required.
* The infinite periodic word $C(u)^\infty$ distinguishes rows of the
  same width. Its first $k$ digits specify the first symbol by a fixed
  lookup. The finite code is computable in logspace.

Examples include arbitrary prefix-free codewords per symbol, as well
as codes of a bounded cyclic neighborhood with a prefix-free parser
that reports the central symbol. The codewords need not be balanced.
An example with the **same** length for every row of a fixed width
needs no periodic-word injectivity if only the first symbol is wanted,
as explained below.

Given any initial circle and a unary positive integer $t$, an encoder
must produce a positive ordinary binary integer whose first departures
are the concatenation of the codes of rows $0,\ldots,t$. No condition
is placed on the remaining bits or the endpoint. The encoder can give
different high digits on every call.

**Theorem.** Predicting the first symbol at time $t$ reduces to obtaining
such launches by a deterministic logspace truth-table reduction. The
widths and output precisions are polynomial. In particular for Rule 110,
a deterministic logspace encoder of polynomial output length exists
if and only if $\mathrm L=\mathrm P$. The indexed bit of the canonical
least nonnegative starting residue, zero-extended at the high end,
is P-complete under logspace truth-table reductions.

Rule 110 uses bit $4a+2b+c$ of 110 for the left, central and right
inputs. [Neary and Woods](https://mural.maynoothuniversity.ie/id/eprint/15737/)
give P-completeness of prediction. A cone through time $t$ fits on a
circle of width $2t+1$ by finite propagation speed. Rotate to put the
requested site first. Conversely the row codes and their canonical
launch bits are computable in P by iteration and the formula below.
If L = P the bits are therefore individually computable in logspace.
Adding a single high one above the maximum required precision gives
a positive lift. Even when the true length is unknown the canonical
bits need only be queried up to $kw(t+1)$ for width $w$.

## 2. Exponentials in the number of copies

For a departure word $v$ of length $l$ and weight $q$ write
$2^lT^l(x)=3^qx+c_v$ on its residue. Appending a bit $e$ replaces
$c_v$ by $3^e c_v+2^l e$ starting at zero, so $0\le c_v<3^l$.
The inverse affine function from an endpoint to a launch is

$$
 A_v(y)=-c_v/3^q+r_v y,\qquad r_v=2^l/3^q.
$$

All fractions used as residues have odd denominators. Integrality
at the prime two of the endpoint implies each prescribed departure
was correct, since the first wrong one introduces a factor two in
the denominator that can never be cleared. Thus the launch modulo
$2^l$ is forced, and every positive lift works. The fixed point

$$
 U_v=\frac{-c_v}{3^q-2^l}
$$

has the periodic departures $v^\infty$ in this residue sense. No
ordinary cycle is inferred.

For the successive original rows let $v_j=C(u_j)$, $U_j=U_{v_j}$,
and put $L_j=\sum_{i<j}|v_i|$, $Q_j=\sum_{i<j}|v_i|_1$.
For input $u_0^d$ every row is repeated $d$ times by locality. If
$X_d$ is any valid launch, composing the affine functions
$A_{v_i}^d(y)=U_i+r_{v_i}^d(y-U_i)$ gives

$$
 X_d-U_0=\sum_{j=1}^t
 D_j\left(\frac{2^{L_j}}{3^{Q_j}}\right)^d+E_d,
 \qquad D_j=U_j-U_{j-1},\qquad v_2(E_d)\ge d L_{t+1}.       \tag{1}
$$

This is an equality of rationals. The last error is the scaled
difference of the actual endpoint and $U_t$. All the frequencies
are unknown to the reduction. The crucial information is that at
each positive binary valuation $l$ there is **at most one** frequency.

## 3. Recovering one difference without recovering earlier ones

Let $H=kwt$, $p=4kw+3$, $R=p+2H+3$. A nonzero $D_j$ has
$v_2(D_j)<p$, since its numerator before reduction has absolute
value at most $2\cdot 3^{2kw}$. For every trial height $1\le l\le H$
form the polynomial and integer

$$
 P_l(z)=\prod_{a=1}^{l-1}\prod_{b=0}^a (3^b z-2^a),
 \qquad J_l=\sum_{a=1}^{l-1}a(a+1).
$$

Let $S$ act on the copy index by $S f(d)=f(d+1)$. For $d=R,R+1$
compute

$$
 Y_{l,d}=2^{-ld-J_l} P_l(S)(X_d-U_0)\pmod {2^R}.          \tag{2}
$$

Only heights $l<L_{t+1}$ are guaranteed to work. Higher entries in
the table are ignored by the stopping rule below. On an inexact
division use an arbitrary placeholder.

The polynomial kills all smaller heights exactly. At any frequency
$x$ of valuation at least $l$, each factor has valuation $a$. Thus
$P_l(x)/2^{J_l}$ is a unit. Each higher height gives zero in (2),
since it leaves at least $d$ extra factors of two. The arbitrary
errors in (1) also disappear. Indeed every summand using $E_{d+i}$
costs at least $dL_{t+1}+J_l$ in valuation, since each selected
shift contributes $L_{t+1}>a$ in place of the corresponding $a$.
Consequently (2) is zero if there is no contribution at this height.
Otherwise with $x=2^l/3^{Q_j}$ it equals

$$
             D_j 3^{-dQ_j}\,P_l(x)/2^{J_l}\pmod {2^R}.
$$

If the first sample is nonzero, recover $Q_j$ by trying $0\le q\le l$
in $3^qY_{l,R+1}=Y_{l,R}\pmod{2^R}$. Two answers would imply a
nonzero difference of powers of three of magnitude at most $3^H$
divisible by $2^{R-p}$, which is impossible. Invert the known odd
factor to obtain $D_j$ modulo $2^p$.

## 4. Stopping before any unknown endpoint can intervene

Start with $U_0$, which is known from the initial row. Sum the
differences at the **first $t$ nonzero heights**, or all of them if
fewer occur. If two consecutive $U$'s coincide the corresponding
infinite departure words coincide, and the rows are identical.
Determinism then freezes all remaining rows. To avoid counting
spurious data past such a freeze, request the encoder through time
$kt$ on every circle, even if only time $t$ is wanted. This makes
$L_{kt+1}>H$ and validates the whole table. Before a freeze the
nonzero heights occur in exact time order. Therefore the answer is
$U_t$ modulo $2^p$. Its first $k$ departure bits give the answer by
the specified lookup. If each row length is the same known function
of width, one can simply sum all differences up to $L_t$, including
zeros, without any assumption about injectivity or freezing.
One can still use the longer horizon in this version.

The extra rows in the longer experiment enter (1) as higher terms
or as further valid differences. The test bound $p$ applies to all
of them. The copy indices needed are just $R$ through
$R+1+\deg P_H$. For odd widths only, with odd base width, use odd
indices starting at an odd $d\ge R$ and step two. Replace $P_l$
by the product with $3^{2b}$ and $2^{2a}$, replace $J_l$ by $2J_l$,
and use $3^{2q}$ in the ratio test, increasing $R$ to $p+4H+3$.
A horizon tied to the repeated width also suffices if it supplies at
least $kt+1$ rows, by raising the starting index.

All arithmetic is logspace by
[Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9):
there are polynomially many terms of polynomial bit size. For the
coefficients of $P_l$ multiply the polynomials with **positive**
signs evaluated at $2^B$, where $B=4(H+1)^3$ exceeds the logarithm
of the product of their sums of coefficients. Read the base-$2^B$
digits and restore the sign according to degree. Odd inverses modulo
$2^r$ use the first $r$ terms of the geometric series in $1-u$.
For (2) retain $ld+J_l+R$ bits before shifting. For
$P_l(x)/2^{J_l}$ one may instead divide each factor by $2^a$
before multiplying. Count preceding nonzero entries by rescanning.
The depth of composition of these routines is constant. The
arithmetic in this decoder also works in logspace-uniform threshold
circuits of constant depth when the initial code bits are so available.

## 5. Boundary

A hard inverse encoding does not establish hardness of ordinary
forward prediction. This result excludes one route to it, conditional
on L differing from P. A simulation can use nonrepeating histories,
codes depending on total width, different behavior at a seam, or
just a single terminal answer. A repeated input on a circle need
not stay repeated in an open stream that reads across row boundaries.
The argument does not assume the physical state of the simulator
is a memoryless function of the current row.

## 6. Finite replay

Run `python3 -B check_rings.py`. The test simulates the cellular
automaton to supply launches, with independently chosen high lifts.
The decoder sees only the input and the list of launches. It recovers
all 98 nonzero coefficients in 86 examples using 2,717 launches,
including variable-length and unequal-weight codes. At the smallest
and largest copy indices in each example the test follows the
ordinary positive integer for the full required prefix. It tests
the identities, without implementing the space bound.
