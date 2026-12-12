# A direct two-basis estimate and an agreement bound

**PROPOSED written theorem.** In an unbounded family of primitive
positive ordinary cycles, consider any proper rotation of each odd
valuation word. Pick at most a fixed number of disjoint cyclic intervals
on which the word and its rotation agree. Let G be the total number of
selected odd departures, A their total binary clock (sum of valuations),
p the odd period and P the full binary clock. With
\(\gamma=\log_2 3\) and \(\beta=\gamma-1\),
\[
 \begin{split}
             \limsup (A+\beta G)/p &\le 2\beta,\\
             \limsup G/p &\le 2\beta/\gamma,\\
             \limsup A/P &\le 1-1/\gamma^2.                         \tag{1}
 \end{split}
\]
The last two bounds are about 73.81 percent and 60.19 percent.
They hold along \(p\to\infty\), allowing the rotation order, location
and lengths of the intervals, and everything outside them to vary.

For example, the disagreements cannot all lie in a bounded number of
gaps of combined length \(o(p)\), however numerous the disagreements
inside those gaps. This includes the [bounded-disagreement
exclusion](WRONSKIAN.md). The present argument also gives that
exclusion directly. The only Diophantine theorem needed below is the
[classical p-adic Subspace Theorem, Theorem 1.1 in Evertse's
notes](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
The proof uses neither the polynomial model nor a common-content
calculation for minors.

## A binary field and two bases

Take any fixed finite list of powers of two, with integer exponents
\(O(p)\) varying along our sequence. Work in a stabilized field of
sequences modulo eventual equality. As usual one passes to a diagonal
subsequence so each rational polynomial test on the finitely many
generators and all the integer columns in use is eventually zero or
eventually nonzero. The resulting ring is a domain and we use its
fraction field.

Let K be generated over the rationals by these **binary** powers only.
The group of exponent sequences modulo eventually constant sequences
is finitely generated and torsion-free. Lift a basis and write the
resulting powers of two as \(u_1,\ldots,u_d\), allowing \(d=0\).
Distinct Laurent monomials are linearly independent over the rationals.
Indeed their pairwise exponent differences tend to infinity in absolute
value. Otherwise some fixed difference occurs infinitely often and
hence eventually by stabilization, contrary to the basis property.
In a fixed finite relation the largest exponent would then dominate.
Thus K is the fraction field of \(R=\mathbb Q[u_1^{\pm1},\ldots,u_d^{\pm1}]\).

Suppose \(w_1,\ldots,w_r\) and \(v_1,\ldots,v_r\) are two K-bases
of the same finite-dimensional subspace, each consisting of sequences
of nonzero integers of bit length \(O(p)\). Write
\(h(w)=\lim p^{-1}\log_2|w|\), and suppose
\(\liminf \gamma v_3(v_i)/p\ge k_i\). Then
\[
                         \sum_i k_i\le \sum_i h(w_i).               \tag{2}
\]
One can equally use upper limits on the right.

To prove this, clear the denominators of the basis change by a fixed
nonzero Laurent polynomial f. Thus each \(f v_i\) is a fixed Laurent
combination of the w's. In particular the 3-valuation of f at each
sufficiently late point is bounded below by a fixed constant because
all its monomials are powers of two.

For an integer box size N use the independent rational coordinates
\[
               u^a w_i,\qquad a\in[-N,N]^d\cap\mathbb Z^d.
\]
At infinity and two use these same coordinates as the linear forms.
The total base-two log cost at those two places divided by p has upper
limit at most
\[
                        (2N+1)^d\sum_i h(w_i)
\]
since each binary shift cancels and the w's are integers.
At three, start instead with the forms giving \(u^a f v_i\) on the
box of size \(N-C\), with fixed C large enough to contain the supports
of all the basis-change coefficients after clearing. They are
independent over the rationals by the basis property over K. Complete
to a basis by some of the original coordinate forms, whose 3-costs
are nonpositive. The limiting upper total at three is therefore at
most \(-(2(N-C)+1)^d\sum_i k_i\).

If (2) fails, choose N large and fixed so the sum of the bounds is
strictly negative. The coordinate vector has common denominator a
power of two and maximum logarithmic height \(O_N(p)\). Make it integral
by multiplying by a power of two and then primitive by dividing by the
common gcd. The product over infinity, two and three is unchanged or
decreased. Its bound is exponentially small in p while the largest
coordinate is at most \(2^{O_N(p)}\). The cited theorem therefore
places the vectors in finitely many proper rational subspaces.
One is met infinitely often, contrary to stabilization and rational
independence of the coordinates. In dimension one the exponentially
small bound already contradicts primitivity, since all three forms
are fixed nonzero scalar multiples of the one coordinate. This proves
(2). The argument always fixes the number of columns and the
generators before fixing N and passing to large p.

## Good and unrestricted intervals

Take two actual finite odd trajectories, with all state bit lengths
and both total clocks \(O(p)\). Split them in parallel into s nonempty
blocks, s fixed, with common odd lengths \(L_i\). Write
\(X_i,Y_i\) for the post-states, and \(X_0,Y_0\) for the initial states.
As in [the open inequality](WRONSKIAN.md#an-open-interval-inequality),
write the block equations
\[
      2^{A_i} X_i=3^{L_i}X_{i-1}+C_i,\qquad
      2^{B_i} Y_i=3^{L_i}Y_{i-1}+C'_i .
\]
Mark any blocks as good for which the two initial states differ and
\(C_i=C'_i\). In particular, agreement in the valuations up to the
penultimate departure suffices for the carry condition. The two last
valuations may be equal or different. All other blocks are unrestricted.

Stabilize the sequences and pass to limits for the finite data as
needed. Put
\[
 g_i=\gamma\lim L_i/p,\qquad
 d_i=h(C_i)-g_i,\qquad d'_i=h(C'_i)-g_i.
\]
These last two quantities are nonnegative by the first terms of the
carries. For \(R_i\) the sum of \(a-1\) over the internal X departures
of block i, excluding the last,
\[
               0\le d_i\le \lim R_i/p .
\]
Indeed the j-th prefix clock is at most \(j+R_i\), so
\(C_i\le 2^{R_i}(3^{L_i}-2^{L_i})\). The same bound holds on Y.

The more precise meaning of \(d_i\) in primitive cycles is the
normalized drop from the initial height to the lowest pre-state in
the block. If \(E_j\) is its j-th prefix clock, starting at zero, then
\[
      d_i=\lim p^{-1}\max_{0\le j<L_i}(E_j-\gamma j).
\]
This follows by taking the largest term in the carry, with only
\(O(\log(p+1))\) bits of error. In a sequence of primitive cycles with
period p tending to infinity the minimum tends to infinity, so the
normalized logarithmic correction to every prefix clock is \(o(1)\).
This proves the drop interpretation there.

We claim
\[
 \boxed{\quad\sum_{i\ {\rm good}} g_i
     \le h(X_s)+h(Y_s)+\sum_{i=2}^s d_i+
                    \sum_{\substack{2\le i\le s\\i\ {\rm unrestricted}}} d'_i .
       \quad}                                                       \tag{3}
\]
Here unrestricted in a sum means the complement of the marked good
blocks. No equality of words, clock restrictions beyond the total
bound, or bounded count of discrepancies is required inside these
unrestricted blocks.

## Two nested sequences of spaces

Use K from (2) for all the binary powers \(2^{A_i},2^{B_i}\). Set
\[
 T_i=3^{\sum_{j=i}^s L_j},\qquad \lambda_i=\sum_{j=i}^s g_j,\qquad
 T_{s+1}=1,\quad\lambda_{s+1}=0 .
\]
Multiply each post-state and each carry at i by \(T_{i+1}\), denoting
the results by hats. For example,
\[
           2^{A_i}\widehat X_i=\widehat X_{i-1}+\widehat C_i.
\]
Keep the \(T_i\)'s in the actual integer columns. They need not
belong to K.

Let \(U_i\) be the K-span of the hatted post-state pairs from i
through s, for \(1\le i\le s\). A basis of \(U_1\) of low total real
cost can be constructed starting at the right. Take any basis of
\(U_s\) from \(X_s,Y_s\). To extend a basis from \(U_j\) to
\(U_{j-1}\) for \(2\le j\le s\), use
\(q_j=\dim U_{j-1}-\dim U_j\) entries from
\(\widehat C_j,\widehat C'_j\). This suffices by the displayed
equations. For a good block one entry suffices. The sum of the real
heights of the resulting basis is at most
\[
         h(X_s)+h(Y_s)+\sum_{j=2}^s q_j\lambda_j+
               \sum_{j=2}^s d_j+
               \sum_{\substack{2\le j\le s\\j\ {\rm unrestricted}}}d'_j .   \tag{4}
\]

For the other basis, at each i use the actual hatted post-states
strictly before i, starting at index one. If i is good also use
\[
        V_i=T_i(X_{i-1}-Y_{i-1})
                 = 2^{A_i}\widehat X_i-2^{B_i}\widehat Y_i .
\]
This last column is nonzero and belongs to \(U_i\). All columns in
this list are divisible by \(T_i\). The earlier states together span
\(U_1/U_i\) after projection. Thus their list augmented by \(V_i\)
when applicable has rank at least
\[
         \dim U_1-\dim U_i+\mathbf 1_{i\ {\rm good}}
                       =\sum_{j=2}^i q_j+\mathbf 1_{i\ {\rm good}}.
\]
Take the union of these lists in order of increasing i, retaining
successive independent columns until a basis is obtained, and
complete if needed by further hatted states of \(U_1\). At step i the
retained columns so far are all divisible by \(T_i\). Each column
retained at step k contributes at least
\(\lambda_k=\sum_{i=k}^s g_i\) in normalized ternary valuation.
Consequently the sum of those lower bounds for this basis is at least
\[
     \sum_{i=1}^s g_i\left(\sum_{j=2}^i q_j+\mathbf 1_{i\ {\rm good}}\right)
             =\sum_{j=2}^s q_j\lambda_j+\sum_{i\ {\rm good}}g_i .
\]
Apply (2) to the two bases, using (4). Cancellation proves (3), even
when many normalized lengths vanish. All listed columns are actual
integers. No projection of an arbitrary integer onto a chosen set of
binary digits occurs.

## Consequences for cycles

Take a sequence as in (1), stabilizing interval patterns and taking
limits on subsequences. The full clock satisfies \(P/p\to\gamma\) by
multiplying the odd equations and using that the minimum tends to
infinity. Distinct primitive cycle states at distinct dates ensure
the two aligned trajectories are different at every position.

Partition the lap at the endpoints of the selected intervals. Mark
the selected intervals good and leave the rest unrestricted. Start at
any of these cuts, and repeat the partition on M laps for an arbitrary
fixed positive integer M. If necessary add a seam cut. State bit lengths
are bounded by a constant times p, for example by the lap affine
equation and \(P\le2p\). Thus (3) applies for each fixed M. Using
the crude upper bound for each d from the full excess including the
last departure, both tracks together pay at most
\[
                       2M(P-p)-M(A-G)
\]
bits of excess. Indeed the second payment on every selected interval
is omitted, and the clocks there agree. After division by p, the
endpoint heights in (3) are bounded independently of M. Dividing
the result by M and letting M tend to infinity gives
\[
              \limsup\frac{\gamma G+A-G}{p}\le2\beta .
\]
All limits may be taken along a subsequence attaining the limsup.
For each M only finitely many columns are used. There is no uniform
Subspace Theorem assertion as M varies.

Since \(A\ge G\), the second bound in (1) follows. Also
\(A-G\le P-p\), so \(A/p\le\beta+G/p+o(1)\).
Combining this with \(A/p\le2\beta-\beta G/p+o(1)\) gives
\(\limsup A/p\le\beta+\beta/\gamma=\gamma-1/\gamma\),
which proves the third assertion.

The sharper form with \(d_i,d'_i\) in (3) shows, in particular, that
if all state logarithms are \(o(p)\), every fixed finite union of
matching intervals has length \(o(p)\). The argument leaves open a
rotation exhibiting arbitrarily many short intervals and no long
agreement. It does not address arbitrary primitive cycles without a
specified amount of matching.
