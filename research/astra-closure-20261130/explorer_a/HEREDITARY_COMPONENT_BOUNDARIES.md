# Adjacent component boundaries at every binary refinement

**Priority.** PR182 already constructed the oriented hereditary child, proved that successive zeroes after the first one are separated by an odd number of ones, transported exact boundaries to the tripled cut at every zero, and exhibited compensating births. PR221 states the full counted forbidden-factor test and obtains Hausdorff dimension at most \(\log_2(63)/12=0.49810666\ldots\). The finite 13-bit graph below independently bounds upper box dimension by \(0.49774350\ldots\). The unique-child, forbidden-word, isolated-zero, strict sub-half and selected tripling conclusions are prior. The last section calculates with actual birth counts and identifies almost-everywhere repeated births on the individual real rays. The earlier published signed sibling-variation zero-one theorem already gives the density implication used by the summability criterion. [PR182, ordered boundaries and tripling](https://github.com/GettysburgResearch/collatz/blob/a30402b7849c437edf245974d9f436d1f105e08e/research/high-variance-closure-20261124/BOUNDARY_RAYS.md) · [PR221, strict Hausdorff bound and exact ternary transport](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md) · [Lean Assurance Lab, signed sibling variation](https://rstation.ai/problems/collatz/papers/212).

**Status.** The refinement and factor exclusions are elementary written deductions. The dimension estimate uses the attached exhaustive integer certificate. The final equivalence uses previously reported natural-density and positive predecessor-density theorems. The Collatz conjecture remains open.

Let \(T(2n)=n,\ T(2n+1)=3n+2\). For any binary invariant mark \(f\) on the positive integers, \(f(Tn)=f(n)\), we have
\[
 f(2n)=f(n),\qquad f(2n+1)=f(3n+2).
\]
Take \(B(n)=|f(n+1)-f(n)|\). If \(B(n)=1\), precisely one of \([2n,2n+1]\) and \([2n+1,2n+2]\) has unequal endpoints. Its left and right marks are respectively \(f(n)\) and \(f(n+1)\). Iterating gives a unique binary sequence \(d_1d_2\ldots\), indices \(n_0=n,\ n_{j+1}=2n_j+d_{j+1}\), and nested closed intervals \([2^{-j}n_j,2^{-j}(n_j+1)]\) with a common single real point. Retain the sequence to distinguish the two expansions of a dyadic endpoint. Both integer endpoints at **every** depth retain their distinct original marks.

## A uniform fractal restriction on every such tail

For a word of length \(h\) let \(r\) be its usual binary value, allowing initial zeroes. Let \(Q_h(x)\) count the odd departures at times \(0\le t<h\), using \(T(0)=0\) when computing residues. Exclude a word if
\[
             (Q_h(r),T^h r)=(Q_h(r+1),T^h(r+1)).
\]
Indeed \(T^h(2^h m+r)=3^{Q_h(r)}m+T^h r\); the same identity applies to \(r+1\), including \(r+1=2^h\). The two neighbors then lie in the same component for **every** positive lift. Any contiguous factor of \(d_1d_2\ldots\) ends at some \(n_j\) whose low bits are precisely that factor. Thus none of these exclusions can occur anywhere in the sequence. This factor test concerns the successive inherited boundaries. High digits of an arbitrary isolated integer with \(B(n)=1\) need not have that ancestry.

In particular \(100\) is excluded because \(4,2,1,2\) and \(5,8,4,2\) have one odd departure each. After a first digit one, there are no two consecutive zeroes. The constant sequences pass the residue tests at all lengths: on all zeroes the grades of \(0\) and \(1\) differ, and on all ones the grades of \(2^h-1\) and \(2^h\) differ.

The set of **all symbolically permitted tails**, independent of any source, has upper box dimension strictly below \(1/2\) in the real binary coordinate. To prove this using only words up to length 13, construct \(S_h\) recursively. Require a word's prefix and suffix of length \(h-1\) both in \(S_{h-1}\) and require its full word to pass the endpoint test. Start with the empty word. The 13-bit survivor count is 313. Draw an arrow from each survivor to each survivor obtained by shifting it left one bit and appending zero or one. The maximum number of directed paths of length 240 from a single state is exactly
\[
       M=913216745954718122916264986247941255 < 2^{120}.
\]
The [exhaustive checker](check_hereditary_interfaces.py) starts every row count at one and performs 240 unweighted neighbor sums, retaining arbitrary-precision integers. [Exact counts](../../../reports/astra-closure-20261130/explorer_a/hereditary_interface_certificate.json). A word of length \(13+240k\) has at most \(313M^k\) choices, irrespective of longer forbidden factors. Each such cylinder has real length \(2^{-13-240k}\). Bounded remainders in the word length cost at most \(2^{239}\). The upper box dimension is at most \((\log_2 M)/240<1/2\). This bounds an explicit compact cover. Countability of the actual single cut attached to each starting integer would by itself give no such bound on the universal symbolic language.

## Tripling a boundary at an exact occurrence of 01

Suppose \(d_{j+1}d_{j+2}=01\), with \(a=n_j\). The two successive midpoints \(2a+1\) and \(4a+1\) have respectively the right and left endpoint marks. The first has the mark of \(3a+2\). The second has the mark of \(6a+2\) and hence \(3a+1\). Thus \([3a+1,3a+2]\) is another genuine boundary with the original orientation.

If a one has already occurred in the sequence by the first digit of that 01 pair, the remaining fractional binary tail starts with 01 and has no consecutive zeros. Its real value \(r\) belongs to \([1/3,1/2]\), by comparison with \(0.010101\ldots\); equality at the upper end is allowed for a tail \(0111\ldots\). Consequently the triple of the original real cut lies in \((3a+[1,2])/2^j\) at this date. The same conclusion holds whenever the given 01 is followed by a tail with no consecutive zeroes, even if it was the first one. This produces particular genuine intervals on the triple. Their unique future hereditary paths need not coincide. At a general date we lack opposite labels at the two adjacent grid endpoints around the triple. A full multiplication-by-three invariant exceptional set does not follow.

## A summability criterion on exact dyadic births

Use \(f(n)=1\) if \(n\) reaches one and \(0\) otherwise. A birth occurs in the parent with left endpoint \(n\) exactly when
\[
  f(n)=f(n+1)\ne f(3n+2).
\]
At such a parent both children have a boundary. An inherited boundary has exactly one boundary child, and every remaining parent has zero. Let \(E_k\) and \(C_k\) count respectively boundaries and births for \(2^k\le n<2^{k+1}\). Then \(E_{k+1}=E_k+2C_k\). In particular convergence of \(\sum_k2^{-k}C_k\) and \(\sum_k2^{-k}E_k\) are equivalent, by multiplying by \(2^{-k-1}\) and summing the resulting geometric recursion. Each is equivalent to convergence of the corresponding integer harmonic sum.

In the cited ordinary density framework, full Collatz is equivalent to
\[
   \sum_{\substack{n\ge1\\ f(n)=f(n+1)\ne f(3n+2)}}\frac1n<\infty .
\]
In fact if there is a counterexample, almost every \(y\in[1,2)\) encounters infinitely many births on its downwards binary path \(n_k=\lfloor2^k y\rfloor\). Let \(p\) be the natural density of starts reaching one. Its existence is an external input, as is positive lower density of the visiting cone of every fixed positive ternary unit. The latter gives \(p>0\) at 1. Any nonconverging orbit eventually contains an odd ternary unit, whose cone gives \(p<1\). These conclusions cover both types of nonconvergence. [Natural density of convergence, Corollary 4](https://www.preprints.org/manuscript/202610.2552) · [Mazur's positive predecessor-density theorem and external formalization receipts](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html).

Natural density implies that \(f(\lfloor2^k y\rfloor)\) tends weakly to \(p\) against every \(L^1\) test on \([1,2)\). For intervals this is the difference of the two counting-function asymptotics, followed by approximation of tests by step functions. On the measurable set where the marks are eventually zero, bounded convergence gives limiting integral zero, while weak convergence gives \(p\) times its measure. Its measure is zero. The eventual-one set has measure zero by the same argument with the complementary mark. Thus almost every path changes its mark infinitely often, even though each fixed dyadic rational has eventually constant marks under the floor convention.

Except at a countable set of points, infinitely many changes require infinitely many births on this very path. Otherwise start below its final birth. If its current interval is flat, with equal endpoint marks, absence of further births keeps it flat with those same marks forever. If its current interval has a boundary, the path either eventually enters its flat child or follows the unique inherited boundary for all future time. There is at most one real of the latter type for each possible starting interval. Thus the birth limsup has full measure in the counterexample case. Its \(k\)-th event has measure \(2^{-k}C_k\), forcing the divergent sum, without assuming independence. Under universal convergence there are no births at all.

A binary certificate that the middle arm merges with one of its neighbors would preclude an actual birth. Its raw nonmerger probability, however, cannot have a summable bound in the number of exposed bits just from both neighbors being available. On \(n=8m+4\) the two ordinary neighbors merge after three ticks at \(3m+2\), with grade one. The middle test arm \(3n+2\) is then at \(27m+17\), with effective grade three when its initial multiplier three is counted. The remaining pair starts with a grade gap of two. Under fresh uniform binary digits of \(m\), on each subsequent bit the two grade increments are either equal or complementary. In the latter case the sign of the difference step is conditionally fair. Up to its first zero gap the process is a simple symmetric walk slowed by possibly past-dependent waiting times. Its chance of staying positive for \(t\) ticks is at least the two-start walk survival through \(t\) nonzero moves, of order \(1/\sqrt{t+1}\). Yet the actual marks could subsequently agree. A proof that true births have finite harmonic mass, or that the forbidden survivor paths cannot carry an ordinary inherited boundary, remains missing. No infinite statement here was formally compiled.
