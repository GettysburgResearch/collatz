# Small varying powers of three in parity comparisons

**PROPOSED.** We give the extension promised in [Matches](MATCHES.md).
The only external input is the same classical rational $S$-adic
Subspace Theorem. The varying coefficients are handled here by
ordinary monomials, without invoking a moving-target theorem.

Use the notation of that note. Assume
$$
              H=\max_{0\le t\le N}|Q_t-P_t|=o(N).
$$
For any fixed $\delta>0$ select any collection of maximal matching
runs of lengths $\ell_j\ge\delta N$. Then
$$
 \boxed{\qquad L\le 2\log B + a(P_N+U)+o(N).\qquad}               \tag{1}
$$
If all states of both paths are uniformly $X^{1+o(1)}$, with
$N\asymp\log X$, then $A_t$ and the corresponding $y$ coefficients
are $2^{o(N)}$ with reciprocals $2^{o(N)}$, by the product formula
for the trajectory in Matches §5. The hypothesis on $H$ follows, and
one has the stronger
$$
                           L\le 2\log X+o(N).                     \tag{2}
$$
In this regime (2) also gives a statement for a whole primitive
cycle of period $M$, assuming every state is $X^{1+o(1)}$.
Uniformly in every nonzero lag, for any fixed $\epsilon>0$, the
fraction of dates in runs of agreements of length at least
$\epsilon\log X$ tends to zero. To see this, take windows of
$\lceil C\log X\rceil$ steps with $C>2\epsilon$ fixed and apply
(2) including truncated end runs longer than $\epsilon\log X/2$.
The two ends cost at most $\epsilon\log X$ more per window. Average
over all circular windows and then let $C$ tend to infinity.

## 1. Moving linear relations

Suppose a violation of (1) or (2) by at least $cN$, $c>0$ fixed, along
a sequence. As in Matches we may fix the positive number $r$ of rows,
their equality pattern and all spanning indices. We have
$\log B=O(N)$. Put $b_j=(1,-p_j)$ with $p_j=3^{h_{s_j}}$.
The real forms of Matches §3 can be taken, up to scaling, as follows.

* On an independent row take $F_j=w_j$.
* If the last row has the same $p$ as the current one take
  $F_j=w_j-w_{j-1}$.
* Otherwise, if the row is dependent, take the latest spanning
  suffix. Its first row $i$ and the preceding row $k=j-1$ have
  $p_i\ne p_k$. Use
  $$
  F_j=(p_i-p_k)w_j-(p_j-p_k)w_i-(p_i-p_j)w_k .
  $$

Indeed $(p_i-p_k)b_j=(p_j-p_k)b_i+(p_i-p_j)b_k$.
Every coefficient is $2^{o(N)}$ in size. So is the multiplier
$3^{-h_t}$ in the increment formula throughout the interval. The same
proof as (5) of Matches gives
$$
        |F_j|\le 2^{o(N)} B^{d_j}\max_{m_j\le t\le s_j} A_t.        \tag{3}
$$
It follows that
$$
                  \prod_j |F_j|\,|w_j|_2|w_j|_3\le 2^{-cN+o(N)}.   \tag{4}
$$
For (1) use the same overlap count as in Matches. For (2) the maxima
and reciprocals in the proof are $2^{o(N)}$, so every variation
charge disappears.

## 2. Fixed forms on a larger vector

Pass to a diagonal subsequence such that for every two monomials
in $p_1,\ldots,p_r$ with nonnegative integer exponents, the difference
of their exponents of three is eventually constant or tends to one of
the two infinities. This uses just integrality of the exponents and
countably many pairs. Identify monomials whose ratio is eventually
constant. Let $\mathcal M_D$ choose one representative of each class
occurring at total degree at most $D$, nesting the choices. Write
$m_D=|\mathcal M_D|$. These monomials have no fixed nontrivial rational
linear dependence along any further infinite subsequence. Indeed among
the contributing powers of three the largest eventually dominates by
an unbounded factor. Every fixed linear combination of a finite set
of representatives, if nontrivial, has binary order $o(N)$. Clear
fixed denominators and the smallest power of three. The resulting
nonzero integer has size at most $2^{o(N)}$.

For every $\eta>0$ we can fix $D$ with
$m_{D+1}\le(1+\eta)m_D$, since $m_D\le(D+1)^r$.
Use the vector with coordinates
$$
                      m w_j,\qquad m\in\mathcal M_{D+1},\
                                      1\le j\le r .
$$
At infinity take all $m F_j$, $m\in\mathcal M_D$. These are
**fixed rational forms** on the larger vector. Replacing a monomial
by its chosen representative introduces only an eventually constant
rational factor. They are independent. In each diagonal block $j$
the coefficient monomials are either $m$ or $m(p_i-p_k)$.
Multiplication by the eventually nonzero $p_i-p_k$ preserves
independence as sequences. The earlier blocks in the triangular
system cannot affect this test on the last contributing block.
Complete to a basis by coordinate forms.

At the two finite places take all coordinates. The additional powers
of three have sizes and reciprocal sizes $2^{o(N)}$, for fixed $D$.
By (4) the total product is bounded by
$$
               2^{-cN m_D + C N r(m_{D+1}-m_D)+o(N)}              \tag{5}
$$
for a constant $C$ independent of $D$ and $\eta$. Indeed each
unmatched coordinate costs at most $2^{CN+o(N)}$ at the three
places by the bounds on $w_j$, with all factors from monomials
absorbed into $2^{o(N)}$. Choose $\eta<c/(2Cr)$ before fixing $D$,
enlarging $C$ to at least one.

A common power $3^{N+(D+1)H}$ clears denominators, leaves the product
unchanged and gives maximum norm $2^{O(N)}$. As in Matches §4,
(5) produces a fixed rational relation on an infinite subsequence,
with the one-dimensional case excluded by the product formula.
Group this relation by $j$. Each nontrivial coefficient of $w_j$ is
now a fixed linear combination of monomials, nonzero eventually with
binary order $o(N)$. Again the earliest contributing endpoint has
strictly smallest binary order, impossible. This proves both claims.
