# Many exact three-term representations over a logarithmic window

**Proposed written theorem.** Use the positive odd Collatz equations
\(2^{a_i}x_{i+1}=3x_i+1\) with \(a_i\ge1\), and set
\(\gamma=\log_2 3\). Consider M consecutive distinct odd integers on
one such path, all in \([S,4S)\), and take \(S\to\infty\). The same
arguments apply to a primitive lap. Let
\[
 N=\lceil\log_3(32S)\rceil,\quad
 Y_i=2^{g_i}x_i\in[2S,4S),\quad c_i=2^{g_i}\in\{1,2\},\qquad
 b_i=a_i+g_i-g_{i+1}.
\]
The word at a launch i consists of the next N tags c, using only launches
with all N transitions and the endpoint present. Write
\[
 d=(2\gamma-3)\log_3(64/20)+(2-\gamma)\log_3(729/93)
      =0.95779142\ldots<0.9578 .
\]

* For **every** set of H launches with a common list of windings b, at
  least \(H^6 S^{-d-o(1)}\) ordered sextuples of launches obey, for
  all \(0\le j<N\),
  \[
    \sum_{l=1}^3 c_{i_l+j}=\sum_{l=4}^6 c_{i_l+j},\qquad
    \sum_{l=1}^3 Y_{i_l+j}=\sum_{l=4}^6 Y_{i_l+j}.
  \]
  The second equality also holds at \(j=N\). In particular one
  prescribed list of three-term tag sums has at least
  \(H^3 S^{-d-o(1)}\) representations by ordered triples.
* If \(M\ge S^{1/3-o(1)}\), then for some common calendar and fixed
  total trajectory of the three labels there are
  \(\ge S^{0.0422}\) different ordered representations for large S.
  More generally one can cover all but \(S^{d/3+o(1)}\) launches by
  disjoint sets of at most six launches. Each set realizes a
  nontrivial simultaneous identity of the displayed kind, with
  either two or three terms per side and **no common launch on the
  two sides**. Repetition on one side is permitted. Disjointness
  refers to launch indices, not the successive windows.
* There is a version allowing occasional states of arbitrary height
  above \(4S\), proved below. The counting proof makes no assumption
  about uniformity or independence of observed tags.

The standard application of the second claim to a primitive cycle of
minimum S uses the same **source-qualified** input as
[PR 229, Parity Rank](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PARITY_RANK.md),
the bound on the irrationality exponent of \(\gamma\) asserted in
[Chudnovsky, Theorem 11.1](https://arxiv.org/abs/2610.28079). Indeed
\(0<\sum a_i/M-\gamma\le 1/(3S\log 2)\) on a cycle, so the asserted
exponent gives \(M\ge S^{1/3-o(1)}\). The finite energy bound is
independent of that input.

## The product code

Write \(u_i=\log_2(Y_i/(2S))\). Then
\[
 2^{b_i}Y_{i+1}=3Y_i+c_i,\qquad
 u_{i+1}=u_i+\gamma+\epsilon_i-b_i,\qquad
 0<\epsilon_i=\log_2(1+1/(3x_i))<1/S .
\]
Thus \(b_i\in\{1,2\}\), the ones are isolated and any N consecutive
windings sum to \(N\gamma+O(1)\). Pair each 1 with its successor,
if present. On the pair, the possible tags minus one are 00, 01 and
11 since \(a_i=b_i+g_{i+1}-g_i\ge1\). We have
\((2-\gamma)N+O(1)\) such ternary letters and
\((2\gamma-3)N+O(1)\) singleton binary letters. This is the calendar
and triangle coding of
[PR 229, Prefix Spread](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PREFIX_SPREAD.md).
The ordered-pair bound there assumes uniqueness of each nonzero
difference. Here we count six-word identities with free multiplicity.

In each letter encode one symbol by a distinct coordinate unit
vector in \((\mathbb Z/4)^a\), where \(a=2\) or 3. Concatenate
these vectors in the direct product G. Equality of the sums of three
codewords is exactly equality of the occupancy counts in each
letter because a count is at most three. It implies equality of the
three-term sums of the tags on every date. Conversely the three
patterns in a triangle are affinely independent, and the same
holds on a singleton, so these tag sums specify the counts.

## Energy on a transitive support

For any probability density f on the finite additive group G with
counting measure, let \(T_fv=f*v\) be convolution and
\(S_fv(x)=\sum_y f(y)v(x+y)\) its adjoint. Define
\[
 E(p,q,r)=\|T_p T_q r\|_2^2 .
\]
Let u be the uniform distribution on the **entire product code**.
Take any f supported there. I claim
\[
                         E(f,f,f)\ge E(u,u,u).                  \tag{1}
\]
For the first step note that \(S_u S_u T_u T_u u\) is constant
on the support of u. Indeed the independent permutations of the
coordinate slots in each letter are additive automorphisms, preserve
u and act transitively there. By adjunction,
\[
 \langle T_u T_u f,T_u T_u u\rangle
     =\langle f,S_u S_u T_u T_u u\rangle=E(u,u,u).
\]
Nonnegativity of the squared difference gives
\(E(u,u,f)\ge E(u,u,u)\). For arbitrary p,q,r, commutation of the
translation operators and adjunction give
\[
 E(p,q,r)=\langle S_p T_p r,S_q T_q r\rangle,\qquad
 2E(p,q,r)\le E(p,p,r)+E(q,q,r).
\]
Use first \((p,q,r)=(u,f,u)\), then \((u,f,f)\). By symmetry of E
this proves \(E(f,f,f)\ge E(u,f,f)\ge E(u,u,f)\), as required.
The proof permits arbitrary dependences between the letters.

On a single alphabet of size a the ordered triples have occupancy
multiplicities 1, 3 and 6 according as one, two or three distinct
symbols occur. Thus the number of pairs of triples having equal
occupancies is
\[
                      a+9a(a-1)+36\binom a3.
\]
This is 20 for a binary letter and 93 for a ternary one. Under u
the collision probabilities multiply, yielding exactly
\((20/64)^{n_2}(93/729)^{n_3}=S^{-d+o(1)}\) for the indicated
numbers \(n_2,n_3\) of letters. The integer inequalities at the
end of [TripleEnergy.lean](TripleEnergy.lean) check the stated
strict upper bound for d. In particular they use
\(1.584962<\gamma<1.584963\).

## Passing to physical equalities and disjoint supports

Apply (1) to the empirical law of a uniform launch from the given H.
For a matched sextuple write \(D_j\) for the signed difference of
the two label sums at date j. The matched tag sums give
\[
                     2^{b_j}D_{j+1}=3D_j .
\]
In this equation b is indexed within the common window. Both
\(D_0,D_N\) are integers and \(2^{\sum b_j}\ge3^N/2\ge16S\).
Thus that power of two divides \(D_0\), of magnitude at most \(6S\).
Consequently \(D_j=0\) throughout. The energy conclusion follows.
The maximum multiplicity assertion follows by bounding the sum of
squared representation counts by the maximum times \(H^3\).

There are \(S^{o(1)}\) calendars. Indeed partition the phase interval
at the points \(-j\gamma\) and \(-j\gamma-N/S\) modulo one for
\(0\le j\le N\), keeping the cut points separately. On a resulting
piece the floor determining a cumulative winding can vary only at
one of the dates with unperturbed phase within \(N/S\) of an integer.
Any two such dates have distance tending to infinity, by irrationality
and the fact that \(N/S\to0\). There are therefore \(o(N)\) choices
of dates at which a binary decision may be needed, uniformly on
the pieces. This yields the calendar bound and the large-class
conclusion.

A class with only trivial triples, where the two ordered triples are
permutations, has at most \(6H^3\) matched sextuples. By (1) this
requires \(H\le S^{d/3+o(1)}\). In each class repeatedly choose a
nontrivial identity, cancel shared indices and remove the indices that
remain. There must be at least two terms on each side after
cancellation, since distinct launches have distinct odd parts. The
unremoved set has the preceding bound. Summing over calendars
retains the exponent.

## Allowing sparse excursions

Assume \(x_i\ge S\) throughout and at most \(M/4096\) dates satisfy
\(x_i\ge4S\). For \(M\ge S^{1/3-o(1)}\) a positive fraction of the
launches have unmarked start and endpoint and at most
\(N/1024\) marked departures. This follows by double counting the
marks in all windows. Fold as before, now permitting negative g on
marks. The equations and the calendar bound are unchanged. In
addition to the calendar specify the locations of marks, their
grades and the unmarked tags of every pair touching a mark. In a
run of r marks write \(h=-g\), starting at zero before the run.
At each step \(h\) increases by at most one because
\(a_i\ge1\) and \(b_i\le2\). The r nonnegative deficits from
unit increments sum to at most r, giving at most
\(\binom{2r}r\le4^r\) possibilities. This coding is also used in
[PR 234, Wiener](https://github.com/GettysburgResearch/collatz/blob/7a521357da683410d34f8963ebe83f1968a6d4cf/research/integer-fibres-20261212/cycles/WIENER.md).

With \(\delta=1/1024\) and binary entropy \(h_2\), the total number
of classes is at most
\[
 2^{N(h_2(\delta)+3\delta+o(1))}
       \le S^{0.01+o(1)} ,
\]
using \(h_2(\delta)\le\delta\log_2(3/\delta)\) and
\(\gamma>1.58\). Delete frozen letters in the product code. This
can only increase its reference collision probability. The two
endpoint sums are integral even if some intermediate labels are
dyadic fractions, so the same divisibility proof applies. Thus
one common list of tag totals has at least
\(S^{1-0.03-d-o(1)}\ge S^{0.0122}\) ordered representations,
and disjoint identities cover all but
\(S^{d/3+0.01+o(1)}\) of these retained launches.

## Remaining step and check

These identities belong to all dates of a common logarithmic
window. Extending them automatically into a longer past is not
justified. In a three-against-three comparison the signed tag sum
can be 3 or -3, which defeats unique reversal by reduction modulo
three. An upper bound on the actual multiplicity of long matched
triple lists remains open.

Run `lean -DwarningAsError=true TripleEnergy.lean` with Lean 4.36.0
and Mathlib on the module path. The kernel checks cover the exact
transitive-support minimization on a finite additive group,
the single-letter counts and numerical margins. All printed axioms
are standard. Run `python -B check_triples.py` for the separate
finite tests of product words and physical windows.
