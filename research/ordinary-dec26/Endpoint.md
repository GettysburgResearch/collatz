# Entropy at the bit length and a remote parity test

**Explore · PROPOSED.** This paper argument concerns positive integer paths of
the ordinary shortcut
\[
 T(2x)=x,\qquad T(2x+1)=3x+2.
\]
It uses the classical rational Subspace Theorem with the places
\(2,3,\infty\). The short-block entropy argument is adapted from
[PR #247, Fair §§2–3][fair] at
`1004626615d25b52e78d050f9a4abe781f77db35`. The proof is
self-contained apart from the Subspace Theorem and standard entropy facts.
There is no claim of formal verification or of resolving Collatz.

## 1. Statement

Let \(H\to\infty\). For each H take a segment of p distinct
successive shortcut states, or one lap of a primitive cycle of length p.
Assume
\[
 p/H\longrightarrow\infty,\qquad
             \log_2 x_i=H+o(H)\quad\text{uniformly}.
\]
Sample a date I uniformly and write \(e_i=x_i\bmod 2\). On a segment
we may wrap the sampled list cyclically when taking statistics. Pass to
a subsequence on which the fixed parity windows have a stationary limit
\(\mu\) and
\[
 h(t)=\lim \frac{\mathsf H(e_I,\ldots,e_{I+\lfloor tH\rfloor-1})}{H}
       \qquad(0\le t\le1)
\]
exists. Entropy is in bits. These subsequences exist by compactness,
the one-bit increment bound and a diagonal argument. The function h
is nondecreasing, 1-Lipschitz and concave by stationarity and the chain
rule. Also \(h(1)=\lim(\log_2 p)/H\): a parity word of length k
specifies the starting residue modulo \(2^k\) and conversely. This
bijection follows by induction since increasing a lift by \(2^k\)
changes the state after k steps by an odd power of three. At
\(k=\lfloor H\rfloor\) there are at most \(2^{o(H)}\) possible
starting states per residue. Wrapping changes the normalized entropy by
\(o(1)\), as detailed below.

**Proposed theorem.** For the fair Bernoulli measure \(\nu\),
\[
                 \boxed{\mu\ \ge\ h'_-(1)\,\nu .}                    \tag{1}
\]
In particular, if \(x_i\) stay between \(S\) and \(D S\) for fixed D
and \(S\to\infty\), then
\[
              \lim_{\epsilon\downarrow0}
              \frac{h(1)-h(1-\epsilon)}{\epsilon}=0.               \tag{2}
\]
This says the last small fraction of the bit-length parity tape adds
a vanishing fraction of one bit of information **per new symbol**.
Indeed a sufficiently long run of zeroes is forbidden at bounded
spread. More generally (2) follows if \(\mu\) misses any word or is
ergodic. In the latter case \(\mu\ne\nu\), since its odd frequency
is \(1/\log_2 3\) by the height estimate in §2. An ergodic invariant
measure cannot dominate a positive multiple of a distinct ergodic law.

[Fair][fair] assumes that the two adjacent half-height blocks have
mutual information \(o(H)\), which makes h linear. Here any positive
terminal slope suffices, including for strictly concave profiles.
The change is to observe a remote block and average its position.
This makes the two flanks interchangeable in an entropy calculation
while their arithmetic effects add.

## 2. A remote state as a sum of contributions

Fix integers \(r\ge2\) and \(J\ge1\), and put
\(m=\lfloor H/r\rfloor\), \(P=2^m\). Work with r consecutive
m-letter parity blocks \(L_1,\ldots,L_r\) beginning at I. For
\(1\le j\le J\) let \(C_j\) be the m parities beginning at
\(I+(r+j)m\), and write \(W_j=x_{I+(r+j)m}\bmod P\). The two
observations determine each other. All little-oh terms in this section
allow dependence on the fixed r and J.

For a noncyclic path restrict I here to dates with the entire window
available. The difference from the wrapped law for any word tuple or
state used at fixed r,J is \(O_{r,J}(H/p)=o(1)\) in total variation.
Each such tuple has \(2^{O_{r,J}(H)}\) possible values. By coupling and
revealing a mismatch flag, the resulting entropy errors are \(o(m)\),
including in conditional entropies by subtraction.

A length-k block with q ones has
\[
 2^k x_{a+k}=3^q x_a+D,\qquad
 D=\sum_{0\le u<k} e_{a+u} 2^u
                  3^{\sum_{u<v<k} e_{a+v}}.
\]
Over every subinterval of our window, \(3^q=2^{k+o(m)}\) and
\(D/2^k\le 2^{o(m)}\). For the first assertion multiply the state
ratios and note that the total of the logarithmic corrections
\(\log_2(1+1/(3x_i))\) is \(o(1)\). For the second, each additive
half-step is multiplied by a suffix multiplier at most \(2^{o(m)}\).
The first assertion on windows of length comparable with H also proves
the claim about the limiting odd frequency by averaging.

Let \(D_i\) denote the integer D on \(L_i\). Freeze the grades
(numbers of ones) in all the m-letter blocks through the remote date.
This costs \(o(m)\) bits. Let \(Q_i\) be three to the cumulative
grade through \(L_i\), and \(R\) three to the full grade through
\((r+j)m\) steps, excluding the departure at that date. Put
\[
   u_i=[-D_i Q_i^{-1}]_{P^{r-i+1}},\qquad Z_i=P^{i-1}u_i,
\]
where brackets denote the least residue with the indicated modulus.
Unrolling the recurrence gives
\[
         x_I\equiv\sum_{i=1}^r Z_i\pmod {P^r}.
\]
Consequently \(x_I=\sum Z_i +vP^r\) with \(|v|\le 2^{o(m)}\).
It follows that
\[
 W_j=\left[\sum_{i=1}^r
       \left\lfloor\frac{R Z_i}{P^{r+j}}\right\rfloor+E\right]_P.
                                                                    \tag{3}
\]
The grade data, v and E together have entropy \(o(m)\). Indeed
\(E-\lfloor Rv/P^j\rfloor\) has magnitude at most
\(r+1+2^{o(m)}\) by the offset estimate. With these data given,
each term in (3) depends on just one input block.

**The last term retains the last block.** Given the frozen data, the
last term modulo P has at most \(2^{o(m)}\) possible preimages
\(L_r\) per value. Indeed \(u_r\in[0,P)\) determines \(L_r\)
since \(-D_r\bmod P\) determines its starting residue given its grade.
It suffices to study
\[
                u\mapsto [\lfloor Ru/P^{j+1}\rfloor]_P.
\]
For any fixed \(0<\epsilon<1\), two inputs separated by
\(0<z\le P^{1-\epsilon}\) giving the same output would satisfy
\[
                |Rz-P^{j+2}k|<P^{j+1}.
\]
Here \(R=P^{r+j+o(1)}\), so k is nonzero for large m. Apply the
rational Subspace Theorem to \((a,b)=(Rz,P^{j+2}k)\), using
\(a,a-b\) at infinity and the coordinate forms at two and three.
The product of absolute values is bounded by
\[
      \frac{|a|P^{j+1}}{RP^{j+2}}\le P^{-\epsilon}.
\]
The height is at most \(P^{O_{r,J}(1)}\). Thus infinitely many
violations would give a subsequence on one fixed rational line.
Because \(b/a\to1\), this line must be \(a=b\). But then
\(P^{j+2}\mid z\), impossible. Partition \([0,P)\) into intervals
of length \(P^{1-\epsilon}\) and then let \(\epsilon\downarrow0\).
This proves the multiplicity claim. In particular
\[
    \mathsf H(C_j\mid L_1,\ldots,L_{r-1})
        \ge\mathsf H(L_r\mid L_1,\ldots,L_{r-1})-o(m).             \tag{4}
\]

## 3. Averaging the lag

Set \(J=r^2\) and
\[
  F_r(t)=\lim \frac{1}{Jm}\sum_{j=1}^J
             \mathsf H(C_j\mid L_1,\ldots,L_{r-t})
                      \quad(0\le t\le r).
\]
Take a common further subsequence to get the limits for all r,t.
Each \(F_r\) is nondecreasing and takes values in \([0,1]\).
By (4),
\[
            F_r(1)\ge r\big(h(1)-h(1-1/r)\big).                  \tag{5}
\]
For a fixed positive t with \(2t\le r\), group the first r blocks
as \(A,D,B\), with t blocks on each flank A,B. By stationarity
\[
 \lim \mathsf I(A;B\mid D)/m
      = r\big(2h(1-t/r)-h(1)-h(1-2t/r)\big).
\]
For fixed t this tends to zero as \(r\to\infty\) by the existence
of the left derivative. No independence of the two halves of the
whole tape is used.

Take j uniformly in \(1,\ldots,J\), independent of the path. Give
as side information \(\mathcal D\) the middle D, j and all the
auxiliary data of (3). Let U be the sum of the terms from A, plus
the known middle terms and E. Let V be the sum from B. Work modulo
P and set \(W=W_j=U+V\). Conditional on \(\mathcal D\),
U is a function of A and V a function of B. Their conditional
mutual information is at most
\(\mathsf I(A;B\mid D)+o(m)\), since the additional data cost
\(o(m)\). Moreover
\[
 \begin{array}{rl}
 \mathsf H(V\mid\mathcal D,A)/m &= F_r(t)+o(1),\\
 \mathsf H(U\mid\mathcal D,B)/m &= F_r(t)+O(t/J)+o(1),\\
 \mathsf H(W\mid\mathcal D)/m   &= F_r(2t)+O(t/J)+o(1).
 \end{array}                                                       \tag{6}
\]
For the first equality substitute W for V, as U is known.
For the second, substitute W for U. The conditioning blocks now
begin t blocks later than in the definition of \(F_r(t)\).
By stationarity the lag average shifts by t places, changing the
normalized answer by at most \(t/J\) apart from endpoint errors.
The same shift works for the third equality. This is the role of
a remote observation. Removing A or B from the side information
in the first two lines costs at most
\(\mathsf I(A;B\mid D)+o(m)\).

Take r along a subsequence with \(F_r(t)\to F(t)\) for every
fixed t. The limit is nondecreasing and bounded by one, so
\(\lambda=\lim_{t\to\infty}F(t)\) exists, with
\(\lambda\ge h'_-(1)\) by (5). In the successive limits H, r,
then t, the three conditional entropies of \(U,V,W\) divided by m
all tend to \(\lambda\), and the conditional mutual information of
U,V divided by m tends to zero. Equivalently we can select a single
diagonal sequence with these properties, choosing H last at each
stage. In particular no uniform Subspace estimate in the dimension
of the tape is implicit.

## 4. From equality in addition to fair parity blocks

Here are the details of the argument of [Fair §3][fair] for these
variables. Fix l. Read U,V,W in l-bit blocks starting from the low
end. For each whole block i put
\(\mathcal P_i=(\mathcal D,U_{<i},V_{<i})\), which fixes the carry
and the preceding bits of W. The sum of
\(\mathsf I(U_i;V_i\mid\mathcal P_i)\) is at most
\(\mathsf I(U;V\mid\mathcal D)=o(m)\) by the chain rule. The sums
of \(\mathsf H(U_i\mid\mathcal P_i)\) and
\(\mathsf H(V_i\mid\mathcal P_i)\) each equal
\(\lambda m+o(m)\), since the extra conditioning can cost at most
the same mutual information in total, plus l for a discarded block.
The sum of \(\mathsf H(W_i\mid\mathcal P_i)\) is at most
\(\lambda m+o(m)\). In the other direction each term dominates
both \(\mathsf H(U_i\mid V_i,\mathcal P_i)\) and
\(\mathsf H(V_i\mid U_i,\mathcal P_i)\).

Thus, for a uniform whole block and its realized conditioning data,
the mean of all three nonnegative gaps just described tends to zero.
On their common zero set the two summands are independent and their sum
has the entropy of each summand. Equality in concavity of entropy for
the mixture of translates forces each summand law to be invariant by
every difference of points of the other's support. The subgroups
generated by the two sets of differences therefore coincide, and both
laws are uniform on cosets of that subgroup. The same holds for the
sum with its known carry. Compactness and continuity on the fixed
finite probability simplex now show that the conditional law of the
W block approaches a uniform coset law in mean total variation.

In \(\mathbb Z/2^l\), a uniform coset fixes some low bits and leaves
k high bits uniformly free. The mean k is \(\lambda l+o(1)\).
Since earlier W bits are known, the prefix bijection from binary
residues to parities sends each such coset to a parity block with a
fixed prefix and k fair bits at the end. A specified length-a word
therefore has expected count at least
\(2^{-a}(\lambda l-a+1)-o(1)\) per l-block, counting just starts
entirely in this fair part. Sampling the remote blocks preserves the
stationary window frequencies, with vanishing segment boundary error.
Divide by l and let l tend to infinity. This proves domination by
\(\lambda\nu\) on all word cylinders and hence (1).

## 5. Reducing the real width

Fix \(0<w\le1\), set \(H'=wH\), and give as additional side
information \(Y_I=\lfloor x_I/2^{\lfloor H'\rfloor}\rfloor\).
Define
\[
 h_w(t)=\lim \mathsf H(e_I,\ldots,e_{I+\lfloor tH'\rfloor-1}\mid Y_I)/H',
             \qquad 0\le t\le1 .
\]
Again use any subsequence with these limits. Then (1) holds with
\(h_w\) in place of h.

Indeed on moving the origin by any fixed multiple of H steps, the
old and new Y observations cost \(o(H')\) bits given one another.
The grade costs \(O(\log H)\) bits and the affine multiplier and
its reciprocal are \(2^{o(H')}\), so the observed interval overlaps
at most \(2^{o(H')}\) bins in either direction. The bounded additive
term at this precision is covered by the same estimate. The wrapping
cost in §2 still vanishes. This proves translation invariance of the
conditional entropy rates used in §§1 and 3. In particular the
midpoint concavity inequalities follow by submodularity on adjoining
windows and imply concavity by continuity.

In §2 set \(m=\lfloor H'/r\rfloor\). Conditional on Y, the lift v
lies in an interval of bounded length depending only on r, even
if v itself is large. The auxiliary data therefore cost \(o(m)\)
**given Y**. The last-term multiplicity proof is unchanged, as
\(R=P^{r+j+o(1)}\) still holds. In §§3–4 give Y as part of every
conditioning tuple, comparing the two Y observations as just
explained when changing the time origin. This proves the extension.
It applies simultaneously at rational widths along a diagonal
subsequence.

**Remaining gap.** A concave profile can grow initially and flatten
towards the bit length. Neither positive entropy at shorter scales
nor many distinct states alone guarantees a positive terminal slope.
Also, an unbounded orbit need not stay at comparable heights for
the required length. These are separate limitations.

[fair]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/binary/FAIR.md
