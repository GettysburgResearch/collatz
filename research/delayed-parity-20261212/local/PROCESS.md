# A process limit for local stationary densities

**PROPOSED written theorem.** Let $\bar X$ have the
stationary law $\mu$ on $\mathcal S$ of [BOXES](BOXES.md).
Take deterministic nondecreasing $m_j,k_j\ge0$, with
$k_j$ integral, permitting either to be infinite and
keeping at least one finite, such that
$$
                 a_j=\min(m_j/\nu,2k_j),\qquad
                   a_j/j\longrightarrow \beta\in(0,\infty).
$$
At finite m use the real interval on either side of
the sampled point as in BOXES. The following limit
holds for both choices, jointly,
$$
 \boxed{\displaystyle
    \left(\frac{g_{m_j,k_j}^{\pm}(\bar X)}{2\sqrt n}\right)_{j=\lfloor ns\rfloor}
                      \ \Longrightarrow\
                     (\mathcal R_{\beta s})_{s\ge0} .}            \tag{1}
$$
Take $j=0$ values from fixed parameters satisfying the
same monotonicity, or just set them to zero in (1).
Here $\mathcal R_s$ is the radius of three independent
Brownian motions with variance rate $1/2$ starting at
zero. Convergence is in law on each compact time
interval, using linear interpolation between grid
points. The maximum jump of the step version goes to
zero in probability. We may take a finite number of
these observations jointly with their respective
$\beta$, using the same limiting process, and include
the original X as an independent limiting coordinate.

For example the density $G_j$ obtained by keeping
j trits and the entire real variable, evaluated at
$\bar X$, has
$$
             \left(\frac{G_{\lfloor ns\rfloor}(\bar X)}
                                    {2\sqrt{2n}}\right)_{s\ge0}
                           \Longrightarrow(\mathcal R_s)_{s\ge0}.
$$
There is also a spatial statement in §4. After
magnification around the sample, local masses on
fixed boxes with arbitrary real endpoints and any
fixed number of further ternary digits have the
same limiting process times their Haar volumes.

We use the finite-dimensional and moment results of
BOXES. The density martingale is on Haar probability H.
Tightness under $\mu$ requires care near small values
of that martingale. The argument uses the explicit
killed Gaussian kernel behind the size bias in
[BESSEL §4](BESSEL.md).

## 1. Nested partitions

Write $\delta_j=e^{-m_j}$, using zero at infinity,
and put $\ell_j=2^{-\lfloor m_j/\log2\rfloor}$, also
zero at infinity. Thus $\delta_j\le\ell_j<2\delta_j$
when $\delta_j>0$. Fix a real shift $\alpha$ and
integer b. Use representatives with real coordinate
in $[\alpha,\alpha+2)$, partition this interval into
half-open dyadic cells of length
$$
                  L_j=\min(2,2^b\ell_j),
$$
and record the first $k_j$ ternary digits in this
representation. Length zero means observing the exact
real coordinate and $k_j=\infty$ means observing the
exact ternary coordinate. Write $\mathcal F_j$ for
these increasing fields of observations.

On each $\mathcal F_j$ the restriction of $\mu$ has
density $Z_j$ with respect to H. At finite cutoffs
it is the cell mass divided by the Haar volume, and
at one infinite cutoff use the corresponding formulas
of BOXES §1 on the cells. These versions are unambiguous
almost surely. A real cell boundary has zero mass by
the real density theorem, also when conditioning on
the trits outside a null set. For exact real observation,
changing the representative only changes the recorded
ternary residue by a known integer translation.
The desired finite-dimensional law holds:
$$
              Z_{\lfloor ns\rfloor}(\bar X)/(2\sqrt n)
                               \Longrightarrow \mathcal R_{\beta s}
                                                                  \tag{2}
$$
jointly at all fixed positive times, with convergence
of mixed positive moments. It holds jointly for any
fixed finite number of shifts, offsets b, and the
choices of $m_j,k_j$ in the statement.

Indeed each real cell is a union of a left and right
interval about the sample. For a fixed integer M,
round each length up and down to multiples of $L_j/M$.
For all these choices of nonzero lengths apply BOXES
(1) simultaneously. Each limiting term after division
by the full volume is the corresponding length
fraction times the same $\mathcal R_{\beta s}$.
Thus the bounds differ in the limit by at most
$2\mathcal R_{\beta s}/M$ even for a cell position
depending on the sample. Send M to infinity.
At exact real observation no rounding is needed.
For every fixed $p\ge1$,
$$
               \mathbb E_\mu Z_j^p=\int Z_j^{p+1}\,dH
                                  \ll_p (1+j)^{p/2}.              \tag{3}
$$
Use BOXES (3), bounding the cell density by the sum
of the two one-sided densities of the full cell
length at that point. Widths up to two instead of one
cost a bounded constant, by containing them in the
union of two adjacent intervals of width one.
This proves the moment assertion of (2).

## 2. Tightness of the cell observations

The $Z_j$ are a nonnegative martingale under H.
Under $\mu$ they are a submartingale by conditional
Cauchy–Schwarz, since
$\mathbb E_\mu[Z_{j+1}\mid\mathcal F_j]=
\mathbb E_H[Z_{j+1}^2\mid\mathcal F_j]/Z_j$ where
$Z_j>0$, which holds $\mu$-almost surely. Write
$Y_j=Z_j/(2\sqrt n)$ for the fixed n under consideration.
By Doob's inequality and (3) for any fixed $p>1$,
$$
        \Pr_\mu\{\max_{0\le j\le n\epsilon} Y_j>\eta\}
                                \ll_p\eta^{-p}(\epsilon+1/n)^{p/2}.
                                                                  \tag{4}
$$

On a time interval away from zero fix $s>0$, $t=s+h$
with $0<h\le1$, and write $u=\lfloor ns\rfloor$,
$v=\lfloor nt\rfloor$. Fix $0<c<C$, let
$E=\{c\le Y_u\le C\}$, and put
$$
                  A=\{\max_{u\le j\le v}|Y_j-Y_u|>\eta\}.
$$
Write Q for the law with density $Z_u$ with respect
to H, so that the process from u on is still a martingale
under Q. For any fixed $p>2$ set
$M_p=\mathbb E_Q[1_E|Y_v-Y_u|^p]$. We have
$$
               \Pr_\mu(A\cap E)\ll_{p,c,\eta} M_p .              \tag{5}
$$
Indeed $\Pr_Q(A\cap E)\ll_p\eta^{-p} M_p$ by Doob,
using the martingale of increments times $1_E$.
Changing back to $\mu$ introduces the factor $Y_v/Y_u$
on E for events in $\mathcal F_v$. Bound it by
$1+|Y_v-Y_u|/c$ and apply Hölder with the preceding
inequality. Also
$$
    M_p\le\frac{2C}{c}\mathbb E_\mu |Y_v-Y_u|^p
                   +C^p\Pr_Q(E,\ Y_v<c/2).                       \tag{6}
$$
The first expectation has limit $O_p((\beta h)^{p/2})$
by (2) and the ordinary Brownian increment moment.
For the last term one needs to account also for
$Y_v=0$ under Q. Use
$$
       \Pr_Q(E,Y_v<c/2)
           =\Pr_\mu(E)-
               \mathbb E_\mu[1_E1_{Y_v\ge c/2}Y_u/Y_v] .
$$
The ratio on this restricted event is bounded.
By (2), conditioning on the starting limiting
radius $x\in[c,C]$, the limiting difference uses
$$
        1-\int_{c/2}^{\infty}p_{\beta h}(x,y)\,dy
                 \ll \exp(-c^2/(C_0\beta h))
$$
for an absolute $C_0$, directly from BESSEL (6).
Indeed the factor $x/y$ cancels the size bias.
All cut boundaries have zero limiting probability.
Thus the upper limit in (5) is at most
$$
          O_{p,c,C,\eta,\beta}
                \big(h^{p/2}+\exp(-c^2/(C_0\beta h))\big).        \tag{7}
$$

On any fixed compact time interval away from zero
use a deterministic mesh of order $1/h$ subintervals
of length at most h. First take n to infinity for
that mesh. By (2) the limiting probability of any
mesh-point failure of $c\le Y\le C$ is at most the
probability that the limiting path leaves $[c,C]$
on the time interval, up to boundary conventions.
This can be made arbitrarily small by taking c small
and C large, uniformly in the mesh, since a
three-dimensional Brownian path avoids zero on
that interval almost surely. For example after any
positive date the chance of coming from radius x
to a smaller radius c is at most $c/x$ by stopping
the harmonic function $1/x$. For these fixed c,C
sum (7) and let h decrease to zero. This controls
all displacements from the left mesh points, including
immediately before and after a mesh boundary.
Together with (4) this proves tightness with continuous
limits and vanishing maximal jump. Consequently (2)
holds as a process limit. Any fixed finite collection
of these processes is jointly tight, with joint law
fixed by (2). In particular the suprema on compact
times of the absolute differences between versions
with the same parameters $m_j,k_j$ and different
fixed shifts or offsets tend to zero in probability.

## 3. Recovering arbitrary real intervals

We explain why the nested partitions control one-sided
boxes uniformly over a macroscopic range of scales.
At exact real observation (1) follows from §2 already.
Otherwise, for each j define a locally finite real
measure $M_{n,j}$ centered at the sample. For a bounded
interval I and a lift $(v,z)$ of $\bar X$ let
$$
 M_{n,j}(I)=\frac{3^{k_j}}{\sqrt n\,\ell_j}
     \sum_{a\in 2\mathbb Z}\Pr\{X'_{\mathbb R}
                   \in v+a+\ell_j I,\quad
                 X'_3\in z+a+3^{k_j}\mathbb Z_3\},                \tag{8}
$$
where $X'$ is an independent unprojected stationary
sample. Here the probability is taken at the fixed
center. If $k_j=\infty$, replace $3^{k_j}$ times
each probability by the corresponding conditional
mass $\lambda_{z+a}(v+a+\ell_j I)$ of BOXES §1.
Use both interpretations on bounded Borel sets.
For example for a dyadic cell containing the center
and having width $2^b\ell_j$ the mass in (8) on that
rescaled interval is $2^b$ times its value $Y_j$ in §2.

Fix $0<s_0<S$. With $Y_j$ from shift zero and b zero,
for each compact interval J of the real line,
$$
 \boxed{\displaystyle
       \sup_{s_0 n\le j\le Sn}\ \sup_{I\subset J}
              |M_{n,j}(I)-Y_j |I||\ \xrightarrow{\Pr}\ 0 ,}       \tag{9}
$$
using all subintervals, with any endpoint conventions.
In this section $\ell_j>0$ throughout. A nondecreasing
sequence of m's that reaches infinity has only finitely
many other observations and is handled directly by §2.

Here is the deterministic argument behind (9).
Take all fixed integer b and the countable set of
shifts $\alpha=2r/d$ with d positive odd and
$0\le r<d$. For every d,b and sufficiently large j,
the d cells containing the sample have length
$L=2^b$ after rescaling and the relative positions of
the sample in them are equally spaced with spacing
$1/d$. This follows by reducing $2r/(d\,2^b\ell_j)$
modulo one. All their rescaled masses differ from
$L Y_j$ by a quantity tending to zero uniformly over
the indicated dates in probability, by §2 at fixed d,b.

If (9) failed, by tightness of $\sup_j Y_j$ on
this time interval we could select a subsequence
of samples and dates with error bounded below, with
$Y_j$ converging to some finite A, and with the cell
conclusions just obtained for every fixed d,b.
Indeed require finitely many such conclusions with
vanishing tolerances on successive sufficiently
large n, while the probability of failure stays
bounded below. The resulting measures have uniformly
bounded mass on each compact, by taking L large and
a cell with the center in its middle half.
Pass to a vaguely convergent subsequence with limit M.
By using the cells for large odd d to sandwich each
endpoint position up to $O(L/d)$ in location, we get
$$
                 M((-p,L-p))=LA\qquad(0<p<L)                    \tag{10}
$$
for every dyadic length L at each p with endpoints
of zero M-mass. More explicitly, an available cell
within $L/d$ of these endpoints contains the open
interval shortened by $2L/d$ at each end and is
contained in the closed interval enlarged by $2L/d$.
Use the two vague convergence inequalities and
then let d grow.

We record why (10) forces $M=A\,dx$ on the whole
line. It holds for almost every p, since there are
only countably many atoms. Its distributional
derivative in p says that $M$ on $(-L,0)$ translated
by L equals $M$ on $(0,L)$. This also follows by
subtracting (10) at any two continuity positions.
There is no atom at zero by shrinking L about it.
Taking the limits $p\to0+$ and $p\to L-$ gives
$$
                     M((0,L))=M((-L,0))=LA .
$$
The translation relation at $2L$ now gives
$M((L,2L))=LA$ and hence no atom at L, and likewise
at $-L$. Starting with these two cells adjacent to
zero, the relations at $2L,4L,\ldots$ copy their
masses to every translated L-cell of the dyadic
grid, with all grid endpoints atomless. Let L shrink
to zero to get the assertion. Thus on each compact
interval the subsequence converges uniformly on
subintervals, by a finite grid and absence of atoms.
This contradicts the chosen error, proving (9).

The intervals of lengths $\delta_j/\ell_j\in(1/2,1]$
on the two sides now give (1) away from zero.
For times tending to zero, either one-sided interval
is contained in a cell of length $2\ell_j$ for at
least one of the three shifts $0,2/3,4/3$. Its normalized
density is at most four times that cell's observation,
by the ratio of lengths. Apply (4) to the three
partitions. This completes the functional convergence.

## 4. A fixed number of additional trits

If $k_j<\infty$ throughout, fix a nonnegative integer K.
In (8) one may restrict the ternary ball to
$$
              z+a+3^{k_j}(e+3^K\mathbb Z_3),
                             \qquad 0\le e<3^K ,
$$
multiplying the result by $3^K$. Then (9) continues
to hold, simultaneously in these e. For a cell
observation in §§1–2 this corresponds to using
**any child** at depth $k_j+K$, with the usual
normalization. With exact real observation the same
conclusion about children holds for the densities
of §2 themselves.

To verify this, fix the real partition and let
$Y_j'$ use $k_j+K$ trits at the same real resolution.
The supremum of $|Y_j'-Y_j|$ tends to zero in
probability on compact times by §2 and (2).
Given $\mathcal F_j$, the $3^K$ possible child values
have ordinary average $Y_j$. Under $\mu$ their
conditional sampling probabilities are proportional
to these values. If any differs from $Y_j$ by more
than $\eta$ and $K>0$, some child exceeds $Y_j$
by at least $\eta/(3^K-1)$, and its conditional
sampling probability is at least $3^{-K}$.
The event of such a deviation in the family of
children is $\mathcal F_j$-measurable. Stop at
the first such j in the time range. By conditioning
at that first date, the probability of a deviation
somewhere in the family is bounded by $3^K$ times
the probability of an observed upward deviation
of at least $\eta/(3^K-1)$ somewhere. This tends
to zero. Thus the conclusions for the real cells
used in §3 hold for every indicated child as well.
Changing lifts in (8) translates the parent and
the center together, so it preserves the relative
child labels. Repeating the deterministic argument
of §3 proves the claim.

In particular the result concerns the local geometry
at a **random stationary point**. It does not assert
these laws at a specified integer or any other
prescribed ternary address.
