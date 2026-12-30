# Additional routes, rejected shortcuts and finite probes

**Explore · PROPOSED where proved, EMPIRICAL where indicated.**
The ordinary shortcut is $T(2x)=x,T(2x+1)=3x+2$.
Write $Q_j$ for the number of odd departures in j steps.
The main results have separate notes in the [index](README.md).
This file keeps useful side calculations and the obstacles
encountered in trying to close the argument.

## 1. A refinement identity before throwing away the even numerators

Let $\mu$ be a T-invariant probability on $\mathbb Z_2$.
With $\mu_l$ its mass function modulo $2^l$, set
$$
              R_l(a)=\sum_{x\bmod2^l}
                   \mu_l(x+3^{-Q_l(x)}a).
$$
Then $R_l$ has mean one, $R_l(0)=1$ and
$$
       R_l(2a)=R_{l-1}(a),\qquad
       R_l(a)+R_l(a+2^{l-1})=R_{l-1}(a)+R_{l-1}(a/3).
$$
All divisions by three are modular. For the first identity
group the two preimages of each $v=Tx\bmod2^{l-1}$.
Under T the shifted input goes to
$v+3^{-Q_{l-1}(v)}a$. Invariance gives the formula.
For the second identity, summing the two lifts of a
first projects the masses to level $l-1$. For each lower
residue of x the two lifts have odd counts differing by
one, with smaller count $Q_{l-1}(x)$.

For odd a this is exactly the exterior array of
[Torsion (8)](../cutoff/Torsion.md) with input $\mu$.
For a fixed word the true residues form one class x,
so its endpoint numerator on input w is
$3^{Q_l(x)}(w-x)\bmod2^l$. The odd array alone can
therefore be completed to the full dyadic array.
The relation averages in the powers-of-three direction.
This operation loses the alternating part on even-length
orbits. An asymptotic flattening after many stages cannot
be inverted by just reversing that averaging. See
[Flattening](Flattening.md) for a positive-entropy class
where even the largest normalized harmonic goes to zero.

## 2. Numerical conditioning and negative ancestors

[probe.py](probe.py) needs Python 3.10+ and no external
packages. Run it with assertions enabled. The calculations
use integers through the final normalization. The values
below are rounded and give finite evidence only.

| Level | $\log_2$ inverse column ratio | Lift difference, bias $.63$ |
|---:|---:|---:|
| 8 | 8.85175 | .026544 |
| 12 | 25.66060 | .015145 |
| 16 | 50.41559 | .009463 |
| 18 | 66.14976 | |
| 20 | | .006364 |

The first column of data applies the operator in
[Inverse (C14)](Inverse.md) to
$\delta_1-\delta_{1+2^{l-1}}$ and divides its sum norm
by two. The program solves each factor with an extra
factor two and checks the forward equation, then removes
all extra powers of two. At level 18 the logarithm is
already within 15 of $l^2/4$. The experiment does not
establish sharp growth or a lower bound on the invariant
subclass.

For the second column make the parity bits independent
with one-probability $.63$. Apply the normalized
$2^{1-l}P_{l-1}\cdots P_1\Omega_*$ and take the sum norm
after subtracting the equal split between the two lifts
of each lower residue. This is one model on the binary
integers. A biased Bernoulli measure cannot be assumed to
describe the empirical limit of an ordinary failure.

There is a sign trap in [Trim (C28)](Trim.md). With $u=119$
the negative ancestors $-1,-2,-8$ of $-1$ have respective
even counts $0,1,3$, all satisfying $u\equiv2x\bmod3^r$.
The three unwrapped integers are $121,41,5$. **Two** are
$2\bmod3$. Thus the positive extremal integer in each
family need not control the sign of a sum testing that
class. Also $-1,-2,-8,-116,-78848$ give nested compatible
congruences at counts $0,1,3,8,18$. Each path can be padded
by odd steps after reaching $-1$. This is why Trim uses
a positive squared norm. A related construction would
keep two independent exterior samples at a **shared** inner
integer and test a collision. Its diagonal part sees that
integer directly but the shared coupling is additional
data. The one-site trit condition in Trim avoids that issue.

## 3. A finite phase estimate by differencing equal outputs

For comparison with [PR 246, Curvature §1][curv] we tried
an elementary first-derivative estimate for a log phase.
Let $t=\lfloor.35\log_2 N\rfloor$, let $G$ be bounded
by one, and put $e(z)=\exp(2\pi i z)$. Uniformly in
$N^{.98}\le|\lambda|\le N^{1.25}$ and real $\theta$,
$$
      \sum_{N\le x<2N}G(Q_t(x),T^t x)
                e(\lambda\log x+\theta x)
                  \ll N^{1-c}
$$
for some absolute $c>0$. This permits a log phase above
the linear scale N at the fixed t. [Curvature](../analytic/Curvature.md)
develops much broader phase tests for actual orbit corrections.

Indeed put $W=2^t$. Discard $Q_t>.55t$ at a power saving
by the parity bijection and the binomial tail. The number
of remaining labels is $O(N 3^{.55t}/W)$ since at grade q
the affine output is at most $3^q(2N/W+1)$, and we sum
geometrically. This bound is $O(N^{.956})$.
Apply Cauchy–Schwarz over these labels. In the second
moment the diagonal costs $O(N)$. A pair at displacement
$D\ne0$ must have $|D|<W$, since at fixed grade
$T^t x/3^{Q_t}=x/W+v$ with $0\le v<1$. The latter
follows by lifting the negative representative $x\bmod W-W$
where T stays negative.

On a fixed residue class of x modulo W the equal-label
condition for $x,x+D$ is constant. The phase difference
as a function of the progression index has monotone
derivative of magnitude comparable to
$|\lambda D|W/N^2$, at most $O(N^{-.05})$. The
first-derivative bound therefore costs
$O(N^2/(|\lambda D|W))$ on the progression. Equivalently
telescope the exponential using the reciprocal of one
minus the exponential of each successive increment.
The increments are monotone of one sign and smaller
in magnitude than $1/2$, so the supremum and total
variation of those reciprocals are bounded by a constant
times the inverse minimum magnitude. Summing over
residues and displacements gives total second moment
$O(N+N^2\log N/|\lambda|)$. This proves the claim.
For a purely linear phase the differencing gives a
constant on each progression. The estimate does not
give the needed uniform small bias for [Sandwich](../cutoff/Sandwich.md).

## 4. Integer coalescence and large translations

The controllability argument in [Stages §2](Stages.md)
shows why an arbitrary translation is a real issue.
Given **any finite family** $3^{a_i}z+b_i$ with
nonnegative integer exponents and integral offsets, and
any single positive target y prime to three, there are
arbitrarily large ordinary integers z for which all these
starts meet y. Indeed use the binary cylinder that merges
them. Choose a sufficiently large representative on that
cylinder so that all inputs are positive. At the common
date the shared value on further lifts is
$c+3^G j$ for $j\ge0$. If necessary choose one more
parity bit to make the current state odd and take its
odd step. Then $G\ge1$ and c is prime to three.
Since two generates the units modulo $3^G$, there are
arbitrarily large h with $2^h y\equiv c\bmod3^G$.
Use $j=(2^h y-c)/3^G$ and halve h times. The generation
claim follows from $v_3(4^{3^r}-1)=r+1$ by induction.

In particular each actual component admits arbitrarily
long monochromatic intervals. The construction gives no
control making the translation comparable with the length.
Its family can include every site of the interval, so
any comparison to a uniform sample **in that interval**
can still hold perfectly. This does not give separate
small-bias designs of opposite labels at the same location.

## 5. Limits of the packing and periodic filters

For (C75) we tried a constant discount, an optimization
with trit-dependent thresholds using short backward
paths, and a relaxation allowing independently occupied
parity cells with conservation after one step. The
short backward tests neglected part of the dependence
on later low visits. Conservation alone permits many
simultaneous lifts regardless of whether one ordinary
path can realize them. The useful calculation was to
keep all future stopping choices in a supremum, then
bound the probability of **survival at every date**.
The floating-point search for the trit thresholds has
no logical role once the integer table in
[Adaptive](Adaptive.md) is given.

The terminal allowance here is for **one** simple
segment. Repeating it once per endpoint of a large
family of inverse paths does not give the same estimate.
In the trit fibre a new path may also share a suffix
with many previous ones. See [PR 246, Gauge][gauge]
for singularity of the limiting correction law and
[Flux §5][flux] for an existing harmonic regularization.
Taking the difference of consecutive renormalized
harmonic sums produces the unknown escaped mass again.
Neither this identity nor the existence of all fixed
diagonal limits bounds the escaped mass by zero.

Finally, (C80) allows a compact convolution that averages
each nonstandard log period. If the periods $P_C$ were
known, convolve the uniform probabilities on $[0,P_C]$.
This is the law of a sum of independent variables bounded
in total by $.060426$. Its transform vanishes at every
nonzero integer multiple of $2\pi/P_C$ for each C by
the corresponding factor. This removes the oscillation
of the periodic profiles, while their constant terms
remain. The support estimate does not even fit inside
the gap of width $\log(4/3)-.2864$ from [Gap](Gap.md).
The method gives neither the actual periods nor the
sign control needed for an exclusion.

[curv]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/further-20261216/sieve/CURVATURE.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md

## Two questions left by the spatial estimates

The [Circle](Circle.md) argument with extra integer bits
uses $r=o(\sqrt l)$. At $r\asymp\sqrt l$, try adjoining
the normalized binomial count to the limiting phase.
Tripling shifts this count by a vanishing amount after
normalization. Adjusting the level by r can now tilt
the count by order one. For an ergodic input one could
use the actual count of odd steps in r iterates to try
to express that tilt in terms of its odd frequency.
The joint law need not factor by the estimates given.

Another question is whether the uniform component bound
in [Moving](Moving.md) can be upgraded on every ergodic
part without losing entropy. Weak convergence controls
a block of each fixed length. It does not control the
probability of its realization conditioned on a growing
lower suffix. The ratio in (C120) expresses precisely
where the present proof pays for that conditioning.
One can also try a varying spatial truncation in the
signed difference (C111) to compare averages over levels
with a moving binomial boundary. The endpoint at the
largest level would require a separate bound.
