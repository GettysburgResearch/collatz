# A bounded entire perturbation with only escaping positive integer orbits

This is a control for an attempted inference from the real geometry of the
[LSW map](analysis/LSW_REAL_INTEGER_CAPTURE.md) to absorption in the standard
integer basin. It is **not** a counterexample to Collatz. Its integer rule
is explicitly different.

Let `G` be the h=0 LSW map and put

`C(x)=(1-cos(pi x))(1+sin(pi x/2))/4`,

`F(x)=G(x)+C(x)`.

The perturbation is entire, and it and all its fixed-order derivatives
are bounded on the real line. At every integer `n`, `C'(n)=0` and

* `C(n)=0` when `n` is even or `n=3 mod 4`;
* `C(n)=1` when `n=1 mod 4`.

Thus the modified map on positive integers is

`F(n)=n/2` for even `n`,

`F(n)=(3n+1)/2 + 1_(n=1 mod 4)` for odd `n`.

Every odd integer maps to a strictly larger odd integer. An even positive
integer first reaches an odd integer by finitely many halvings. Therefore
**every positive integer escapes under this modified map**.

## The high real geometry is retained

Direct differentiation gives

`C'(x)=(pi/8) sin(pi x) [2+3 sin(pi x/2)]`,

`F'(x)=sin(pi x) [pi(x/2+1/4)+2 sin(pi x)+(pi/8)(2+3 sin(pi x/2))]`.

The bracket is positive for all `x>=1`. On `[1,2]`, its lower bound is
`pi-2>0`, because `sin(pi x/2)>=0`. For `x>=2` a lower bound is
`9pi/8-2>0`. Hence every positive integer is a quadratic critical point,
and every unit cell is monotone onto the full interval between its two
integer endpoint images. The interval `[1,infinity)` is forward invariant.

The same uniform local estimate gives

`|F(m+z)-F(m)| <= K (1+m) |z|^2` for `|z|<=1/2`.

Since `1+F(m)<=2(1+m)`, small complex disks of radius `a/(1+m)` track
the escaping integer orbit with doubly exponential normalized contraction.
In particular these ordinary escapes have open real neighborhoods of
escaping starts.

Away from integers the Schwarzian is negative at all sufficiently high
real inputs. Indeed write the bracket as `B(x)=pi x/2+b(x)`, where
`b,b',b''` are bounded. Then

`(log|F'|)'' = -pi^2/sin^2(pi x) + (log B)'' <= -pi^2+O(1/x) < 0`.

The normalized unit-cell profile still converges in the same trimmed
`C^1` sense to `1-(-1)^n cos(pi t)/2`, with error `O(1/n)`.
Its limiting mean logarithmic ratio is therefore the same negative
number `log((2+sqrt(3))/4)`. The high-cell lower-kernel geometry, negative
average log drift, full integer endpoint images, negative high Schwarzian,
and critical-point trapping disks all survive this modification.

No assertion about almost-everywhere capture for the modified map is
needed for this control. Its explicit open escaping integer neighborhoods
already show that these shared properties cannot by themselves imply
absence of real or integer escape.

## The arithmetic ingredient that has changed

For the original shortcut map, a prescribed finite parity word selects
one binary residue class at its full length. In this modified rule, every
initial odd integer remains odd forever. The ordinary binary cylinder
property is lost, despite the unchanged leading real profile.

A successful proof for the actual LSW map must therefore retain more of
its exact positive integer rule than bounded real perturbation estimates
and the endpoint geometry alone. The original almost-everywhere capture
theorem remains useful, but does not supply that missing absorption step.

The later [exact-cylinder perturbation construction](arithmetic/EXACT_CYLINDER_PERTURBATION_CONTROL.md)
strengthens the full-basin calibration. It retains the entire binary
parity-cylinder bijection, any fixed finite set of checked edges, and
the standard cycle while inserting any finite list of sufficiently long
additional positive cycles. It changes the exact odd affine rule above
the cutoff. This stronger example concerns multiple basins, not a proved
escaping orbit under a cylinder-preserving perturbation.
