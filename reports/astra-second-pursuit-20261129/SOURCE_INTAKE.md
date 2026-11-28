# Initial source intake — second pass

Read-only GitHub snapshot taken after the renewed pass began.

## Live repository

Main: ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a.
PR222: 27f3b98e3f00e910b1e469947fb8087468f7503a.
PR221 new final head: eaa4ecb79f44e35d3258530e13f746b5cce1d2f6.
PR218: 960b4252f9a787ab8d25e9e5894cb007d1b08977.
PR217: 3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf.
PR219: b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46.
PR220: 330dc8f7f1f7e970ad52b2835bf151cc71e44030.

The first pass already surveyed the earlier source families; its exact pins
and reviews remain under reports/astra-global-pursuit-20261128. The main
new concurrent material is PR221's closing packet.

## PR221 closing review: read, not blanket acceptance

At immutable head eaa4ecb79f44e35d3258530e13f746b5cce1d2f6 the coordinator
read CHECKPOINT_15_REVIEW.md, FINAL_REVIEW.md, LATE_SOURCE_SCREEN.md, and
the relevant initial sections of the final scientific assessment.

The closing review reports almost-everywhere integer-orbit capture for the
classical LSW entire map on [1,infinity), with doubly exponential normalized
shadowing, and an exact finite interval certificate for the compact first
cell. This captures an integer component without deciding its fate. A
positive-measure basin remains compatible with a hypothetical bad integer.

The review also reports dimension-one real escaping Julia subsets and
nearest real Julia distances of order 1/n, with a parity-address refinement;
these do not imply an escaping ordinary integer. New interpolation controls
preserve full binary parity cylinders while introducing additional cycles.
Their perturbation bounds and low-range agreement constraints are explicit.

A late native inverse-row result retains each fixed grade's reciprocal
height profile at one moving ordinary endpoint. It produces a signed
horizon difference requiring an unproved ordinary cancellation bound.

These closing items are initially **review-intake statements** here. Their
full source arguments must be reconstructed before being used as new
mathematical dependencies. No outside or other-branch Lean build was replayed.

## Two operator audits reconstructed from their exact formulas

The full source notes SPECTRAL_OPERATOR_AUDIT.md and
THERMODYNAMIC_OPERATOR_REVIEW.md were fetched at the same pin.

The first treats the literal raw reciprocal-state operator
(Pf)(n)=sum_{C(m)=n} f(m)/m on weighted ell1 with weight n^-sigma.
Every three consecutive raw states have product at least eight; finite
initial factors absorb the polynomial weight, and the standard cycle
supplies an eigenvalue one-half. Thus its spectral radius is exactly one-half,
incompatible with the cited nonzero fixed-vector assertion for that operator.
Rescaling it would change the assertion, not prove termination.

The second treats the genuine odd-map operator
(Lf)(y)=sum_{U(x)=y} (3/2^e(x)) f(x).
On ell1 weighted by x^-s, its spectral radius is (3/2)^(1-s) for 0<=s<=1.
Long genuine all-one-gap prefixes give the matching norm lower. For s>1,
arbitrarily large direct preimages of one make the operator unbounded.
At s=1 the conjugate is a substochastic deterministic transport retaining
3x/(3x+1). Strong stability there is equivalent to no escape through the
ordinary reciprocal-product argument, and does not decide additional cycles.

The source's omitted affine term in a homogeneous logarithmic cycle sum is
also explicit. Every positive cycle has a strictly negative homogeneous
sum; physical periodicity includes the compensating positive affine terms.
These audits are useful exclusions of printed inputs, not a solution.
