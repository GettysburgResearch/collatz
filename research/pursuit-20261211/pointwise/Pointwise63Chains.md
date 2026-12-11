# Bounded changes of the two clocks cannot connect an infinite ordinary tower

**PROPOSED, source-qualified written theorem.** Use the positive shortcut map
\(T(n)=n/2\) at even inputs and \((3n+1)/2\) at odd inputs. Write \(Q_t(n)\)
for the number of odd departures before time \(t\). The proof uses earlier
closed nullity theorems for ordinary corrections, listed below. It makes no
assumption of convergence and does not exclude a positive escaping orbit or
an additional cycle.

## The comparison that fails

Fix finitely many positive integer bases \(b\) and finitely many integer
shifts \(c\ge -1\). Use all positive entries
\[
        x=2^p3^e b+c,\qquad p,e\ge0.
\]
Take \(p=0\) on the unshifted rows \(c=0\), so the same unshifted tower
is not repeated through trivial initial halvings. Keep the parameters as
part of a vertex. Given any fixed finite \(D\), join two vertices when
there are **any** nonnegative clocks \(u,v\) with
\[
 T^u x=T^v x',\quad
 |(u-p)-(v-p')|\le D,\quad
 |(Q_u(x)+e)-(Q_v(x')+e')|\le D.                         \tag{1}
\]
Both clocks can be arbitrarily late. They may differ, and the errors can
change on every edge. No common bound on the total errors along a chain is
assumed.

**Every connected component of this graph is finite.** In particular, no
finite bank of ordinary seeds can cover infinitely many exponents by these
comparisons, even by mixing rows and making arbitrarily many intermediate
comparisons. This applies to the Mersenne row \(2^p-1\), its actual crests
\(3^p-1\), the positive neighbors \(2^p+1\), and unshifted towers at once.
One can include any finite additional set of positive vertices with fixed
integer clock and grade labels. Such vertices only enlarge the finite set of
possible initial exceptions.

For a single escaping component the proof gives more. Either one of the
two bounds in (1), selected separately on each edge, suffices. Even if
the number of links is unlimited, the **net** pair of adjusted changes
between any two linked vertices is bounded in terms of the template
family and the one-edge allowance. This net bound is uniform across
escaping components. For cyclic components the finite bound from the
argument can depend on the cycle.

The need to restrict unshifted initial halvings is real. At fixed \(e,b\),
all \(x=2^p3^e b\) would meet with both errors zero. A uniform bound on
the sizes of the finite components is not asserted.

## Previous results and exact inputs

* [PR221, tripling towers](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/wild/TRIPLING_TOWER_MERGERS.md)
  proves finiteness for an unshifted row at error zero. Its successive
  occupied blocks can be arbitrarily long. [PR228, corner costs](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/CORNER_MERGER_COST.md)
  treats one ordinary base against a shifted tower with bounded total
  errors and proves the strict height inequality used here.
  [PR228, powered comparisons](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/global-induction/UNBOUNDED_PERIODIC_COMPARISONS.md)
  treats chains with a bounded number of powers of fixed dictionary
  words. The present edge condition allows arbitrary parity words.
* Use that the closure of the logarithmic corrections
  \[
    C_t(x)=\log\frac{2^tT^t x}{3^{Q_t(x)}x}
      =\sum_{0\le i<t,\ T^i x\text{ odd}}\log(1+1/(3T^i x))
  \]
  along **simple** positive segments ending at an odd state is a compact
  Lebesgue-null set. After stripping initial halvings their odd states
  form simple odd-map segments with the very same correction.
  [PR212, universal simple-segment correction set](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md)
  supplies the universal form. For finiteness component by component one
  can instead use [PR222, fixed roots and whole escaping components](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md),
  which credits [PR193](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md).
  Taking minus the logarithm preserves compact nullity since the reciprocal
  factors have a uniform positive lower bound. A singular probability on
  a nonclosed null carrier would not suffice. The outside inputs of those
  written results are inherited here.
* [PR227, bounded cofactor extraction](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_a/BOUNDED_COFACTOR_ORDINARY_EXTRACTION.md)
  applies a related rotation argument to a set of allowable precisions
  using the standard first-hit correction set. Here the occupation
  variable is an **integer label attached to each physical vertex**.
  Bounded changes along edges then obstruct an entire chain.
* [PR222, corrected height](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ESCAPE_GAIN_SPECTRUM.md)
  gives the simple-path reciprocal tail used below. A short derivation is
  included. Neither the externally verified high floor nor a numerical
  loss bound is needed.

## 1. Normalization and a more general row theorem

Normalize each vertex by putting
\[
              w=T^p x,\qquad d=e+Q_p(x).
\]
If either meeting in (1) precedes its normalization, append the same
number of steps to both arms until both normalizations have passed.
The added grades agree. The new comparison uses \(w,w'\) at ordinary
clocks \(s,t\), and its errors are
\[
                s-t,\quad d+Q_s(w)-d'-Q_t(w').                \tag{2}
\]
Conversely any comparison of this latter form gives (1) after restoring
the two initial paths.

We prove the result for arbitrary indexed positive integer vertices
\((w,d)\) with the following three properties.

1. Only finitely many vertices have \(d\) below any given bound.
2. The positive numbers \(w/3^d\) have just finitely many possible
   limit points along sequences of distinct vertices, all positive and
   finite. They stay in a compact subset of \((0,\infty)\).
3. The vertices have finitely many types. In each infinite type,
   \(w/3^d\to b\) for one \(b>0\), and \(w+1\ge b3^d\) eventually.

For the displayed ordinary rows the first \(p\) parities of \(x\)
are the signed shortcut parities of \(c\), by congruence modulo \(2^p\).
Consequently
\[
             w=3^d b+T^p c.
\]
The signed inputs needed here are \(-1\) (fixed), zero (fixed), and
positive integers. The inequality in property 3 follows. For a positive
integer \(c\), its odd count tends to infinity, since repeated halving
alone cannot continue on positive integers. With \(q=Q_p(c)\), its affine
remainder after \(p\) steps is at most \((3/2)^q-1\). Indeed even steps
only halve that remainder, and each odd step acts on it by
\(r\mapsto(3r+1)/2\). Thus
\[
       0<T^p c/3^d\le c/(2^p3^e)+2^{-q}3^{-e}.
\]
These observations verify all three properties, including for \(-1\)
where \(q=p\). No restriction on the unknown eventual behavior of a
positive shift was used.

## 2. Sparse integer labels

In either type of ordinary Collatz component below, choose a common
reference and assign each vertex integers \(P_w,R_w\) such that
\[
          P_w\log 2-R_w\log 3
            =\log(w/3^d)+C_w-L.                            \tag{3}
\]
Here \(L\) is fixed in that ordinary component and \(C_w\) belongs to
the compact null correction set. Labels can depend on the attached
parameters, even at repeated physical values.

By properties 1 and 2 the closure of the normalized log inputs is
countable and compact. Its sum with the compact null correction set is
compact and null, being a countable union of its translates. Denote
that sum by \(K\). Modulo \(\log 2\), every \(-R_w\log 3\) therefore
belongs to one translate of the image of \(K\), still compact and null.
Irrationality of \(\log 3/\log 2\) makes the set of possible \(R_w\)
have upper Banach density zero, uniformly in the translating phase.
Indeed cover the compact null set by a continuous majorant of arbitrarily
small integral and use uniform convergence of rotation averages. The
latter follows for trigonometric polynomials from the finite geometric
sum, and for continuous functions by uniform approximation.

Here is the elementary chain consequence. For each fixed \(B\ge1\)
there is a length \(M\) such that every integer interval of length
\(M\) contains a run of \(B\) consecutive unoccupied labels. Otherwise
partition such an interval into full blocks of length \(B\) to contradict
the uniform density bound. A path changing \(R\) by at most \(B\)
at each step cannot cross such a run. Its total range in \(R\) is therefore
uniformly bounded. Then (3) and bounded diameter of \(K\) bound its range
in \(P\) as well. To prove finiteness it remains to bound the single-edge
changes in \(R\) and to check that every fixed pair of labels occurs at
only finitely many vertices.

## 3. An escaping component

Fix an ordinary reference \(z\) in the component. Every orbit here is
simple and tends to infinity. Put
\[
 H(w)=w\exp C_\infty(w),\qquad C_\infty(w)=\lim_t C_t(w).
\]
The simple-path reciprocal tail tends uniformly to zero above a growing
floor. To see this, count a simple orbit's visits in
\([2^n,2^{n+1})\). Each starting point has a different length-\(n\)
parity word, since equal words force congruence modulo \(2^n\).
There are at most \((5/2)^n(3/2)^{-3n/5}\) words with at least
\(3n/5\) ones, by binomial weighting. With fewer ones the endpoints
are at most \(2\cdot 3^{3n/5}+(3/2)^n\). These endpoints are distinct
on the simple orbit. Both exponential bases in these bounds are below
two. Divide by \(2^n\) and sum the remaining geometric tails. This proves
the assertion and in particular finiteness of \(C_\infty\), which belongs
to the closed correction set by taking the limit at odd endpoints.

The forward law is
\(H(T^s w)=3^{Q_s(w)}2^{-s}H(w)\), and \(H(w)>w+1\).
For strictness subtract the affine monomial from \(T^t w+1\) using
\[
 T(x)+1=
 \begin{cases}
  3(x+1)/2 & x\text{ odd},\\
  (x+1)/2+1/2 & x\text{ even}.
 \end{cases}
\]
The normalized value starts at \(w+1\) and increases strictly at the
first even departure. Such a departure exists because otherwise
\(2^t\mid w+1\) for all \(t\). The limit of the normalized value is
\(H(w)\), since \(T^t w\to\infty\).

Choose any actual meeting \(T^a w=T^b z\) and put
\[
       P_w=a-b,\quad R_w=d+Q_a(w)-Q_b(z),\quad L=\log H(z).
\]
The forward law proves (3). The label pair is independent of the meeting
by unique factorization of powers of two and three. The differences
across any edge equal (2) by that same law. Even one bound on (2)
bounds the other, since (3) puts their log combination in \(K-K\).

Suppose infinitely many vertices share one pair. Pass to a single type
with limit \(b_0\). The ordinary grade of \(w\) relative to \(z\) is
\(g(w)=Q_b(z)-Q_a(w)=d-R_w\), well defined by the same uniqueness,
and goes up by the number of odd departures along the future. It tends
to positive infinity on this sequence of vertices. Their **whole futures**
therefore avoid every fixed finite set eventually, because each of its
members in this component has one fixed grade. The reciprocal tail
just proved yields \(C_\infty(w)\to0\). Now (3) makes
\(H(w)/3^d\) constant on this pair of labels, so this constant is
\(b_0\). This contradicts \(H(w)>w+1\ge b_0 3^d\) on every sufficiently
late vertex. Thus each pair is occupied only finitely often, as required.

## 4. A component with a positive cycle

Choose one odd cycle point \(z\), with primitive shortcut period \(A\) and
odd count \(J\). Let \(a_w\) be the first visit of \(w\) to \(z\) and
write
\[
 P_w=a_w,\quad R_w=d+Q_{a_w}(w),\quad C_w=C_{a_w}(w),\quad L=\log z .
\]
The defining product gives (3). The segment to the first visit is
simple. Since \(R_w\ge d\), every fixed pair has finite occupancy.

Extend a meeting by equal steps until both arms reach \(z\). The two
errors in (2) are unchanged. The resulting pair differs from
\((P_w-P_{w'},R_w-R_{w'})\) by \(h(A,J)\) for an integer \(h\).
The lap correction \(\Delta=A\log2-J\log3\) is strictly positive
because the cycle has an odd departure. Hence
\[
        |h|\Delta\le \operatorname{diam}(K)+D\log 6 .
\]
This bounds the label jumps for the given cycle, however many common
laps are appended. Section 2 finishes the proof.

## Consequence and limit

On any fixed unshifted tower, any scheme that connects a fixed seed
to infinitely many exponents through (1) must allow arbitrarily large
errors on individual links. The conclusion holds even if all involved
integers reach one. For an escaping component, every such chain scheme
would need edges on which **both** errors are simultaneously arbitrarily
large. Establishing an infinite bounded-error family is consequently
unavailable as a general descent strategy. The argument does not show
that one exceptional ordinary source must supply such a family, and it
does not exclude mergers whose two errors grow without bound.

## Formal verification boundary

[The Std-only Lean file](Pointwise63Chains.lean) proves the shifted
finite strict inequality, the lower side of normalization, the full
two-clock meeting transformation, the construction and uniqueness
of the relative odd grade at a nonrepeating reference, exclusion of
a specified finite low set above its grades, and the discrete walk
barrier. Its `Pointwise63.physical_finite_components` applies the barrier
to actual meetings on a nonrepeating component. It **assumes** the
finite occupancy of bounded grade ranges and the integer gaps. In the
written argument those hypotheses follow from Sections 2 and 3, and
changing the additive origin of the grade only translates the labels.
Compact nullity, irrational rotation, the limiting heights, and the
cyclic component proof are outside the Lean file.

The file was compiled locally with Lean 4.36.0 and warnings as errors.
Separate imports and axiom checks on the ten selected declarations used
only standard Lean axioms.
