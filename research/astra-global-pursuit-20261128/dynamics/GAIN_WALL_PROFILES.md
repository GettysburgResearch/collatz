# Continuous inverse profiles above the critical gain wall and linear growth at criticality

Put \(\gamma=\log_2 3\). On an inverse odd word write \(S_j=e_1+\cdots+e_j\). Consider either boundary
\[
 d_j=\lceil c j\rceil,\quad \gamma<c<2,
 \qquad\text{or}\qquad
 d_j=\lceil\gamma j+bj^\alpha\rceil,\quad b>0,\quad0<\alpha<1,
 \quad d_0=0 .                                                       \tag{1}
\]
Let \(W_{n,s}^d(y)\) sum the gains of all true inverse words at \(y\) with \(S_n=s\) and \(S_j\ge d_j\) throughout. Let \(W_n^d=\sum_s W_{n,s}^d\). The functions at depth \(n\) depend only on \(y\bmod3^n\), so we also use these definitions on the ternary integers. There is a bounded continuous \(h_d\) on \(\mathbb Z_3\), zero on the nonunits and bounded below by a strictly positive constant on the units, such that
\[
 \sup_y|W_n^d(y)-h_d(y)|\ll_{d,A}(1+n)^{-A}\quad(A>0).
\]
For \(g_n(s)=2^{-s}\binom{s-1}{n-1}{\bf1}_{s\ge n}\),
\[
 \sup_{y,s}|W_{n,s}^d(y)-h_d(y)g_n(s)|\ll_d(1+n)^{-1},\qquad
 \sup_y\sum_s|W_{n,s}^d(y)-h_d(y)g_n(s)|\ll_d(1+n)^{-1/2}.          \tag{2}
\]
This is a target-uniform clock law on a cone of true ordinary precursors. At the critical boundary \(d_j=\lceil\gamma j\rceil\), a linear lower obstruction holds:
\[
            \sup_{y>0\ {\rm odd\ unit}}W_m^d(y)\ \ge c_*m
                      \qquad(m\ge1),                                 \tag{3}
\]
where \(c_*>0\) is absolute. For all small \(\eta>0\), the analogous supremum over both positive \(y\) and \(m\) for \(d_j=\lceil(\gamma+\eta)j\rceil\) is at least \(c_{**}/\eta\).

## Uniform summable forcing

There are \(\kappa>0,\nu>0,\rho>0\), depending on the chosen boundary, such that \(d_n-\gamma n\ge\kappa n^\nu\), and \(d_n-d_{n-j}\le(2-\rho)j+1\) for all large \(n\) and \(0\le j\le n/2\). The boundary increments are uniformly bounded and ultimately are one or two. Every retained word has real offset
\[
       \beta=\tfrac13\sum_{j=1}^n 3^j2^{-S_j}
            \le L_d=\tfrac13\sum_{j\ge1}2^{\gamma j-d_j}<\infty .
\]
Writing \(z=s-d_n\ge0,\ V=2^s3^{-n}\), all physical sources have common weight \(1/V\) in the translated interval \([(y-L_d)V,yV]\), of length \(L_d V\), where \(\log_2 V\ge z+\kappa n^\nu\). Its intersection with the positive half-line is also an interval. All estimates below are uniform on these translates, even where a bounded positive \(y\) makes this intersection shorter. We use odd positive completions throughout a finite calculation.

First, the total weight in any one row is \(O_d(1)\). In the band \(0\le z\le a n^\nu\), for sufficiently small fixed \(a>0\), it is \(O_d(e^{-a' n^\nu})\). To see the latter take \(k=\lfloor a_1 n^\nu\rfloor\) initial forward odd gaps with \(a_1\) small enough that \(2^{2k+2}/V\) decays exponentially in \(n^\nu\), then choose \(a\ll \rho a_1\). Their total must be at most \(d_n-d_{n-k}+z\le(2-\rho/2)k+2\). This is exponentially unlikely for fair geometric gaps by a fixed lower-deviation Chernoff bound. The question is decided within \(2k+2\) raw bits, with the initial odd bit fixed. Counting native binary cylinders in the translated interval gives the stated estimate, including its rounding error.

For \(z\ge (a/2)n^\nu\), the original source trit is uniform in absolute gain up to \(O_{d,A}(n^{-A})\) per row for every \(A\). Here are the points needed to apply [the translated trit comparison](TRANSLATED_MEANDER_HEAT.md). Take \(t=\lfloor a_2 n^\nu\rfloor\) with \(a_2\) sufficiently small. The first \(t\) source gaps of total \(s'\le4t\) leave outward surplus at the cut at least \(z-4t\). A continuation of \(t\) outward steps can reduce it by at most \(C_dt\). Hence the wall remains automatic on this block once the genuine rootward suffix is retained. The cut source interval of length \(L_d V\) is moved by the prefix slope \(3^t2^{-s'}\); filter changes cost \(O(2^{4t}/V)\), and the discarded long totals cost \(O_d(e^{-a_3t}+2^{4t}/V)\). Positive truncation at zero is treated as another endpoint. In each ternary coarse class the \(u\)-count after normalization is \(O_d(1)\) because \(2^{4t}\ll V\). The signed discrepancy for its one extra trit, summed over the classes and totals, is \(O_{d,B}(t^{-B})\) by [Weaver–Wren 48, Theorem 6](https://rstation.ai/problems/collatz/papers/48). Increasing \(B\) gives the desired power. For the linear boundary take \(\nu=1\) here and in the preceding paragraph and decrease the constants as necessary.

Extend the rows to all integral \(s\) by zero. Define the signed forcing on the unrestricted heat line by
\[
       D_{n+1,s}=W_{n+1,s}^d-\sum_{e\ge1}2^{-e}W_{n,s-e}^d,\qquad
       D_{0,s}={\bf1}_{s=0}.
\]
At an allowed next row, the exact inverse coefficient uses
\(3\cdot2^{-e}\) times the old row's restriction to \(2^{-e}\bmod3\). Far from the wall, apply the trit estimate on the contributing old rows at surplus at least \((a/2)n^\nu\); jumps longer than a small fixed multiple of \(n^\nu\) cost exponentially little by the absolute row bound. Within, for example, \(3a n^\nu/4\) of the wall, the old and new rows are all bounded by the low-surplus estimate, since subtracting \(e\) and adding the bounded wall increment cannot increase the old surplus appreciably. This latter argument includes the boundary loss on the prohibited rows: only boundedly far below the wall can their convolution be nonzero. For \(s>C_0 n\) and a large absolute \(C_0\), the aggregate tail with any fixed polynomial weight in \(s\) is exponentially small by bounding the actual rows by \(3^{n+1}\) times the unrestricted geometric probabilities. Thus, uniformly in the ordinary target and hence in every ternary root,
\[
           \sum_{n\ge N,s}(1+n+|s|)^A |D_{n,s}(y)|
                          \ll_{d,A,B}(1+N)^{-B}                       \tag{4}
\]
for every fixed \(A,B\), with \(N\ge1\).

Iteration gives \(W_{n,s}^d=\sum_{j\le n,l}D_{j,l}(y)g_{n-j}(s-l)\), with \(g_0\) a point mass. Summing in \(s\) proves rapid uniform convergence to \(h_d=\sum D_{j,l}\). The depth sums are continuous on ternary integers, yielding continuity. For \(j\le n/2\), the point error when replacing the shifted \(g_{n-j}\) by \(g_n\) is \(O((1+j+|l|)/n)\) and its sum error is \(O((1+j+|l|)/\sqrt n)\). Indeed the negative-binomial distribution has largest atom \(O(n^{-1/2})\), is unimodal, and its largest successive atom difference is \(O(n^{-1})\) by its binomial formula, or by splitting the clock into two halves and convolving the largest atom of one with the summed successive difference of the other. Convolve with \(j\) more geometric gaps of expected total \(2j\) for the change of depth. Use (4) on the late \(j\)'s to prove (2).

The Haar mean of the finite-depth mass is the probability that fair independent geometric gaps stay above \(d_j\) through that depth: each word is allowed on one ternary residue of mass \(3^{-n}\). The infinite survival probability is positive, since \(d_j/j\) is eventually bounded strictly below two and an initially large single gap can buffer its finite minimum relative to the mean path. Consequently \(h_d\) is bounded below on some open unit cylinder \(v\bmod3^L\). From any ternary unit \(y\), choose one allowed exponent \(e\) in a bounded interval above \(\sup_j(d_{j+1}-d_j)\) such that \(2^ey\equiv 3v+1\bmod3^{L+1}\). This uses that 2 generates the units modulo \(3^{L+1}\). Its child belongs to the stated cylinder, and every surviving child word stays above the parent's wall after prepending this exponent. Thus the uniform limit is bounded below on every unit by one constant. The same uniform lower bound, with a decreased constant, holds for every finite depth: large depths use the convergence, and each of the finitely many remaining depths has an allowed all-unit path from each unit with uniformly bounded exponents. Nonunits have no positive-depth inverse odd words.

## What goes wrong at the gain boundary

Fix \(c_0=(2+\gamma)/2\), and let \(a_0>0\) be the all-depth unit floor just proved for \(d_j=\lceil c_0j\rceil\). For a given \(m\), prescribe \(S_i=2+\lceil\gamma i\rceil\) for \(1\le i\le m\), \(S_0=0\). These increasing totals define one allowable positive unit cylinder through all required inverse gaps (choose a unit terminal first, then lift). The same is true on every ordinary positive odd completion of that cylinder. At each \(1\le i\le m\) follow the reference through \(i-1\), then increase its \(i\)-th exponent by 2 or 4 so the resulting child is a unit; the two trial children are related by \(v\mapsto4v+1\). The mass of this altered prefix is at least \(1/128\), since the original \(i\)-prefix gain exceeds \(1/8\). Continue through the remaining \(m-i\) steps above the standalone slope \(c_0\) at that child, contributing at least the factor \(a_0\). The alternatives for different \(i\) are disjoint word cylinders. Every prefix stays above \(\lceil\gamma j\rceil\), proving (3).

More generally, for \(0<\eta<c_0-\gamma\) and \(m\le1/\eta\), the reference totals and the altered prefixes clear the wall \(\lceil(\gamma+\eta)j\rceil\) with room to spare throughout their prescribed part. The appended \(c_0\) wall maintains this inequality. This proves the stated \(1/\eta\) lower bound. It uses actual positive ordinary completions and a finite depth that grows with \(1/\eta\). It does not assert such a spike at the minimum phase of a single positive cycle.

The critical mechanical prescription and the disjoint sibling construction also appear for *unrestricted* finite masses in [STATIONARY_MASS_AND_MAXIMUM_GAIN.md](STATIONARY_MASS_AND_MAXIMUM_GAIN.md). Here the entire lower construction satisfies the gain barrier, via its uniform continuation on the narrowed cone. No external division-minimality calculation is needed for (3).
