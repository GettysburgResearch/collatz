# Shape of the transition at a moving clock twist

**PROPOSED written theorem, source-qualified.** The jump in
[TWIST](TWIST.md) has an explicit shape in the twist parameter
on the reciprocal-square-root scale. Use its notation and inputs.
Write $\Lambda=\pi^2/\mu^3$. For fixed $\beta\in\mathbb R$ put
$$
 a_M=\beta/\sqrt M\pmod1,\qquad
 \mathcal V_\beta(x)=d(1-d)
    +d^2\Lambda\beta^2\sqrt x
             \int_0^x e^{-\Lambda\beta^2 y}\frac{dy}{\sqrt{x-y}},
                  \qquad x>0 .
$$
Then in the full range of H and tests in TWIST (2),
$$
 \boxed{\displaystyle
 \frac{H}{\sqrt M}\sum_{n\ne0}|C_{a_M}(n)|^2
                 \Phi(m_n/M,H\epsilon_{n,a_M})
       \longrightarrow \sqrt{\mu/\pi}
           \int_0^\infty\int_{\mathbb R}
                  \mathcal V_\beta(x)\Phi(x,z)\frac{dx\,dz}{\sqrt x}.} \tag{1}
$$
The translated-strip variants remain valid. We have
$\mathcal V_0=d(1-d)$ and $\mathcal V_\beta(x)\to d$
for each $x>0$ as $|\beta|\to\infty$, by splitting the
integral at $x/2$. On compact x intervals
$$
        \mathcal V_\beta(x)=d(1-d)+2d^2\Lambda\beta^2x+O(\beta^4)
                    \qquad(\beta\to0).
$$
Thus if the target is 1 the conjecture is equivalent to a
quadratic zero of the intensity at the origin. We do not
prove the zero. The twist is chosen once for the whole
frequency sum in (1), independently of n.

## 1. The varying central coefficient

For every fixed $s>0$ and integer $j/M\to s$, the central
coefficient of $F_{a_M,j}$ in TWIST satisfies
$$
       |\widehat F_{a_M,j}(0)|^2
                         \longrightarrow d^2 e^{-\Lambda\beta^2 s}. \tag{2}
$$
Indeed by [PR 230, COALESCENCE (1)][C] on the event of hitting
b, whose probability tends to d, the conditional law of
$(q_b-j/(2\mu))/\sqrt j$ tends to a normal of mean zero and
variance $1/(4\mu^3)$ on the log octave. This uses a single
particle at zero. The deterministic centering produces a
phase of modulus one. Taking the squared characteristic
function gives (2).

All other fixed coefficients tend to zero. To see this,
the translate-compactness argument in TWIST §2 applies
uniformly to the $U$ formed there with $a=a_M$. Since
$a_M\to0$ every subsequential translate limit is constant.
On a bounded number of octaves this says the normalized
sums are asymptotically those of a constant, possibly
depending on the subsequence. Partial summation against
any fixed nonzero log Fourier mode on the unit interval
therefore gives zero.

## 2. Varying the Abel inversion

Use the proof of TWIST §3 through the middle-range estimate,
now omitting only zero. All the required bounds there hold
uniformly in the twist. In particular on each dyadic block
the comparison at a common height uses a **single** $a_M$
on both sides, so its constants and all the errors from
[PR 230, ARCSINE §2][A] are unchanged. The low endpoint
estimate uses the fixed coefficient assertion above.
The nonnegative weights $W_m$ in that argument now depend
on M. The bound $\sum_{m\le y} W_m\ll\sqrt y$ is uniform.

As in ARCSINE §4 take a vaguely converging subsequence of
$M^{-1/2}\sum_m W_m\delta_{m/M}$ with limit $\Sigma$.
By (2), at the observation octave $j=\lfloor sM\rfloor$
the total energy after omitting zero tends to
$V(s)=d-d^2 e^{-\Lambda\beta^2s}$. For every fixed $s>0$
the same interior calculation and endpoint estimates give
$$
                V(s)=\int_{[0,s)}\frac{d\Sigma(x)}{\sqrt{s-x}}.
$$
Integrating against $(t-s)^{-1/2}$ for $0<s<t$ gives
$\pi\Sigma([0,t))=\int_0^t V(s)(t-s)^{-1/2}ds$.
This is continuous. Writing $V(s)=V(0)+\int_0^s V'(y)dy$
before differentiating gives
$$
         \frac{d\Sigma}{dx}
           =\frac1\pi\left(\frac{V(0)}{\sqrt x}
                        +\int_0^x\frac{V'(y)}{\sqrt{x-y}}dy\right)
           =\frac{\mathcal V_\beta(x)}{\pi\sqrt x}.
$$
This identifies every subsequential limit. Thus for
$j/M\to s$ the analogue of the ordinary angular energy
test in [CRITICAL §4](CRITICAL.md), with variables
$x=m_n/M,\ z=\sqrt M\epsilon_{n,a_M}$, has density in the
interior $0<x<s$
$$
       \mathcal V_\beta(x)\,
                 \frac{e^{-\Lambda z^2(s-x)}}{\sqrt{\pi\mu^3 x}} .
                                                                    \tag{3}
$$
Indeed the conditional characteristic functions come from
the same Gaussian factor in ARCSINE (5), testing shifts of
order $\sqrt M$. All constants on compact interior ranges
are uniform for $j/M$ there.

## 3. The central cell in the filter

Use the finite filter of TWIST §4 with no low-mode
subtraction. For large M the zero frequency has a moving
small divisor, so keep this cell in the calculation.
Freezing the transform $\widehat R_{a_M}$ at its sample
on the central cell has bounded cost after multiplication by
the filter, using the second estimate of TWIST (6) there
and the uniform derivative bound from its §2. Take the
centering index $m_0=0$ on this cell. The term from its
sample has an amplitude with bounded derivative norm in
time by the same estimate and the uniform boundedness
of $C_{a_M}(0)$. Thus freezing its amplitude on each unit
interval costs bounded total squared error by CRITICAL §2.
The frozen central term contributes only to the zeroth
circle mode, which we discard.

All other cells have the same error estimates as TWIST §4,
using the uniform band estimate (7) there. Include exact
resonances in the small-residue set: the bound by M in
TWIST (6) and the filter shape of CRITICAL (6) both include
the case of zero residue. This proves the analogue of
TWIST (9) on the nonzero modes for $F_{a_M,j}$ itself.
Repeating CRITICAL §4 with (3) gives (1) at $H=\sqrt M$
for x supported below one, because the factor
$\mathcal V_\beta(x)$ does not depend on the observation
variable s. For general compact support take the observation
scale $LM$ with integer L large and use parameter
$\beta\sqrt L$ at that scale. The twist is unchanged and
$\mathcal V_{\beta\sqrt L}(x/L)=\mathcal V_\beta(x)$.
This gives the full critical case. The passage to the
other widths and translations in TWIST §5 is uniform
in a, proving (1).

[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
