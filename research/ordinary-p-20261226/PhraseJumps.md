# Exact parallel prediction through arbitrarily many repetitive excursions

**PROPOSED.** Use the ordinary shortcut $T(x)=(3^e x+e)/2$ for $e=x\bmod2$. Let $X$ have $n$ bits and fix a polynomial clock $N=N(n)\ge1$ with a logspace constructor. Include the two cases of parity and strict descent at $N=n$. No convergence assumption is used.

The observation is that a trajectory can test a repetition **before computing the repeated part**. On an expanding stretch this gives a separate source of parallelism from the small-correction method. One can use both at once, with arbitrarily many alternations.

## 1. Result

At each date $0\le t<N$, supply a polynomial-size list of candidate values $y$ for $T^t X$. Their bit lengths are polynomial, and their bits are computable in deterministic logspace by index from $(X,t)$. Include $X$ at date zero. No list is required at $N$. Call a date an anchor if its **true** value belongs to its list. Treat $N$ as an endpoint in any event.

Write the actual departure bits between two consecutive anchors, or between the final anchor and $N$, as one binary word. Parse each such word from scratch into greedy LZ77 phrases, allowing overlapping copies. At a position take the longest positive-length substring equal to one starting at an earlier position in this word. Use a single literal if none matches. Define $z$ to be the largest number of phrases of any of these words.

For any fixed $c\ge1$ and limit $Z=O(\log^c(n+2))$ computable in logspace, a deterministic logspace-uniform parallel algorithm does the following:

1. If $z\le Z$, it returns the **entire exact trajectory** including endpoint, all odd counts and the first strict descent time if any.
2. If $z>Z$, it flags failure. It never outputs an erroneous trajectory.

It uses polynomial-size threshold circuits of depth $O(Z+\log(n+2))$. With bounded-fan-in Boolean gates this is in $\mathrm{NC}$. It also has a direct polynomial-time implementation with $O((Z+1)\log(n+2))$ work bits and read-only input. There is **no bound on the number of excursions** in either statement.

A useful list is
$$
 y=\lfloor 3^qX/2^t\rfloor + r,\qquad
 0\le q\le t,\quad 0\le r\le D(n)
$$
for an integer polynomial $D$. It includes all dates when the correction $b_t$ of [CriticalCorrections](CriticalCorrections.md) is small. More generally include the centers of that note inside the floor and allow signed residuals of polynomial size. Alternatively take empty lists after time zero for a test directly on the full departure word.

For a deterministic logspace many-one reduction from a P-complete problem, the following is necessary unless $\mathrm P=\mathrm{NC}$. For every choice of list generators and every fixed polylogarithmic phrase cap, some arbitrarily long reduction outputs must have a single gap exceeding that cap. Indeed the reduction itself is in uniform NC by configuration graph powering. If all but boundedly short outputs pass, use a finite table for the rest. This is a restriction on reduction images, not a claim of a class separation.

## 2. One parallel phrase

For a proposed start $y$ let $y_i=T^iy$. Given its first $s$ departure bits, every state $y_0,\ldots,y_s$ can be obtained in parallel. With $q_i$ the number of ones before position $i$,
$$
       2^i y_i=3^{q_i}y+
               \sum_{j<i}e_j2^j3^{q_i-q_{j+1}}.                    \tag{1}
$$
Counts, integer powers with polynomial exponents, sums and shifts are uniform constant-depth threshold arithmetic by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9).

For $j<s$ the length-$l$ words starting at $s$ and $j$ agree exactly when
$$
                       y_s\equiv y_j\pmod {2^l}.                 \tag{2}
$$
This is the ordinary parity-cylinder bijection. At every common departure the difference is multiplied by an odd number and divided by two. The test applies even to $l>s-j$, as neither word must already be stored. In particular $y_j=y_s$ permits the entire remaining budget.

In parallel over $j<s$ and $1\le l\le N-s$ test (2) using the available integers. Bound the lengths by the actual remaining horizon from the chosen start if it is later than zero. Take the longest match and the smallest valid $j$ by simultaneous comparisons. Put $d=s-j$. The new bit at offset $r$ in the phrase equals the stored bit at $j+(r\bmod d)$, by periodicity on the overlap. This also works without overlap. If no match exists the next literal is $y_s\bmod2$. All tests and the resulting extension use another constant number of threshold layers. The case $s=0$ starts with the literal rule.

Thus $Z$ successive layers of phrase extension produce the exact greedy prefix through $Z$ phrases, or the whole requested word if shorter. Extending beyond a proposed stopping date is safe. Truncating a longer greedy parse at that date gives the greedy parse of the prefix, with at most the last phrase shortened. Earlier maximal matches cannot change, and a first match straddling the date still reaches the new end.

## 3. Jumping between anchors

Build vertices $(t,i)$ for every list index at every date $t<N$. Also include a terminal vertex and a failure vertex. For each $(t,i)$ run §2 to the remaining horizon, for at most $Z$ phrases, from the proposed integer there. Use (1) on the resulting prefix. Among the **positive** relative dates covered, find the first whose computed value is listed at that date, or take $N$ if reached before any such match. The successor is the corresponding vertex, breaking ties by index, or the terminal vertex. With neither endpoint available the successor is failure. Store the computed trace on the edge up to its chosen endpoint. Make both special vertices absorbing.

All successor computations run in parallel and need only polynomially many gates. Polynomially many bit queries to the list generators are also parallel. For clarity, a deterministic logarithmic-space computation has a polynomial configuration graph with one outgoing edge per configuration after making halting vertices absorbing. Compose its successor table with itself $O(\log n)$ times by unbounded-fan-in Boolean lookup, giving threshold depth $O(\log n)$ for all initial list bits.

The selected start vertex has value $X$. By induction, any ordinary vertex reached from it carries the true integer at its own date. The successor therefore lands at the next true anchor exactly when the gap has at most $Z$ phrases. Otherwise the edge leads to failure. There are at most $N$ strict date increases. Repeated squaring of the table computes the endpoint, and arbitrary jump numbers up to $N$ in parallel identify all edges on the selected path. Select the stored trace at each date by the covering path edge. This takes depth $O(\log(n+2))$, including concatenation by dates. The odd counts and descent test use the reconstructed trace only.

For the direct space implementation, run the same jumps sequentially on the actual path. Retain just the current vertex and up to $Z$ triples of phrase information. Any bit of a parsed prefix can be recomputed by translating a requested index back to an earlier phrase by the residue rule in §2 until it reaches a literal. Thus (1), (2), list tests and choice of the first matching date use another logarithmic amount of space by scans. The phrase count is polynomially bounded, so the scans take polynomial time. Use two passes if the failure flag must suppress partial output.

## 4. A sufficient condition using distinct factors

For a word $w$ of length $l\ge1$, let $p_w(d)$ count its distinct length-$d$ factors and put
$$
       \delta(w)=\max_{1\le d\le l}p_w(d)/d .
$$
If every gap has $\delta(w)\le(\log(n+2))^{O(1)}$, the algorithm works in NC and polynomial time with polylogarithmic workspace. This conclusion uses the following elementary version of the usual LZ phrase bound in terms of substring complexity. See also [Kociumaka, Navarro and Prezza, *Towards a definitive compressibility measure for repetitive sequences*](https://arxiv.org/abs/1910.02151).

For a dyadic $d$ consider phrases of lengths from $d$ to $2d-1$. Their starts are spaced by at least $d$. Ignore the last phrase and $O(1)$ starts within $3d$ of either end. A remaining phrase at $s$ followed by one further bit gives a substring of length at most $2d$ that has no earlier occurrence, by greediness. This remains true when a literal was required. Hence each of the $d$ length-$3d$ substrings starting at $s-d+1,\ldots,s$ has no earlier occurrence, since an earlier one would copy that novel substring. The start sets for different phrases at this scale are disjoint. Thus there are at most $p_w(3d)/d+O(1)\le3\delta(w)+O(1)$ such phrases, interpreting the bound trivially if $3d>l$. Summing over scales gives $O(\delta(w)\log(l+1))$.

A single factor profile for the **whole trajectory** is unnecessary. Consecutive gaps can use completely different alphabets of repeated words. This is also distinct from the all-time centered factor-complexity problem. Here the words are actual finite departure parities on the ordinary shortcut.

## 5. Scope of the checks

Run **python3 -B check_jumps.py**. The replay compares the arithmetic phrase extensions to ordinary text matching, checks the cutoffs and the resulting path against iteration, and includes long expanding examples. The Python implementation uses ordinary big integers and serial enumeration to test the identities, not to emulate the circuit resource bounds.
