# Strict inverse pressure against a moving clock above the growth threshold

**PROPOSED written theorem, source-qualified.** Use the odd clock of
the shortcut map \(T(2v)=v,\ T(2v+1)=3v+2\). One gap g means
\(x\mapsto F_g(x)=(3x+1)/2^g\), with g positive. In this note read
gaps in **inverse** order. At \(y\in\mathbb Z_3\) a gap h is legal
if \(2^h y-1\) is divisible by three. It gives the next trit state
\((2^hy-1)/3\).

Fix \(1\le b<\gamma=\log_2 3\) and \(C\ge0\). Prescribe arbitrary
positive integer costs \(g_1,\ldots,g_n\) satisfying
\[
                 \sum_{i\in I} g_i\le b|I|+C                    \tag{1}
\]
on **every contiguous interval** I. The g list need not be legal at
the target and may change with n. For a legal h list put
\(D_j=\sum_{i=1}^j(h_i-g_i)\). Define \(s_b\in(0,1)\) by
\[
             \frac{2^{b s_b}}{3(2^{s_b}-1)}=1 .
\]
The ratio is strictly decreasing up to one, tends to infinity at
zero and is less than one at one. We prove
\[
 \boxed{\quad \sup_{y,g}
       \sum_{\substack{h\ {\rm legal\ at}\ y\\D_j>0,\ 1\le j\le n}}
                    2^{-s_b D_n}
                         \ \le\ 2^{o(n)} .\quad}                  \tag{2}
\]
The same upper bound holds with any larger exponent. Strictness
is needed only in the formulation used below. For nonnegative
prefixes, prepend one comparison gap 1 and one actual gap 2,
using the new target \(F_2(y)\). This preserves (1), makes all
prefixes positive and increases the excess by one.

The proof draws on [PR 231, STRICT_PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/STRICT_PRESSURE.md).
The comparison here changes at every position, and the reference
multiplier grows exponentially on every long interval. The key
difference is that the real spread of competitors in a single
block is bounded even before multiplying by a probability.
We give the details of conditioning on the comparison list since
discarding its information can introduce spurious entropy.

## 1. A uniform count on an irreducible block

Take a strict list and cut at the **last** minimum of \(D_j\)
on \(1\le j\le n\), continuing recursively. Each resulting block
has positive final increment m, and every nonempty prefix in that
block has increment at least m. Conversely any concatenation of
such blocks parses uniquely by this rule. Indeed any later block
has strictly positive prefix increments.

Fix the initial trit state, a particular comparison block g of
length l and an integer \(m\ge1\). Then at most a constant depending
only on b,C actual blocks h of this length and increment m are
possible. To see this reverse both lists into physical order.
All **proper** initial sums \(H_j\) of h are at most the corresponding
sums of g, and \(H_l=m+\sum g_i\) is fixed. With \(H_0=0\) the
affine map from input x to output Y is
\[
        Y=3^l2^{-H_l}(x+V_h),\qquad
        V_h=\tfrac13\sum_{j=0}^{l-1}2^{H_j}3^{-j}
                \le \frac{2^C}{3(1-2^{b-\gamma})}.               \tag{3}
\]
Choose an ordinary odd positive Y in the specified residue modulo
\(3^l\), sufficiently large to make all inverses positive. This
works at once for the finitely many lists of the given total cost.
All sources lie in an interval of the indicated fixed length.
Each source determines its odd orbit, hence its exact list.
This proves the claim independently of l and m.

## 2. Charging long blocks

All entropies in this note are in bits. Fix \(\epsilon>0\),
write \(s=s_b\), and give a block weight
\(w=2^{-sm-\epsilon l}\). By §1 the sum of
\(w2^{sm/2+\epsilon l/2}\) over all possible next blocks,
for a fixed comparison sequence, is bounded uniformly at every
trit point. We prove that the total weight of lists of length n
cannot grow exponentially. Sending \(\epsilon\) to zero gives
(2).

Suppose for a sequence of targets and comparison lists that
the total weight Z has \(\log_2 Z\ge c n\) for some \(c>0\).
Sample proportionally to the weights, recording both lists
as pairs of blocks and recording the trit state at each entrance.
The list weight is the product of its block weights. Let B be
the expected number of blocks. The chain rule gives
\[
      \log_2 Z=\mathbb E\sum_{\rm entrances}
                       \big(H(\pi)+\mathbb E_\pi\log_2 w\big),     \tag{4}
\]
where \(\pi\) is the conditional choice given the preceding blocks.
At such a choice the next part of g, the trit state and whether
we have finished are known. The bound on the weighted sums above
makes each contribution at most
\(C_\epsilon-\mathbb E_\pi(sm/2+\epsilon l/2)\), by the entropy
inequality for weighted choices. In particular \(B\gg n\) and
the expected sum of the m's is \(O(n)\). For justification with
countably many choices, at fixed n the possible cuts form a
finite set, and (3) gives finite exponential moments of the
total excess under the weighted law. Hence all entropies used
in (4) are finite.

Divide the expected sum over block origins by B. Pad outside
the list with fixed harmless symbols. As in [PRESSURE §1](PRESSURE.md),
the mean bounds give a stationary subsequential limit on
two-sided paired blocks and states. At any offset the mean of
\(l+m\) is bounded, whence tightness. The boundary term in
stationarity is at most \(2/B\) for tests of norm at most one.
The limit has finite mean length and excess. The legal branch
equations, the block rule and (1) hold there, by testing finite
segments. The trit states are determined by the infinite future
of the actual gaps.

Write \(\mathcal P\) for the strict paired block past, Y for
the present trit state and \(\mathcal G\) for the full **unmarked**
comparison gap sequence viewed from the present block entrance.
Let W be the present paired block. Then
\[
 c\le\limsup\frac{\log_2 Z}{B}
 \le H(W\mid\mathcal P,Y,\mathcal G)-s\,\mathbb E m-\epsilon\,\mathbb E l .
                                                                    \tag{5}
\]
To verify the upper bound merge all blocks with \(m+l>R\) into one
symbol. The removed entropy plus the removed log weights is at
most the conditional probability of that symbol times the log of
the sum of its possible weights, hence is nonpositive for large R.
This estimate is **before** forgetting the entrance history.
Now retain only a finite truncated past, a fixed trit precision
and a fixed finite window of the unmarked comparison sequence.
All are known at the choice in (4), since g is prescribed for the
whole list. If needed extend the raw g's at the ends by fixed
ones. The difference between the padded and true windows has
probability tending to zero at fixed window size. Pass to the
limit with these finite tests and the merged alphabet. Remove the
merge and truncations as in PRESSURE. Finite entropy of W follows
from the bound on \(\mathbb E(l+m)\), since g has bounded letters
and \(\sum h_i\le m+bl+C\). This gives (5).

## 3. The conditional time change

Pass to an ergodic component. The component is measurable from the
strict paired past, so the right side of (5) averages the component
expressions. Expand the paired blocks one gap at a time, marking
the last letter of each block, and use the stationary gap law
obtained by summing over offsets and dividing by \(\mathbb E l\)
on this component. This law is ergodic by the argument of PRESSURE.
Let X denote the actual gap process, Z the mark process and G the
comparison gap process, now on this expanded system.

The chain rule within a block gives
\[
 \frac{H(W\mid\mathcal P,Y,\mathcal G)}{\mathbb E l}
      =H(X_0,Z_0\mid X_{<0},Z_{<0},G_{\mathbb Z},Y_0)
      \le H(X_0\mid X_{<0},Y_0).                                 \tag{6}
\]
For the equality, the mark past recovers the offset and all
previous completed blocks when the gap pasts are given. At any
offset, the trit state at the entrance and the current state
determine one another given the intervening actual gaps. The
comparison sequence is supplied without marks, so it can also
be recentered. Expand the conditional information of W into
successive actual letters and their marks, which determine the
paired block with that side information. Summing over offsets
proves the equality.

For the inequality, condition a length-r marked X list on
\(G_{\mathbb Z}\) and \(Y_0\). Given the two raw lists, the
first and last mark positions, with a convention for no marks,
determine all marks. Indeed the interval after the first mark
through the last has unique complete parsing by §1. Thus marks
cost at most \(2\log_2(r+1)\) additional bits. Drop the comparison
conditioning after removing them. Divide by r and let r grow.
The chain rule, invertibility of each trit branch and stationarity
give precisely (6), as for the marked entropy in PRESSURE.

Put \(\mu=\mathbb E X_0\), \(\alpha=\mathbb E G_0\) under the
expanded law. By (1), \(\alpha\le b\). Also
\(\mu-\alpha=\mathbb E m/\mathbb E l>0\) using block expectations.
By [PR 231, ERGODIC (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md)
the right side of (6) is \((h_X-\gamma)_+\), with \(h_X\)
the ordinary entropy rate of the actual gap process. Its mean is
finite, as required there. Comparing its marginal with probabilities
\[
                p_j=2^{-s(j-b)}/3,\qquad j\ge1,
\]
which sum to one by the defining equation for s, gives
\(h_X\le H(X_0)\le\gamma+s(\mu-b)\).
Consequently \((h_X-\gamma)_+\le s(\mu-\alpha)\).
Each ergodic component contributes at most
\(-\epsilon\mathbb E l\) to the right side of (5), a contradiction.

This proves (2). It is essential that (3) only needs the proper
prefixes in physical order. The comparison regime in (1) puts
an exponentially growing lower bound on the actual **reference**
slope, without assuming this for the full competing list.
