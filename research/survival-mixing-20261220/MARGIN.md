# A deterministic single-query compiler for running thresholds

**PROPOSED · 21 December 2026.** The ordinary positive map is $T(2u)=u,\ T(2u+1)=3u+2$. Write $Q_i(x)$ for its odd count before date $i$. This is about the exact unpadded language
$$
     G(X)=[\exists i,\ 1\le i\le\ell(X):T^i X<X]
$$
where $\ell$ denotes binary length. The result is a deterministic many-one equivalence with a running threshold language, with a uniform construction, independent of any mixing hypotheses. It does not prove P-hardness. The randomized or nonuniform batch result of [PR 249, Equivalence][equiv] handles a different observation, the final count regardless of previous minima. Here we avoid the random suffix and retain an exact earliest crossing date.

## 1. The compiler

For $x\ge1$ in binary, $t\ge1$ and $A,B$ in signed unary with $3^A\ge 2^B$, put
$$
       M(x,t,A,B)=[\exists 1\le i\le t:\ 3^{A+Q_i(x)}<2^{B+i}].
$$
Invalid encodings can be rejected by the reduction. The copied horizon $t$ can be arbitrarily large relative to the bit length of $x$. Only the low $t$ bits are used. There is a deterministic logspace many-one reduction from $M$ to $G$. It has the following stronger properties.

* The resulting length $N=b+t$ depends only on $A,B,t$. Its first $b$ departures stay strictly above the launch at every positive date.
* The remaining $t$ departures have **exactly** the requested parity word. If the first true inequality in $M$ occurs at $i$, the first descent of the ordinary integer is at $b+i$. If none occurs there is no descent through $N$.
* The output length and all output bits, returned with their length, admit logspace-uniform $\mathrm{TC}^0$ computation. There is no advice or oracle in the construction. The polynomial degree implicit in a general size bound via linear forms in logarithms need not be practical.

Conversely $G$ reduces to $M$ in deterministic logspace, also with this threshold-circuit uniformity. Both are in P by direct simulation. Thus P-hardness under logspace many-one reductions is equivalent for the two languages. A time bound polynomial in the original input can be supplied by ordinary unary padding of the **source** question. The **target** integer has no padding convention.

## 2. Twenty letters with a leading-bit guarantee

The fixed certificate in [reduce_margin.py](reduce_margin.py) is a list $\mathcal C$ of 36 integers. Each is a numerator of a twenty-step word with grade 13, with $3^{Q_i}>2^i$ at every positive prefix. Put $m=3^{13}$. For every $N\ge23$ and every required $y\bmod2^{N-20}$ one of the integers
$$
                X_C=[(2^{20}y-C)m^{-1}]_{2^N},\qquad C\in\mathcal C,
                                                                    \tag{1}
$$
is in $[2^{N-1},2^N)$. Each runs for twenty steps as certified, to a state congruent to $y$ at the required precision. This follows from the inverse parity formula, or the explicit lift by $2^{20}$ adding $m$ to the endpoint.

Here is a small exact covering proof, including its computational part. For $u$ a unit mod $m$, consider the circle sites $u(C-C_0)/m\bmod1$. Let $a/m$ be the farthest clockwise site in the first half and $b/m$ the farthest counterclockwise in its first half, measuring both distances positively from zero and allowing zero. The certificate checks
$$
             2(a+b)>m,\qquad 2(\max\mathcal C-\min\mathcal C)<2^{23}.
$$
The first test is done for all 531,441 units up to reflection. Since zero is a site, the gaps are at most $(m-1)/(2m)$. In fact the three sites $0,a/m,1-b/m$ already suffice. Divide (1) by $2^N$ on the circle. Relative to $C_0$ the resulting site is
$$
  {(C-C_0)2^{-N}\bmod m\over m}-{C-C_0\over m2^N}
                         \pmod1 .
$$
Use $u=2^{-N}\bmod m$. The span of the perturbations is less than $1/(2m)$, so no semicircle can be empty. For example, an empty semicircle after the perturbation would leave an open interval of length greater than $(m-1)/(2m)$ empty before it. This proves the leading-bit assertion. The replay computes each numerator back from its residue and checks all prefix inequalities. This step keeps the **entire** deadline available for the copied word. A freely inserted high bit at the end would also insert an uncontrolled final departure.

## 3. Preserving the sign with the affine correction

Use $K=|A|+|B|+t$. Let $\epsilon$ be the smaller of one and all the following rationals for $1\le j\le K$, $b_j=\lfloor\log_2 3^j\rfloor$:
$$
         3^j/2^{b_j}-1,\qquad 2^{b_j+1}/3^j-1 .
$$
Thus $\epsilon>0$ and any ratio in the definition of $M$ below one is at most $1/(1+\epsilon)$. For negative exponents use the reciprocal side of the same gap, and for a zero power of three the bound follows from the factor two. Equality with one does **not** signal descent.

Select integers $a\ge\max(13,A+13),\ b\ge a+7,\ N=b+t\ge23$ with
$$
        1\le {3^{a-A}2^B\over 2^b}\le 1+\epsilon/4,\qquad
                        4N<\epsilon 2^{N-1}.                     \tag{2}
$$
Start with (1), then $r=a-13$ odd departures and $s=b-a-7$ even departures. To prepare these bits require
$$
          y=2^r\,3^{-r}(2^s x+1)-1\bmod 2^{N-20}.
$$
Indeed $T^r(2^r u-1)=3^r u-1$. This guarantees the next $s$ even steps and the required final residue $x\bmod 2^t$. The whole preparation is above the launch, since its multiplicative score increases through the odd stretch and then decreases to $3^a/2^b\ge1$ and all additive contributions are nonnegative, with a positive one already in the prefix.

At copied time $i$ the ratio of the multiplicative part to the starting integer is the tested ratio times the factor in (2). Thus no earlier descent is possible. At the first true inequality, every previous state was at least $X_C$, so the ratio including corrections is at most
$$
       {1+\epsilon/4\over 1+\epsilon}
                      \exp\big(N/(3X_C)\big)<1 .
$$
For instance $\log((1+\epsilon)/(1+\epsilon/4))\ge3\epsilon/8$ and the exponential's exponent is less than $\epsilon/12$. This proves the exact date assertion.

## 4. Size and uniformity

By the fixed two-logarithm case of the Baker–Wüstholz theorem, $|j\log 3-i\log 2|\gg (1+|i|+|j|)^{-C}$ for nonzero integer pairs, with an absolute effective exponent and constant. The linear form cannot vanish by unique factorization. See the [Baker–Wüstholz bound as stated here][logs]. Thus $\epsilon^{-1}$ is polynomial in $K+1$. This qualitative polynomial bound suffices. No numerical exponent is inferred from sampling powers.

For completeness put $\gamma=\log_2 3$. We need $q=a-A$ with $\{q\gamma\}\in[0,\log_2(1+\epsilon/4)]$ and take $b=B+\lfloor q\gamma\rfloor$. Begin at a polynomially large $q_0$ so all the size constraints hold thereafter, for example $100(K+1+\lceil1/\epsilon\rceil)$. Pigeonholing gives $1\le d\le\lceil100/\epsilon\rceil$ with $0<\delta=\|d\gamma\|\le\epsilon/100$. The same logarithm bound gives polynomial $1/\delta$. Among $q_0+ld$, $0\le l\le\lceil1/\delta\rceil$, a point falls in the desired interval by the mesh bound for steps of signed size $\delta$. Thus increasing search terminates at polynomial size. Logspace counters need only logarithmically many bits.

All comparisons, including (2), use integer powers, bit lengths and cross multiplication. The inverse of three modulo $2^N$ is the truncated geometric series $\sum_{j<N}(-2)^j$; use iterated multiplication for its powers. The uniform arithmetic input is [Hesse, Allender and Barrington][hab]. To realize the circuit version use any fixed polynomial upper bound from the preceding paragraph, try all schedules and certificate entries in parallel and select the first legal candidate. A logspace transducer can also search in order without hard-coding the bound and emit just the significant bits. The arithmetic circuits are evaluable in logspace by constant-depth recursion with child counters.

For the reverse direction use $t=\ell(X)$, $A=B=0$. At sufficiently large length $t$, the same bound gives $4t<\epsilon 2^{t-1}$. The first negative multiplicative score then yields actual descent at that very date by §3, and before it descent is impossible. At lengths failing the displayed test use direct simulation and output one of two constant instances. Only finitely many lengths fail. The test and the small branch can be implemented uniformly, with no unproved small-launch convergence input. If constructing circuits with a uniformity machine, at a failing length it may build the direct finite simulation. Its space overhead at those finitely many lengths is bounded by an absolute constant times $\log(2+t)$.

## 5. What one batch now reads deterministically

For each horizon $s\le t$ and each possible positive deficit $i-\gamma q$, $1\le i\le s,\ 0\le q\le i$, the corresponding ratio threshold asks if the maximum of $j-\gamma Q_j$ through $s$ exceeds that deficit. This is $M(x,s,-q,-i)$ exactly. The sign convention permits negative exponents, evaluated by moving factors across the inequality.

Including zero, sorting the possible deficits and using strict comparisons therefore returns the exact running maximum at every date. Equal positive scores from different time-count pairs are impossible. Thus a deterministic uniform batch reads all new deficit records, including their exact dates and counts. It has no guarantee of returning the count strictly between records. A P-hard source must still be compiled into the existence of the crossing, or an equally strong deterministic observation. A reduction that already computes that source computation would not suffice.

[equiv]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
[logs]: https://math.colgate.edu/~integers/s99/s99.pdf
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
