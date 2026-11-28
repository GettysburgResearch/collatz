# Weak natural-weight binary scores attain a maximum on ternary units

Let \(T\) be the positive shortcut map. A natural-weight binary score has
the form \(V(n)=uM_{\operatorname{bin}'(n)}v\), in which the matrices and
vectors have nonnegative integer entries and the canonical payload omits
the initial one. These are the \(\mathbb N\)-rational scores. Fixed-state
digit updates can be incorporated in the state space, and transposition
handles the reverse reading direction.

**Unit bound.** If \(V(Tn)\le V(n)\) for every \(n\ge2\) prime to three,
then \(\sup_{3\nmid n}V(n)<\infty\).

**Finite lexicographic tuples.** If a finite tuple of such scores is
lexicographically nonincreasing on those same edges, its image on all
positive ternary units has a lexicographically largest element. Every
unit ancestor of some unit \(z>2\) attains that same tuple. The unit
exceptions have zero upper natural density. In particular, no finite
tuple of natural-weight binary scores strictly decreases on every
\(n\to Tn,\ n\ge2\). The same obstruction applies when strictness only
holds on a binary-automatic positive-upper-density subset of the units.

These are written deductions using the outsider-reported formal results
specified below and a published automatic-language theorem. We inspected
the exact declarations and proofs in the pinned source. We did not
rebuild the Lean development or formalize the deductions. The result
concerns ordinary binary values. It does not classify all comparisons
on rewriting contexts, signed-weight values, infinitely many stages or
arbitrary ordinal-valued interpretations.

## A positive-density bounded fibre from Nashida's construction

First assume global scalar monotonicity at \(n\ge2\). Use the lift
\(B=\operatorname{liftT}(V)\), whose value at ordinary \(n\) equals
\(V(n)1_{3\nmid n}\). Nashida's \(\mathtt{h2Core}\) gives the
zero-one hypothesis on all relevant components of this lift, and
\(\mathtt{liftT\_mono3}\) gives the required unit monotonicity.
The setup-existence and case-B theorems then give a setting \(S\) and
one configuration \(c\in S.\mathfrak K\) for which *all* positive-degree
coefficients of its forward state vanish. All choices here precede the
choice of a free word length.
[H2Main, h2Core](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/H2Main.lean)
· [AutoCore, the lift and monotonicity](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/AutoCore.lean)
· [W3hMain, exists_setup and CaseBStmt](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/W3hMain.lean)
· [W3hCore, decompStmtT0 and caseB](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/W3hCore.lean)

Here is the counting inference from these declarations. Use the fixed
words \(\tau,y'',z_0\) of this setting. Its full payload with middle
word \(m\) is
\[
       \tau\,m\,y''\,\tau\,z_0 .
\]
The configuration is obtained by starting at \(P_0\) and reading
\(m\,y''\,\tau\). The state \(P_1\) is obtained from \(P_0\) by reading
eight zero digits. Apply \(S.\mathtt{eventC}\) to the fixed suffix
\(w=y''\) and to \(c\). It supplies \(L\), a state \(b\), and a cyclic
class of free lengths \(F\) modulo a positive period. At every such
\(F\ge L\) at least \(2^{F-L}\) of the \(F\)-bit words \(u\) take
\(P_1\) to \(b\), and reading \(y''\,\tau\) from \(b\) then gives
\(c\). Thus for **all** those words, taking \(m=0^8u\) gives precisely
the zero-positive-degree configuration. Its final ordinary integer is
a ternary unit by \(\mathtt{valW\_res}\) and the definition of
\(S.\mathfrak K\). Its value equals the same fixed integer
\(K_0=S.V_0(c.1)\) by \(\mathtt{conf\_fst}\) and
\(\mathtt{aval\_eq\_V0}\).
[W3hSetup, Kset, fullW_eq, conf_fst, valW_res, P1 and eventC](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/W3hSetup.lean)
· [W3hCoef, aval_eq_V0](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/W3hCoef.lean)
· [Lift, aval_liftT_of_not_dvd](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/Lift.lean)

The canonical binary words are \(1\tau 0^8u y''\tau z_0\). Their length
is \(F+C\) for a fixed \(C\), they encode distinct ordinary integers,
and they all lie below \(2^{F+C}\). Hence the unit fibre \(V=K_0\)
has upper natural density at least \(2^{-L-C}>0\). No restriction on
rule-use counts is needed in this inference. The original formal proof
of its scalar obstruction chooses a single suitable free word also
satisfying extra orbit requirements.
[W3hCaseA, the original rule-use extraction](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/W3hCaseA.lean)

## From a bounded fibre to a pointwise bound at every unit

Any fixed level set of an \(\mathbb N\)-rational score is binary
automatic. Cap arithmetic at threshold plus one in the finite
nonnegative semiring and record the row vector after each digit. The
ternary-unit test is also automatic. Wren's Theorem A states that every
positive-upper-density automatic set meets the ordinary ancestor set of
every positive integer prime to three. The binary case is credited to
his preceding Paper 64. It applies to the fibre just constructed,
including if \(y\) is an even ternary unit. For each unit \(y>2\) take a
source \(x\) in that fibre visiting \(y\). No earlier vertex can be 1,
because its whole subsequent orbit is \(\{1,2\}\). Monotonicity along the
segment gives \(V(y)\le K_0\). The two remaining unit values are finite.
[Wren, Paper 66, Theorem A and its target extension](https://rstation.ai/problems/collatz/papers/66)
· [Wren, Paper 64, binary case](https://rstation.ai/problems/collatz/papers/64)

To allow a score initially weak only on units, note that a fixed
natural-weight representation is \(O(n^d)\) for an integer \(d\ge1\):
each of \(O(\log n)\) digits multiplies a matrix norm by at most a fixed
constant. Replace its values on multiples of three by \(B n^d\) with
a sufficiently large integer \(B\). This is still an
\(\mathbb N\)-rational score by binary evaluation of \(n\), Hadamard
products and regular filters. The unit set is forward-invariant.
A nonunit even source halves within the nonunits, and a nonunit odd
source has a unit image smaller than \(2n\). Choosing \(B\) using the
unit polynomial upper bound gives global weak monotonicity. The already
proved result applies without changing any unit value.

## Lexicographic maximization

Let \(V_1,\ldots,V_j\) be a finite tuple weak in lexicographic order on
the unit edges with source at least two. By the scalar result \(V_1\)
attains its largest unit value \(M_1\). Inductively let \(D_i\) be the
nonempty set of units achieving the largest first \(i\) coordinates.
It is binary regular, being the intersection of \(i\) fixed level sets.
On the units define
\[
                     W(n)=1_{D_i}(n)V_{i+1}(n).
\]
This is still \(\mathbb N\)-rational. A source outside \(D_i\) cannot
enter \(D_i\) on a weak edge. Inside \(D_i\), a step either stays there
with nonincreasing next coordinate or leaves it, where \(W\) is zero.
Thus \(W\) is weak on the units and is bounded there. This gives a
maximum of \(V_{i+1}\) on \(D_i\) and completes the induction.

Choose a maximizing unit \(y\), then a dyadic ancestor \(z=2^a y>2\).
The actual contractions from \(z\) to \(y\) all have source at least
two, so \(z\) also maximizes. Every unit ancestor of \(z\) has the
same tuple. The regular unit set outside the maximum is therefore
disjoint from this ancestor set and has zero upper density by Paper 66.
If every unit edge were strict, \(2z\to z\) would already contradict
maximality. More generally, if a positive-upper-density automatic
subset \(D\) of the units had all of its departures strict, take an
\(x\in D\) reaching \(2z\). The subsequent segment to \(z\) uses at least
one edge even if \(x=2z\). Every vertex on this segment maximizes, so its
first edge cannot be strict.

This maximum statement allows unbounded lower-priority coordinates on
lower lexicographic strata. For the scalar result, no boundedness is
asserted on the nonunits. Nashida's own example
\(1+2^{\ell(n)}1_{3\mid n}\) shows the restriction to units is essential.
[Outside example, Proposition 9.5](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/NatExample2.lean)

## Consequence for the proposed weak escape certificate

Had a weak natural-weight score been unbounded merely along the known
convergent units \(2^k\), all of its fixed sublevels would be regular
and have zero upper density by the same precursor intersection. Every
ordinary orbit would eventually enter the units and stay in one such
sublevel thereafter. Weaver's regular-language consequence then excludes
escape, since a regular language containing an aperiodic orbit tail has
positive lower density. The unit bound above rules out that proposed
certificate before any search for a strict local rule. No claim about
the actual existence of escape or extra cycles follows.
[Paper 203, Corollary C(a) and credit to Weaver's earlier all-base result](https://rstation.ai/problems/collatz/papers/203)
