# The overlap profile of two moving correction sets

**Explore · PROPOSED, source-qualified written proof.** Use the
positive integer shortcut $T(2x)=x,T(2x+1)=3x+2$. Take fixed
positive odd targets b,c prime to three. Use the notation
of [Mutual](Mutual.md), in particular
$\gamma=\log_2 3,\ \mu=1-\gamma/2$ and
$$
       z_b(x)=\log_2 x+\gamma q_b(x)-\ell_b(x),
       \qquad K_b=\overline{\{z_b(x):x\to b\}} .
$$
Here $\ell_b$ counts steps until the first visit, $q_b$ the
odd departures up to that time. Include time zero, actual
starts of every size, and exceptional paths. Use $\lambda_b$
for the unnormalized natural limiting measure of $z_b$ on
visits, and $V_r(K)$ for an open r-neighborhood.

Let $\Delta$ be the finite set of possible values
$\tau=z_c(x)-z_b(x)$ on visits to both. There are at most two,
each with a unique representation $\tau=a+\gamma h$ for
integers a,h. They are specified by the trajectory from
one target to the other's first visit, with the roles
exchanged if c was visited first. For $\tau\in\Delta$ use
the limiting measure $\omega_\tau$ of $z_b$ on starts
visiting both with difference $\tau$, as in Mutual (1).
Set
$$
 C_*=\frac{2\mu^{3/2}}{\sqrt\pi},\qquad
 d_n(t)=\left[-\frac{\log_2|t|}{n}\right]_0^1,\qquad
                    F(d)=\frac4\pi\arctan\sqrt d ,
$$
with clipping to $[0,1]$ and $d_n(0)=1$.

**Theorem.** As $n=\log_2(1/r)\to\infty$, uniformly for
**all** real shifts s, in tests against each fixed continuous
function,
$$
 \boxed{\displaystyle
  \sqrt n\ \mathbf1_{V_r(K_b)\,\cap\,(V_r(K_c)-s)}(z)\,dz
      = C_*\sum_{\tau\in\Delta}
                F\big(d_n(s-\tau)\big)\,\omega_\tau+o(1).}         \tag{1}
$$
In particular if the targets do not lie on one trajectory,
the neighborhoods have asymptotically negligible overlap
**even maximized over the translation after seeing both sets**.
For a single target, moving the set by $r^\alpha$ for fixed
$0<\alpha<1$ retains the fraction
$(4/\pi)\arctan\sqrt\alpha$ of its neighborhood length.
For example moving by $\sqrt r$ retains about 78.37 percent.
The assertion concerns the distribution even on such changes
of scale. Ordinary weak convergence of the scaled neighborhood
length would not determine it.

### Dependencies and scope

We use [Content][content], [Maxwell][max], [Coalescence][coal],
[Octave][octave], [Mutual](Mutual.md), [Fans](Fans.md) and
[Resonance](../adversarial/Resonance.md), all with their stated
inputs. Content gives the one-set length, and Maxwell gives the
law of multiplicity at one typical image point. For prior
**fixed** residual changes, see also [Order §1][order],
[Curvature][curve] and [Shifts][shift]. Order already gives
the exact common part for fixed shifts in the indicated group,
and Curvature proves separation of the nonperiodic measures
at all other fixed dilations. Our issue here is uniformity
and the profile for varying shifts at the resolution being
tested. We make no priority claim.

## 1. Integer multiplicities and two reductions

Put $m=\lceil n+n^{1/4}\rceil$ and take v uniform on $[0,1)$.
Let $x=x(v)=\lfloor2^{m+v}\rfloor$. On a visit to b use
$$
               Z_b(v)=m+v+\gamma q_b(x)-\ell_b(x).
$$
Write $D_b$ for the density of this image of Lebesgue measure
restricted to visits, counting preimages by translation on
each integer cell. Write $E_b$ for the image, up to null
sets. Use the same conventions at c. Since
$|Z_b(v)-z_b(x)|=O(2^{-m})$, $E_b\subset V_r(K_b)$
eventually. The following facts will be used repeatedly.

1. $\sqrt m\,|V_r(K_b)\setminus E_b|\to0$. Indeed [Content (1),(3)][content]
   give the same equivalent for both lengths.
2. Apart from arbitrarily small **scaled length** of $E_b$,
   $D_b\ge\delta\sqrt m$ for sufficiently small fixed
   $\delta>0$. Indeed under the measure $D_b\,dz$ the
   variable $\sqrt m/D_b$ has bounded second moment by
   [Octave (1)][octave] and Content (2). In the opposite
   tail, the mass of $D_b\,dz$ where $D_b>B\sqrt m$
   becomes small with B by [Maxwell (6)][max].
3. Restrict preimages to
   $|q_b(x)-m/(2\mu)|\le A\sqrt m$. The omitted
   $D_b\,dz$ mass becomes arbitrarily small as A grows by
   [Coalescence (7)][coal]. In particular except on small
   scaled length of $E_b$ its number of remaining preimages
   is still at least $\delta\sqrt m/2$, by point 2 and the
   omitted mass bound.

All these inputs apply also at c. Only
$m/n\to1$ and $m-n\to\infty$ matter.

We may thus use $E_b\cap(E_c-s)$ on the left of (1).
The supports lie in fixed compact sets by simple-path
reciprocal packing. We restrict s to a bounded interval
since both sides vanish in the limit outside a sufficiently
large one.

If the scaled length stays positive along a subsequence,
then some $k_0=O(\sqrt m)$ supplies a probability bounded
away from zero in the following test:
$$
 \begin{gathered}
    v'=\{v+s+\gamma k_0\},\quad j_0=\lfloor v+s+\gamma k_0\rfloor,
            \quad y=x(v'),\\
     x\to b,\quad y\to c,\quad
       q_b(x)-q_c(y)=k_0,\qquad \ell_b(x)-\ell_c(y)=j_0 .          \tag{2}
 \end{gathered}
$$
In fact at $Z_b(v)+s$ each preimage at c is of this
form for exactly one $k_0$. Restricting both counts
to the central windows of point 3 leaves $\gg\sqrt m$
preimages on each side on length $\gg1/\sqrt m$.
Integrate the product of these central counts and
sum the probabilities over the $O(\sqrt m)$ possible
differences. This proves the assertion.

By Resonance §§1–4, after further extraction we must have
$$
        s=a+\gamma h+\epsilon_m,\qquad
         a,h\in\mathbb Z,\quad |h|=O(\sqrt m),\quad
              |\epsilon_m|\le 2^{-\delta' m}                     \tag{3}
$$
with some $\delta'>0$. Indeed the launch slope is
$2^{s-j_0}3^{k_0}$ up to bounded rounding. Pass to
a choice of $j_0$ giving positive probability, among
at most two, and bound by the test on the full octave,
summing over a bounded list of integer rounding offsets.
The x law is dominated by a constant times uniform.
If (3) is unavailable on any subsequence, the slope
admits no approximation (3) of Resonance, since taking
logs and subtracting $\gamma k_0-j_0$ would give (3)
here, decreasing the exponent slightly.
Its case of
independent precritical grades then contradicts (2)
by exactly the marginal clock comparison in Mutual §3,
including (5) there. The centered difference divided by
$\sqrt m$ has a diffuse normal comparison with vanishing
error as the precritical fraction tends to one on the
hits under consideration. The comparison only uses that
$v'$ is uniform for this fixed $k_0$ at each m.

Pass to limits of $d_m(\epsilon_m)\to d>0$ and
$h/\sqrt m$ and use [Fans](Fans.md). The arm y now has
$$
        k=k_0+h,\qquad j=j_0-a,
$$
so on (2) its effective first-visit grade at c exceeds
the origin's at b by h. A nonzero limit of $h/\sqrt m$
is impossible by Fans §1. With zero limit, (2) requires
a counted meeting before visiting $[1,R]$ except with
vanishing probability, for any fixed $R\ge\max(b,c)$.
Use further subsequences for $k/\sqrt m$ if necessary.
Then x itself visits c, and
$$
  q_c(x)=k+q_c(y),\qquad \ell_c(x)=j+\ell_c(y).
$$
Hence $z_c(x)-z_b(x)=\gamma h+a$. This proves that the
main term of (3) must belong to the **fixed** finite set
$\Delta$. By uniqueness of the representation we may
now take fixed a,h with $\tau=a+\gamma h\in\Delta$.

It therefore suffices to prove (1) on all sequences (3)
with those fixed parameters and $d_m(\epsilon_m)\to d>0$.
Indeed any nonvanishing right side requires such a
subsequence too, and for any other fixed displacement
the clipped exponent then tends to zero.

## 2. The law as seen by an input at b

In the limiting system of Fans §1 let each list start
from **every** point of the real line. It suffices to
sample consistent coalescing laws on the rationals, with
the same second-stage random map after the change at
$1-d$. Use nondecreasing right limits. Each deterministic
input is a continuity point almost surely by the mean
distance identity. The terminal maps $H_1,H_2$ so obtained
have the finite-dimensional laws of Fans. For the common
second stage, independence of its map from the first
stage allows evaluation at the random inputs. Put
$$
         L_i=\big|\{u\in\mathbb R:H_i(u)=H_1(0)\}\big| .
$$
Each map separately is an ordinary time-one coalescing
map. In particular its value at zero has an interval
of preimages of positive length almost surely, by the
meeting probability tending to one from each side.
All these lengths are finite almost surely, by Gaussian
marginals and monotonicity. $L_2$ can vanish.

Write $M_b(z)=D_b(z)/\sqrt m$, $M_c(z)=D_c(z+s)/\sqrt m$.
Our claim is the following weak limit of finite measures:
$$
 \begin{split}
  (z,M_b(z),M_c(z))_* (D_b(z)\,dz)\ \longrightarrow\
      &\omega_\tau\otimes\mathcal L(L_1,L_2)\\
      &+(\lambda_b-\omega_\tau)\otimes\mathcal L(L_1,0).
 \end{split}                                                       \tag{4}
$$
For fixed A first restrict the counts used in $M_b(Z_b(v))$
and $M_c(Z_b(v))$ to partners of indices $|k|\le A\sqrt m$,
as in (1) of Fans with $\epsilon=0,\epsilon_m$ respectively.
In list one the test is a b visit with
$k+q_b(y)=q_b(x)$ and $j+\ell_b(y)=\ell_b(x)$.
In list two it is a c visit with
$$
       k+q_c(y)=q_b(x)+h,\qquad
        j+\ell_c(y)=\ell_b(x)-a .                                 \tag{5}
$$

These identities are exactly the preimage tests, by (2).
By Fans the first is equivalent up to probability $o(1)$
on origin hits to counted meeting with the origin above
the cutoff. The second is equivalent up to $o(1)$ on those
hits to that meeting **and** membership of x in the set
contributing to $\omega_\tau$. Necessity follows from
the end of §1. For sufficiency, the common continuation
and that membership give (5). These equivalences hold
for any finite list of partners with converging scaled
indices, including coincident limiting positions.

For a continuous test of $Z_b(v)$ we may use finite
invariant marks in Fans. Here are the details. Increase
R above the targets and use the first visit to $[1,R]$.
On origin hits this visit occurs, say at w. The initial
log cost is bounded uniformly by $O(R^{-\eta})$ for some
absolute $\eta>0$ by [simple-path packing][pack] on
distinct sites above R. Thus $z_b(w)$ approximates
$Z_b(v)$ uniformly on hits up to this error and
$O(2^{-m})$. Both the origin hit and the condition
defining $\omega_\tau$ are fixed by w, since the clocks
have a common initial segment. These first-entrance labels
are invariant above R and have natural probabilities:
for example on a nonempty entrance class with first
entrance w apply [Gauge §1][gauge] to the time and
grade up to that visit, taking the circle-valued
$\Gamma$ used in Mutual §1. A no-entrance class, if
needed, follows by subtraction. We may therefore use the
joint finite mark on the origin in Fans, and let R grow
after taking limits. This argument uses events of actual
counted meeting above each fixed R and gives the same
limit as R grows.

Expand any fixed mixed moment of the truncated counts
against the continuous test. Summing the finite-list
limits as Riemann integrals gives (4) with the two lengths
restricted to $[-A,A]$. To justify the summation take
independent integration variables on that interval and
round each after multiplication by $\sqrt m$ to an integer.
The finite-list limit applies pointwise, and bounded
convergence suffices, with the end bins negligible.
The resulting integrals give precisely the moments of
the lengths by Fubini. This proves the truncated assertion
as the counts divided by $\sqrt m$ are uniformly bounded
for fixed A.

To remove the truncation discard from the sampled
$D_b\,dz$ mass the noncentral b inputs, and locations
with $M_b>B$. For a central window $A\sqrt m/3$ at the
origin, all missing partners must themselves be outside
their central windows of that width, for large m by (5)
and its same-target version. On $M_b\le B$ the mean
missing count divided by $\sqrt m$, under $D_b\,dz$, is
therefore at most B times the sum of the omitted central-tail
masses from §1. First take B large, then A large. This
proves (4) by tight truncation and monotone convergence
of the limiting lengths.

Against a bounded continuous test $\psi$ the scaled
intersection integral is
$$
  \sqrt{n/m}\int \psi(z) M_b(z)^{-1}
                             \mathbf1_{M_c(z)>0}\,D_b(z)\,dz
$$
up to $o(1)$, with the integrand set to zero off $E_b$.
Cut off the reciprocal by §1 point 2. Also replace the
indicator by a continuous ramp equal to zero at zero
and one from $\delta$ onwards. Its error is bounded by
the **scaled length** where $0<M_c<\delta$, small by the
same point at c, before taking the limit. Thus (4) gives
the answer
$$
   \int\psi\,d\omega_\tau\cdot
              \mathbb E\left[L_1^{-1}\mathbf1_{L_2>0}\right].       \tag{6}
$$

## 3. Counting common final positions

Each coalescing map of positive duration has locally finite
image. Indeed on a bounded source interval take nested fine
grids. The expected number of distinct outputs is bounded by
one plus the sum of adjacent nonmeeting probabilities, which
are $O(\text{spacing})$ by reflection. The same conclusion
applies on the countable dense set, by refining to include
any finite list there. Right limits preserve local finiteness
and each value has a positive-length preimage. The tails go
to the corresponding infinities by monotonicity and Gaussian
marginals. This proves local finiteness on bounded target
intervals too.

Write $\mathcal P_i$ for the image points of $H_i$. Joint
translation invariance gives
$$
 \mathbb E[L_1^{-1}\mathbf1_{L_2>0}]
          =\mathbb E\#(\mathcal P_1\cap\mathcal P_2\cap[0,1)).
                                                                    \tag{7}
$$
Indeed transport unit mass from each common final position
uniformly to its interval of preimages in system one.
Integrate the expected received density on $[0,1)$ using
stationarity. Expected mass received equals expected mass
sent, by summing over the unit intervals with integer
endpoints and shifting each term. These quantities are
finite since the same bound with all of $\mathcal P_1$
uses the finite reciprocal mean of the ordinary preimage
length. For clarity, the left and right lengths at zero
have joint survival function
$\operatorname{erfc}((l+r)/(2\sigma))$ for $l,r\ge0$,
by reflection for the two outer motions. Their sum has
the Maxwell density of [Maxwell (1)][max], so
$\mathbb E L_1^{-1}=1/(\sigma\sqrt\pi)=C_*$.

The intensity in (7) equals the limit, as $t\downarrow0$,
of
$$
 \frac1t\Pr\{\mathcal P_1\cap(0,t)\ne\varnothing,\
                   \mathcal P_2\cap(0,t)\ne\varnothing\}.          \tag{8}
$$

In fact the stationary simple union has finite intensity.
Points with a distinct neighbor within t have intensity
tending to zero by dominated convergence on $[0,1)$.
Only those points can contribute a discrepancy in (8).

Run the two boundaries $0,t$ backwards through the shared
map of duration d using its generalized inverse. By
[Spectral §2](Spectral.md) the reverse pair is also a
coalescing pair. Thus the positive part of the law of its
spacing G is the killed Brownian kernel
$$
 \frac{\exp(-(g-t)^2/(4\sigma^2d))-
       \exp(-(g+t)^2/(4\sigma^2d))}
      {2\sigma\sqrt{\pi d}}\,dg\qquad(g>0).                       \tag{9}
$$
Each independent earlier map, of duration $1-d$, hits this
interval with conditional probability
$\operatorname{erf}(G/(2\sigma\sqrt{1-d}))$ when $0<d<1$,
again by reversing its endpoints and using reflection.
A spacing zero contributes nothing. Endpoint conventions
do not matter, by independence, stationarity and finite
intensity. For $d=1$ a positive gap suffices.

Divide (9) by t and take the limit. With
$u=g/(2\sigma\sqrt d)$ the limit is
$(C_*/\sqrt d)\,2u e^{-u^2}\,du$, with domination by
an integrable Gaussian times a linear factor at fixed d.
Consequently for $0<d<1$ and $a'=\sqrt{d/(1-d)}$ the
answer to (8) is
$$
 \frac{C_*}{\sqrt d}\int_0^\infty
              2u e^{-u^2}\operatorname{erf}(a'u)^2du
          = C_*\,\frac4\pi\arctan\sqrt d .                       \tag{10}
$$

Indeed integrate by parts once and use
$\int_0^\infty e^{-v^2}\operatorname{erf}(cv)dv
=\arctan(c)/\sqrt\pi$ by differentiation in c.
At $d=1$ the value is $C_*$ directly. Combining (6)–(10)
proves (1). The argument identifies a moving-scale law
without ruling out any individual orbit.

## Finite checks

Run `python -B check_shape.py` here. Exact rational interval
membership gives the same preimages as (5) at all 2,256
tested locations, with 10,157 partners in total including
repeated tests. Simpson quadrature at seven values of d
from 0.0001 to 0.999 agrees with (10) within $10^{-11}$
in double precision. The quadrature is a numerical check
only. The script does not verify the limit arguments.

[content]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/CONTENT.md
[octave]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/OCTAVE.md
[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[curve]: https://github.com/GettysburgResearch/collatz/blob/5da085bc4e16c7541ffc8adb5929cce5f893b2e6/research/ordinary-rigidity-20261212/noether/CURVATURE.md
[shift]: https://github.com/GettysburgResearch/collatz/blob/5da085bc4e16c7541ffc8adb5929cce5f893b2e6/research/ordinary-rigidity-20261212/noether/SHIFTS.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[pack]: https://github.com/GettysburgResearch/collatz/blob/881c9bd995d2e8b003dec79cd2b9c505cad4e30e/research/closure-20261214/coordinator/ENVELOPE.md#elementary-packing
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
