# Review of the ternary angular estimate

**Review pin.** PR 267 at **2ae154aff7bbb462ba93ea9a266a94cae33f78b1**,
under `research/gln-collatz-20261229/cutoff/`.

| Source | Frozen blob | Claims | Verdict |
|---|---|---|---|
| Band.md | `78a0b7d41018c64f05752744eb5f5abf8ed506bd` | (B1)–(B4) | VERIFIED as implications from the stated pair inputs |
| Angular.md | `292c4f555e63198f402d2c7f3fb97d10d794abd0` | (A1)–(A4) | VERIFIED as implications from Band and the stated clock input |

The pair inputs are PR 248 at
**b352f7e78bb61331ebe6f831968a3d899f47403c**,
`research/complexity-20261220/flip_audit/ANGULAR.md`,
(3) and §1.1 (5). The clock input is PR 237 at
**efcae98dabea40e84f4e789d51dfd77a0c828f80**,
`research/delayed-parity-20261212/kernel/CLOCK.md`, (1)
for the uniform numerator law. This review checks their precise
use as hypotheses and the adjustment of the alignment. It
does not certify the proofs of the upstream estimates or supply
a pointwise result for a specified ternary integer.

## The change of alignment

With $J=3^{B+r}$ and $x=v/3^{m+r}$, the two families of
starts have offsets $j/J$ from $x$ and from $y=2^s x-a/J$
respectively, where $a=\lfloor2^s v/L\rfloor$ and
$L=3^{m-B}$. After $t$ bits of a base have been read, the
slope in the unread variable is $3^g$. The updated residual
relative to the folded low bits is $(3^e E+e)/2$.
Once $g\ge B+r$, the affine formula clears the ternary
denominator, and the actual parity word clears the binary
denominator. Thus the intercept is an ordinary integer before
the external pair estimate is used. For two arms in one family
with grades differing by $a'$ the integer displacement from the
lower arm scaled by $3^{a'}$ is bounded by $(1+3^{a'})$ times
their largest absolute residual. This uses a common center only
within that family.

The $h$-bit recording really does compress $J$ arms to $O(h)$
classes in expectation. Up to half of $h$, the expected total
weight over arms is $O(J)$, since the expected square-root
residual contracts up to a bounded additive error. A binomial
tail and a union over $J$ leave polynomially small exceptional
probability with arbitrarily high power by increasing the
constant in $h$. After integrality, the bounded-residual
portion contributes $O(h)$ per step since a fixed grade has
unit spacing in its residuals. The large portion contracts
by a constant factor for the weight $1+\sqrt{|E|}$. The
remaining half of $h$ absorbs $O(J)$. A union over the classes
against the reference class with (3) therefore costs
$O(h^2/\sqrt m)$, the first bound of (B1). The same bound
works for the shorter lists at the last few levels of (A1).

The rounding from true inputs to Haar for a bounded-prefix
test uses $2^s$ intervals and at most $2^{s+\lfloor m/2\rfloor}$
binary classes, with bounded error per count since powers of
two are coprime to three. Under the replacement law, fixing
$x,y\bmod 2^h$ fixes the low $h$ bits of both $x$ and $a$.
The additional record $a\bmod D$ leaves the law of the first
$\lfloor s/2\rfloor$ bits of $y$ above the fixed prefix fair
up to $O(D2^{\lfloor s/2\rfloor-s})$ in sum norm, by counting
in progressions. For all $s$ bits it costs at most a factor
$O(D)$ on exceptional probabilities. The digits of $x$ above
its initial prefix remain fresh when all of $a$ is revealed.

In particular survival through $s/2$ on the $y$ side and the
following $s$ common bits on the $x$ side costs $O(h^2/s)$.
At alignment the two affine lists use the same unread variable
at their respective dates $h,s+h$. The common center used for
the second list can be the possibly signed rational
$(2^s[x]_{2^h}-a/J)/2^{s+h}$. This gives the very same residual
update. Its $h$ final forced bits introduce at most $O(h)$
additional grade uncertainty and $\exp(O(h))$ residual cost.
The next $s$ common bits absorb that cost because $s/h\to\infty$.
Binomial bounds without conditioning on survival give cross
grade gaps $s/2+O(h+\sqrt s\log m+\sqrt u\log m)$ through
$u\le\min(m/20,s^2/(\log m)^4)$. At every retained block
start they exceed $s/4$ for large $m$.

These are the hypotheses of PR 248 §1.1 at its parameter $k=s$.
Its simultaneous estimate (5) requires ordinary integral
intercepts, polynomial residual bounds and separated grades.
The two centers can differ. Only the scalar within-pair
absorption in (3) needs their common-center displacement
estimate. The cross-pair argument of that section uses the
slopes $3^g$ and the nonzero grade gaps. There is no need for
the two bases to have the original real scaling of PR 248.
The expectation bound iterates at geometric scales beginning
at $s$ and ending at $u_*$, within a fixed factor of the upper
scale. The last survival cost $O(D_1\sqrt{u_*/m})$ is charged
from that final prefix. This gives
$$
  O\left(\frac{h^2\log^2m}{\sqrt{u_*m}}
                       (u_*/s)^\xi\right)
  \ll_\epsilon \frac{h^2m^\epsilon}
                      {\sqrt m\min(s,\sqrt m)}
$$
after taking $\xi<\epsilon/2$. The discarded-prefix
probabilities were unconditional given the three records,
so there is no invalid use of future conditioning in this
iteration.

## Slope averaging and clock transport

On the finite trit block the three-lift subtraction retains
only unit frequencies. Averaging squared correlations in the
translation keeps a sum of products of Fourier energies. The
rotation by 2 runs around the entire unit group, hence the
mean over $K\gg D$ costs $O(1/D)$ before taking square roots.
The class lists on good records depend only on their own
prefixes. On the actual integers a join means equality of both
state and number of odd departures, so it preserves the final
mark even though that mark can be arbitrary. This permits the
absolute value *after* averaging in $d$ in (B4). The trit
translation and two lists can then be treated independently
up to the stated negligible error. With the joint survival
bound the power is $4/1000+1/1000-1/32=-.02625$ before any
dyadic summation. Thus the use of $.024$ in Angular §3
is covered.

For (A3) the uniform numerator version of the clock estimate
is essential. After $k$ odd departures with time $t$ and
remaining assigned denominator $D=3^m$, the initial numerator
satisfies $p\equiv2^t v\pmod D$. Hence the restriction to
units is exactly the same on $p$ and $v$, with factor $3/2$.
The terminal mark $b(A_m(v))$ need not be periodic in $v$.
The sum-norm error is applied *before* replacing $v$ by a
residue for the projection. Multiplication of the generating
function of $\pi_t(a)$ by $(z/(2-z))^{k-r}$ shifts every
index in $\nabla^i\pi_t(r)$ correctly for $r\ge J$.
The extra clock therefore rotates the projection by the
negative power of two in the definition of $R$. Boundedness
turns the resulting $L^1$ error into the square-root $L^2$
error, absorbed by starting with sufficiently large $J$.

The comparison in (A4) retains the short correlations in
both kernels. The subtraction costs $O(L^{-1.248})$ per level
up to $L^{1/8}$ and $O(L^{-1-.024}\log L)$ at the larger shifts.
Fourier inversion and exponential moments of a geometric sum
give the stated supremum and tail bounds on the reference
kernel. At the common depth $4L$ the squared reference norms
sum to at most one by orthogonality, giving (A4). Finally
$J\asymp\min(H,L^{3/4})$ keeps the averaging multiplier
bounded away from zero on the target angles. Summing dyadic
levels and handling $O(n^\delta)$ near the final depth gives
(A1). For (A2), nontrivial angles in a window of width $1/H'$
have conductor depth at least $\log_3 H'$ when $H'\ge\sqrt n$.
Apply (A1) to the increasing windows and include the squared
averaging multiplier $O((H'/H)^2)$. Past width $1/\sqrt n$
Parseval alone costs $O(n/H^2)$. This proves the asserted
mean-square statement, leaving the mean itself unrestricted.

## Bounded replay

I reran `python3 -B check_band.py` from the same directory,
blob `3a326792d918c3e6c2f3d0f5e0bb7ac3f4055f35`. It passed
on the indicated 29,040 unit paths ($1\le m\le5$,
$1\le k\le4$), all convolutions in the stated finite loops
($r\le5$, $k-r\le5$, $0\le i\le r$, $t\le20$), and all
block translation checks there ($2\le m\le6$, $1\le s\le13$).
These computations illustrate the finite formulas only.
