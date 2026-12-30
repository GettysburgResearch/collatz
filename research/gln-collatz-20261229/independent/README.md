# Independent pass on local digit methods and Collatz labels

**Status on 29 December 2026.** The positive Collatz conjecture
remains open. These are proposed mathematical arguments and finite
replays, with floating-point diagnostics labeled separately. No result advertised by the GL project is used as
a theorem. There is no Lean verification of the proofs in this
directory. The most useful distinctions are between constructions
on actual positive integers, obstructions to compact digit
representations, and average results over residue addresses.

## 1. Actual positive integers

Use $T(2n)=n$, $T(2n+1)=3n+2$. For a nonconstant exact
$\mathbb F_3$ label invariant under T, put
$F(z)=\sum_{n\ge1} f_n z^n$. The characteristic-three tests below
also handle signed rules and finite errors under the stated
nonconstancy hypotheses. For an unconditional test case give a
point that reaches 1 the sign of the parity of its first hitting
time, and assign zero otherwise.

| File | Principal conclusion | Dependency |
|---|---|---|
| [Contact](Contact.md) | At total degree D, $\operatorname{ord}_0 P(z,F)\le rD+31D^3$, where r sees two distinct positive labels. The result also holds for finite prefixes with the indicated rules checked. | Written elementary proof. |
| [Pair](Pair.md) | F and $F(z^{2^s})$ are algebraically independent for each positive s. The finite-error exception on rays explains why an odd-label hypothesis matters. | Contact §2 and an included proof using the scalar method of [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC.md). |
| [All](All.md) | Proposed extension to the entire family of dyadic dilations, also for its odd part separately. | Uses substantial written inputs from [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALL_DILATIONS.md). Read the qualification in All. |
| [Progressions](Progressions.md) | A common odd count in an elementary routing construction transfers the test to every arithmetic slice. | Transcendence on one slice uses only Pair §1. Independence of all its dilations uses All. |
| [SliceContact](SliceContact.md) | Polynomial contact bound on every fixed slice, with large exponents. A linear dimension lower bound follows on every slice for finite trit machines. | Contact, Pair §1 and the elementary routing construction. |

The most direct proof target left by these tests is an upper
bound. For the eventual-arrival-at-1 label, construct nonzero
polynomials of total degree $o(N^{1/3})$ vanishing on its
generating series modulo $z^N$ at arbitrarily high precisions N.
This would settle both cycles and escape by Contact. Alternatively
obtain any algebraic dependence with an actual dyadic dilation by
Pair. Neither upper bound is proved. The finite-error example at
the end of All shows why local recursion alone cannot supply
one. The mere existence of an infinite algebraically independent
family in a one-variable Laurent field is consistent.

### Reviewing the longer proof

1. [Arcs](Arcs.md) replaces the input of PR 238 by the odd
   generating function. Its eleventh dilation is in the first
   relative cube layer by a finite inverse lift. The characteristic
   and the spatial substitution have exchanged roles.
2. [Edges](Edges.md) treats the two possible sublinear growth
   cases by Gauss division and a common list of binary projections.
   The distinct offsets modulo $3^q$ exclude cancellation at the
   extremal terms.
3. [Escaping](Escaping.md) converts the formal odd coefficients
   to the positive **unit** series, including the even terms.
   It checks the numerical hypotheses of the earlier field and
   pole arguments. This is an exclusion of escaping **coefficients
   in a hypothetical algebraic deformation**. It does not exclude
   escape of an ordinary Collatz start.

## 2. What the GL source suggested

[GLSources](GLSources.md) maps specific files and statements at
[constantterm/gln, 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
The main lead came from compact p-adic digit matrices. The other
routes concern periods from local characters, entropy and majority,
and digit carries. The comparison distinguishes the supplied
objects in the GL construction from the inputs still missing in
the Collatz problem.

* [CompactMachines](CompactMachines.md) gives a Banach argument
  for uniform finite-state approximation of bounded scalar
  observables of compactoid digit operators. In particular a
  separated representation of the positive basin would suffice
  for Collatz. [Progressions §5](Progressions.md) extends this
  sufficiency to a representation restricted to any one arithmetic
  progression, in any base.
* [Discount](Discount.md) excludes every nonzero bounded
  p-adic first-hit discount except the desired value one.
  Small discounts give finite automata at each fixed accuracy,
  so approximation by itself is insufficient.

## 3. The same rational incoming table at three places

Let the positive gaps $g_i$ have weights $2^{-g_i}$,
$B_i=\sum_{j\le i}g_j$ and
$h_n(y)=3^n\Pr(\sum_{i=1}^n3^{i-1}2^{-B_i}\equiv y\bmod3^n)$.

* [Ternary](Ternary.md) computes the exact first varying trit
  of the increments and the 3-adic Lipschitz limit H.
  [Ramification](Ramification.md) gives the obstruction at
  $z=-1$ to a compact trit machine for H.
  [Order](Order.md) gives quadratic contact at $z=1$ and a
  linear lower bound on dimension for its finite tables of
  differences. [OneLevel](OneLevel.md) sharpens the stabilization
  to one extra trit and almost doubles that lower bound.
  [Sections](Sections.md) gives linear independence
  of the unit sections over algebraic functions, with the lower
  levels removed, and a Baire-category obstruction to derivatives
  on every unit ball.
* [Dyadic](Dyadic.md) classifies the support of the normalized
  2-adic limit. For the ordinary odd map S it gives
  $v_2 h_n(S^n x)\ge\sqrt{2n}-O_x(1)$ at every positive odd
  launch x. Large real denominators impede a direct transfer.
* [Collision](Collision.md) and [Tail](Tail.md) use the proposed
  analytic input [PR 246, Transfer (4)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md).
  The scalar collision and limiting tail laws are already in
  [PR 237](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md).
  The comparisons here retain the entire address and address
  finite depth, including an absolute-error Gaussian transition
  for the high sets. These are distributional statements.
* [Paths](Paths.md) records other attempts, duplicate arguments,
  and why bounds for moving ordinary representatives are still
  missing.

## 4. Replays

Use Python 3 with assertions enabled from this directory.

```sh
for f in *_check.py; do
  echo "Running $f"
  python -B "$f" || exit 1
done
```

[replay.txt](replay.txt) contains the output of this run.
The ten scripts use only the Python standard library. Their
headers or linked notes specify the finite identities tested.
In particular [edges_check.py](edges_check.py) checks the
arithmetic of the inverse offsets, finite trit lifts and unit
path blocks. [progressions_check.py](progressions_check.py)
checks the trit graph and modular separation on 82 moduli plus
five higher trit depths. These tests do not verify a
transcendence result, a limiting estimate, or a global orbit
assertion.
