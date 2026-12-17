# Counting absolute letters after fixing a signed difference

**Proposed general lemma.** For a longer accepted word there is another way to use a second collision estimate. Keep the full complement after making a pair. First charge for its signed difference, then count the possible *absolute* words with that difference fixed. This separates the contribution from zero shifts and can go below the numerical barrier $h/(2-h)$ in [RECURSE §4](RECURSE.md). We prove this last fact for explicit local hypotheses and for random alphabets. Verifying comparable hypotheses for growing Collatz strips remains open.

## 1. A criterion for the projection problem

Use the projection property from [RECURSE §1](RECURSE.md). Take $M=2^L$ and assume $X^m$ is an accepted family of distinct label vectors in $\prod_{i=1}^m A_i$, with
$$
        |A_i|\le M^{h+o(1)},\qquad 0<h\le1.
$$
For a nonzero integer $d$ put $I_{i,d}=A_i\cap(A_i+d)$. Use a fixed finite list of types $j$. The types may depend on position and the actual alphabet. Require the following uniform estimates.

* There are $\le M^{t_j+o(1)}$ shifts of type $j$ at each coordinate. Only shifts with $I_{i,d}\ne\varnothing$ need a type.
* With the differences fixed to such shifts, the possible first letters in each coordinate belong to $I_{i,d}$. The exponent bound for this mask is $b_j$. Precisely, for some integer $m_j\ge r$, whenever $m_j$ coordinates of type $j$ are used, a family of projected vectors in their product with the projection property of parameter $r$ has size at most $M^{r b_j+o(1)}$.

For instance $|I_{i,d}|\le M^{b_j+o(1)}$ suffices with $m_j=r$. A stronger option uses (5) of RECURSE applied to the indicator of $I_{i,d}$, with a different list of powers for each type. For each list choose $r$ divisible enough, and $m_j$ accordingly. The one-step choice $q=2$ uses $m_j=4r/3$ and allows
$$
   b_j=\frac13\log_M \sum_e
               |I_{i,d}\cap(I_{i,d}+e)|^2                          \tag{1}
$$
with any uniform upper bound in place of the right side. Uniformity of the projection hypothesis for the projected families is understood. It follows automatically for subfamilies projected from $X^m$, since any integer combination lifts to one on the original coordinates.

Take the fixed number $m$ large enough that $m-r\ge\sum_j m_j$. Then
$$
 \boxed{\displaystyle
 \limsup_{L\to\infty}\frac{\log_M|X^m|}{r}\le
      \max_{j:t_j>0}\frac{h(t_j+b_j)}{h+t_j}+\frac1r,}             \tag{2}
$$
where the maximum over no types is zero. The $1/r$ can be made arbitrarily small in a family of tests allowing large fixed $r$. The limit is always taken with $m,r$ fixed. In particular for any strict desired inequality only **one fixed finite** pair of parameters is needed.

**Proof.** Pass to a subsequence attaining the left side $d_0$, necessarily at most $h$ by the projection property. We may assume $d_0>0$. Take $k$ the largest nonnegative integer strictly below $rd_0/h$, and fix a set $B$ of $k$ positions. At least
$$
                 M^{2r d_0-kh+o(1)}
$$
ordered pairs agree on $B$, by Cauchy. Pairs agreeing on $r$ or more positions number at most $|X^m|M^{o(1)}$, by the projection property and the fixed number of subsets. This is negligible.

On the remaining pairs freeze which differences vanish and the type of the difference in every other position. This costs a fixed factor. There is some $j$ with at least $m_j$ nonzero positions of that type. The full signed difference has at most $M^{(r-k)t_j+o(1)}$ possibilities. Indeed fix $r-k$ of these positions, all of which are outside $B$, and use the projection property for differences. If $t_j=0$, the pair count is at most $|X^m| M^{o(1)}$ since the first vector and difference determine the pair. Such classes are negligible as well.

Given a full difference, apply the second type hypothesis on $m_j$ positions to the first vector. Lifting its projection costs only $M^{o(1)}$ possibilities. Therefore for some positive $t_j$ along a subsequence,
$$
          2d_0-(k/r) h\le (1-k/r)t_j+b_j .
$$
Since $d_0/h-1/r\le k/r<d_0/h$, we obtain (2). $\square$

The proof works if the allowed label vectors form any subset of the Cartesian product. In particular, a long strip of the odd dynamics with a fixed number of folds gives examples of (1) of RECURSE at any fixed $m/r>1$, with the labels equal to local intercepts. The folding, aperture and exceptional-date costs have to be handled as in [DOUBLE](DOUBLE.md). For a fixed strip without exceptions the calendar costs are subexponential. If local labels are used in place of words, one needs only that the full label vector identify a launch up to a subexponential factor. The argument does not require that local intercepts be injective.

## 2. An explicit sufficient local statistic

Assume $1/2<h\le3/4$. Suppose that, for every $i$ and every nonzero $d$,
$$
 \begin{split}
 |I_{i,d}|&\le M^{2h-1+o(1)},\\
 |I_{i,d}\cap(I_{i,d}+e)|&\le M^{o(1)}
                   \qquad(e\notin\{0,d,-d\}).
 \end{split}                                                       \tag{3}
$$
Then (1) gives $b=2(2h-1)/3$. Indeed the three exceptional values contribute at most $3|I_{i,d}|^2$, and for the others bound one factor by $M^{o(1)}$ and sum the other. Taking $t=1$ for alphabets in intervals of length $M^{1+o(1)}$, (2) gives
$$
                d_0\le\frac{h(4h+1)}{3(1+h)}+\frac1r.              \tag{4}
$$
This is strictly below $1/2$ for sufficiently large fixed $r$ and
$$
                      \frac12<h<\frac{1+\sqrt{97}}{16}
                                  =0.67805\ldots .
$$
By contrast when $h\ge2/3$ and the initial sizes are $M^{h+o(1)}$, *all* the bounds (5) in RECURSE have leading exponent at least $1/2$. For example at $h=2/3$ bound (4) approaches $22/45$.

These hypotheses are realized simultaneously with probability tending to one if each $A_i$ is formed from $[1,M]\cap\mathbb Z$ with independent inclusion probability $M^{h-1}$. Indeed the first count is a sum of indicators of two-point patterns, and the second of four-point patterns with distinct locations. For each fixed shape the translates can be colored with at most 16 colors so same-color translates are disjoint. Each translate meets at most 15 others, by the possible differences of pattern points. Within a color the count is binomial with mean at most $M^{2h-1}$ and $M^{4h-3}$ respectively. The event of exceeding $\log^2 M$ times the larger of the stated mean bound and one has probability $o(M^{-3})$ by the binomial tail. Take the union over positions, colors and the $O(M^2)$ shapes. The alphabet sizes are $M^{h+o(1)}$ by the same concentration. This verifies the example without any random projection assumption.

## 3. What has to change for actual orbit alphabets

Condition (3) is deliberately simple and generally too strong for a digit alphabet. For example even with binary free digits on just some dates, changing one free digit can produce a shift with $|I_{i,d}|$ a constant fraction of $|A_i|$. The type version (2) allows classes with subexponentially many such shifts at no cost. Large *families* of correlated shifts need separate bounds. For testing the square-root threshold the precise target at positive $t_j$ is
$$
                 b_j+(1-1/(2h))t_j<1/2
$$
with room for the integer and model errors. This asks for an estimate of the distribution of intersection-mask complexity, including subfamilies with high multiplicity. The random example verifies a distinction between two methods. It does not assert that large deterministic Collatz masks have the same statistics.
