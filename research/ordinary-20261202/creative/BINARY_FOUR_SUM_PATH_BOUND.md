# An explicit finite bound for binary four-sum codes

Let \(C\subseteq\{0,1\}^k\) have distinct integer vector sums for distinct unordered multisets of four codewords. Write \(M=|C|\) and \(n=74\lceil k/74\rceil\). Then
\[
              M\le16(n+1)^6 2^{.44464 n}.
\]
The bound improves the finite \(\frac14\log_2(256/70)\) exponent used in the unrestricted four-sum argument. Gabrys, Pattabiraman and Milenkovic report a stronger asymptotic exponent .4406. Here the constants hold at each length by a direct graph argument. [Earlier three-edge path construction](../edits/BINARY_THREE_SUM_PATH_BOUND.md) · [Gabrys, Pattabiraman and Milenkovic, Theorem 14](https://arxiv.org/abs/2110.02352) · [Gu's collision estimate](https://arxiv.org/abs/1809.07364)

## Four steps with prescribed endpoints

In a bipartite graph of integer vectors, let each retained edge from the left vertex \(u\) to the right vertex \(v\) have color \(v-u\in C\). Each color occurs at most once at any vertex. A four-edge walk with pairwise distinct colors \(a,b,c,d\) has displacement \(a-b+c-d\), up to sign according to its starting side. If another such walk connects the same endpoints, then
\[
            \{a,c,b',d'\}=\{a',c',b,d\}.
\]
In the signed multisets, the positive and negative colors on each walk are disjoint. Thus \(\{a,c\}=\{a',c'\}\) and \(\{b,d\}=\{b',d'\}\). Each endpoint pair supports at most four such walks.

Let \(U,V\) be upper bounds on the respective numbers of vertices, and let \(e\) denote the number of retained edges. If \(e>16\max(U,V)\), delete low-degree vertices on the two sides at respective degree thresholds \(e/(4U), e/(4V)\). At least \(e/2\) edges remain. Start from the first side using any remaining edge. On the next three steps there are at least \(e/(16V), e/(16U), e/(16V)\) choices after avoiding the at most three previously used colors. This counts at least \(e^4/(2\cdot16^3UV^2)\) rainbow walks against the upper bound \(4U^2\). Including the case of smaller \(e\) gives
\[
      e\le16\max\{U,V,U^{3/4}V^{1/2}\}.
\]
The starting side may be chosen freely. Its size has the larger exponent in the product.

## Counting the product graph

Pad the code by zero coordinates to length \(n\). In one coordinate take the path with consecutive vertices numbered zero to six. Map vertex \(i\) to the integer \(\lceil i/2\rceil\); the two parity classes remain distinguished. Every edge color, taken as odd-side label minus even-side label, is zero or one. In the Cartesian product retain all edge sequences with the six relative edge frequencies
\[
   l=(1,6,30,30,6,1)/74 .
\]
The odd-side vertex frequencies are \(q=(7,60,7)/74\); the even-side frequencies are \(p=(1,36,36,1)/74\). The endpoints determine the edge in every coordinate. Standard multinomial counts give at most \(U=2^{nH(q)}\) and \(V=2^{nH(p)}\) respective endpoint sequences and at least \((n+1)^{-6}2^{nH(l)}\) edges. For the lower bound, the specified counts form a mode for independent samples from \(l\), among at most \((n+1)^6\) count vectors.

Flip each code coordinate independently with equal probabilities. Four-sum uniqueness survives because a flipped sum coordinate changes from \(j\) to \(4-j\). Every edge has probability \(M/2^n\) of receiving a code color. Some flip retains at least the expected number of edges. Starting the four-step walks on the odd side and using \(H(q)<H(p)<3H(q)/2\) gives the stated inequality with exponent
\[
         1+\tfrac34H(q)+\tfrac12H(p)-H(l)<.44464 .
\]
The [exact arithmetic](check_binary_four_sum_path.py) checks the inequalities by rational logarithm enclosures. For a physical cycle code with mixed fraction \(\eta\), its contribution to the coefficient of \(\log_2s\) is at most \(.44464\eta/\log_23\), before the displayed polynomial and spatial-window costs.

## Matched dates in an unrestricted ordinary cycle

There is a further finite improvement when \(u\) coordinates are binary and \(t\) coordinates take values in a triangle of three affinely independent integer vectors. Put \(n_b=74\lceil u/74\rceil\), \(n_t=36\lceil t/36\rceil\), taking zero if a type is absent. Padding independently with constant symbols gives
\[
 M\le16(n_b+1)^6(n_t+1)^9 2^{.44464 n_b+.78644 n_t}.
\]

Apply the same four-walk graph bound, using the binary product on the first coordinates and a second incidence graph on the triangles. Write \(S=\{(0,0),(1,0),(0,1)\}\) for a model simplex. Its three vectors are the target vertices of the graph. Its source vertices are zero and the six distinct differences \(y-v\), with \(y,v\in S\), \(y\ne v\). Use the three edges \(0\to y\) at multiplicity ten each, and the six edges \(y-v\to y\) at multiplicity one each in the product type. Each edge color is in \(S\). The edge probabilities are \(l_T=(10,10,10,1,1,1,1,1,1)/36\), the source probabilities are \(q_T=(30,1,1,1,1,1,1)/36\), and the targets are uniform. Independently permuting the three symbols preserves equalities of four-sums because their multiplicities are determined by their vector sum and the number of summands. Any other three affinely independent symbols have the same equalities.

The expected retained edge fraction is now \(M/(2^{n_b}3^{n_t})\). For the triangle, \(H(q_T)<\log_23<3H(q_T)/2\), so the same side may launch the four-walks simultaneously in both factors. The extra exponent per triangle is
\[
      \tfrac32\log_23+\tfrac34H(q_T)-H(l_T)<.78644 .
\]
The finite multinomial overhead is at most the displayed polynomial.

In the ordinary one-or-two tag chart, every native valuation \(e\ge1\) satisfies \(2^b c'=2^ec\). Consecutive mixed dates with winding \(b=1\) therefore have \(c'\ge c\). Their ordered tag bits range over a triangle. Let the angular interval enclosing all possibly variable dates have width \(\eta_+\) and start at \(a\ge0\). Let \(\alpha=A/p-1\), and suppose \(a+\eta_+<1\), \(a+\eta_+-\alpha<1-\alpha\), \(\alpha<\eta_+<2\alpha\). Every date whose base fraction is in \([a,a+\eta_+-\alpha)\) then starts a matched pair of consecutive retained dates as long as there is a next date in the coding horizon. These pairs are disjoint because the first step advances by \(\alpha\) without wrapping and \(\eta_+<2\alpha\). Over a horizon \(m\), starting the base rank uniformly on the finite cycle gives mean potential count at most \(m(\eta_++1/p)\) and mean matched count at least \((m-1)(\eta_+-\alpha-1/p)\). One start bounds the combined linear cost by its mean. Rows of constant physical tags inside the enlarged interval cause no problem, since their actual joint choices still lie in the same triangle. A partially wrapped spatial window uses the unwrapped tags of its underlying arms.

Thus up to the explicit padding, the polynomial, and the endpoint terms, the physical bit cost per chronological date is
\[
         .44464\eta_+-.10284(\eta_+-\alpha).
\]
For example at \(R=3.34\), with \(\eta=\log_2(R/2)\) and the usual negligible rank inflation, this coefficient divided by \(\log_23\) is strictly less than \(1/5.0564\). This is the coding portion of an exclusion. A physical integer four-sum theorem in that strip is a separate hypothesis.
