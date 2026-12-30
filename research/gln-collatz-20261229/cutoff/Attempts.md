# Routes that did not give the missing bound

**Explore · working record, 30 December.** These are reasons
particular arguments stopped. They are not unconditional
impossibility claims about the methods. See also
[earlier notes](../Routes.md), [analytic](../analytic/Directions.md),
[algebra](../algebra/Routes.md) and [checks and alternatives](../critique/Routes.md).

## 1. Reducing the size of the missing character sum

[Quarters](Quarters.md) gives a strict bias of one sign on
two particular translates under failure. [Moving](Moving.md)
gets down to one sine, but under a shrinking-window weight.
The estimates must retain the normalization by the window
probability. An unweighted limit of zero in a shrinking
interval is consistent with either sign after normalization.
[Aliases](../analytic/Aliases.md) allows averaging over
short dyadic translates. One might try increasing the number
of translates until the translated points cover a window
at its own scale. In the notation there, the obstruction
is as follows.

Write l for the number of exterior bits, j for their
grade and $k=m-j$ for the inner depth. To spread across
a window of exponentially small width in k requires a
translation precision h comparable to k. The argument for
small translations needs $h=o(\sqrt l)$ up to logarithms.
Choosing $l\gg k^2$ at fixed total m makes the natural
fluctuation of $m-j$ larger than the desired inner depth.
Selecting m **after** seeing j changes the experiment.
In particular undoing a dyadic shift of order h can
replace a true h-bit grade by a fair grade. On a failed
path the true grade can exceed half by order h. One
cannot then reuse the same value of k. The argument
does not control this altered correlated observation.

The identity $2\phi(2t)=\phi(t)+\phi(3t)$ of the stationary
real and trit transform is an exact transport relation.
Iterating it gives the binomial weights of the outer bits
again. No independent source of cancellation appeared.
[Circle](../critique/Circle.md) shows why a statement about
the order of limits here is significant.

## 2. Entropy at the inverse cone

The entropy of a geometric gap on positive integers with
mean $a_*$ equals $\log 3$. In the stationary construction
of [Ergodic §2][erg], positive exponential multiplicity would
require excess entropy on some component at the relevant
trit rate. One might hope to contradict the maximum entropy
principle at $a_*$. The mean constraint is on the mixture.
A component with entropy above $\log 3$ must have mean
above $a_*$ but another component can lower the average.
The cone on prefixes is not a cone on all translated subwords.

Also, replacing $\gamma=\log_2 3$ by a slightly larger
$\beta$ in the balanced argument of [Cone][cone] incurs
an offset range of order $2^{(\beta-\gamma)n}$ at fixed
$\beta>\gamma$. [Barrier §3](Barrier.md) exploits that
range. Even a zero multiplicity exponent would leave the
global minimum growth $g(A)>0$ unproved in (B9).

## 3. What the exponential samples lose

The representative $p_s=[2^s a]_{3^d}$ discards the integer
part. In $2^s a=p_s+j_s3^d$ that quotient changes with s.
The common translate result of [Tall](../analytic/Tall.md)
cannot be used with arbitrary $j_s$. The simultaneous
translate range in [Powers](Powers.md) is much smaller.
At length d with $a=1$ the landing law even degenerates,
as explained in [Subpower §3](Subpower.md).

Trying to import structured starts directly into (O1) also
runs into a Fourier obstruction. For the two-copy family
of [Copies][copies], $X=(2^m+1)Z$ with $Z<2^{n+1}$ and
$n\ll m$, the phase $e(X/2^m)$ is uniformly close to 1.
The family can still have nontrivial late variation. For
the thin progression in [Shadow][shadow] with stride
$3^{-q}$ modulo $2^{k+m}$ and indices $1,\ldots,2^k$,
the frequency $3^q$ has the same obstruction as m grows.
Small bias cannot be inferred from late variation.

## 4. Steering a family into one component

If a Fourier-small joint law on pairs could be constructed
from two early preimages of a common point, [Meetings](Meetings.md)
would prove uniqueness by comparing with independent starts.
The early equality bound there rules this out even if only
one of the two arrival times is early. For a single law of
support size s and Fourier bias $\eta$ on N points,
Parseval gives $N/s\le 1+(N-1)\eta^2$. A polylogarithmic
list will not work at the bias used in [Five groups](FiveGroups.md).

For another target consider 85. It goes to 128 and then
to 1 without visiting 5. Starts visiting 85 cannot visit
5 earlier either, since 5 does not reach 85. They have
positive density on the first-visit inputs. Thus replacing
success by a visit to 5 would give a false density-one
target even if Collatz holds.

## 5. Quantitative transfer pitfalls

A tall intermediate offset can spoil many later blocks.
A small probability **for each proposed history** multiplied
by the number of all histories need not be small. Use the
reference estimate for the union in
[Five groups §2](FiveGroups.md) and the review in
[Growth checks](../analytic/GrowthChecks.md). In the
growing list the coarse randomization used for a second
moment cannot be retained in the final observation.
[Vector powers](VectorPowers.md) separates the two scales.

Finally (P11) uses random **positions**. Redrawing a
prescribed suffix instead retains a variance component
computed in [Prefixes](Prefixes.md). The Walsh degree
alone gives no guarantee on the location of the support
of a high-degree coefficient.

[erg]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Ergodic.md
[cone]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Cone.md
[copies]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/erase/Copies.md
[shadow]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Shadow.md
