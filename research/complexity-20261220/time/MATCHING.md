# How much of an ordinary Collatz iterate can missing input blocks hide?

**PROPOSED.** 20 December 2026. The prediction task here asks for specified **digits of an iterate**. The main claim is a conditional entropy formula. The proof uses the classical $p$-adic Subspace Theorem, with ineffective thresholds. It does not use any program simulation or unproved Collatz input.

Use the shortcut $T(2z)=z,\ T(2z+1)=3z+2$. Digit zero is the least significant binary digit. Digits beyond the leading one are zero. Sets of positions are unions of a bounded number of intervals of integers, written half open. All entropies are in bits.

## 1. The formula

Write $\lambda=\log_2 3$, $\beta=1-\lambda/2=0.20751\ldots$. Let $X$ be uniform on the positive $n$-bit integers, $t=\lfloor cn\rfloor$ for fixed $0<c<1/\beta$, and $Y=T^t X$. Choose any missing input positions $I\subset[0,n)$ and observed output positions $J\subset[0,Cn)$ for fixed $C$. Let $K$ be the size of a maximum bipartite matching between them with edges
$$
        i\in I,\ j\in J,\qquad j+\lceil\beta t\rceil\le i\le j+t.
$$
Then uniformly for a fixed bound on the numbers of intervals,
$$
                    H(Y_J\mid X_{I^c})=K+o(n).                     \tag{1}
$$
All input complements are relative to $[0,n)$. The leading digit being fixed costs at most one bit. The matching is a count of information, with no assertion that a particular input digit is copied to a particular output digit.

For example at $t=n$, erase any quarter of the digits lying in the top half, in a fixed number of blocks. The bottom quarter of the output and the other input digits determine the missing digits up to $o(n)$ bits of uncertainty. In fact, after excluding a set of inputs of vanishing probability, every such list of candidates has size $2^{o(n)}$. By contrast, erasing the lowest fifth of the input leaves $o(n)$ uncertainty about the **entire** output. The latter small uncertainty allows many individual parities to depend on those digits.

The two boundaries have different origins. A change at $i>j+t$ disappears modulo $2^{j+1}$ after $t$ divisions. Below $j+\beta t$ its direct effect on magnitude is small, after specifying the odd count and bounding the accumulated additive term. What needs proof is near saturation between these two boundaries, including when several separated blocks overlap in their effects.

[Computation consequences](TRANSPORT.md) include quadratic average time on one tape, a bound on motion across a line of processors and a version for inputs remaining above their launch.

## 2. A deterministic counting statement

Fix constants $A,b>0$. Take $t,E=O(n)$ with $t,E\ge0$, $t,E\le An$, and an odd-departure count $bn\le q\le t$. Write
$$
        Q_s(x)=\sum_{j<s}(T^j x\bmod 2),\quad
        T^t x=3^q2^{-t}x+e(x),\qquad
        L=t-\lfloor\lambda q\rfloor .
$$
Restrict to $0<x<2^n$ with $Q_t(x)=q$ and $0\le e(x)\le 2^E$. Assume $J\subset[E,An)$ and use the graph $j+L\le i\le j+t$, with matching size $K_q$. For any fixed $X_{I^c}$ the following two assertions hold.

1. The number of possible output patterns $Y_J$ is at most $2^{K_q+O(1)}$.
2. For **each** such pattern the number of inputs is at most
   $$
                       2^{|I|-K_q+o(n)}.                          \tag{2}
   $$

The estimate is uniform with $A,b$ and the interval count bound fixed. There is no density hypothesis. The $O(1)$ in the first bound and the $o(n)$ in the second are independent of the fixed digits. Degenerate empty fibers are allowed.

### Upper bound on patterns

Take a minimum vertex cover, of size $K_q$ by the bipartite matching theorem. Write $D$ for its input part. Its output part is exactly the indices in $J$ adjacent to some $i\in I\setminus D$, by minimality. The union of the corresponding neighborhoods before intersection with $J$ has $O(1)$ components, since each interval $[i-t,i-L]$ has length $\gg n$ and they all lie in a range of length $O(n)$. So the uncovered output positions also consist of $O(1)$ intervals.

Specify $X_D$ and the covered output bits. On a remaining interval $[a,d)$, any varying input position satisfies $i<a+L$ or $i\ge d+t$. Indeed the integer intervals $[j+L,j+t]$ for $a\le j<d$ have no gaps in their union. The higher contribution to $3^q2^{-t}X$ is a multiple of $2^d$. The lower one varies over an interval of length at most $2^{a+1}$, and $e(X)$ over an interval of length at most $2^a$. After division by $2^a$, flooring and reduction modulo $2^{d-a}$, there are at most five possibilities. Multiplying these constant losses proves the first assertion.

## 3. Giving a matching room at its edges

Fix a small $\eta>0$ with $10\eta<b$ and let $r=\lfloor\eta n\rfloor$, $g=\lfloor\eta^2 n\rfloor$. We will keep $K_q-O(\eta n+1)$ input positions $P$ and prove that a collision is impossible if all other inputs are fixed. Constants in this loss depend only on the interval counts.

Drop from $J$ all its component intervals shorter than $8r$ and denote the result by $J_0$. Use only the parts of $J_0$ at distance at least $3r$ from either end to form a new matching. Removing those output vertices costs $O(\eta n+1)$ in matching size.

A maximum matching can be chosen as $O(1)$ runs of consecutive input digits paired to consecutive output digits in order. At each stage compare the two smallest remaining positions $i,j$. If $i<j+L$ discard $i$, if $i>j+t$ discard $j$, otherwise match them. The discards cannot lose an edge. When the two are adjacent there is a maximum matching using their pair. If both have other partners those partners can be paired to each other, since both ends of an admissible interval are monotone. If only one is matched, use the edge in its place. In a consecutive stretch of matches $i-j$ stays constant, so a run ends only upon exhausting at least one interval.

Split the input part of each run into chunks of length at most $r$, using length $r$ except possibly at the end. Delete the first $g$ matched positions of each chunk, or the whole chunk if shorter. This loses another $O(\eta n+1)$ positions. The remaining intervals, called pieces, constitute $P$. Any two pieces have a gap of at least $g$, including at run changes.

Here is the useful slack. Take any nonempty subcollection of the pieces, keeping a nonempty **initial** part of each selected piece. Let $k$ be the first retained position, $d$ one beyond the last, $D$ the sum of the retained lengths, and
$$
          a=\max(E,k-t),\qquad w=d-L .
$$
Then
$$
             \#(J_0\cap[a,w))\ \ge\ D+g.                         \tag{3}
$$
Indeed every selected position has its matched output there. With at least two pieces there are also $g$ distinct deleted matches just before the second piece, still between $k$ and $d-1$ on the input side. With one piece, $D\le r$. The first input's neighborhood $[k-t,k-L]$ has length greater than $6r$, and its matched output lies at least $3r$ inside an interval of $J_0$. At least $3r$ output positions of that neighborhood lie in the same interval. They all lie in $[a,w)$.

## 4. A collision would give a forbidden small product

Suppose there are collisions for arbitrarily large $n$, on the same $q$ within each pair, with all digits outside $P$ fixed and the outputs equal on $J$. All dimension bounds below may depend on $\eta$. We pass to subsequences a finite number of times for fixed $\eta$.

Write the difference of the two inputs piecewise. In a piece starting at $k_i$ write the difference as $2^{k_i}d_i$, omitting zero differences. Let
$$
 U_i=3^q2^{k_i}d_i,\qquad m_i=1+\lfloor\log_2|d_i|\rfloor .
$$
Here $m_i$ is at most the piece length. Take $k$ to be the first such $k_i$, and $a=\max(E,k-t)$ as before. Write $\Delta$ for subtraction between the two inputs or outputs.

Group the output digits from $a$ up into the gaps of $J_0$, using a fixed upper cutoff larger than any possible output length, say $\lceil(4A+4)n\rceil$. On each gap $[b_j,b_j+l_j)$ set
$$
 V_j=2^{t+b_j}v_j,\qquad |v_j|<2^{l_j},
$$
where $v_j$ is the difference of the two corresponding unsigned digit blocks. Again omit zeros. Different gaps are separated by at least $8r$. We have the **exact** relation
$$
              \sum_i U_i-\sum_j V_j+R=0,\qquad
 R=2^t\left(\Delta e-\Delta(Y\bmod 2^a)\right).                  \tag{4}
$$
In particular $R$ is integral, and $|R|\le 2^{t+a+1}$ because $a\ge E$. Omit $R$ whenever zero. For physical trajectories with $k\ge t+E$ it vanishes by equality of the first $t$ branches, but the bound alone suffices.

Freeze the number and order of the nonzero terms, and whether $R$ occurs. Among all **fixed rational linear relations on an infinite subsequence containing the first input term with nonzero coefficient**, choose one with minimal support. Equation (4) ensures existence. Restrict to its terms. On any further infinite subsequence these terms have no second independent fixed rational relation. Otherwise a linear combination could eliminate a different coordinate while retaining the first input term. More explicitly, subtract a multiple of the chosen relation from the second to make its first coefficient zero, then use the nonzero result to shorten the chosen relation.

Use $D=\sum m_i$ over the input terms in this support, $d=\max(k_i+m_i)$ there and $w=d-L$. These are exactly the parameters in (3) for the initial parts of length $m_i$. The largest input term in absolute value lies between $2^{\lambda q+d-1}$ and $2^{\lambda q+d}$. All other input terms are exponentially smaller, by the gaps between pieces. The support must therefore contain some non-input term.

The output terms in this relation satisfy
$$
           \sum_j \log_2|v_j|\ \le\
            (w-a)-\#(J_0\cap[a,w))+O(1).                         \tag{5}
$$
To see this, the last included output gap, if any, has a contribution exponentially larger in absolute value than all earlier included output gaps. The fixed relation bounds that last contribution by a constant times $2^{t+w}$ since $\lambda q+d<t+w+1$, and $R$ when present is $O(2^{t+a})$. Consequently $b_j\le w+O(1)$ and $|v_j|\ll 2^{w-b_j}$ for that last gap. Intersecting its length with the bound $|v_j|<2^{l_j}$ and summing the preceding full gap lengths gives (5). This use of **effective** leading lengths on both sides handles long carries across the top of a block.

We apply the [$p$-adic Subspace Theorem, Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) at $\infty,2,3$, with $|p|_p=p^{-1}$. If the fixed relation has $s$ terms, choose any $s-1$ as integral coordinates. The remaining term is a fixed rational form in them. At each place we may use any $s-1$ of the $s$ terms as independent forms, because every coefficient of the relation is nonzero. Use the following omissions.

* At infinity omit the largest input term.
* At 3 omit any non-input term. The saved factor is at least $3^q$ per input term.
* At 2 omit $R$ if present. Otherwise omit the first input term, losing its guaranteed factor $2^{-k}$.

Indeed the guaranteed powers of two on $U_i,V_j$ are $2^{k_i}$ and $2^{t+b_j}$. Multiplying all forms' absolute values at the three places cancels those powers against the real sizes except at the omitted 2-adic coordinate. With $R$ present its real size costs at most $2^{t+a+1}$. With $R$ absent the lost factor costs $2^k\le2^{t+a}$. In either case the product is at most
$$
\begin{aligned}
     2^{O(1)}\, 2^{D+\sum_j\log_2|v_j|+t+a-(\lambda q+d)}
       &\le 2^{D-\#(J_0\cap[a,w))+O(1)}\\
       &\le 2^{-g+O(1)}.
\end{aligned}
$$
The coordinate height is at most $2^{O(n)}$. All forms are fixed on a subsequence, so the theorem places these points in finitely many proper rational subspaces. For one coordinate the same conclusion follows directly since a nonzero integer has product of its absolute values at $\infty,2,3$ at least one, and the fixed forms change this only by a constant. Passing to an infinite subsequence now supplies a second independent relation, a contradiction.

Thus for each fixed $\eta$ and all sufficiently large $n$ there is no collision on $P$. Fix the $|I|-|P|$ additional input bits as advice to obtain (2), letting $\eta$ tend to zero. The argument gives no useful threshold.

## 5. Getting past the last fresh input bit

For the passage to (1) we need typical counts a linear distance past the input length. The corresponding almost-all **size** law is due to [Inselmann](https://arxiv.org/abs/2402.03276). Here is a direct counting argument for the exact version used here. For fixed $0<c<1/\beta$ and $\epsilon>0$ there is $\kappa>0$ such that
$$
     \Pr\big(\max_{j\le cn}|Q_j(X)-j/2|>\epsilon n\big)
                           \le 2^{-\kappa n}                     \tag{6}
$$
for all sufficiently large $n$.

Partition the horizon into a fixed number of pieces, each of length at most $\gamma n$ for $0<\gamma<(1-\beta c)/2$. Induct on the number of pieces, asserting the bound for each fixed tolerance. Suppose the old good event through date $s$ uses tolerance $\delta<\epsilon/2$, to be chosen small. For every $j\le s$ the accumulated additive term is
$$
 e_j=\tfrac12\sum_{i<j,\ T^i X\ {\rm odd}}
                   2^{\lambda(Q_j-Q_{i+1})-(j-i-1)}
       \le (1+cn)2^{2\lambda\delta n}.
$$
The new launch $Z=T^s X$ is at most $2^{n-\beta s+\lambda\delta n+O(1)}$ for $\delta$ sufficiently small. Each exact $Z$ has at most $2^{\beta s+3\lambda\delta n+O(\log n)}$ old good preimages. Indeed for fixed $Q_s$, the displayed error bound confines the input to an interval of that size by the slope, and there are at most $s+1$ counts.

For a next piece of length $u\le\gamma n$, the parity word of $Z$ of length $u$ is in bijection with its residue modulo $2^u$. Flipping the next fresh bit preserves previous parities and changes the next one by an odd coefficient. Among these residues, the proportion showing any new partial count deviation greater than $\epsilon n/2$ is at most $2u\exp(-\epsilon^2 n^2/(2u))$ by Hoeffding. Cover the range of $Z$ by full periods, including a final padded period, which costs at most a factor two. Multiplying by the preimage bound and dividing by $2^{n-1}$ costs at most $2^{4\lambda\delta n+O(\log n)}$. Choosing $\delta$ sufficiently small makes the product exponentially small. The previous bad set is exponentially small by induction, initialized at $s=0$. No independence of the new parities conditional on the old ones is used.

## 6. Passing from counts to entropy

Choose a tolerance tending slowly to zero in (6). On a set of probability $1-o(1)$ we have $q=t/2+o(n)$, $e(X)\le 2^{E}$ with a common $E=o(n)$, and $Y$ has bit length $n-\beta t+o(n)$. Drop output positions below $E$, losing at most $E$ bits. Then $L=\lceil\beta t\rceil+o(n)$ and $K_q=K+o(n)$. For the latter estimate, tightening the lower edge bound by $h\ge0$ loses at most $O(h+1)$ matches. In each of the bounded number of consecutive runs of a greedy matching, pair outputs with inputs $h$ positions later in that run if its old difference is below the new bound, discarding the overhang. When $h=o(n)$ the upper difference bound $t$ still holds on these shifted runs. The same argument gives $O(h+1)$ loss for a sufficiently small fixed fractional change in the lower edge bound.

Condition on the good event. Given $X_{I^c}$ the pattern count of §2, summed over $O(n)$ possible $q$, yields the upper bound $K+o(n)$ on conditional entropy. For the lower bound the input on this event still has entropy $n-o(n)$. Specifying $X_{I^c}$ consumes at most $n-|I|$ bits. Knowing $Y_J$ as well leaves entropy at most $|I|-K+o(n)$ by (2), again summing over counts. This proves the matching lower bound. Removing the conditioning changes the answer by $o(n)$ since the event indicator costs at most one bit and all lengths are $O(n)$. This proves (1), as well as the stronger small-list interpretation for inputs on the good event.

## 7. Relation to the companion work

The two-coordinate separation used in [CUT](../space/CUT.md) motivates the use of the Subspace Theorem. Here multiple gaps give many coordinates. Selecting a minimal fixed relation containing the first changing input piece is essential since the individual input and output terms need not be separated at the same place. The deterministic counting argument also applies to any family of pairs of positive integers $(x,y)$ with $x<2^n$ and $0\le y-3^q2^{-t}x\le2^E$. It needs neither physical parities nor agreement of errors at any pair of inputs. In (2) one counts distinct $x$ regardless of how many admissible $y$ a given $x$ might admit.

[PR 249, EQUIVALENCE](https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/EQUIVALENCE.md) proposes recovering arbitrary iterates from one parallel batch of prediction or descent questions. Its many transformed queries do not give a way to assign (1) to a single decision bit. In particular no reading-time lower bound for first descent under the uniform law is inferred here. The output must contain linearly many digits for the information bound to be linear.

[Finite checks](check_matching.py) compare the interval algorithm with exhaustive matchings on small graphs and compute exact collision counts and empirical conditional entropies for direct integer trajectories. These tests do not certify the asymptotic result.
