# Joint landing times and integer values on several ternary grids

**PROPOSED written theorem, source-qualified.** Consider
$T(x)=(3^e x+e)/2$ with $e=x\bmod2$ on rationals of odd denominator,
and its map S from an odd input to the next odd state. The shortcut
time for d applications of S is $L_d$. For a ternary unit u take
$$
 X_d(u)=a/3^d,\qquad 0<a<2\cdot3^d,\quad
     a\text{ odd},\quad a\equiv u\pmod{3^d}.
$$
At a common random u, uniform on ternary units, use a fixed finite list
of positive integer depths $d_i$, integer shifts $j_i$, and the
observations
$$
          x_i=X_{d_i}(2^{j_i}u),\qquad
          Y_i=S^{d_i}x_i,\qquad t_i=L_{d_i}(x_i).
$$
The $Y_i$ are positive odd integers. Let $N\to\infty$ and suppose
for real numbers $b_i>0,z_i$ and an arbitrary **common** integer
sequence $a_N$ that
$$
             d_i/N\to b_i,\qquad
       z_i^N=\frac{j_i+a_N-2d_i}{\sqrt N}\to z_i.                  \tag{1}
$$

Start standard Brownian motions at points $(-2b_i,z_i)$ in
(time, position). Run them independently until meeting. Those
that have met move as one. At time 0 write W for their positions.
Give each **distinct** terminal position an independent mark
of law $\pi_*$, independently of the Brownian motions, and write
$Z_i$ for the mark at $W_i$. Here $\pi_*$ is the one-input limiting
law on trit units of [LAW §1][L].

**Theorem.** Jointly,
$$
 \boxed{\displaystyle
 \left(\left(\frac{j_i+a_N-t_i}{\sqrt N},Y_i\right)_i,
                  (\mathbf1_{t_i-j_i=t_k-j_k})_{i<k}\right)
   \ \Longrightarrow\
       \left((W_i,Z_i)_i,(\mathbf1_{W_i=W_k})_{i<k}\right).}          \tag{2}
$$
In particular convergence of the discrete observations alone is in
total variation. Any fixed nonnegative even integer can be added to
each $x_i$ without changing the result. For a common depth $d_i=N$
and $j_i/\sqrt N\to v_i$, take $a_N=2N$. Thus the centered elapsed
times $(t_i-2N)/\sqrt N$ converge to $v_i-W_i$ with positions
started at $v_i$ and run for time two.

The two-input probability of equal shifted clocks at this common
depth tends to $\operatorname{erfc}(|v_i-v_k|/\sqrt8)$ by reflection.
For unequal depths suppose $b_i>b_k$. Put $D=z_i-z_k$ and let
$G$ be a real normal variable of mean zero and variance $2(b_i-b_k)$.
Then the corresponding probability tends to
$$
              \mathbb E\operatorname{erfc}
                       (|D+G|/\sqrt{8b_k}).                       \tag{3}
$$
Indeed one particle has already run for time $2(b_i-b_k)$
when the other enters. Pair marginals of the system obey the
two-particle rule by the independent Brownian increments before
meeting. In particular at $D=0$ the answer is
$(2/\pi)\arcsin\sqrt{2b_k/(b_i+b_k)}$, by comparison of
two independent centered normals in polar coordinates.

This extends the pair law of [LAW][L], preserving clocks,
their exact shifted equalities and the joint marks at arbitrarily
many fixed starting points. For comparison,
[PR 230, Coalescence][C] gives a related ordinary result at
the contraction time for invariant colors. Here the grids of
denominator a power of three give a different initial law and
observation horizon. No invariance of a mark is needed.
The application to invariant indicators, including membership
in the basin of 1, gives their possible correlations. It does
not determine their means or show that these colors are constant.

### Inputs

We use [SIGNED (1)][S] and [LAW (2)][L] with their stated inputs,
including the marginal landing law. In fact in §4 one only needs
the decay of the limiting two-input covariance as the diffusive
shift tends to infinity. The conditional block argument
[BLOCK](BLOCK.md) uses [PR 231, Pair (1)][P] and gives details of
the comparison based on [PR 212, Coalescing grade paths][G].
We give the clock calculation, comparison of actual grid states,
iteration, and independent-mark argument below.

## 1. A one-input elapsed-time bound

Let $\mathcal P_d$ be the law of $(L_d,S^d)$ from $X_d(u)$.
If g is independent with $\Pr(g=l)=2^{-l}$ for $l\ge1$, then
$$
           \|\mathcal P_d-\mathcal L((g+t,y))_{(t,y)\sim
                      \mathcal P_{d-1}}\|_{\rm TV}
                                      \ll_A d^{-A}                \tag{4}
$$
for every fixed A. To verify this use the density
$\varphi=\frac12\mathbf1_{(0,2]}$ and the change of variables
$y=(3x+1)/2^g$. At depth $d-1$ the new density in the grid
normalization $2/3^{d-1}$ is
$$
            \varphi_g(y)=\tfrac13\varphi((2^g y-1)/3).
$$
Each inverse numerator is odd, and the starting and resulting
numerators are simultaneously units for $d\ge2$. Restricting
to units multiplies the normalization by $3/2$ at both
depths. The signed function $\varphi_g-2^{-g}\varphi$ has
zero integral and uniformly bounded variation and support.

To retain the unit condition apply [SIGNED (1)][S] through
$d-2$ gaps at depth $d-1$, so the remaining depth is one.
The numerator modulo three after these gaps determines its
earlier unit status. Keep the exact time and point, then apply
the last gap deterministically. This gives an arbitrary inverse
power error for each $g\le C_A\log d$ after increasing the
error exponent. The discarded tail at the input is
$O(2^{-\lfloor C_A\log d\rfloor}+3^{-d})$ by counting a single
binary congruence, proving (4).

Iterate (4) down to a fixed, large depth m. The accumulated
error is $O_A(m^{1-A})$ for $A>1$. For fixed m, the law
$\mathcal P_m$ has finite support. The ordinary central limit
theorem for the remaining independent gaps, of mean two and
variance two, now gives
$$
       ((L_d-2d)/\sqrt d,S^d)\Longrightarrow
                           \mathcal N(0,2)\otimes\pi_*            \tag{5}
$$
by sending m to infinity. We will need tightness of the first
coordinate uniformly along every sequence of growing depths.

## 2. Replacing a state at the end of a block

Here and below a current rational at depth l need not be odd.
To reach the target from an even current state with positive
remaining depth l, first strip its initial twos and then run
l odd steps. Include the initial halvings in the elapsed time.
If two such states coincide after equal numbers of shortcut
steps with equal remaining positive depths, they give the
same final integer and the same remaining elapsed time.

Use [BLOCK (1)](BLOCK.md) with $d/N\to b$, $t/N\to s\in(0,b)$
and shifts denoted here by $j_i'\ge0$. At the cut the actual
state and depth on arm i are
$$
            y_i=T^{t+j_i'}x_i,\qquad
            l_i=d_i-Q_{t+j_i'}(x_i).
$$
With probability tending to one these depths are
$d-t/2+O(N^{2/3})$ and all are positive. The numerator of
$y_i$ modulo $3^{l_i}$ is $u'=2^{-t}u$ when the initial
angle was $2^{j_i'}u$. Round each $l_i$ **down** to $m_i$
on an integer mesh of step $\lfloor\epsilon\sqrt N\rfloor$,
with fixed $0<\epsilon<1$. Replace the state by $X_{m_i}(u')$
and the remaining depth by $m_i$. Except on a set of probability
$O(\epsilon)+o(1)$ this preserves **both the exact endpoint
and the remaining elapsed time**, simultaneously on the list.

Indeed set $k=l_i-m_i$. The replacement equals
$$
                    3^k y_i+c,\qquad c\in\mathbb Z,
                    \qquad |c|/3^k\le 2+y_i.                     \tag{6}
$$
We may use $y_i\le N^{10}$ by the marginal bound in BLOCK.
To apply the binary comparison, one must avoid conditioning on
the full real value. In the Haar model of BLOCK, fix the real
piece and the bits read through the cut. The corresponding
physical $y_i$ is an affine function of its initial real value,
of slope $3^{Q_{t+j_i'}}/2^{t+j_i'}$. On the good count event
this is exponentially small in N because
$\frac12\log_2 3<1$. Thus the range of $3^k y_i$ on the piece
has length less than one. There are at most **three** candidate
integers c in (6) giving a replacement in $(0,2)$. Retain those
with $|c|/3^k\le 2+N^{10}$.

The actual binary state at this date is Haar conditional on
the bits read, having odd slope on the fresh tail. By [Pair (1)][P]
the probability of missing a counted merger for any of the
comparisons with the retained constants over h further steps is
at most
$$
        3 C_\eta
         \left(1+k+(2+N^{10})^\eta\right)/\sqrt{1+h}.
$$
Here the replacement starts with grade k relative to the actual
arm. Hence equal counted grades give equal remaining depths.
Take $\eta=1/100$ and $h=\lfloor c_0 N\rfloor$ for small
$c_0>0$ with $s+c_0<b$ and $c_0<b-s/2$. All depths on these
steps stay positive. The extra binary digits remain available
by the grid count of BLOCK. The union bound, followed by the
finite binary comparison back to actual inputs, proves the
replacement assertion. A fixed even translation of an original
input can likewise be removed at the start, using the same
pair estimate after the initial odd step and the ordinary
marginal grid count.

### A nearby-depth comparison

For any $m\sim d\to\infty$ put $q=d-m$, allowing either
sign. With probability tending to one the observations
$(L_d-2q,S^d)$ at $X_d(2^{2q}u)$ and $(L_m,S^m)$ at
$X_m(u)$ agree **exactly**. By symmetry we may take $q\ge0$.
Run the first input for $2q$ steps. Its remaining depth is
$m+o_{\Pr}(\sqrt d)$ by the fair-bit estimate since $q=o(d)$.
Both states now have the same low-trit angle u. Compare each
to the canonical odd representative at deterministic depth
$m-\lfloor\epsilon\sqrt d\rfloor$. With probability tending
to one both depth differences are nonnegative and at most
$2\epsilon\sqrt d+2$. The preceding proof again gives
$O(\epsilon)+o(1)$ error for the advanced input whenever the
real range after multiplying by $3^k$ is less than one.

For this short comparison the range need not yet be small.
For **both** inputs partition the initial real interval further
into lengths $\exp(-d^{2/3})$. On the retained events the
extra factors are at most
$3^{2q} 3^{2\epsilon\sqrt d+2}$, so when $q\le d^{2/3}/10$
the refined range tends to zero. For larger $q=o(d)$ the
fair-bit estimate gives exponential real contraction in q
on the advanced input, which again suffices. These subexponential
partitions leave a fixed linear binary horizon. If the comparison
begins on a still odd input, first apply the common odd step
to the candidate odd pair. It keeps the relative grade k,
replaces c by $(3c+1-3^k)/2$, and makes the initial binary
input Haar. This costs at most a constant in the size bound.
Send $\epsilon$ to zero. This proves the comparison, including
$q=0$ for which it is also immediate.

Consequently we can replace each $d_i$ in (1) by
$\lfloor b_iN\rfloor$, simultaneously adding twice the depth
change to $j_i$. This preserves all shifted times and endpoints
with probability tending to one. Rotations by integral powers
of two preserve uniform measure at every depth.

## 3. Iteration down to a positive fraction of the depth

Absorb $a_N$ into the shifts using uniform rotation of u.
We may now take $a_N=0$ and $d_i=\lfloor b_i N\rfloor$.
Choose $0<\delta<\min b_i$. Split the descending list of
depth fractions, from $\max b_i$ to $\delta$, at each entry
$b_i$ and further as needed. For each consecutive pair
$b>b'$ require $0<2(b-b')<b$. This is a finite partition
for fixed $\delta$.

At depth fraction b put $d=\lfloor bN\rfloor$. The active
arms have depths $d_i=d+O(\sqrt N)$ and angles $2^{j_i}u$
with $j_i=2d+O(\sqrt N)$. Include the new arms at this depth.
For the current deterministic list choose an integer
$l=O(\sqrt N)$ with $j_i'=j_i-2d+l\ge0$ for all active i.
Rotate to $v=2^{2d-l}u$, so their angles are $2^{j_i'}v$.
Set $d'=\lfloor b'N\rfloor$ and $t=2(d-d')$.
Apply BLOCK to the active arms and translate all its positions by
$-l/\sqrt N$ so their initial limits are still taken in the
original coordinates. Translation does not change the Brownian
transition rule. The positions at this cut are exactly
$$
       \frac{2(d-d_i)+2Q_{t+j_i'}(x_i)-t-l}{\sqrt N}
                  =\frac{2d'-l-2l_i}{\sqrt N}.                   \tag{7}
$$
By §2 replace $l_i$ by $m_i$ rounded down on the mesh based
at $d'$. This changes each position by at most $2\epsilon$.
The new states have angles
$2^{-t}v=2^{2d'-l}u$. Give each active arm the new shift
$j_i^{\rm new}=2d'-l$. Since the elapsed time already used
is $t+j_i'$, the new shifted time agrees with $j_i-t_i$
on successful replacement.

Keep only bins in a fixed large bounded range of (7),
with a tail loss made arbitrarily small by the marginal
tightness. For fixed mesh and range there are only finitely
many bin vectors. For each vector, the full remaining
experiment on these rounded arms and **all later arrivals**
is a function of $u\bmod3^r$ where
$r=\lceil d'+N^{3/4}\rceil$. This includes rotations by
negative powers of two. Thus (2) of BLOCK allows replacement
of the bin vector by an independent Brownian transition for
duration $2(b-b')$, rounded on the same mesh. Indeed the
sum of the $L^1$ errors for its finitely many bin probabilities
tends to zero even against arbitrary tests of the remaining
experiment of modulus at most one. If bin boundaries have
limits, their limiting probabilities are zero by the normal
marginals before rounding.

Repeat this argument with a fresh uniform u at each cut.
This use of independence is only **after** the conditional
comparison, and the mesh error at each step holds unconditionally
for each of the finitely many deterministic possible inputs.
For instance one may choose $l=2d-\min_{i\ \mathrm{active}}j_i$,
which has a limiting ratio to $\sqrt N$ on each fixed branch.
The constants in the merger errors can be kept uniform over
the deterministic lists for a given partition, using its
minimum available lookahead. The errors in the grid counts
tend to zero separately for the finite list at fixed mesh
and truncation.

As $N\to\infty$, then the mesh tends to zero and the range
to infinity, the resulting positions converge to those of
the coalescing system at time $-2\delta$. One direct
justification of continuity of each transition in its starts
uses the same coalescing system on the union of two lists.
Each pair of perturbed and original positions agrees after a
fixed positive time with probability tending to one, by the
two-motion reflection formula. Rounding after that transition
introduces at most $2\epsilon$ per coordinate. Moreover the
partition into **exactly equal** rounded positions converges
to the equality partition in this argument. Already equal
coordinates round together. Distinct terminal coordinates
are separated by a positive gap on each such realization,
so the probability of an accidental rounding tie tends to
zero. This works at all finitely many transitions, including
any coincident entering positions.

In particular, to the stated accuracy, at the last cut we
may test the original observations by starting with the
rounded positions from this finite Brownian experiment.
They specify depths $m_i=\lfloor\delta N\rfloor+O(\sqrt N)$
and a common shift J, and use a new uniform u independent of
the positions. Equal positions at this cut have identical
remaining inputs and identical shifted times.

## 4. Removing the last fraction and assigning independent marks

Here are details of the independence at the last cut.
For each fixed $\delta$ and bounded possible positions
$$
        w_i=(J-2m_i)/\sqrt N,
$$
the residual clocks at that cut change each scaled position
by $O_{\Pr}(\sqrt\delta)$, by (5). The estimate is uniform over
the retained lists by the one-input marginal, including as the
mesh is refined after $N\to\infty$. The shift J can be absorbed
in the fresh uniform input without changing its law.

For any bounded function F of a terminal integer, put
$H_m(u)=F(S^m X_m(u))$ and center it by $\pi_*(F)$.
At two depths $m,m'$ with $m/N,m'/N\to\delta>0$ and
$(m-m')/\sqrt N\to a$, the limiting covariance of the
centered functions on one u is
$$
             \operatorname{Var}_{\pi_*}(F)\,
                         \operatorname{erfc}(|a|/\sqrt{2\delta}).
                                                                    \tag{8}
$$
Indeed §2 moves one of the depths to the other with angular
shift of magnitude $2|m-m'|$. Apply [LAW (2)][L].
Also, changing a single depth by at most $\eta\sqrt N$
changes its **integer** on the same u with probability tending
uniformly to zero as $\eta\downarrow0$ at fixed $\delta$.
Apply (8) to finitely many singleton marks, use convergence
of the one-input marginal to discard tails, and use subsequences
for uniformity. These observations also show that along any
converging vectors of real positions, limiting tests of the
marks are unaffected by vanishing mesh errors. To see this
with a common origin, couple all lists through the same u and
take their depths to be
$$
            m(w)=\lfloor\delta N-w\sqrt N/2\rfloor.             \tag{9}
$$
In the application the common origin J can differ from
$2\delta N$ by $O(\sqrt N)$. Move all depths by the same
integer to make J equal to $2\lfloor\delta N\rfloor$ up
to one, rotating u by the corresponding common power of two.
The nearby-depth comparison justifies this, and the bounded
rounding differences in (9) are negligible by (8).

We may therefore take the unrounded Brownian positions
at $-2\delta$ for the argument about marks, with (9) used for
each distinct position. More formally for fixed $\delta$
the preceding couplings first discard a small tail in the
positions, then restrict to aligned lists within $\eta$
in each coordinate and with the same equality partition.
The error for any bounded test of the marks tends to zero as
$\eta\downarrow0$ by the uniform statement after (8).
No claim of a pointwise limit of the mark field is needed.

On the stratum for any given partition, the joint subprobability
law of the distinct Brownian positions at $-2\delta$ has a
Lebesgue density. Choose one representative in each block.
The marginal system of these representatives is again
coalescing Brownian motion. On the stratum none of these
representatives has met another, so its restricted terminal
law is dominated by that from independent motions. As
$\delta\downarrow0$, these subprobabilities converge in total
variation to the analogous ones at time 0. Indeed cut the
motion at a fixed time $-2\delta_0$ after all entries and
ignore subsequent meetings. The error at either observation
time is at most the probability of a first meeting of some
pair during this final interval. It tends to zero as
$\delta_0\downarrow0$ by the absence of an atom at 0 in the
meeting times. With $\delta_0$ fixed the resulting laws use
normal kernels of positive variance, continuous in total
variation at time 0. This proves the assertion by taking the
limits in that order.

To test a product of bounded marks with a bounded continuous
function of the positions, multiply the density by that function.
For repetitions of a position use the product mark at that
position. Up to an arbitrarily small $L^1$ error, for all
sufficiently small $\delta$ the resulting density can be
replaced by a fixed finite linear combination of indicators
of products of bounded nondegenerate intervals. This follows
from the total variation assertion and ordinary $L^1$
approximation. On an interval I the average
$$
             \frac1{|I|}\int_I H_{m(w)}(u)\,dw
$$
converges in mean square to $\pi_*(F)$ in the successive
limits $N\to\infty$, $\delta\downarrow0$.
In fact the limiting second moment of its centered version
at fixed $\delta$ is
$$
     \frac{\operatorname{Var}_{\pi_*}(F)}{|I|^2}
         \int_{I^2}\operatorname{erfc}
                (|w-w'|/\sqrt{8\delta})\,dw\,dw'
$$
by (8) and bounded convergence, and this tends to zero.
Thus each product of interval averages gives the independent
product of the $\pi_*$ means, by boundedness and telescoping.
Pairwise decorrelation alone for deterministic inputs would
not give the analogous assertion for arbitrary finite lists.
Here it is the averaging against a joint **density** of random
surviving positions that permits the product argument.

Finally, replacing the Brownian cut positions by the actual
scaled clocks costs a quantity tending to zero in probability
by (5) and $\delta\downarrow0$. The equality indicators in (2)
are exact on every successfully merged class. Two distinct
classes at the final cut coincide in shifted clock only if
their cut positions are within twice the maximum scaled clock
error. This has probability tending to zero by the continuous
subprobability densities and their total variation convergence.
Brownian paths themselves are continuous at time 0 and the
partition there has no last-instant change almost surely.
These arguments give (2), first for products of bounded
marks and continuous position tests and then in the stated
joint form by marginal tightness.

[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[S]: ../angle/SIGNED.md
[L]: ../angle/LAW.md
