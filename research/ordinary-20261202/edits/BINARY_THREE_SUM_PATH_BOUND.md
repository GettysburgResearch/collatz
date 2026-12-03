# A finite path bound for binary three-sum codes

Let \(C\subseteq\{0,1\}^k\) have distinct coordinatewise integer sums of all unordered triples, with repetitions allowed. Write \(M=|C|\), \(n=200\lceil k/400\rceil\). Then
\[
 M\le 8(n+1)^{12}2^{2nR_*},\qquad R_*<0.55512.
\]
In particular the upper asymptotic rate is at most \(R_*\), approximately \(0.55511796\). This improves the specific rate \(\frac13\log_2(16/5)\simeq0.55936\) used for the unrestricted cycle tags. The new rate alone falls short of the factor-three threshold in the all-height unrestricted cycle argument. The finite bound uses only integer walks and elementary counting. [Sixth-moment bound used for cycle tags](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) · [Gu, Proposition 3.8](https://arxiv.org/abs/1809.07364) · [Exact arithmetic and graph replay](check_binary_three_sum_path.py)

## At most two walks have the same endpoints

Take two finite lists of distinct integer vectors, \(U,V\), each of cardinality at most \(N\). Join \(u\) to \(v\) when the color \(v-u\) belongs to \(C\), allowing any subset of these edges. Each vertex has at most one incident edge of any color. A walk taking three steps from its left endpoint \(u\) to its right endpoint \(v\), without immediately retracing an edge, has colors \(a,b,c\) satisfying \(v-u=a-b+c\), \(a\ne b\) and \(b\ne c\). For a second such walk with colors \(a',b',c'\), triple uniqueness gives
\[
        \{a,c,b'\}=\{a',c',b\}\quad\text{as multisets}.
\]
Since \(b\ne a,c\), it follows that \(b=b'\) and \(\{a,c\}=\{a',c'\}\). Starting at \(u\), the ordered colors uniquely determine the walk. There are at most two choices.

If the graph has \(e\ge8N\) edges, delete vertices of current degree below \(e/(4N)\) until all remaining degrees reach this threshold. Less than or equal to \(e/2\) edges were deleted. Starting from each remaining middle edge, choose a nonreturning neighbor at each end. There are at least \(e^3/(128N^2)\) three-step walks, and the two-walk bound makes this at most \(2N^2\). The case \(e<8N\) gives the same convenient conclusion \(e\le8N^{4/3}\).

## An integer path in every coordinate

Append fixed zero bits to give the code length \(2n\). Take a six-edge path with successive vertices \(0,1,2,3,4,5,6\). Even vertices form its left class and odd vertices its right class. Give vertex \(i\) the integer coordinate \(\lceil i/2\rceil\). The difference of the integer coordinates of any adjacent right and left vertices, in that order, is zero or one. Use edge frequencies
\[
       l=(1,21,78,78,21,1)/200.
\]
Its left and right vertex frequencies are \(p=(1,99,99,1)/200\) and \(q=(22,156,22)/200\).

In the first \(n\) coordinates of the product take all edge sequences with each edge occurring exactly its prescribed number of times. In the last \(n\), take the same sequences, exchanging the roles of left and right and negating their integer values. This preserves the binary right-minus-left color. Every resulting edge is determined by its endpoints, including at the seam between the two halves. The left vertices have type \(p\) in one half and \(q\) in the other, and conversely for the right vertices. With \(H\) denoting entropy in bits this gives
\[
 N\le2^{n(H(p)+H(q))},\qquad
 E_0=\binom{n}{nl_1,\ldots,nl_6}^{\!2}\ge (n+1)^{-12}2^{2nH(l)}.
\]
For the lower bound, the prescribed counts form a mode of the multinomial distribution with probabilities \(l\). There are at most \((n+1)^6\) count vectors, and each individual word of this type has probability \(2^{-nH(l)}\).

Flip an independently chosen fair subset of bit positions in the padded code. Flipping an entire column sends every triple sum \(s_i\) in it to \(3-s_i\), so the property used in the walk proof holds for every flip. The probability that an edge's particular binary color lies in the flipped code is \(M/2^{2n}\). Some flip keeps at least \(E_0M/2^{2n}\) edges. Applying the two-walk bound proves the estimate with
\[
       R_*=1+\tfrac23 (H(p)+H(q))-H(l).
\]

The numerical comparison here concerns the explicit estimates in the cited sources. Gu's general cube collision bound and the entropy and even-order improvements of Pattabiraman, Gabrys and Milenkovic give context; this article makes no priority claim over the full coding-theory literature. [Pattabiraman, Gabrys and Milenkovic, 2023](https://arxiv.org/abs/2110.02352)
