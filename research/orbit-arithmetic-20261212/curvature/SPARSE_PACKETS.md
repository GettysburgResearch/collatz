# Fourteen blocks of offsets for the entropy of near returns

**Proposed written strengthening.** The setting is the positive odd map
\(2^{a_i}x_{i+1}=3x_i+1\) with odd inputs and \(a_i\ge1\).
Let p be the least odd period of a cycle, s its minimum and assume
\(x_i<4s\) throughout. Define \(Y_i=c_i x_i\in[2s,4s)\) with
\(c_i\in\{1,2\}\) in chronological order. Put
\(\gamma=\log_2 3\) and use binary entropy.

Consider any sequence of such cycles along which \(s\to\infty\).
Write \(\eta=\liminf (\log p)/(\log s)\). There exist integer lags
\(l\to\infty\), \(l=p^{o(1)}\), with \(\|l\gamma\|\to0\), such that
for a uniform launch I and every fixed pair \(u,v\ge1\),
\[
 \liminf \frac1{uv} H((c_{I+t+jl})_{0\le t<u,\ 0\le j<v})
                        \ \ge\ \frac{\eta\gamma}{14}.              \tag{1}
\]
The same lags work for the array of the actual valuations a.
Under the external exponent-three input specified below the bound
is at least \(\gamma/42\). This leaves the existence of cycles open.

The source is
[PR 234, PolynomialPackets](https://github.com/GettysburgResearch/collatz/blob/f2c97ba7c91fe2b9a2fb1a55233b1596979a8ea3/research/integer-fibres-20261212/cycles/PolynomialPackets.md),
which uses \(64q\) consecutive samples and obtains \(\gamma/192\).
The two changes here are a six-residue test and a set of nonconsecutive
interpolation samples. The estimate of a high finite difference in
[Difference](DIFFERENCE.md) is related. The proof here includes the
interpolation bound at the nonconsecutive samples.

## The numerical input from the cycle

Use the sorted labels \(V_0<\cdots<V_{p-1}\) and ranks \(r_i\) with
\(V_{r_i}=Y_i\). The order and strict convexity input, including the
diagonal growth convention, is exactly the one in
[Difference](DIFFERENCE.md#hypotheses-on-the-order) from
[PR 229, Order](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
In particular
\[
 r_{i+1}=(r_i+e)\bmod p,\quad \gcd(e,p)=1,\quad
 0<1+e/p-\gamma=O(1/s),
\]
where \(e=\sum a_i-p\). The consecutive gaps of V strictly increase.
Finite Diophantine type gives \(\eta>0\). The stronger
\(\eta\ge1/3\) uses the source-qualified input from
[Chudnovsky, Theorem 11.1](https://arxiv.org/abs/2610.28079) as in
PR 234. No specific exponent is needed for (1).

Put \(b_i=1+\lfloor(r_i+e)/p\rfloor\). Then
\[
        2^{b_i}Y_{i+1}=3Y_i+c_i,\qquad
        a_i=b_i+\log_2 c_{i+1}-\log_2 c_i.                       \tag{2}
\]
No two consecutive b are 1 and no three are 2, since
\(1/2<e/p<2/3\) eventually. At \(b_i=1\), \(c_i\le c_{i+1}\).
The list of b in an interval of length n has at most \(n+1\)
possibilities as the input rank varies, by its partial sums
\(j+\lfloor(r_i+je)/p\rfloor\).

## The six-residue obstruction

Work first with any family of pairs obeying (2) on a common
calendar for N past transitions. Write D for the difference between
the two labels of a pair and f for their tag difference, and index
the terminal date by zero. Reducing
\(2^{b_t}D_{t+1}=3D_t+f_t\) modulo three recovers the newest
\(f_t\in\{-1,0,1\}\). Thus if several terminal values agree modulo
\(3^K\), their last K tag differences agree. At date \(-K\) the
pairwise differences between D values equal the terminal pairwise
differences divided by \(3^K\) and multiplied by a common power
of two.

Suppose \(b_{-K-2},b_{-K-1}=1,2\) in that order. Then
\[
 8D_{-K}\equiv 3f_{-K-2}+2f_{-K-1}\pmod9
      \ \in\ \{0,\pm2,\pm3,\pm5\}\pmod9 .                      \tag{3}
\]
Indeed the unsigned tag numerators after subtracting the constant
are 0, 2 and 5. Of the three classes modulo three **only the zero
class has all three lifts** among the seven residues in (3).
Consequently among terminal values equal modulo \(3^K\) there
cannot be two distinct classes modulo \(3^{K+1}\) each attaining
all three lifts modulo \(3^{K+2}\). Multiplication by a common
unit and translation preserve this test.

## Sparse polynomial exclusion

Let \(q=3^a\). Define
\[
 \begin{split}
 W&=\{0,1,3,4,6,7,9,12,18,21,27,36,54,63\},\\
 J&=\{i+q w:0\le i<q,\ w\in W\}.
 \end{split}
\]
Thus J is a union of fourteen intervals of q consecutive offsets,
and contains the first q offsets. For each \(h=0,1,2\), W contains
\(3^h\) times \(\{0,1,3,4,6,7\}\).

Suppose P is a polynomial of degree below q, integer-valued at all
nonnegative integers. If each \(P(j)\), \(j\in J\), is the terminal
difference of a pair in the common calendar, \(|P(j)|\le U\),
\(U\ge1\) and \(N\ge\lceil\log_3(2U)\rceil+4\), then P is constant.
Here is the argument, including the normalized stride calculation
from PR 234.

Assume P nonconstant. Write
\(P(i+q)-P(i)=3^k R(i)\) with k as large as possible. Then R is an
integer-valued polynomial of degree below q. Every such polynomial
has period q modulo three by
\((E-1)^q\equiv E^q-1\pmod3\) for the forward shift E.
Consequently some \(0\le i_0<q\) has \(R(i_0)\not\equiv0\pmod3\).
In particular \(3^k\le 2U\) since both \(i_0,i_0+q\in J\).

For every integer \(b\ge0\), with \(Q=3^b q\), one has
\[
  P(i+Q)-P(i)=3^{k+b} R_b(i),\qquad
  R_b(i)\equiv R(i)\pmod3,                                      \tag{4}
\]
where \(R_b\) is integer-valued of degree below q. For induction,
\((R_b(i+Q)-R_b(i))/3\) is integer-valued of degree below q, so
again periodic modulo three at stride Q. Hence
\(R_b(i)+R_b(i+Q)+R_b(i+2Q)\equiv 3R_b(i)\pmod9\),
which proves (4) at the next stride.

There is an \(h\in\{0,1,2\}\) for which a pair of windings 1,2
ends with arrival at \(-K\), \(K=k+h\). Indeed any four consecutive
windings contain such a pair. Take \(Q=3^h q\) and the six points
\[
              i_0+vQ,\qquad v=0,1,3,4,6,7 .
\]
They belong to J. By (4) the six values of P agree modulo \(3^K\),
and those with v in the two different classes 0 and 1 modulo
three belong to different classes modulo \(3^{K+1}\).
Within each class the values are distinct modulo \(3^{K+2}\)
by (4) with stride \(3Q\). This contradicts (3).

## Interpolating the packet and identifying a launch

Let q tend to infinity through powers of three so slowly that
\(q^2=o(\log s)\). Put \(T=\lceil s^{1/q}\rceil\).
By pigeonholing choose \(1\le l\le T\) with
\(le=wp+H\) and \(|H|\le p/T\). The rank displacement H is
nonzero since \(T=p^{o(1)}<p\). Irrationality and
\(e/p\to\gamma-1\) imply \(l\to\infty\), and
\(\|l\gamma\|\le 1/T+O(T/s)\).

Retain launches I for which \(r_{I+t}+jH\) stays in
\([0,p)\) for \(0\le j<64q\) and \(-N\le t\le n\).
Here \(N=\lceil\log_3(8s)\rceil+4\), and n will be
\((1+o(1))\log_3 T\). The discarded fraction is
\(O((N+n+1)(q/T+1/p))=o(1)\). On the retained launches
these are the actual ranks at \(I+t+jl\), with a common
winding at each t across the j columns by (2).

Let \(X_j=Y_{I+jl}\) and \(\lambda=3^l/2^{l+w}\).
By (2) or the argument in [Difference](DIFFERENCE.md),
\[
       |\lambda-1|\ll 1/T,\qquad
       X_j=\lambda^j X_0+O(qT)\qquad(0\le j<64q).                \tag{5}
\]
Let P be the degree-below-q polynomial interpolating
\(X_0,\ldots,X_{q-1}\). This polynomial takes integer values at
all nonnegative integers by Newton interpolation. The same
interpolation applied to \(\lambda^j X_0\) gives the sum of the
first q terms of its binomial expansion in \(\lambda-1\).
The omitted tail is at most \(C^q s/T^q\) at any \(j<64q\)
by the binomial theorem. For the error term in (5), each initial
forward difference of order \(d<q\) is at most \(2^d O(qT)\);
the factors \(\binom jd\) have sum at most \(2^{64q}\).
Thus for an absolute \(C_1\),
\[
                     |X_j-P(j)|\le C_1^q T\qquad(j\in J).       \tag{6}
\]

Choose n with \(3^n/2>2C_1^q T\), minimally, giving the stated
asymptotic. Suppose two retained launches have the same calendar
through the whole interval and the same tags at
\(I+t+jl\) for \(0\le t<n\) and \(j\in J\). Their X values at
every such j agree modulo \(2^B\), where B is their common sum
of n future windings and \(2^B\ge 3^n/2\). This follows by
iteration and coprimality with 3. Their interpolating polynomials
also agree modulo \(2^B\) at those j because their first q
values do. So by (6) the residuals agree exactly. The differences
of the two packets on J therefore agree with an integer-valued
polynomial of degree below q. By the sparse polynomial exclusion
with \(U=4s\) this polynomial is constant. In particular
\(X_1-X_0\) agrees between the two launches. Strict increase
of the gaps of V makes \(V_{r+H}-V_r\) strictly monotone on the
allowed r for either sign of H. Hence the two launches coincide.

## Entropy and evidence

The observed \(14qn\) tags together with one of
\(O(N+n)\) calendars identify the retained launch. For uniform I
their entropy is at least \((1-o(1))\log_2 p\) by conditioning
on retention. The array of a values suffices as well when one
also gives the initial tags of the \(14q\) columns, at cost
\(o(\log p)\) bits. Tile each of the fourteen \(n\times q\)
rectangles by fixed \(u\times v\) rectangles. The uncovered fraction
tends to zero and the site alphabets have bounded size. All the
rectangle laws agree by translation of the uniform launch. Entropy
subadditivity and \(14qn=(14+o(1))\log_3 s\) prove (1).

The checks in [SparsePackets.lean](SparsePackets.lean) concern the
offset set, signed triangle residues and the two-full-class
contradiction. The stride calculation is given above and has a
related formalization in the pinned PR 234. The asymptotic and
entropy arguments here are written proofs. With Lean 4.36.0 and
Mathlib on the module path run
`lean -DwarningAsError=true SparsePackets.lean` and
`python -B check_sparse_packets.py`. This improves a lower bound on
complexity, without an upper bound that would exclude the cycles.
