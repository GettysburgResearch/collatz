# Independent checks on the short ternary orbits

**Explore · SOURCE-QUALIFIED.** I reconstructed the following
claims at the same tree in PR 267. The local mirror used was
`73ea8d1c260cc7d409c512f8d931efd6d579fa45`, matching
[published head](https://github.com/GettysburgResearch/collatz/tree/1f317651cdb524fe45582973128f675f61835286/research/gln-collatz-20261229/cutoff/). The common
path prefix is `research/gln-collatz-20261229/cutoff/`.

| File | Claim checked | Assessment on the stated inputs |
|---|---|---|
| [Lifts.md](../cutoff/Lifts.md) | L1, L2, L5–L6 | Arguments check out |
| [Uniform.md](../cutoff/Uniform.md) | U1–U3 | Arguments check out |
| [PowerGrid.md](../cutoff/PowerGrid.md) | G1–G3 | Arguments check out, ineffective separation |
| [PowerClock.md](../cutoff/PowerClock.md) | C1, last conditional date | Arguments check out, see the centered residual detail below |
| [Powers.md](../cutoff/Powers.md) | P1–P3 | Arguments check out for fixed positive exponent |

The assessments are for the written implications at these
files, accepting the indicated predecessor results. In
particular they assume the pair estimate of
[PR 248, Pair (2), (P)][pair], the classical finite-place
Subspace Theorem and the inputs to [Rotation §2](../cutoff/Rotation.md)
and [PR 239, Rational][rational]. The independence argument
was checked against [PR 230, Flow §§1, 3–4][flow] separately.
These are no formal verification and no conclusion on the
ordinary conjecture.

## 1. A count over one interval of exponents

Use the shortcut $T(x)=(3^e x+e)/2$ on rationals of odd
denominator, $e=x\bmod2$. The landing at depth d strips
initial twos, executes d odd departures and ends at the
next odd value. For an input $p/3^d$ with p a unit modulo
$3^d$, this is an odd integer. In both arguments p runs
through a segment of $2^s a\bmod3^d$ using positive
representatives. Write $Q=3^d$.

For Lifts (L6), reducing a fixed additive frequency to
conductor q leaves the exponential sampled around the unit
group modulo q. Fourier transformation on that group gives
a twisted Gauss sum. Its bound $\sqrt q$ follows since
the additive transform of a multiplicative character extended
by zero has constant modulus on units and squared norm
$q\varphi(q)$. After removing the constant in s, incomplete
summation loses $O(\log q)$ via the normalized one-norm
of a segment transform, after removing complete periods.
A further $O(\log Q)$ handles the additive interval
indicator, with the mean restored by uniform units.
For the binary class of the representative use the identity
$$
      p_s=2^r p_{s-r}-Q\lfloor2^r p_{s-r}/Q\rfloor .
$$
It is an interval test on the earlier residue. Summing the
errors over $2^r$ classes gives decay under (L5). The
lower trit marginal has error $O(3^{d-h}/H)$ by period
counting, so the chosen h in Lifts works. In particular
no product assumption on these two marginals is needed.

## 2. The conditional replacement in PowerGrid

For (G2), conditional on $m'$ low trits, refine the exponent
classes to period $\varphi(3^M)$. With $q\ge m'+\kappa d$
and $\beta=m'/d+o(1)$, the interval for $M/d$ in §2 has
positive length because $\beta<\delta/3$. Away from the
finitely many possible integer ratios, the remainder
$e=q-jM$ and $M-e$ are both bounded below by a fixed
multiple of d. The factor $2^{\varphi(3^M)}-1$ has
valuation M exactly by cubing. Thus all terms of degree
above j vanish modulo $3^q$ and the last difference of
the phase has exact denominator $3^e$. Incomplete averages
within a class have length at least a constant times
$3^{\delta d-M}$.

For clarity, the repeated averaging bound for a polynomial
phase F and $L=3^e$ has the form
$$
  |\mathbb E_{u<N} \exp(2\pi i F(u))|^{2^{j-1}}
    \le \mathbb E_{\mathbf h}
          |\mathbb E_{u<N}
             \exp(2\pi i\Delta_{h_1}\cdots\Delta_{h_{j-1}}F(u))|
                     +O_j(L/N),
$$
where differences use additive shifts and each h is a
difference of two independent uniform draws modulo L
represented by their ordinary difference. Cauchy–Schwarz
after averaging shifts gives the first step and Jensen
iterates it. The final linear part has nonintegral slope
except if the lag product is zero modulo L. The latter
probability is at most
$(j-1)3^{-\lceil e/(j-1)\rceil}$ for $j\ge2$.
On all other products geometric summation costs
$O(L/N)$. The $j=1$ case is direct. All powers taken
are bounded in terms of the fixed parameters, giving the
exponential saving claimed.

For (G3), restrict to the nonzero support after taking
a subsequence. With
$Y_i=b_i2^{N-n_{v_i}}3^{g_i}$ the product over the three
places of the coordinate forms is at most
$\prod |b_i|$. Replacing a coordinate by the sum at 3
has cost at most $3^{-2\kappa d}$ under a violation
of (G3), by $g_i\le t_*d/2+o(d)$ and the small frequency
ranges. The total multiplier $\prod |b_i|$ is at most
$3^{\kappa d/4+o(d)}$. The replacement keeps the forms
independent. Dividing out a common divisor cannot increase
this product and the height is at most exponential in d,
so the coordinate Subspace Theorem applies. The alternative
of a fixed proper subspace is impossible by the separated
2-orders, since fixed rational coefficients change them
by bounded amounts. This also handles a zero sum.
The proof would require new justification for increasing
numbers of intervals or intervals with no fixed lower bound
on their gaps.

The endpoint variable $\theta_i$ in §1 has
$2^{\ell_i}\theta_i=R_i+k_i$ with integral
$k_i\in[0,2^{\ell_i})$. In binary residues $R_i=-k_i$
at that precision because $\theta_i$ has odd denominator.
Adding the floor coordinate subdivides each such real
cell into $3^{B_i}$ equal cells. The smoothing threshold
$2^{-\ell_i}3^{-\xi d/2}$ is above the kernel width and
below the cell size by an exponential factor. Comparing to
the smoothed law therefore costs $o(1)$ in TV, even after
accounting for boundary crossings. This gives (G1).

## 3. Merger and order, including synthetic fair bits

At any fixed grade the residuals of distinct affine arms
in Lifts are separated by at least one. Their difference
at equal grade is the difference of two integral intercepts
in the unread variable, unchanged by choosing any common
center. The conditional drift bound for the sum of
$1+\sqrt{|B|}$ over labels uses a multiplier strictly
less than one for large $|B|$, plus bounded cost per possible
grade for the other labels. At the burn date with expected
cost $O(b+1)$, sort by grade. For neighboring residuals
$B_0,B_1$ and grade gap g, the offset for [Pair (2)][pair]
is $B_1-3^g B_0$. It is integral, and its square-root cost
after normalization by $3^g$ is at most
$\sqrt{|B_0|}+\sqrt{|B_1|}$. The grade gaps telescope.
Thus (L2) bounds the expected number of surviving labels
minus one as well as the failure probability. On the shorter
binary test in Lifts §3 this gives common clocks after
the burn when $h>2w$. The bound when $h\le2w$ follows
by a binomial tail on each of the polynomially many arms.
Registering each of the subsequent i-step grades before
the final application of (L2) is essential. All those grades
remain below m when the common label is reached. This proves
the landing comparison without requiring independence.

In PowerClock §2 one can work entirely with the centered
residuals under the synthetic law of fair low bits and
independent floors. This avoids assigning a particular
real lift to those bits. Conditional on the large floor,
put $\theta=3^{-E}\lfloor3^E R_0\rfloor$. Each starting
residual in the coordinate $X-\theta$ is
$3^i\theta-\lfloor3^i R_0\rfloor+c$, of magnitude at most
$1+d^B$. Since every smaller floor is known from the large
one, these are constants before the bits are drawn. They
obey the same affine recurrence used in §1, so Markov and
a union bound give a polynomial bound through the full
family and time interval with probability $1-o(1)$.
At a tie their difference is exactly the observed integer
needed for [Pair (P)][pair]. This is also a direct way to
justify the use of the state bound in §2 in the comparison
model. The true states use the real envelope of §1.

After $O_B(\log d)$ steps the expected aggregate cost is
$O_K(\sqrt d)$ by the contraction and the grade span.
At burn $\lfloor d/\log^2d\rfloor$ the neighbor argument
gives $O_K(\log d)$ expected labels. All initial grade
gaps above a fixed positive multiple of $\sqrt d$ still
have the same sign at burn, with high probability by the
binomial bound. Conditional on each first subsequent tie,
unless there are fewer than $\lceil d^{1/3}\rceil$ steps
left, (P) bounds nonmerger in that duration by
$O(d^{-1/6}\sqrt{\log d})$ when the observed offset is
polynomially bounded. Summing over at most $(\log d)^4$
pairs costs $o(1)$, with the high-label and large-offset
events discarded separately. This yields the approximate
order on the required scale. Conditioning on future success
of the bound at a tie would not justify the pair estimate.

## 4. Passage to the clock and to individual segments

The prospective map at any fixed input has the normal
marginal indicated by (G1) and the parity bijection. The
order estimates pass to any finite list of inputs, then
to rationals by subselection. A monotone limit extended
by right limits has almost surely zero jump at each fixed
input, by the expected gap identity. Trimming short
interval ends only requires the fair marginal tape of the
original arm and the simultaneous bracket estimates on
the remaining interval. The centered grade at the trimmed
start differs by $O_{\Pr}(\sqrt{\text{removed duration}})$.
The state has the correct fractional part at the new
grade, which remains below d in the selected range, and
a polynomial integer part. Brackets of width $4\eta$
cost mean gap $4\eta$ in the limit. This proves passage
to touching intervals. At a rational subdivision the same
argument gives composition, since the incoming limiting
grade is independent of the next map by small-total-duration
independence. Deterministic real inputs can be included
by the same squeezing.

The low-degree proof of [Flow §1][flow] uses actual product
laws **within** each short interval before extending
independence between intervals. In m equal subintervals
the mean square change from resampling one is
$O(m^{-1/2})$ for each bounded Lipschitz test of fixed
evaluations. This follows from variance for that submap and
preservation of expected absolute gaps for the subsequent
ones. Thus the orthogonal projection above degree $m^{3/4}$
has squared norm $O(m^{-1/4})$. Products of the retained
terms and their squared norms use only $O(m^{3/4})$
subintervals per monomial. Those factor exactly in the
limit by small-total-duration independence. Cauchy–Schwarz
then handles the errors one factor at a time. This avoids
any assertion about independence of the long binary tapes.
Composing through a fixed partition gives the stated
Brownian finite-dimensional laws, including moving dates
with distinct fixed limiting fractions.

The last conditional date is handled correctly using the
unconditional two-time law to pay the error after averaging
over the lower units. At the earlier date the conditional
claim is uniform by the arbitrary conditioning sequence
in (G1). The difference of two normalized counts has
limiting variance $\xi/4$, so the sign-test error tends
to zero after sending the time difference and then the
threshold tolerance to zero. The event $t\le N$ uses
$Q_{N+1}\ge h+1$. Thus the time normalization in (P3)
has variance $2(1-\alpha)$. The unconditional law extends
strictly past the needed date and supplies the real bound.

Finally the bin-dependent merger error in Powers is charged
using (P3) separately for each fixed time bin before taking
the smaller-bin limit. That gives one factor of the
bin probability, which sums to one. Merely using a union
bound on the exceptional residues would lose the result.
For the density weights, Rotation §2 gives the telescoping
term with bounded potential. Its sum against the labels is
bounded by a constant times one plus their total number
of changes. These changes have proportion $o(1)$ by
the neighboring-offset comparison. In Uniform §2 the
clock before landing costs $O(d^2)$ for bounded polynomial
offsets, and fixed label truncation lets one apply the
interval result at the varying deadlines. The earlier
arguments with $J-b-o(J)$ still have $d=O(\log J)$
under (P2). This yields the claimed accumulation sets.
None of this forces the needed absolute lower bound on
the normalized density sum.

## 5. Replays

I reran [check_lifts.py](../cutoff/check_lifts.py) and
[check_power.py](../cutoff/check_power.py) with Python and
bytecode generation disabled. The first printed 810, 810 and
7,290 registrations and maximum distances $35/162$, $89/1458$
and $166/6561$ at the specified finite depths. The second
printed 7,639 grid points, 68,751 affine updates and 75 phase
rows with final differences. These are bounded arithmetic
checks. The asymptotics are separate written arguments.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RATIONAL.md
