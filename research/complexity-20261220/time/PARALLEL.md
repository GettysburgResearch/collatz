# Once the branch bits are known, ranking is parallel

**PROPOSED.** This refines [the exact order algorithm](ORDER.md). It separates choosing branches from comparing the resulting integer heights. Take positive launches $x_i$ of bit lengths $n_i$ and deadlines $t_i\ge0$, with $N=\sum_i(n_i+t_i)$. Use $T(2z)=z,\ T(2z+1)=3z+2$. Compare two output tasks on the same supplied inputs.

* Write the $t_i$ departure bits of each trajectory.
* Give the exact global rank, with ties, of every state at every date from zero through the deadline of each trajectory.

**Claim.** Either output can be converted to the other in $\widetilde O(N)$ total work and $\operatorname{polylog}(2+N)$ parallel depth. In the second task there is no need to request any further bits past the deadlines. One can also verify a supplied parity tape in those bounds. The rank construction uses the fixed two-logarithm estimate of [ORDER §3](ORDER.md#3-why-logarithmic-precision-eventually-passes). The proof of parallel verification is elementary.

Use a synchronous parallel machine with concurrent reads, exclusive writes and $O(\log(2+N))$-bit addresses. Short words and their address arithmetic may be charged any standard polylogarithmic bit cost. Long integers are charged by the bit operations on their distributed representations. The result concerns work and parallel depth in this model. In particular the depth does **not** include the time needed to obtain the departure bits themselves. The sequential dependence in [recursive branch generation](SEARCH.md#1-arithmetic-input-and-credit) is not removed by this argument.

## 1. Operations available in parallel

Sorting $k$ fixed-size records of $s$ bits takes $\widetilde O(k(s+1))$ work and polylogarithmic depth for $k,s\le N^{O(1)}$. For instance use a bitonic sorting network, comparing long keys by locating their highest differing bit by a parallel tree. Copy both records in parallel. Prefix sums, maximums, segmented scans and allocation of contiguous arrays of given lengths similarly use balanced trees and prefix sums. Variable task lengths can be packed by computing their offsets first. At a fixed size scale we can pad long keys to a common bit bound.

We use nearly linear work and polylogarithmic depth for addition, multiplication, powering $3^j$ for $j\le m$, and inversion of odd numbers modulo $2^m$, on integers of $O(m)$ bits. For the latter two, use repeated squaring and precision doubling $v\mapsto v(2-uv)$ for an inverse of $u$. Here is one way to justify the multiplication bound directly.

For $m$ input bits write the operands in chunks of $b=\lceil\sqrt m\rceil$ bits. Take the transform length $F$ the smallest power of two at least $2\lceil m/b\rceil$ and take $P$ a power of two at least $\max(F,2b+\log_2 F+2)$ and less than twice that maximum. Use the ring modulo $2^P+1$ and the root $2^{2P/F}$. Its $F/2$-th power is $-1$. For any nonconstant frequency the geometric sum over all $F$ positions vanishes by shifting by half the relevant power-of-two order. This gives the inverse transform since $F$ is invertible, and its inverse as well as all twiddles are powers of two modulo $2^P+1$. Such multiplications use shifts, sign changes and additions. The usual even/odd split gives $O(\log F)$ butterfly levels using $\widetilde O(FP)$ work. Pointwise products recurse on $P+1$ bits, and a product can be reduced by splitting at bit $P$ and using $2^P=-1$.

The true convolution coefficients are below $F2^{2b}<2^P$, so they are recovered exactly. Combine them by shifts and a bounded number of additions, grouping positions modulo four to avoid overlap within each group for large $m$. Since $F,P=O(\sqrt m)$ and $F(P+1)=O(m)$, the recursion has $O(\log\log m)$ levels above a fixed base case. Total input size grows by at most a constant factor per level, giving total work $\widetilde O(m)$ and polylogarithmic depth. This construction uses elementary carry trees for addition and does not require a particular recent sequential multiplication bound.

## 2. Verify the instructions before using them

For a supplied word $w$ let $q=|w|_1$ and define
$$
                  2^{|w|}F_w(z)=3^q z+C(w)
$$
by applying the indicated affine branches formally. The empty word has $C=0$, a one-letter word has $C$ equal to its digit, and
$$
                      C(uv)=3^{|v|_1}C(u)+2^{|u|}C(v).
$$
This is a balanced computation of polylogarithmic depth with $\widetilde O(|w|+1)$ work by §1. The supplied word is valid from $x$ exactly when $2^{|w|}$ divides $3^q x+C(w)$. If a wrong branch first produces an odd numerator over two, its nontrivial power-of-two denominator cannot disappear at any later step because the new multiplier numerator is odd. Thus final integrality guarantees every branch. When valid the same formula evaluates the endpoint directly. It also recovers the initial residue $-3^{-q}C(w)\bmod2^{|w|}$ from the word alone.

For the direction from ranks to departure bits, an odd positive departure strictly increases its state and an even positive departure strictly decreases it. Adjacent rank comparisons therefore suffice in parallel.

## 3. Leading approximations without a sequential scan

Use the precision schedule $p$ and $\epsilon=2^{-p/2}$ of [ORDER §1](ORDER.md#1-approximate-clusters-and-length-scales). This time compose the positive affine maps $(a,b):z\mapsto az+b$ by a parallel prefix tree. Allow zero intercepts. Store each positive entry as an upward-rounded binary significand with $p$ bits and a signed exponent. Addition and multiplication can each round upward with factor at most $1+2^{1-p}$. On addition of entries with very different exponents a discarded positive summand can be handled by one upward unit at the larger operand's precision. For exponent difference at most $p+2$ simply align explicitly. All exponents have magnitude $O(N+p)$, since a nonzero exact slope or intercept is between $2^{-N-O(1)}$ and $2^{O(N)}$, and rounding factors stay bounded.

Under composition, upper approximations with error factors at most $(1+2^{1-p})^u$ and $(1+2^{1-p})^v$ yield one with exponent at most $u+v+2$, by nonnegativity of the operations. Thus each prefix product, formed by joining disjoint consecutive subwords, has exponent at most twice its length. Compute one prefix per date using a balanced tree of stored subwords and at most logarithmically many nodes per prefix. This transformation need not be associative after rounding. The error bound holds for each of the chosen parenthesizations.

Evaluate each prefix map at the upward-rounded launch and take the integer floor of the resulting upper approximation. Since the true state $y$ is integral, the resulting integer $A$ satisfies
$$
               y\le A\le (1+2^{1-p})^{2N+3}y\le(1+\epsilon)y .
$$
Initial rounding of each launch uses a parallel search for discarded nonzero bits. Store $A$ by significand and exponent as before. The cluster construction, dyadic scale assignment and all two-clock edge constraints of ORDER now use just short records in parallel. The required local counts come from parallel prefix sums of the given departure bits.

The consistency test in [ORDER §6](ORDER.md#6-work-accounting) uses logarithmically many rounds of parallel sorting, component contraction and pointer doubling. It works unchanged with the new approximations, since only the enclosure $(1-\epsilon)A\le y\le A$ is needed. The linear forms bound still ensures that an absolute constant number of precision attempts suffices.

## 4. Exact block starts without following a chain of blocks

This is a potential work bottleneck. Recomputing every block start from the original launch could repeat an expensive computation too many times. Instead fix a scale $h$, block length $R=h/4$, and a kept block starting at date $a$ on path $i$. Its state has at most $3h$ bits by the scale choice.

* If $a+3h\le t_i$, read the next $3h$ supplied bits. Section 2 recovers the starting residue modulo $2^{3h}$, which here is the **whole** state.
* Otherwise compute from the launch by the verified prefix formula. There are at most $3h/R+1=13$ such starts per path at that scale.

The first case costs $\widetilde O(h)$ per block and the second $\widetilde O(n_i+t_i)$ per affected path and scale. All block computations can run simultaneously. To start inside a block for the clock grid use again the appropriate prefix formula at cost $\widetilde O(h)$ per participating row. No branch information after $t_i$ is used.

## 5. Parallel comparison and readout

Use the squares, normalization and clipped differences of [ORDER §§4–5](ORDER.md#4-grouping-the-exact-comparisons). At each level the square side $r$ fixes a common $O(r+\log(2+N))$ bit bound for carried offsets and ordering keys. Each child uses only counts, affine numerators for short intervening words, multiplication, exact division by powers of two and three, segmented prefix sums of adjacent gaps, maxima and sorting. Exact division by an odd factor in a known multiple uses inversion modulo a sufficiently large power of two. All these operations have polylogarithmic depth and total work $\widetilde O(r)$ per participating row by §1. Segment sums used to form within-group offsets can use the same padded lengths because multiplication of the maximum possible gap by the row count costs at most $O(\log(2+N))$ extra bits.

The row count per original block at a level is $O(R/r)$. Routing the short target records is separate from carrying the long row records. A row can produce at most four child rows. Thus the total work, summed over all logarithmically many levels and scales, is $\widetilde O(N)$, with polylogarithmic depth. Cluster and leaf orders give ranks by sorting and a segmented scan.

As one readout, the first strict descent from every date within its own remaining deadline can be computed by parallel doubling of interval minima over the rank arrays. For each date, test descending powers of two to skip the longest available prefix whose minimum is at least the current rank. A missing next date means no strict descent in range. This readout has the same work and depth bounds.

The result reduces the question of a fast parallel trajectory ranking algorithm to generating the initial parity strings. In particular it gives no implication from the existence of small certificates to the existence of an equally fast procedure for finding them.

[check_parallel.py](check_parallel.py) checks exact multiplication by the specified power-of-two transform, rounded affine prefix enclosures and the integrality test on correct and deliberately modified tapes. It runs these operations sequentially on small cases.
