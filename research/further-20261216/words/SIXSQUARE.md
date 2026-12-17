# Six offsets give an exact square or an exponentially large squarefree part

**Proposed conditional theorem.** Assume rational abc and rational-point
truncated Vojta as in [Diagonal](../offsets/DIAGONAL.md), including
the dimensions used in [Six Rank](SIXRANK.md) and
[Surface](../offsets/SURFACE.md). The differential and geometric
arguments in the latter are written mathematics. This note makes
no genericity assumption in its conclusion.

Use the odd orbit of a positive odd launch $X=x_0$, with
$2^{a_i}x_{i+1}=3x_i+1$, $A_n=\sum_{i<n}a_i$, and
$C_n=2^{A_n}x_n-3^nX$. For $0<n_0<\cdots<n_5=N$ put
$$
   C=\prod_{i=0}^5 C_{n_i},\qquad Y_i=\frac{2^{A_{n_i}}x_{n_i}}{3^{n_i}X}.
$$
There are an absolute $c>0$, a finite set of positive odd launches,
and a finite list of irreducible surfaces over the rationals in affine
six-space, with the following property. Outside the finite set of
launches, for all sufficiently large N depending on X and **all**
choices of the other five dates, either
$$
               \sum_{\substack{q\ \mathrm{prime},\ q\nmid6X\\
                               v_q(C)\ \mathrm{odd}}}
                             \log_2 q\ \ge cN,                    \tag{1}
$$
or **all** of the following hold.

* C is the square of an integer.
* Both $\sum_i n_i$ and $\sum_i A_{n_i-1}$ are even.
* The point $Y=(Y_0,\ldots,Y_5)$ belongs to one of the listed
  surfaces. Each contains the full diagonal, has dominant projections
  onto all coordinate planes, and $\prod_i(1-Y_i)$ is a square in
  its rational function field.

The list and c are ineffective. In particular, a nonsquare of small
fixed squarefree part can never occur at sufficiently late tests
for the indicated launches. We do not exclude the exact squares.

## 1. Five dates with just the two arithmetic inputs

The statement of [Path (1)](PATH.md) holds under the assumptions
of this note. Repeat the proof of Path §§1–3. The only use of
EffectiveSubspace there is in the dimension-two case of §2.
Apply Surface to that surface with all five dates in its core and
no other dates. The product of the five $1-Y_i$ is negative on
the real samples and so is not a square in the rational function
field. Surface contradicts the assumed negligible weight, as
required. The other arithmetic inputs in Path's proof are those of
Diagonal, [Five](FIVE.md) and [Cubic](CUBIC.md).

## 2. From a sequence of failures to one fixed surface

Let $c_5>0$ be the constant just obtained. When
$n_0<\eta N$ for $\eta=\min(c_5/8,1/4)$, apply that estimate at
modulus two to the last five dates. The lost log weight is bounded
by $\log_2 C_{n_0}\le 2n_0+\log_2 X$ by the elementary step bound.
This proves (1) with $c_5/2$ in this case after increasing the
starting threshold. Thus we can restrict to comparable dates.
Eventually periodic trajectories satisfy a private-prime estimate
for the last offset by [Private §2](../offsets/PRIVATE.md) with a
positive absolute lower bound on the normalized weight.

Enumerate the surfaces with the indicated properties. A finite
enumeration, if appropriate, just stays fixed after its last term.
If the assertion is false, then for each sufficiently large j
infinitely many launches have arbitrarily late tests with (1)
failing at $c=1/j$ and for which at least one of the listed
conditions fails, using the first j surfaces. Choose one such
test per stage as in [Diagonal §1](../offsets/DIAGONAL.md).
We can take distinct simple orbits in the sense that each sampled
trajectory has no repeated states and the launches are distinct.
We can arrange $\log_2 X=o(N)$, plane genericity for every pair,
and that the full diagonal belongs to the irreducible locus on
which the tuple is generic. For the last point include every
polynomial nonzero on the generic diagonal in the avoidance
enumeration. As in Diagonal, each fixed finite stage excludes
only finitely many launch limits. Pass to subsequences for
genericity and convergence of the log weights, or use a
nonprincipal ultrafilter.

Now the order-one primes have negligible log weight since they
are included among the odd-order primes and the primes of $6X$
cost $o(N)$. Six Rank leaves two cases. In dimension three the
last five coordinates form the core of Surface and the earliest
is free. This is impossible by that theorem. In dimension two
use all six as the core. Surface forces
$$
                   \prod_{i=0}^5(1-Y_i)=V^2
$$
in the rational function field. Therefore this locus occurs in
the enumeration, and the identity specializes to a rational square
at our generic tuples, since a fixed denominator of V is nonzero
on a dense open set.

## 3. Removing the normalization

We have the identity
$$
                C=X^6\,3^{\sum n_i} V(Y)^2 .
$$
Each $C_n=\sum_{t=0}^{n-1}3^{n-t-1}2^{A_t}$ is prime to three.
Taking the three-adic order first shows $\sum n_i$ is even.
Thus C is a rational square and hence a positive integer square.
Reducing modulo three gives
$$
                     1\equiv C\equiv 2^{\sum_i A_{n_i-1}}\pmod3,
$$
so the second sum is even too. All conditions of the exceptional
alternative now hold on the selected tuples for large j, a
contradiction. This proves the claim with the stated order of
quantifiers.

[ExactSquare.lean](../offsets/ExactSquare.lean) verifies this last
step from $Cv^2=3^{\sum n_i}u^2$ with $u,v$ natural and $v\ne0$.
Take $u/v=X^3|V(Y)|$. The Lean list contains the dates minus one.
It can have arbitrary length. The geometric production of this
equality for six dates is separate.
