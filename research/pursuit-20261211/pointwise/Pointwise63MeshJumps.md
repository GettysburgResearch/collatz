# A square-root clock shift cannot be discarded on the denominator meshes

**PROPOSED written theorem.** Let b be an arbitrary binary function
on the positive odd integers. For \(m\ge1\) and positive p, remove
the initial factors of two from p. Starting at the resulting odd
numerator with assigned denominator \(3^m\), use the update
\[
          p\gets\operatorname{oddpart}(p+3^{j-1}),\qquad
          j\gets j-1
\]
from level \(j=m\) down to zero. Write \(A_m(p)\) for the resulting
positive odd integer. All m updates are used even if some factors
of three cancel earlier.

For \(z\in\mathbb Z_3\), let \([z]_m\) be its representative in
\(\{1,\ldots,3^m\}\), and put
\[
 F_m(z)=b(A_m([4^m z]_m)),\qquad
 d_m(t)=\|F_m(2^t z)-F_m(z)\|_{L^1(dz)},\qquad
 D_m=\frac{1}{L_m}\sum_{t=1}^{L_m}d_m(t),\quad L_m=\lfloor\sqrt m\rfloor .
\]
Here dz is additive Haar probability, so \(D_m\) is just a
finite average over uniform p and t. Multiplication by \(4^m\)
in this definition can be omitted for calculating \(D_m\).

For every **nonconstant** b,
\[
              \boxed{\displaystyle\sum_{i\ge0}
                         \min_{2^i\le m<2^{i+1}}D_m=\infty .}      \tag{1}
\]
In particular no estimate \(D_m\ll m^{-c}\) with \(c>0\) is
possible. More quantitatively, for every \(\epsilon>0\) there
are infinitely many i for which all m in that range satisfy
\(D_m\ge 1/(i(\log(i+2))^{1+\epsilon})\).
This obstructs replacing the shift of size \(\sqrt m\) by a
small translation cost such as \(O(m^{-1/4})\).

For the Collatz application choose b to indicate reaching 1.
The convergence of the series in (1) is **equivalent** to the
full conjecture for this choice. This is a necessary obstruction
for any counterexample. We obtain no proof of convergence of that
series. The result applies also to artificial terminal labels
such as the indicator of the single odd integer 1.

The main input is [the joint time and endpoint estimate](../symbolic/Symbolic63Conditioning.md),
with its dependencies on [the mesh estimates](../symbolic/Symbolic63Meshes.md)
and [the real density](../arithmetic/DENSITY.md).
The argument uses a comparison of profiles on the ternary integers.
An earlier [neighbor test](Pointwise63Boundary.md) used a compactness
argument on the real circle and a different error statistic.

## 1. Returning an odd endpoint to its canonical residue

We use [the binary translation estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)
in the form of [the rigidity note](Pointwise63Rigidity.md).
For the shortcut map T, the proportion of binary classes modulo
\(2^m\) on which \(x,x+j\) fail to have both the same endpoint
and the same odd count at clock m is
\(O(\sqrt{(1+\log(2+j))/m})\), uniformly for positive integers j.
The test is a property of the class also for rational x with
odd denominator. To check this, on one branch sequence of length
m the affine multiplier is \(3^q/2^m\) for odd count q.
Adding a multiple of \(2^m\) in the rational ring with odd
denominators preserves both sequences of bits, and at equal count
the additions to the endpoints agree. Every class has a positive
integer representative.

Use the odd law
\[
        \pi_m(v)=2\cdot 3^{-m}f(v/3^m),\qquad v=1,3,5,\ldots ,
\]
where f denotes the real density. The law sums to one by
[the odd mesh identity](../arithmetic/DIAGONAL.md), and
\(f(y)\asymp(1+y)^{-2}\) for \(y>0\). Then
\[
 \Pr_{v\sim\pi_m}\{b(A_m(v))\ne b(A_m([v]_m))\}
                                             \ll m^{-1/2}.        \tag{2}
\]
Indeed write \(v=j3^m+w\) with \(1\le w\le3^m\).
At fixed \(j\ge1\) the possible w have individual mass
\(O(3^{-m}(1+j)^{-2})\). Test the rational pair
\(w/3^m,w/3^m+j\) for counted agreement at time m.
Each length-\(2^m\) block of w tests all residues, since three
is odd. A final partial block can be bounded by a complete one.
On success there have been the same number \(q\le m\) of odd
departures, and we can continue from the common state through
the remaining \(m-q\) and remove any final factors of two.
This gives **equal assigned terminal integers**, regardless of b.
Summing the failures with the above weights proves (2).
We also use that the distribution of \([v]_m\) under \(\pi_m\)
has bounded density relative to the uniform law, by the same sum
over j.

## 2. Comparing levels by a single random power of two

Take \(r=m+k\), with \(m/4\le k\le 2m\).
For Haar z set \(p=[4^r z]_r\). Use the first k updates,
including the initial divisions, obtaining the odd intermediate
numerator u after A divisions by two. Then
\[
     2^A u\equiv p\pmod{3^m},\qquad
               F_r(z)=b(A_m(u)).
\]
The congruence holds because all additions through these k updates
are multiples of \(3^m\). Hence
\[
      F_m(z)=b\big(A_m([2^{A-2k}u]_m)\big).                        \tag{3}
\]
Negative exponents use the inverse of two. This is the reason
for using the normalization \(4^r z\).

In (3) the conditioning estimate (2) of the cited note replaces
\((A,u)\) by independent variables, with sum-norm error
\(O(m^{-1/3})\). Indeed \(r\ge3k/2\) and the estimate there
holds for every positive margin. The replacement is a sum-norm
estimate on the **joint pair**, so it applies to the test in
(3) even though the shift uses A. Under the replacement u has
law \(\pi_m\), and A is a sum of k independent geometric gaps
\(\Pr(G=a)=2^{-a}\) plus an independent copy of \(G-1\).
In particular \(\mathbb E |A-2k|\ll\sqrt m\).

For each fixed t, (2) and the bounded projected density give
\[
 \Pr_{u\sim\pi_m}\{b(A_m(u))\ne b(A_m([2^t u]_m))\}
                  \ll m^{-1/2}+d_m(t).
\]
The function \(d_m\) is symmetric and subadditive, since doubling
on \(\mathbb Z_3\) preserves Haar probability and is invertible.
For \(0\le t\le L_m\), sum \(d_m(t)\le d_m(i)+d_m(t-i)\)
over \(1\le i\le L_m\). This gives \(d_m(t)\le3D_m\).
Larger shifts can be split into pieces, yielding
\[
            d_m(t)\le3(1+|t|/L_m)D_m .
\]
Consequently
\[
       \boxed{\qquad
       \|F_r-F_m\|_1\ll D_m+m^{-1/3},\qquad
       D_r\ll D_m+m^{-1/3}.\qquad}                                \tag{4}
\]
For the second bound apply the first twice in a comparison of
\(F_r(2^t z),F_r(z)\), and use the subadditive bound through
\(L_r\le2 L_m\).

There is a second way to handle the A tails, if one uses the
domination proof in [Conditioning, §1](../symbolic/Symbolic63Conditioning.md)
instead of the product estimate. In its (5) take
\(j=\lfloor k^{1/10}\rfloor\) and discard
\(S_j>k^{2/5}\). The cost in summed mass over all t is
exponentially small in a power of k, by the geometric exponential
moment and summation of \(b_{k-j}(t-S_j)\).
For \(t\le4k\) the remaining weight is at most
\[
      C k^{-1/2}\exp(-c(t-2k)^2/k)
\]
by the binomial formula for the negative-binomial law. For example
split the sum of gaps into two independent nearly equal blocks.
One must deviate from its mean by at least half the total deviation.
Bound the other block at its mode by \(O(k^{-1/2})\), and use the
exponential moment bound on the first. On this range of deviations
the quadratic exponent suffices. The change in centering of size
\(O(k^{2/5})\) costs a bounded factor. The same holds with the
additional initial valuation up to \(C_0\log k\).
Thus in (6) of that note, after discarding the negligible
submeasure, the same Gaussian bound multiplies f. The convolution
comparison (11) there retains its summed error, since the discarded
mass is nonnegative and the kernel has integral one. Passing back
to the sampled densities as in §2 there gives the corresponding
upper domination by the Gaussian weights times \(\pi_m\), up to
any prescribed inverse power in sum norm. These weights have
bounded sum and absolute first centered moment \(O(\sqrt k)\),
which is all that the argument for (4) needs.

## 3. Full support even on the units

Let \(\pi(y)=2f(y)\) on the positive odd integers.
For uniform p in \(\{1,\ldots,3^m\}\),
\[
                    \mathcal L(A_m(p))\longrightarrow \pi
                         \quad\text{in sum norm}.                 \tag{5}
\]
For clarity, the odd input theorem of [Meshes, (3)](../symbolic/Symbolic63Meshes.md)
applies to an odd p sampled throughout this interval with the
density \({\bf1}_{(0,1]}\) at scale \(3^m\).
For an initial valuation a fixed in advance, the odd part uses
\(2^a{\bf1}_{(0,2^{-a}]}\) at the same scale, again a bounded
density of bounded variation. The unconditional assertion follows
by truncating a and using \(\Pr(2^a\mid p)\le 2^{-a}\).

Write U for the ordinary positive next-odd map. For every p,
\[
                         A_m(3p)=U(A_{m-1}(p)).
\]
Indeed the initial factors of two are unchanged. For the first
\(m-1\) updates the numerator retains a factor three, and
cancelling this factor gives exactly the level-\(m-1\) process.
The final assigned update is the ordinary U.
Thus the limiting **unnormalized** law on the event \(3\nmid p\) is
\[
                          \pi-\tfrac13 U_*\pi .                   \tag{6}
\]
It has positive mass at **every** positive odd y. In fact
\[
 \frac13 U_*\pi(y)
  =\frac23\sum_{e\ge1:\ (2^e y-1)/3\ \text{integral}}
                                  f((2^e y-1)/3)
  < 2 f(y)
\]
by the exact density equation in [Diagonal, (3)](../arithmetic/DIAGONAL.md).
At least one exponent is excluded, and its real argument is
positive with strictly positive density. The strict inequality is
independent of any assumption about the orbit of y.
In particular both labels occur with positive limiting mass on
the units whenever b is nonconstant.

## 4. Compactness on the ternary integers

Suppose the series of dyadic minima converges and select minimizing
indices \(m_i\in[2^i,2^{i+1})\) using just the even i.
Consecutive selected indices have ratio between two and eight.
We can apply (4) a bounded number of times to go between them.
For ratios at most three use one step. For larger ratios insert
the integer part of the geometric mean. The two new ratios lie
between \(5/4\) and three for large indices, since
\(\sqrt{8}<3\). The second inequality of (4) controls the
intermediate discrepancy. We obtain
\[
             \sum_{i\ \mathrm{even}}\|F_{m_{i+2}}-F_{m_i}\|_1
                                      <\infty .
\]
The profiles along this subsequence converge in \(L^1\) to a
binary function almost everywhere, by summability. Since
\(d_{m_i}(1)\le3D_{m_i}\to0\), the limit is invariant under
multiplication by two.

This transformation is ergodic on the units with normalized Haar
measure. For every l it permutes the unit classes modulo \(3^l\)
in one cycle. This follows from \(2^2=1+3\) and successive cubing,
or the [finite unit-grid proof](Pointwise63Slide.lean).
The integral of an invariant function over each unit cylinder of
fixed depth is therefore the same. Cylinder approximation forces
a constant almost everywhere on the units. For a binary limit this
contradicts (6), proving (1).

### Scope

The joint estimate matters. A uniform residue u does not imply
that \(2^t u\) is a random **physical integer** for t positive.
Before reduction by \(3^m\) it is divisible by \(2^t\).
For a representative \(2^t u-j3^m\), the first t shortcut bits
are determined by \(-j3^m\). This can create a difference of
order t in odd counts. Applying an integer-translation bound
as though both arms started on unrestricted binary cylinders
would bypass exactly the obstruction quantified here. The series
result is written mathematics conditional on the named inputs.

[The Lean 4.36.0 file](Pointwise63MeshJumps.lean) checks the
initial division and subsequent congruence including elapsed time,
splitting a path, the exact terminal map at multiples of three, and
the existence of a strictly positive excluded term in (6).
The four axiom reports contain only standard Lean axioms.
The analytic estimates and compactness argument are written proofs.
