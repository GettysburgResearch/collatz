# Extracting a local translation from joint observations

Technical part of [DITHER](DITHER.md). Here we prove the
selection used there from (8)–(11), with notation
\(d\Gamma_n=dm_n\,dU_X\,dU_Y\,ds/n\), \(0\le s\le Kn\).
We use the residual estimates of [DITHER_SCALE](DITHER_SCALE.md).
Write \(h=e^{-s}\), \(I=[O_X,O_X+h]\), \(J=[O_Y,O_Y+h]\),
and \(\mathcal O=(A,O_X,O_Y,s)\). Endpoints in subdivisions
can be assigned to one side throughout, since dither offsets
have continuous laws. Given \(\mathcal O,P\), the two first
bits (the two half-interval indices) have a law denoted by
\(W_P\) on four letters. Thus \(L_s\) at (9) is the local
Jensen difference for the entropy of \(W_P\) under the
posterior of P.

**Selection.** Suppose (9) holds with \(c>0\). Given
\(\mathcal O\), draw two independent conditional samples of
everything, indexed 1 and 2. There exist \(\eta>0\) and
measurable events \(F_n\) for \(\mathcal O\) of bounded
\(\Gamma_n\)-measure such that
\[
 \liminf_n\Gamma_n\{F_n,\ \|W_{P_1}-W_{P_2}\|_1>\eta\}>0 .   \tag{12}
\]
On \(F_n\), for either sample, either offset has uniformly
vanishing mass in shrinking neighborhoods of any fixed
finite set of points, in the limit as n tends to infinity.

The issue is that total mass \(m_n(1)\) may diverge.
Even a bound on the integral of the conditional variance
does not by itself justify selecting a fixed amount of
ambiguity on sets of bounded measure. The proof below uses
the fact that, given P, the two positions are related by
**translation**. When both single-observation laws are
concentrated on a small interval, the likely translation
is determined to the same accuracy. This also controls
rare outcomes of the bit pair.

## 1. Disagreement in fixed subdivisions

For a single W, let its conditional prior given A be
\(\mu\). At an observation interval \([o,o+H]\) let p
be the law under this prior on a fixed dyadic subdivision,
conditioned on the interval. The average pair disagreement
\(1-\sum p_i^2\) bounds \(1-\max p_i\) from above and is
at most twice that quantity. For \(H=H_0 h\) with
\(H_0\) fixed, the integrated disagreement is bounded
uniformly in n, with a constant depending on the subdivision.
Moreover the part in which the two positions differ by
less than \(\epsilon H\) has limsup \(O(\epsilon)\) as
\(n\to\infty\).

Here is a proof. At fixed prior, intervals are weighted by
\(\mu([o,o+H])\,do/H\). A pair x,y within one interval
therefore has integration factor
\[
             \frac{do}{H\mu([o,o+H])}\,d\mu(x)d\mu(y).
\]
For \(|x-y|\ge cH\) its contribution is bounded by a
constant times the expected squared residual at that scale,
using the two-sample formula. For
\(2^{-k-1}H\le|x-y|<2^{-k}H\) with k sufficiently large
in terms of the subdivision, disagreement puts a subdivision
boundary between x and y, so the allowed o's have total
length \(O(2^{-k}H)\). Every interval of length
\(H'=2^{1-k}H\) containing both x,y lies in the original
interval, since the boundary is internal to the fixed
subdivision. The set of such shorter intervals has left
endpoints of length at least \(H'/2\), and the normalized
squared separation there is bounded below. Comparing the
denominators therefore bounds this contribution by
\(O(2^{-k})\) times the expected squared residual at
width \(H'\). Integrate in A and s. For the shifts of
precision at most \(n/2\) use DITHER_SCALE. For the
remaining shifts use the trivial bounded error and
\(m(B)\le n\), against the geometric tail. This proves
both assertions.

We shall use the parent intervals
\[
        \widehat I=[O_X-3h,O_X+5h],\qquad
        \widehat J=[O_Y-3h,O_Y+5h].
\]
In particular the observations I,J are interior children.
Any integral of a nonnegative function of one such parent,
the path and its actual position is bounded by eight times
its integral at a full uniform parent dither, via the
change of offset \(U\mapsto(3+U)/8\). This also applies
when a function includes an expectation over the conditional
parent prior. The preceding bounds apply to these parents.

For later use we record a consequence of the squared
residual estimates. At the actual signal x, put
\(B_x(r)=[x-r,x+r]\). For any fixed \(0<c_1<c_2\)
and \(b>0\), the event
\[
       \mu(B_x(c_2 h))\ge(1+b)\mu(B_x(c_1 h))                  \tag{13}
\]
has uniformly bounded integrated measure. It does not use
the dither offset. Indeed one side of the annulus has mass
at least \(b\mu(B_x(c_1h))/2\). At a width \(H=c_3h\)
for any fixed \(c_3>2c_2\), take intervals beginning
between x and \(x-\delta h\) toward that side, reversing
the orientation if needed, with \(\delta>0\) sufficiently
small. Their posterior mean differs from x by at least
a constant times h, by balancing the two masses. Thus
the offset-averaged squared residual at width H is bounded
below on (13). This proves the assertion. The same lower
bound works at all dilates of the three radii together.

## 2. Which observation events have bounded measure?

Fix a small dyadic mesh \(\theta\) and partition either
parent into intervals of length \(\theta h\). Write p and q
for the respective vectors of the priors given A in these
partitions, normalized on the respective parents. The
vectors \(p^P,q^P\) additionally give P. In all cases these
are **single**-observation parent probabilities. By (10)
of DITHER,
\[
 \int \Delta_P\,d\Gamma_n=o(1),\qquad
       \Delta_P=D(p^P\Vert p)+D(q^P\Vert q).                   \tag{14}
\]
Fix \(0<\delta<1/100\). Call an observation regular if
each vector p,q has a bin of mass at least \(1-\delta\)
and these two bins, called the dominant bins, lie inside
I and J, respectively.

The nonregular observations have bounded measure and satisfy
the shrinking-offset property in the selection statement.
To see this, consider p. Failure of concentration has bounded
measure by §1 and Markov. For a dominant bin outside I,
the actual sample lies outside that bin under the full
parent dither, so its restricted mass is bounded by §1
as well. For the offset property it suffices to cover
the observations up to a set of arbitrarily small measure
by events of bounded measure independent of the offsets.
When p fails concentration, at each realized x in I, a
conditional parent sample y is in a different bin from x
with probability at least \(\delta\). For an outside dominant
bin the probability is at least \(1-\delta\). The part
where at least half this lower bound occurs at
\(|x-y|<\epsilon h\) has limsup measure \(O_\theta(\epsilon/\delta)\)
by the short-distance bound of §1. Otherwise the prior at
x has the growth (13) with \(c_1=\epsilon/2,c_2=10\) and
some b depending on \(\delta\), since the parent contains
the smaller ball and lies in the larger one. The identical
argument applies to q. This proves the claim by independence
of the original offsets. The events themselves are
\(\mathcal O\)-measurable, so it also proves the claim for
samples drawn conditional on \(\mathcal O\).

For a regular observation let \(I_0,J_0\) be the halves
of I,J containing the dominant bins, respectively. Put
\[
 r_X=1-p(I_0),\qquad r_Y=1-q(J_0),\qquad r=r_X+r_Y .
\]
Here and below an interval in a vector probability means
the sum over its bins. Thus \(r\le2\delta\) and
\(\int r\,d\Gamma_n\le C\) on the regular observations
with an absolute constant independent of \(\theta,\delta\),
by §1 on the subdivision of the parents into **sixteen**
bins.

We need one boundary estimate. Say the regular observation
is near an edge when either dominant bin has distance at
most \(\tau h\) from an endpoint or midpoint of I or J,
using the corresponding interval. For every \(\epsilon>0\)
one can first take \(\delta\) small enough, then
\(\tau>0\) small enough, so that for all dyadic
\(\theta<\tau/10\),
\[
       \limsup_n\int_{\text{regular, near an edge}}
                       r\,d\Gamma_n\le\epsilon .                 \tag{15}
\]
Here are details to make the order of choices explicit.
For a fixed path and s, the offsets giving a dominant X bin
inside I near an edge have length \(O(\tau+\theta)\).
Indeed split the possible left endpoints of the parent
into pieces of length h. Two such endpoints in a piece
have both central intervals I inside both parents. Their
dominant bins must intersect or one parent would give
strictly more absolute prior mass to each of two disjoint
bins than to the other. Thus all these locations are
within \(2\theta h\) of one fixed location per piece,
and requiring proximity to a moving edge gives the length
bound. The argument works also at the full parent dither,
where there are at most nine pieces.
Consequently the cross term \(r_Y\) against this X test
is \(O(\tau+\theta)\) after integration, by independence
of the two offsets given the actual path, and the fixed
sixteen-bin bound.

For the same-variable term \(r_X\), enlarge to the full
parent dither, paying at most a factor eight. There
\(r_X\) can be realized by sampling a point x outside
\(I_0\). A second parent sample y is in the dominant bin
with probability at least \(1-\delta\). If x has distance
less than \(\sigma h\) to that bin, these two samples
are in different sixteenth-bins at distance at most
\((\sigma+\theta)h\). This costs \(O(\sigma+\theta)\)
by §1. Otherwise x differs from the conditional mean by
at least \(\sigma h/2\) for \(8\delta<\sigma/2\).
This contribution is bounded by \(O(\sigma^{-2})\)
times the integral of the squared residual on the offset
sets of length \(O(\tau+\theta)\) just described, which
vanishes as \(\tau\to0\) by DITHER_SCALE. The proof for
Y is the same. Choose \(\sigma\) first, then \(\delta\),
then \(\tau\), proving (15).

## 3. Rare probabilities of the joint refinement

We now work on regular observations. Call the bit pair
for \(I_0,J_0\) the common letter, and the other three
letters rare. Write \(t_P\) for the total rare probability
under \(W_P\). The following elementary estimate will be
used repeatedly. There are fixed constants \(C_1,C_2\)
such that
\[
 t_P>C_1r\quad\Longrightarrow\quad
                 t_P\log(t_P/r)\le C_2\Delta_P .               \tag{16}
\]
Use the zero-probability convention throughout. If \(r=0\)
the pair is common almost surely.

To prove (16), let \(\mu_P\) be the conditional prior law of
X given A,P. Then \(Y=X+V\) exactly, with V fixed under
that conditioning. Given both observations, X has law
\(\mu_P\) restricted to \(K_P=I\cap(J-V)\) and normalized
there. This is because the two uniform observation
likelihoods are constant on their intervals.
When \(p^P(I_0),q^P(J_0)\ge3/4\), put
\(a=\mu_P(\widehat I)\), \(b=\mu_P(\widehat J-V)\).
Both parents contain the union of the two unexpanded
intervals in X coordinates, since \(K_P\) is nonempty.
Therefore
\[
 \mu_P(K_P)\ge 3(a+b)/4-\min(a,b)\ge\max(a,b)/2.
\]
It follows that
\(t_P\le2(1-p^P(I_0)+1-q^P(J_0))\).
Use the binary relative entropy lower bound
\(D(z\Vert u)\ge z\log(z/u)-z\)
on one of these two minority events, of probability
at least \(t_P/4\). If either of the two displayed
three-quarter tests fails, the corresponding minority
probability exceeds \(1/4\) and the same conclusion holds.
This proves (16) for sufficiently large \(C_1\).
The argument in particular gives
\[
       t_P\le C(r+\Delta_P),\qquad
       t_P\log_+(t_P/r)\le C(r+\Delta_P).
\]
Comparing \(W_P\) to the vector with common probability
\(1-r\) and three probabilities \(r/3\) shows that
\[
          L_s\le C r+C\,\mathbb E(\Delta_P\mid\mathcal O).
                                                                  \tag{17}
\]
Indeed the expected relative entropy to any reference
vector bounds the information, and the common letter
costs at most \(-\log(1-r)\).

We give a useful refinement. On any subset S of regular
observations, if
\[
           T_S=\int_S \mathbb E(
              \|W_{P_1}-W_{P_2}\|_1\mid\mathcal O)\,d\Gamma_n ,
\]
then
\[
                    \int_S L_s\,d\Gamma_n
              \le C\delta+C\sqrt{T_S}+o(1).                   \tag{18}
\]
For the common letter use
\(z\log z=z-1+O((1-z)^2)\) on \([0,1]\). Its expected
Jensen difference costs \(O(\int t_P^2)\), bounded by
\(C\delta+o(1)\) by (16), (14) and the integral bound on r.
For a rare letter with probability z use
\(\phi(z)=z\log(z/r)\); the linear adjustment cancels.
Truncate \(z/r\) above at \(C_1\) in \(r\,(z/r)\log(z/r)\).
The excess is nonnegative and bounded by \(C\Delta_P\)
by (16), including for any one rare letter. The truncated
function of z has modulus \(C\sqrt{r|z-z'|}\) by the
one-half Hölder bound for \(u\log u\) on bounded intervals.
Apply it with \(z'=\mathbb E(z\mid\mathcal O)\), use
conditional Jensen and Cauchy–Schwarz and sum. All constants
in (17)–(18) are independent of the fine mesh and tolerances.

## 4. Comparing two likely translations

Consider the regular observations away from the edges
of (15). Call a realization P good at an observation
if both dominant bins have probability at least \(4/5\)
in \(p^P,q^P\). Otherwise \(\Delta_P\) is bounded below
by a fixed positive constant, by Pinsker. By (14) bad
samples can be omitted when estimating \(T_S\), at cost
\(o(1)\).
For good P the two dominant bins intersect after translating
the Y bin by \(-V\), by the same parent mass argument as
in (16). Let v be the difference of their centers in the
original real coordinates. Thus \(|V-v|\le\theta h\).

Define for each bit pair e the following fixed set of X
mesh bins for the given observation. Its bin center must
lie in I and, translated by v, in J, and the two centers
must be in the prescribed halves. Denote the set by
\(B_e\), making any fixed choices at ties, and put
\(B_* =\bigcup_e B_e\).
For good P, the four numerators of the conditional pair
law and their summed denominator, expressed in units of
\(a=\mu_P(\widehat I)\), differ from \(p^P(B_e)\) and
\(p^P(B_*)\), respectively, by at most
\[
       b_P=2 q^P\{\text{Y bins within }4\theta h
                \text{ of an endpoint or midpoint of J}\}.      \tag{19}
\]
Indeed the X test is exact, and a discrepancy in the Y
test requires a point within \(2\theta h\) of one of the
three Y boundaries, inside \(\widehat J\). The parent mass
ratio \(b/a\) is at most two by the bound on
\(\mu_P(K_P)\) in §3.
The integral of (19) on these observations tends to zero
as \(\theta\to0\), for fixed \(\tau\) and sufficiently
small \(\delta\) as explained below.

To see the last assertion, pass to the full parent dither
for Y, dropping the X restrictions. The integral of the
conditional bin probabilities in (19) then equals the
mass of actual observations in the indicated strip with
the prior q satisfying the relevant dominance test. This
uses conditioning on A,P and the parent observation.
A point in that strip has distance at least
\(\tau h/2\) from the dominant bin. One can impose
\(8\delta<\tau/4\) by further decreasing \(\delta\)
**after** (15); that proof was uniform for smaller
\(\delta\). Thus here the normalized absolute residual
for the parent prior q (using its underlying full law)
is bounded below by a constant times \(\tau\).
Use DITHER_SCALE on the strips of offsets of total
length \(O(\theta)\). This proves the assertion.

We detail the comparison of probabilities in the four
fixed events above to avoid an estimate proportional to
the full mass of the observation space. For good P,
the actual denominator is at least \(1/2\) in parent
units. For a rare e, \(p^P(B_e)\le t_P+b_P\).
The event \(B_*^c\) also has
\[
             p^P(B_*^c)\le C(r+\Delta_P)+b_P.
\]
Indeed the actual intersection excludes at most
\(1-p^P(I_0)+(b/a)(1-q^P(J_0))\) in those units,
and either minority probability is bounded by
\(C(r+\Delta_P)\) by the binary entropy bound of §3.
For any such event D in the X mesh, putting
\(z=p^P(D), z'=p(D)\), we have
\[
         |z-z'|\le 2\sqrt{z\Delta_P}+\Delta_P
\]
by the squared Hellinger bound for relative entropy.
By (14), the integral of this difference on the good
samples is \(o(1)\) at fixed tolerances, since
\(\int z=O(1)\) there by the preceding estimates.
For two good samples we may thus compare the three rare
numerators and the denominator by going through the same
p probabilities. Using the lower bound on the actual
denominators, (19) and the omitted bad-sample estimate,
we obtain on this set S of regular observations away
from the edges
\[
                 \lim_{\theta\to0}\limsup_n T_S=0 .
\]
Only dyadic meshes are needed.

If (9) holds with \(c>0\), choose (15) with arbitrarily
small error, shrinking \(\delta\) further as necessary
to control (18) and (19). Then take a fixed sufficiently
small mesh. Equations (14)–(18) show that a positive
integral of \(L_s\) remains on the nonregular observations.
Take these as \(F_n\). They have bounded measure and the
offset property by §2. Uniform continuity of entropy on
four letters and conditional Jensen now give (12).
Indeed if the two samples were arbitrarily close in
measure there, their expected distance and the expected
distance from their conditional mean would vanish there,
forcing the entropy difference to vanish. This proves
the selection.
