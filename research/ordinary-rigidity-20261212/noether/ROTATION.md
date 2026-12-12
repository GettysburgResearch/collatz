# A square-root weight in the ordinary disagreement criterion

**PROPOSED written theorem with named analytic inputs.** Work on positive
integers with the shortcut map \(T(2n)=n\), \(T(2n+1)=3n+2\). Suppose
\(f\) is binary and \(f(Tn)=f(n)\) above a fixed cutoff.
For \(s\ge1\) define a circle profile and its rotation defect
\[
 F_s(t)=f(\lfloor 2^{s+t}\rfloor),\quad 0\le t<1,\qquad
 R_s=\|F_s(\cdot+\gamma)-F_s\|_1,\qquad \gamma=\log_2 3 .
\]
Use Haar probability on the circle. If both colors have positive lower
natural density, then
\[
 \boxed{ \sum_{k\ge2}{R_k\over\sqrt k}=\infty.}                    \tag{1}
\]
In fact for **every** strictly increasing sequence of integer levels
\(k_i\ge2\) with \(\sum k_i^{-3/8}<\infty\),
\[
 \sum_i \sqrt{1+k_{i+1}-k_i}\ R_{k_i}=\infty.                       \tag{2}
\]
Counted synchronization gives \(R_k=O(k^{-1/2})\).

For \(f=1_{\{\text{reaches 1}\}}\) full Collatz convergence is therefore
equivalent to *finiteness* of any one of the following three series,
with \(w(n)=1/(n\sqrt{\log(2n)})\):
\[
 \sum_{\substack{n\ge1\\f(n)\ne f(n+1)}}w(n),\qquad
 \sum_{\substack{n\ge1\\f(2n)\ne f(2n+1)}}w(n),\qquad
 \sum_{\substack{n\ge1\\f(n)=f(n+1)\ne f(3n+2)}}w(n).              \tag{3}
\]
For example, an upper bound \(O(X/(\sqrt{\log X}(\log\log X)^{1+\epsilon}))\)
for any one count through \(X\) would suffice. The elementary harmonic
criterion uses the larger weight \(1/n\).
[Paper 212, dyadic siblings](https://rstation.ai/problems/collatz/papers/212/v1)
and [PR217, adjacent boundary](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/collision/DYADIC_BOUNDARY_ZERO_ONE.md)
give the earlier criterion.
[PR226, births](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_a/HEREDITARY_COMPONENT_BOUNDARIES.md)
gives the corresponding binary birth recursion. The improvement over
these criteria comes from comparing **whole logarithmic profiles at
distant octaves** up to one deterministic rotation.

## Inputs and the comparison estimate

For all integers \(L\ge k\) sufficiently large there is an integer
\(j=j(L,k)\), independent of the coloring, such that
\[
 \|F_L-F_k(\cdot+j\gamma)\|_1
 \ll k^{-3/8}+\sqrt{1+L-k}\ R_k.                                   \tag{4}
\]
The following two estimates suffice. Both are used in
[PR219, moving-band energy, (3)–(5)](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md).
They are source-qualified analytic dependencies here.

* Fixed shifts satisfy
  \[
   {1\over W}\sum_{W\le n<2W}|f(n+h)-f(n)|
       \ll \sqrt{(1+\log(2+h))/\log W}
  \]
  for integers \(h\ge0\). The cited proof uses counted synchronization.
* For \(\psi(n)=1_{n=2\bmod3}-1/3\), any interval \(I\subset[Y,2Y]\),
  \(Y\ge2K,\ K\) larger than the fixed cutoff, and \(|g|\le1,\ |g'|\le K\),
  \[
    Y^{-1}\left|\sum_{n\in I}\psi(n)f(n)g(\log_2 n+b)\right|
       \ll_A(1+\log(Y/K))^{-A}.                                     \tag{5}
  \]
  Only the derivative and value bounds are needed for this step in PR219.
  Explicitly, take \(t=\lfloor\log_2(Y/K)/3\rfloor\) and replace the
  test by \(f(T^tn)g(\log_2 T^tn+t-Q_t(n)\gamma+b)\), where \(Q_t\)
  counts odd departures. All states remain above the cutoff since
  \(T^i n\ge Y2^{-i}\), and the price is \(O(K2^t/Y)\) in normalized
  sum by the exact product over odd departures. Apply the signed joint
  true endpoint and count estimate
  [PR215 (3)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md)
  to the replacement, differencing two cumulative sums. Small \(t\)
  costs only a constant. Partial summation gives (5) with weight \(1/n\)
  in place of \(1/Y\).

For a smooth periodic \(g\) as in (5), put
\[
 U(s,g)= {1\over\log 2}\sum_{2^s\le n<2^{s+1}}
                  {f(n)\over n}g(\log_2 n-s).
\]
Its difference from \(\int_0^1 F_s g\) is \(O((K+1)2^{-s})\), by
integration over the unit cells, including the two incomplete ones.
For \(s>k\) and \(K=2^k\exp(-k^{1/4})\), the exact even terms, the
odd image \(y=(3n+1)/2\equiv2\bmod3\), and (5) give
\[
 U(s,g)=\tfrac12 U(s-1,g)+\tfrac12 U(s-1+\gamma,g)
       +O_A((1+s-k+k^{1/4})^{-A}).                                \tag{6}
\]
Indeed replacing \(1/n=3/(2y-1)\) by \(3/(2y)\), the scaled cutoff
by \([3\cdot 2^{s-1},3\cdot 2^s)\), and the test argument by
\(\log_2 y-(s-1+\gamma)\) costs \(O((1+K)2^{-s})\) in total.
The residue \(2\bmod3\) is exactly the condition for an odd inverse.
Thus (6) retains the same test on each normalized octave, including
its phase.

Start \(S_0=L\) and put \(S_i=L-i+\gamma Q_i\), where \(Q_i\) is now
the sum of \(i\) independent fair bits. Stop at \(\tau=\min\{i:S_i\le k\}\).
The drift is \(-a=-(1-\gamma/2)<0\), and \(k-1<S_\tau\le k\).
The expected visits to each unit interval are absolutely bounded.
After a first visit another one \(t\) steps later requires net increment
at least \(-1\), with probability bounded by \(C e^{-ct}\) by a small
positive exponential moment. Summing errors in (6) over unit intervals
and taking \(A=6\) gives
\[
 \int F_L g=\mathbb E\int F_{S_\tau}g+O(k^{-5/4}).                   \tag{7}
\]
This follows first with the stop truncated, then by bounded convergence.
The stopped walk is auxiliary, with no assumption of fresh ordinary digits.

We have \(\mathbb E\tau\le(L-k+1)/a\) by the first-moment identity
at the bounded stops and monotone convergence. The centered bit sum
\(M_\tau=Q_\tau-\tau/2\) has \(\mathbb E M_\tau^2\le \mathbb E\tau/4\)
by the same truncations and Fatou. The equation
\(S_\tau=L-a\tau+\gamma M_\tau\) gives
\[
 \mathbb E|Q_\tau-j|\ll\sqrt{1+L-k},\qquad
              j=\lfloor (L-k)/(2-\gamma)\rfloor .
\]
For \(s\in(k-1,k]\), \(F_s\) agrees in \(L^1\) with
\(F_k(\cdot+s-k)\) up to \(O(k^{-1/2})\).
In the part crossing the circle seam one compares
\(f(\lfloor x\rfloor)\) and \(f(\lfloor2x\rfloor)\) at \(x\asymp2^k\).
The shift-one estimate and exact doubling supply this error. Since \(L,k\)
and \(\tau\) are integers, the final phase is \(Q_\tau\gamma\bmod1\).
Telescoping rotations in \(L^1\) and applying (7) therefore give
\[
 \left|\int (F_L-G)g\right|\ll k^{-1/2}+\sqrt{1+L-k}\,R_k,
       \qquad G=F_k(\cdot+j\gamma).                                \tag{8}
\]

Use \(g\) equal to a smooth average of \(1-2G\) on scale \(C/K\),
with a nonnegative compactly supported unit-mass kernel. A fixed large
constant \(C\) ensures \(|g'|\le K\). The \(L^1\) smoothing cost is
\(O(k^{-3/8})\). To check this move the rotation into the variable
and put \(H=2^k/K\). For a fixed \(x=2^{k+t}\) away from the circle
seam the averaging moves \(x\) to \(x2^u\), \(|u|\le C/K\).
The integer displacement is \(O(H)\) and the mass of each displacement
is \(O(1/H)\) by monotonicity and the bounded kernel. For negative
displacements shift the summation interval by the displacement. The
fixed-shift estimate on the containing octaves then costs
\(O(\sqrt{\log(2+H)/k})=O(k^{-3/8})\) on average. The seam itself
has measure \(O(1/K)\). Finally
\((F_L-G)(1-2G)=|F_L-G|\) since both arguments are binary.
This proves (4) with no square root lost in passing from weak to strong
comparison.

## The sparse sequence and the three series

If (2) fails, apply (4) consecutively and rotate \(F_{k_{i+1}}\) back
by the cumulative sum of the prescribed rotations. These aligned profiles
are Cauchy in \(L^1\). Their limit is binary a.e., and is invariant under
rotation by \(\gamma\) since \(R_{k_i}\to0\). The irrationality of
\(\gamma\) forces the limit to be a constant by Fourier uniqueness.
The means thus tend to zero or one along the selected levels.
To exclude this using only positive lower *natural* densities, choose a
fixed \(d>0\) below both, and an integer \(b\) with \(2^{-b}<d/4\).
The shift-one estimate and doubling imply
\(\|F_{j+1}-F_j\|_1=O(j^{-1/2})\). Thus means on each of the \(b\)
preceding octaves approach the same constant. Their log and unweighted
means of the opposite color both tend to zero, since the two densities
are comparable on an octave. The earlier prefix has relative length
at most \(2^{-b}\), contradicting the lower density. This proves (2).

If (1) fails, choose \(k_i\) minimizing \(\sqrt k\,R_k\) in
\([2^i,2^{i+1})\). The minimum is at most a constant times the sum of
\(R_k/\sqrt k\) on that interval since \(\sum 1/k\) there is bounded
below. Now \(k_{i+1}\le4k_i\), contradicting (2).

Let \(E_k,D_k,B_k\) count the three kinds of disagreement in (3) in
\([2^k,2^{k+1})\), respectively. For large \(k\),
\[
 R_k\ll 2^{-k}(E_k+E_{k+1}+E_{k+2}).
\]
Indeed for \(x=2^{k+t},n=\lfloor x\rfloor\) the rotated index is
\(m=\lfloor3x/2^r\rfloor\) with \(r=1,2\).
Compare \(f(m)=f(2^r m)\) with \(f(3n+1)=f(n)\) for odd \(n\).
For even \(n\) first pay the difference at \(n,n+1\), then compare
to \(f(3n+4)=f(n+1)\). All remaining distances are bounded by seven,
and each integer difference is charged only a bounded number of times.
This also proves the stated upper bound on \(R_k\) by shift-one fusion.
Thus (1) forces divergence of the first series of (3). At high levels,
\(E_{k+1}\le E_k+2D_k\) by the triangle inequality and
\(E_{k+1}=E_k+2B_k\) by binary refinement. Multiplying by
\(2^{-k-1}/\sqrt{k+1}\) and summing shows either of the other finite
series would force finiteness of the first. The converse under full
Collatz is immediate. If Collatz fails, both colors have positive lower
density by the [fixed-target predecessor theorem](https://www.proofatlas.ai/papers/positive-lower-density-collatz-predecessors/paper-v1.pdf)
applied to 1 and to the ternary unit after an odd step from a nonconverger.

[Boundaries.lean](Boundaries.lean) checks the equivalences among the
three weighted series in (3) directly for every binary coloring obeying
the displayed edge equations for positive n. It also checks the exact
birth identity and a general summability lemma for dyadic pairs. Lean
4.36.0 with Mathlib v4.36.0 and warnings as errors reports only
`propext`, `Classical.choice` and `Quot.sound` for `weighted_equivalences`.
The analytic implications (1), (2), (4) and the cited estimates remain
written mathematics. The lower bound applies even with finite edge
defects. An ordinary upper bound using the exact finite-height values
is the open step.
