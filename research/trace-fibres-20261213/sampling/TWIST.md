# An exact diagonal trace and the spectrum of every clock twist

**PROPOSED written theorem, source-qualified.** For the ordinary
hit phase we give an exact identity at **each harmonic** and a
local limit off that harmonic. The limit varies discontinuously
with the clock twist. In the case of a hit at 1, the size of the
jump at zero detects the ordinary success probability. The
argument does not bound this probability from below by one.

We use [WIDER](WIDER.md), [CRITICAL](CRITICAL.md),
[INVERT](INVERT.md), [SOURCE §2](../phase/SOURCE.md),
[PR 230, ARCSINE][A], [SPECTRUM][S] and their inputs, including
the auxiliary angular estimates there.

## 1. Observable and result

Write $e(u)=\exp(2\pi i u)$, $\gamma=\log_2 3$,
$\mu=1-\gamma/2$. Fix a positive odd unit b and let d be
the ordinary natural density of visiting b. Use
$T(2x)=x,T(2x+1)=3x+2$ and let $q_b(x)$ be the odd count
before **first** hitting b, defined on the set $x\to b$
of visits. Let $\eta_b$ be the probability law on the unit
circle of $\{\log_2 x+\gamma q_b(x)\}$ in the ordinary
limit conditional on visiting b. Both d and the conditional
law are as in SOURCE. We use the **positive** Fourier sign,
so coefficients of $\eta_b$ have opposite indices to the
negative-sign convention. For $a\in\mathbb R/\mathbb Z$ set
$$
 \begin{split}
  G_a(x)&=\mathbf1_{x\to b}\, e(a q_b(x)),\\
  B_a(t)&=\mathbf1_{t\ge0}G_a(\lfloor2^t\rfloor),\\
  R_a(t)&=B_a(t)-\tfrac12 B_a(t-1)
                        -\tfrac12 e(a)B_a(t-1+\gamma),\\
  C_a(n)&=\int_{\mathbb R}R_a(t)e(nt)\,dt .
 \end{split}
$$
The zero conventions are used outside the domains of the
terms. All these improper integrals converge, uniformly in
a for each n. There is the exact identity
$$
          \boxed{\displaystyle
                   C_{r\gamma}(r)=\mu d\,\widehat\eta_b(r)
                              \quad(r\in\mathbb Z).}              \tag{1}
$$
Define
$$
 p_a=\begin{cases}
       d\,\widehat\eta_b(r) & a=r\gamma\pmod1,\ r\in\mathbb Z,\\
       0 & \text{otherwise},
       \end{cases}
              \qquad V_a=d-|p_a|^2.
$$
The integer r in the first case is unique. For $n\ne0$ put
$m_n=\lfloor\log_2|n|\rfloor$ and write $\epsilon_{n,a}$
for the centered representative of $n\gamma-a$ modulo one.

**Theorem.** For each fixed a, every $\kappa,H=M^\kappa$
in the range of [WIDER (1)](WIDER.md) and every continuous
compactly supported test $\Phi$ on $(0,\infty)\times\mathbb R$
extended by zero, we have
$$
 \boxed{\displaystyle
    \frac{H}{\sqrt M}\sum_{n\ne0}|C_a(n)|^2
                          \Phi(m_n/M,H\epsilon_{n,a})
        \longrightarrow V_a\sqrt{\mu/\pi}
                     \int_0^\infty\int_{\mathbb R}
                          \Phi(x,z)\,\frac{dx\,dz}{\sqrt x}.}      \tag{2}
$$
The translated-strip variant of WIDER holds too. The formula
holds for nonperiodic and periodic targets alike.

Thus taking any fixed nonnegative test of nonzero integral
gives limiting intensity d outside a countable set of twists,
and an exact drop of $|C_a(r)|^2/\mu^2$ at $a=r\gamma$,
in units of the common test factor. Each finite sum in (2)
depends continuously on a for sufficiently large M. In
particular convergence cannot be uniform near zero. For
$b=1$ the intensity at zero is $d(1-d)$ and $G_0$ is the
everywhere invariant ordinary success indicator. The drop
at zero equals the full generic intensity precisely when all
positive starts reach 1, by the positivity argument in RIGID.

## 2. Twisted renewal and the exceptional frequency

Apart from the possible exception $x=b$, the relation is
$$
                  G_a(x)= e(a(x\bmod 2))G_a(Tx).                 \tag{3}
$$
In particular a counted join of two arms above b makes their
values identical when they have the same odd count. If the
first arm has one more odd departure at the join, its value
is $e(a)$ times the second.

The signed interval bound [PACKETS (6)](PACKETS.md) holds for
$R_a$ uniformly in a. In the calculation there use the full
averages of $G_a$. Up to endpoint errors, on an interval J
the even half gives half the full average on $J/2$, and
the odd half gives half the full average on $3J/2$ multiplied
by $e(a)$ after removing the trit condition. Removal follows
from [PR 237, TAO (1)][T]: on the intervals of length L
at scale X in that calculation, read $\lfloor(\log_2 L)/4\rfloor$
steps at the trit comparison. With $L\ll X$ all intermediate
states are above b for large X by the worst halving bound,
so the mark is a bounded test of the recorded pair of count
and endpoint. Bounded lengths are harmless. This proves the
signed estimate.

Partial summation now gives convergence of the transform
on compact frequency intervals with derivatives of every
fixed order, as in PACKETS §2. For integer n each $C_a(n)$
is continuous in a, since finite cutoffs have this property.
At $a=r\gamma$ the function $B_a(t)e(rt)$ has limiting
average $p_a$ on any translated interval of a fixed positive
length going to plus infinity. Indeed replace $2^t$ by its
integer part inside the logarithm in the phase at exponentially
small cost, then use the ordinary mean in SOURCE by partial
summation. Integrating $R_a(t)e(rt)$ up to L leaves
$$
   \tfrac12\int_{L-1}^L B_a(t)e(rt)\,dt
          -\tfrac12\int_L^{L+\gamma-1}B_a(t)e(rt)\,dt ,
$$
so the limit is $\mu p_a$, proving (1).

For later use write $F_{a,j}(v)=B_a(j+v)$ on $0\le v<1$
and take integer $j\to\infty$. At fixed frequencies the
preceding mean calculation gives
$$
 \widehat F_{a,j}(n)\longrightarrow
       p_a\mathbf1_{a=n\gamma\ \mathrm{mod}\ 1}                  \tag{4}
$$
when a is resonant with any integer. The total squared norm
tends to d in all cases by the natural hit density.

For a nonresonant a, put
$U(t)=2^{-t}\sum_{1\le x\le 2^t}G_a(x)$.
The signed calculation gives
$$
       U(t)=\tfrac12U(t-1)+\tfrac12 e(a)U(t-1+\gamma)+o(1).
$$
For a prefix instead of a proportional interval, first
discard a small lower fraction then remove this cutoff.
Every sequence of translates to plus infinity has a further
subsequence converging uniformly on compact sets to a bounded
continuous function W, by the same counting compactness as
in SOURCE §1. It satisfies the homogeneous equation. Iterating
and comparing the binomial probabilities with their shift by
one gives $W(v)=e(a)W(v+\gamma)$. Indeed their sum-norm
difference tends to zero, and the inserted factor $e(a)$
matches the phases under the shift. The equation gives also
$W(v)=W(v-1)$. Circle Fourier series and nonresonance imply
$W=0$. Thus the ordinary mean is zero, giving (4) also here
by partial summation.

## 3. The shifted arcsine input

We give the details extending [ARCSINE (1)][A] to this
observable. For a fixed a and integer j, discard the zero
frequency and also discard r if $a=r\gamma$ modulo one.
Then, as $j\to\infty$,
$$
  \sum_n^{\!*} |\widehat F_{a,j}(n)|^2
     \delta_{(\log_2|n|/j,\sqrt j\,\epsilon_{n,a})}
         \ \Rightarrow\ V_a\,\mathcal L(X,Z),                    \tag{5}
$$
where X has the arcsine density on $(0,1)$ and
$Z\mid X=x$ is normal of variance $\mu^3/(2\pi^2(1-x))$
and mean zero. The asterisk denotes exactly those omissions.
Here are the changes to the cited proof.

* In SPECTRUM §1, keep the same physical band filters.
  The renewal equation there has the extra factor $e(a)$
  on the second term by the signed bound in §2 above. At
  stopping its kernel at q is multiplied by $e(aq)$.
  Absolute errors and first-passage estimates are unchanged
  since each path factor has modulus one. In the conclusion
  of SPECTRUM §2 use the circle operator
  $\mathcal R f(v)=e(a)f(\{v+\gamma\})$ in place of rotation.
  Its Fourier multiplier at n is $e(-\epsilon_{n,a})$.
  Translations commute with it.
* The two angular bounds of [WIDER (3)](WIDER.md), including
  the cutoff in the original [ANGLES][G], still hold with
  this operator. At each within-family counted join the
  initial marks agree by (3), which is the only property
  needed in the expansion and the single-window bound in
  ANGLES §3. All joins used there occur while states are
  above b. The factors $e(aj)$ do not change bounds on the
  absolute correlations. Consequently the common-height
  comparisons in SPECTRUM §3 and ARCSINE §2 go through
  by carrying the phases inside the correlations with
  $\mathcal R^j$ and using the same real Gaussian coefficients.
  The short correlations need not have any particular sign.
  The resulting nonnegative band weights $W_m$ still satisfy
  $\sum_{m\le y}W_m\ll\sqrt y$ by the common-height Parseval
  bound. In the middle range the sum of the approximation
  errors in ARCSINE (5) is still $o(1)$ for every
  $|k|=O(\sqrt j)$, now testing the phase
  $e(-k\epsilon_{n,a})$.
* The high-frequency endpoint estimate in ARCSINE §3 uses
  only counted additive joins on a fixed fraction of the
  binary horizon and boundedness. The marks agree on those
  joins by (3). At the low endpoint the multiplier in the
  kernel bound there uses $\|\omega\|=\|\epsilon_{n,a}\|$.
  The same common-height comparison bounds the sum over
  bands from a large fixed cutoff through $2\varepsilon j$.
  The finitely many lower bands together have vanishing
  energy after the omissions in (5) by (4) and Fourier tail
  decay of the fixed smooth filters. Omitting r does not
  affect the middle range because the filter multiplier at
  fixed r decays geometrically in m. Zero frequency is killed
  by the zero-mean filters. This proves the same
  $O(\sqrt\varepsilon)$ limsup bound for the low endpoint
  with the indicated omissions.
* Thus the total mass to insert in the square-root kernel
  inversion, ARCSINE (8), is $d-|p_a|^2=V_a$ by (4).
  For every fixed positive y use the observation octave
  $j=\lfloor yR\rfloor$ in that inversion as the scale R
  grows. Integer rounding leaves its interior limits
  unchanged. The Abel inversion gives the same density
  $V_a/(\pi\sqrt x)$ of the rescaled band weights. Testing
  $k/\sqrt j$ tending to any real value in the middle
  comparison therefore gives the Gaussian conditional
  characteristic functions, proving (5).

## 4. Passing from physical energy to residual samples

Write
$$
 D_a(\xi)=1-\tfrac12e(\xi)-\tfrac12 e(a+(1-\gamma)\xi),\qquad
 L_{N,a}=\sum_{l=0}^{N-1}(1-D_a)^l,\qquad N=\lceil2M/\mu\rceil .
$$
On the cell $C_n^*=[n-1/2,n+1/2]$ the multiplier $D_a(n+u)$
is exactly the formula in RIGID §2 with $\epsilon_{n,a}$
in place of the centered residue there. Hence
$$
 \int_{C_n^*}|L_{N,a}|^2\ll\min(M,|\epsilon_{n,a}|^{-2}),\qquad
 \int_{C_n^*}|\xi-n|^2|L_{N,a}(\xi)|^2\,d\xi\ll1,                \tag{6}
$$
using the first bound M when the residue vanishes. All
constants in (6) are absolute.

We use the estimate
$$
 \sum_{k=0}^2\left\|\partial_\xi^k
          (e(-m\xi)\widehat R_a(\xi))\right\|_{L^2(I_m)}
                            \ll_\epsilon m^{-1/4+\epsilon},
                  \qquad I_m=[2^{m-1},2^{m+2}],                  \tag{7}
$$
also on the reflected band. This is the step-function
estimate in WIDER §2. For clarity the signed interval bound
has been proved above. The unit-interval norm of $R_a$
on $[l,l+1]$ is $O(l^{-1/4})$ for large l by
[PR 231, PAIR (1)][P]: the shifts to half the argument use
doubling and bounded offsets. For the $3/2$ shift compare
$x$ with $3x+c$ on bounded offsets after taking a floor
at half the argument. A join with initial count difference
one gives $G_a(x)=e(a)G_a(3x+c)$ by (3), exactly the factor
needed. Use the same period comparison as in PACKETS §1.
For $l$ far below m the step functions have the translation
bound of WIDER §2. For $l$ above m use the signed estimate
and cell primitives as in PACKETS §2. This proves (7)
by summing the centered derivative costs as in INVERT (7).
In particular uniformly in a,
$$
           \sum_{2^m\le |n|<2^{m+1}} |C_a(n)|^2
                          \ll_\epsilon m^{-1/2+2\epsilon}          \tag{8}
$$
by Sobolev on the unit cells after centering.

If $a=r\gamma$ modulo one subtract
$B_*(t)=p_a e(-rt)\mathbf1_{t\ge0}$ from $B_a$, and subtract
its corresponding residual $R_*$ from $R_a$. Otherwise take
both subtractions zero. These residuals $R_*$ have compact
support with transforms $O_a((1+|\xi|)^{-1})$ and the same
bound for the first two derivatives. At resonance
$\widehat R_*(r)=\mu p_a$ by the calculation for (1).
It follows that the centered residual has a smooth transform
vanishing at every real zero of $D_a$. The only possible
real zero of $D_a$ is r and it is simple. In particular $L_{N,a}$ times that
centered transform is bounded on any fixed compact frequency
interval independently of M, since $|D_a L_{N,a}|\le2$.

Here is the resulting inversion on unit intervals. Fix
$0<\eta<1/4$, use $\psi$ of RIGID §3, and take
$$
 \begin{split}
 \mathcal I_M&=\{n\ne0: |n|<2^M,\
                 0<|\epsilon_{n,a}|< M^{-1/4+\eta}\},\\
 G_{M,n}(t)&=\int_{-1/2}^{1/2}
       \widehat\psi(2^{1-M}(n+u)) L_{N,a}(n+u)e(-ut)\,du .
 \end{split}
$$
With $F_{a,j}^\circ(v)=B_a(j+v)-B_*(j+v)$ we have
$$
 \sum_{j=1}^{M-1}\sum_n
 \left|\widehat F_{a,j}^\circ(n)
    -\mathbf1_{n\in\mathcal I_M} C_a(n)G_{M,n}(j-m_n)\right|^2
                                  =o(M).                          \tag{9}
$$
The second term means zero outside the indicated set.
We spell out the estimates to avoid using stationary means
of the clock twist without justification.

1. Multiply the centered residual transform by
   $\widehat\psi(2^{1-M}\xi)L_{N,a}(\xi)$. In time this
   amounts to smoothing the centered B minus its N-step
   iterate, by the finite sum identity INVERT (8) now with
   the phase in the second branch. The iterate contributes
   exponentially little on $[1,M]$ after smoothing by
   absolute domination by the same negative-drift walk.
   Smoothing the centered B alone costs $O_a(1)$ in squared
   norm there. In fact on $[l,l+1]$ a displacement $h$
   of magnitude below $1/2$ crosses a step of $B_a$ on
   a set of length $O(2^l|h|)$, and the smooth term away
   from zero has bounded derivative. Integrate against
   the dilated Schwartz kernel and sum $l\le M$.
2. Drop the central cell and any resonant cell by compact
   boundedness. On the other cells freeze the centered
   transform at n with the factor $e(m_n(\xi-n))$ as in
   INVERT §2. The second estimate of (6), (7) and Sobolev
   give $o(M)$ total squared error. The transform of the
   compact subtraction has even smaller centered derivative
   costs, by the decay noted above. Cells with
   $|\epsilon_{n,a}|\ge M^{-1/4+\eta}$ then cost
   $O_\epsilon(M^{1-2\eta+2\epsilon})=o(M)$ in squared norm
   by (6), (8), choosing $\epsilon<\eta$. On the retained
   cells removing the subtraction from the frozen samples
   costs $o(M)$ in squared norm by (6), since its samples
   are square summable and the retained sets eventually
   miss each fixed n.
3. Apply the amplitude freezing and Parseval argument of
   [CRITICAL §2](CRITICAL.md) to these retained samples.
   It uses $\|G_{M,n}'\|_2=O(1)$ from (6), and (8) bounds
   the total squared cost by $o(M)$. This gives (9).

For $m_n/M$ in any compact subinterval of $(0,1)$ and
$\sqrt M\,\epsilon_{n,a}$ bounded, the filter shape and
averaged squared modulus are exactly CRITICAL (6)–(7), by
the identical local formula for $D_a(n+u)$. Combining (9)
with (5) in CRITICAL §4 therefore gives (2) with
$H=\sqrt M$, including the constant. In that calculation
the subtracted mode is outside the compact log-frequency
range. The argument there rescaling M also gives all
compact x supports.

## 5. Other strip widths

For completeness the passage from this critical width
uses [WIDER §§2–4](WIDER.md) with the following modifications.

* In WIDER §1 use $B_a$ from here in the band function W.
  The angular bound with $\mathcal R$ in §3 holds with the
  same shortened lower cutoff as WIDER by its proof.
* In WIDER (4) use $C_a(n)$ in place of $c_n$ and omit the
  prefactor $e(-n\gamma)$ on $\widehat G_m(n)$. There is
  no interpolation change here. Start directly with the
  transform of the filtered residual
  $W(t)-W(t-1)/2-e(a)W(t-1+\gamma)/2$. The truncated
  integral has multiplier $D_a(n)$ and boundary terms
  (6) there with $e(-n\gamma)$ replaced by
  $e(a-n\gamma)$. The auxiliary stopping word with q steps
  of the second type acquires factor $e(aq)$, so its phase
  at the boundary is $e(-(q+1)\epsilon_{n,a})$.
  On $|\epsilon_{n,a}|\le b_0$ replacing this by 1 has
  the same error as there. Thus the same bounded variation
  weight works. This also holds at $n=0$, taking the
  multiplier of the zero-mean filter to be zero. No
  low-frequency subtraction is used in this step.
* In the comparison of widths the rotation multiplier
  $e(-\epsilon_{n,a})$ is exactly the one from $\mathcal R$.
  The short-correlation and tail bounds and summation over
  dilated kernels are unchanged, using (8) in place of
  DERIVATIVE (1). The zero-frequency multiplier vanishes.
  This proves (2) in the whole stated range.

The proof fixes a before sending M to infinity. Identity (1)
evaluates $C_a(r)$ on a diagonal where the large harmonic
and the twist can both vary. Taking $a=n\gamma$ separately
for every term in (2) is not justified by these limits.

[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[G]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
