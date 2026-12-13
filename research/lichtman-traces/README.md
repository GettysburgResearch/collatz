# A trace in the field of eight elements

**PROPOSED.** For a positive integer x use the shortcut
$T(2j)=j$ and $T(2j+1)=3j+2$. Both a second positive cycle and
escape remain open. This argument concerns a fixed ordinary input.
It requires no assumption on predecessor densities.

Let $a^3=a+1$ in the field of eight elements. Write
$b(x)=\operatorname{Tr}(a^x)$ as the integer 0 or 1 and
$B_n(x)=\sum_{0\le i<n} b(T^i x)$. Because the trace is
$t+t^2+t^4$, the zero classes of b modulo seven are 1, 2 and 4.
In particular $b(2x)=b(x)$.

**Finite theorem.** If x avoids 1 at dates zero through $n-1$, then

$$
 n\le14B_n(x)+8(1+\lfloor\log_2 x\rfloor)+14.
$$

Consequently every counterexample would have lower trace frequency
at least $1/14$. Conversely any input reaching 1 has only finitely
many ones in its trace. Thus one strict violation at any finite n
certifies a hit. The missing assertion is the existence of such a
violation for each x.

**Proof.** Give residues 0 through 6 the credits
$v=(0,2,1,0,1,1,0)$. If x is even, the credit can increase by
at most $1+2b(x)$. If x is odd, $v(Tx)+1\le v(x)+2b(x)$.
Both assertions are checks modulo 14. At an odd x other than 1,
$Tx\le 5x/3$ and $(5/3)^8<64$. At even x we have $Tx=x/2$.
Thus for $W(x)=x^8 2^{7v(x)}$ and every $x>1$,

$$
                 2W(Tx)\le 2^{14b(x)}W(x).
$$

Multiply along the orbit and use $W(T^n x)\ge1$. In particular
the hypothesis excludes a hit only before date n, allowing a
first hit at n.

[TraceEight.lean](TraceEight.lean) proves the finite inequality and
both directions of the criterion from the residue formula in Lean
4.36.0 with [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842).
The link with [Lichtman, §§2 and 4](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
is methodological. A Frobenius orbit identifies all halving steps
and leaves the odd transition to be tested separately. The paper's
large odd-characteristic estimate gives no bound in characteristic two.

## A separate theorem for the family of all binary extensions

[Separation](Separation.md) proves a sharp bound on how many
extension degrees can simultaneously miss a nonzero odd polynomial.
It gives a finite test for a union of genuine integer cycles and for
two-point connectivity in a box. [Separation.lean](Separation.lean)
proves the main consecutive-degree polynomial implication and
[check.py](check.py) supplies finite checks.

With the indicated Mathlib checkout built, run from this directory

~~~sh
out=$(mktemp -d)
export LEAN_PATH="$out:$LEAN_PATH"
lean -DwarningAsError=true -o "$out/TraceEight.olean" TraceEight.lean
lean -DwarningAsError=true -o "$out/Separation.olean" Separation.lean
lean -DwarningAsError=true LocalTrace.lean
python -B check_lifts.py
python -B check.py
~~~

## The dual question for labels

[Local](Local.md) uses exact affine mergers and separation of
Frobenius powers to bound linear recurrence complexity on every
nonconstant interval of an invariant binary labeling. The prefix
bound is linear. The translated bound for invertible recurrences
is a power and uses [a finite difference covering](check_lifts.py).
Run it with Python 3.10 or newer.


[LocalTrace.lean](LocalTrace.lean) identifies the residue formula
with `Algebra.trace` for a root of $a^3=a+1$ over a binary extension
of degree three. It also proves the exact pairs theorem of
[Local §1](Local.md) for simple powers. The general recurrence
and quantitative lifting arguments are written proofs.

## Detecting a nonzero boundary with short extensions

[Short](Short.md) treats any two exponents below $2^L$ with distinct
odd parts. Some odd extension degree of order at most
$\sqrt{L\log(2L)}$ distinguishes them. For s terms the bound
increases by roughly $\sqrt s$. [Anchor](Anchor.md) gives a simpler
proof with one small endpoint and a lower bound of order $\sqrt L$.
These are written arguments. [Rigidity.lean](Rigidity.lean)
checks the rational function implication from more than four times
the degree many paired samples, including the monomial conclusion,
in characteristic zero. [check_short.py](check_short.py) verifies
finite rotation, lcm, separation, lower example and size controls.

~~~sh
lean -DwarningAsError=true Rigidity.lean
python -B check_short.py
~~~

## Two observations on an ordinary trajectory

[Windows](Windows.md) gives a sharp square-root scale in the
time mean and proves that two nearby matches force alignment.
[Three](Three.md) lifts a relation with **three terms and two
independent rotations** to characteristic zero. A second comparison
under squaring handles the case of a plane of polynomial solutions.
[Contacts](Contacts.md) applies this to two arbitrary dates on an
ordinary path. The bound for simultaneous matches to u and a
smaller target v depends only on the gap and u, regardless of how
high the observed states are. The exceptional case forces a real
descent to at most v in the trajectory of u.

[Windows.lean](Windows.lean) proves the short gap alignment,
and [Contacts.lean](Contacts.lean) verifies the implication from
the lifted integer equation to the actual descent. The three-term
lifting argument itself is a written proof. After building
TraceEight as above, run

~~~sh
lean -DwarningAsError=true Windows.lean
lean -DwarningAsError=true Contacts.lean
~~~

## Removing endpoint information altogether

[NoEndpoints](NoEndpoints.md) uses only the number of odd steps
modulo m, with m tending to infinity arbitrarily slowly. It gives
a bounded rational test via a signed current on a finite circle.
The matched difference and analytic inputs come from
[Pressure](../lichtman-orbit/PRESSURE.md). The lower bound in
case of failure uses the fact that the current can be approximated
by a bounded number of atoms. Proving that the test vanishes
is open.

[Current.lean](Current.lean) proves the finite divergence identity
and the bound on total current from its discrete derivative and
mass outside a small set. [check_current.py](check_current.py)
checks the finite current and the actual substitution tests above.

~~~sh
lean -DwarningAsError=true Current.lean
python -B check_current.py
~~~

## Direct use of Lichtman's twin-prime asymptotic

[Twins](Twins.md) uses the paper's actual main term to prove a
mean-square law for leading coefficients under polynomial prime
pair sampling. It transfers both the endpoint-free statistic and,
with the additional sieve inputs specified there, the joint ordinary
futures for almost all shifts. The new identity needs no asymptotic
for four primes. [Twins.lean](Twins.lean) checks it for arbitrary
rational weights on finite abelian groups. [check_twins.py](check_twins.py)
replays it on irreducibles in small fields, outside the large-field
asymptotic regime.

~~~sh
lean -DwarningAsError=true Twins.lean
python -B check_twins.py
~~~

[Conditional meetings](Masks.md) uses the carry produced by
ordinary multiplication on trit strings. It gives cancellation of
all nonconstant ternary digit characters against component, phase
and cycle-entry labels. With the stated inputs, this yields
asymptotic independence of two labels for most **specified**
polynomial shifts, and of three labels on a single line after
averaging the shift. [Carry.lean](Carry.lean) proves the exact
two-increment calculation at every digit. The analytic
implications are written proofs.

~~~sh
lean -DwarningAsError=true Carry.lean
python -B check_masks.py
~~~

## One random point instead of the whole trace

[Point](Point.md) proves an absolute distance gap using the failure
of an exponent to be a field automorphism. It gives a positive
lower bound on a single field experiment per date along any
nonterminating orbit, including degrees growing arbitrarily slowly.
[Distance.lean](Distance.lean) verifies the finite counting
inequalities. [check_point.py](check_point.py) tests all exponent
residues for degrees 2 through 10 and the orbit inequality in
degrees 7 through 10.
