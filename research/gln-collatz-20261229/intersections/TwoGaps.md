# Every pair of gap values misses a positive fraction in a subpower strip

**Proposed count below one half.** Let $x_i$ be $k$ distinct consecutive positive odd states, $2^{g_i}x_{i+1}=3x_i+1$. Use binary logs, $\gamma=\log 3$ and $M\to\infty$. Assume all states lie in $[M,M^{1+o(1)}]$. Count only gaps internal to the segment, or count cyclically for one lap of a primitive cycle.

Suppose that, on each segment, there is a pair of positive integers containing all but a fraction $\lambda+o(1)$ or less of the gaps. The pair may vary with the segment. Then
$$
   \limsup\frac{\log k}{\log M}<
     \begin{cases}
         0.485 & \lambda=0,\\
         0.495 & \lambda=1/10000 .
     \end{cases}                                                   \tag{1}
$$
The same conclusions hold if the allowed pair switches between $\{1,2\}$ and $\{1,3\}$ on $o(k)$ consecutive runs chosen freely on the segment, using the combined fraction of exceptions.

Thus, **conditional on the external irrationality input** $\mu(\gamma)=2$ described in [PR 264, Cubes §5][cubes], on large primitive cycles of subpower height ratio the lower limit of the fraction outside even the two most frequent gap values is greater than $1/10000$. Indeed that input gives $k\ge M^{1/2-o(1)}$ with $M$ the odd minimum. One can take a subsequence with a limiting exceptional fraction if needed. An analogous implication holds for the run variant. This leaves cycles with broader gap distributions or larger height variation open. The count (1) uses the finite-place Subspace Theorem as in [PR 264, Runs §1][runs]. It does not assume the irrationality input.

The inspiration for asking about $\{1,2\}$ is [PR 266, Semigroup §1][semi]. The smaller auxiliary solution there can be the constant one for any such gap list. Here we use **backward trit decoding** to exploit the pair restriction. For $\{1,3\}$ raw trits do not distinguish the two choices at first. Shifting the state overcomes that obstruction.

## 1. Reduction to growing blocks

Take a subsequence with positive candidate exponent, as other cases are immediate. Put $N=\lceil\log_3 M\rceil$, $H=LN$ for a large fixed integer $L$. We can select $k 2^{-o(N)}$ starts of windows of $H$ odd departures with exceptional fraction $\le\lambda+o(1)$ and, in the run variant, with $o(N)$ pair changes. Indeed the average exceptional fraction satisfies the same upper bound and the average change density is $o(1)$. Apply Markov to the sum of the first fraction and the second times a factor tending sufficiently slowly to infinity. Allow an additional vanishing tolerance at least $N^{-1/2}$, obtaining at least a polynomial fraction in $N$ of starts. Fix the pair schedule in the run variant at cost $o(N)$ bits by the binomial bound.

For $G_{s:t}=\sum_{s\le i<t}g_i$ we have
$$
          |G_{s:t}-\gamma(t-s)|\le E_N=o(N)
$$
on every subinterval by telescoping the log of the real step ratios. If the fixed pair does not contain 1, the lower mean $2-\lambda-o(1)$ is already too large. The case $\{1,b\}$ with $b\ge4$ is treated in §4. For now use $b=2$ or $b=3$ with the indicated possible changes.

Use blocks of length $K=\lceil\sqrt{N(E_N+\log N)}\rceil$ and a possible final short block. Freeze the total $G_B$ of each block by retaining a largest class. This costs $o(N)$ bits. Let $A_B$ be the set of integer offsets
$$
    D_B=2^{G_B}x_{\rm end}-3^{|B|}x_{\rm start}
       =\sum_{i\in B}3^{\#\{j\in B:j>i\}}2^{\sum_{j\in B:j<i}g_j}
$$
that occur on that block. For any $\eta>0$ and all sufficiently large fixed $L$, the odd-clock arithmetic count in [Runs §1, Arithmetic count][runs] gives
$$
        \frac{\log k}{N}\le\frac1H\sum_B P(A_B)+\eta+o(1) .           \tag{2}
$$
Here $P$ is the potential obtained by five steps of [Boxes (1)][boxes], four with two origins and then one with three. In detail use $s_0=1,s_1=3,s_2=\cdots=s_5=2$ and the coefficients of [Pressure (1)](Pressure.md). With $B_{j,s}$ counting $s$ origins and $j$ common directions and $B_{0,1}(A)=|A|$,
$$
  P(A)=\sum_{j=0}^5 c_j\log B_{j,s_j}(A),\qquad
                   \Omega=\sum_{j=0}^5 c_j 2^j s_j=31/12.
$$
All the conditions for (2) hold with the stated strip. The boundary states are distinct and of size $3^N2^{o(N)}$. For $l$ consecutive departures the offset is at most $3^l2^{O(E_N+\log N)}$, and $2^G=3^l2^{O(E_N)}$. Each full block has log cost $O(K)$ by this same bound, and the final short block can be charged $O(K)=o(N)$ separately. Thus the boundary and rounding errors of that argument are unchanged. We only need a new bound on the box counts.

## 2. Two ternary alphabets

For an interval of length $l$ with gap sum $G$ put $E=2^{-G} D$, a rational whose denominator is a power of two. It is the constant term in
$$
                        x_{\rm end}=3^l2^{-G}x_{\rm start}+E .
$$
Use ordinary $x$ for $b=2$. For $b=3$, use $z=(x-2)/3$ in the **formal affine composition**, so that
$$
     2^g z_{\rm next}=3z+d_g,\qquad d_1=1,\quad d_3=-3 .
$$
No integrality of a starting $z$ is required. Write $E'$ for the resulting constant term in the chosen coordinate. In an interval using only $\{1,b\}$ one has
$$
 E=\begin{cases}
    E'&b=2,\\
    3E'+2-2\cdot 3^l2^{-G}&b=3 .
   \end{cases}                                                     \tag{3}
$$
Both kinds of $E'$ have denominators prime to three.

For $l=12$ let $U_b$ be the set of $E'$ modulo $3^{12}$ from all $2^{12}$ words using $\{1,b\}$. All words yield distinct residues. In fact the last gap is recovered from the first trit of the terminal coordinate by the following rules. A missing case rejects the residue.

| alphabet | terminal residue $r$ modulo 3 | last gap | inverse |
|---|---:|---:|---|
| either | 2 | 1 | $(2r-1)/3$ |
| $\{1,2\}$ | 1 | 2 | $(4r-1)/3$ |
| $\{1,3\}$ | 0 | 3 | $(8r+3)/3$ |

In the inverse column use the **entire** current integer residue representative. One trit of precision is spent and the process repeats. Thus $|U_2|=|U_3|=4096$. At this length the exact box counts give
$$
         \frac{P(U_2)}{12\gamma}<0.484206,
       \qquad \frac{P(U_3)}{12\gamma}<0.484729 .                     \tag{4}
$$

## 3. Exceptional words can vary by box vertex

Separate each growing block $B$ into consecutive chunks of length 12 and a short leftover. Treat the leftover as frozen. At the $o(N)$ scheduled changes of pair, mark the chunks containing either adjacent departure frozen as well. Call a chunk bad if it contains any exceptional gap. On a given block let $m_B$ be the number of exceptions and fix this number across paths at $o(N)$ total cost. For each individual word record the following label:

* The exceptional positions and their actual gaps.
* All other choices in bad or frozen chunks.
* The number of occurrences of $b$ in each maximal stretch of remaining chunks of one type.

Thus every stretch has a known total, and its length is known. The number $R_B$ of possible labels has the bound
$$
       \frac1H\sum_B\log R_B
       \le h(\lambda)+4h(\lambda/2)+12\lambda+o(1),                 \tag{5}
$$
where $h$ is binary entropy. Indeed positions cost at most $Hh(\lambda)+o(N)$ in total. For positive exceptional values summing to at most $G_B$, there are at most $\binom{G_B}{m_B}$ possibilities. The product over blocks is bounded by $\binom{\sum G_B}{\sum m_B}$, with $\sum G_B<2H$. The second item costs at most $12\sum m_B+o(N)$ bits. There are at most $\sum m_B+o(N)$ stretches and the counts in the third item are nonnegative with sum at most $H$. The product of the corresponding per-block composition counts is bounded by the global stars-and-bars count using the upper bounds on the numbers of stretches, padding with zeros. This again costs at most $2Hh(\lambda/2)+o(N)$. All uses of these entropy bounds are on the increasing branch or with an upper population of $2H$.

We claim
$$
   B_{j,s}(A_B)\le R_B^{2^j s}
             \prod_{T\subseteq B} B_{j,s}(U_{b(T)}) ,               \tag{6}
$$
where $T$ ranges over full chunks with a common allowed pair, omitting schedule-frozen chunks. A bad chunk can have different status in different vertices. Its inclusion on the right is harmless.

To prove (6), select one representing word per offset and fix a label **separately at each vertex**. Work in the full-block $E$ coordinate, a common scaling of the offset. For each word subtract the known terms of the frozen or bad chunks and the constant changes of coordinate in (3) for whole stretches. These are known since every stretch and intervening gap or chunk has a known total. The remaining terms come from good chunks. Each contributes its own $E'_T$ times a power of two (possibly negative exponent) and times
$$
                 3^{\text{number of later dates}+e_T},\qquad
                e_T=0\ (b=2),\quad e_T=1\ (b=3).                    \tag{7}
$$
This is composition of affine maps inside each stretch and then (3). Process chunks from **last to first**. The exponent in (7) is common across vertices for each nominal chunk. The power of two may vary by vertex but is already fixed by the later words and known totals. At each reduction later terms have been fully processed. Earlier unknown terms have an extra factor at least $3^{12}$ relative to the current one. Inside a stretch the gain is exactly twelve trits per chunk. When the scheduled pair changes there is at least one intervening frozen departure, enough to compensate for the possible one-trit change of $e_T$.

Consequently in the additive box equations, after subtracting known terms, dividing by the current power of three and reducing modulo $3^{12}$, the unknown entries belong to vertex-dependent **unit multiples** of $U_{b(T)}$. Frozen entries may use a singleton. If the resulting system is consistent its solutions are a translate of the ordinary box space. Apply the box inequality [Boxes §3][boxes] to the translated indicator at each vertex. The unshifted box count is unchanged by unit scaling or translation of one underlying alphabet in its own self-count. A singleton has self-count one. Thus the number of current arrays is at most $B_{j,s}(U_{b(T)})$. The inverse rules determine the current words, so the reduction can continue with all lifts fixed. This proves (6), also for the singleton count. Merely multiplying counts of ternary residues without verifying the word recovery or the shifted power in (7) would not justify the bound.

Equations (2), (4)–(6), after division by $\gamma$, give
$$
   \limsup\frac{\log k}{\log M}
       \le \max_b\frac{P(U_b)}{12\gamma}
               +\frac{\Omega}{\gamma}
                  \left[h(\lambda)+4h(\lambda/2)+12\lambda\right].   \tag{8}
$$
Here one takes arbitrarily small tolerances in (2), each with sufficiently large fixed $L$. At $\lambda=1/10000$ the right side is below $0.494214$. In particular there is room in both claims of (1).

## 4. The other fixed pairs

If $b\ge4$ then on each chosen length-$H$ window the count of gaps equal to $b$ is at most $((\gamma-1)/3+o(1))H$ by the gap sum. The log number of possible words divided by $H$ is at most
$$
               h((\gamma-1)/3)+h(\lambda)+2h(\lambda/2)+o(1).
$$
Use positions for $b$, exceptional positions and their actual positive values with total at most $2H$. To avoid a factor of $L$ in using this estimate, record the **counts** of occurrences of $b$ and of exceptions per growing block at $o(N)$ total cost and use the same binomial bounds on the **product** of the per-block alphabet sizes, by concatenation. Equation (2) applies with $P(A)=\log|A|$ (the base count), giving the displayed bound divided by $\gamma$ in the exponent. This is below $0.46$ in both cases. This argument uses a single pair on the segment.

## 5. Checks and limitations

Run the following from this directory with assertions enabled and a C++17 compiler supporting 128-bit unsigned integers.

```sh
g++ -O3 -std=c++17 -Wall -Wextra two_gaps.cpp -o /tmp/two_gaps
( /tmp/two_gaps 2; /tmp/two_gaps 3 ) > /tmp/two_gaps.txt
cmp two_gaps.txt /tmp/two_gaps.txt
python3 -B verify_two_gaps.py /tmp/two_gaps.txt
```

[The enumerator](two_gaps.cpp) uses the inverse table to generate the two alphabets and the exact displacement recursion of [Calendar §4](Calendar.md), now in an odd-order group without a half turn. Each section in [the table](two_gaps.txt) gives $b$, length, modulus, alphabet size and then the moments $B_{j,s}$ for $0\le j\le12$, $1\le s\le5$. [The rational checker](verify_two_gaps.py) uses five steps. For comparison a preliminary unweighted binary search forbidding consecutive even shortcut departures gave pressure about $0.569$ with length 14. That route was left aside. The ternary calculation gave the strict margin directly.

The results do not force the existence of a useful two-gap schedule. The subpower ratio assumption supplies the growing-block discrepancy used in (2), even for the case of two fixed small gaps. Bounded individual gaps alone would not imply that discrepancy.

[cubes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md
[boxes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Boxes.md
[runs]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Runs.md
[semi]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Semigroup.md
