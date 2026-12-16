# Local and global additive uniformity of orbit labels

**PROPOSED, conditional on [Full shift](FULLSHIFT.md) and the binary pair inputs there.** The local results, including total variation inside ordinary windows, use the binary estimates. The global conclusion additionally uses the variance input of [Arcsine](ARCSINE.md). The window law is centered at its **own** empirical distribution. Its mean can differ substantially from the global one.

## 1. Statements

Take $X=B2^R$, $B\ge1$, $R\to\infty$, $x$ uniform on the integers of $[c_1X,c_2X)$ with fixed $0<c_1<c_2$. Let J be integral with $(\log_2 J)/R\to b\in(0,1)$. Let f be any label on the positive integers with $f(Tm)=f(m)$ for $m>B$, allowed to vary. Define the empirical law
$$
          \rho_x=J^{-1}\sum_{u=0}^{J-1}\delta_{f(x+u)} .
$$
A fixed k-tuple of integer displacements $D_i$ is chosen randomly, independently of x. Its law may vary and its entries need not be independent. Suppose $|D_i|\le CJ$ for some fixed C. Assume either of the following conditions for **each** pair difference $D_i-D_j$, $i\ne j$.

* Each integer value has probability at most $J^{-1+o(1)}$.
* The difference has the law of $P(l)+c$ for a fixed nonconstant integer polynomial P of degree e, an arbitrary integer c, and l uniform in $1,\ldots,L$ with $e\log_2 L=\log_2 J+o(R)$.

For fixed x and the realized displacements, let $\nu_{x,\mathbf D}$ be the law over one common uniform $0\le u<J$ of
$$
        (f(x+u+D_i))_i
         \quad\text{or of}\quad
        (f(x+[u+D_i]_J))_i,                                    \tag{1}
$$
where brackets denote the least nonnegative residue. For either convention,
$$
             \boxed{\quad
          \mathbb E_{x,\mathbf D}\|\nu_{x,\mathbf D}
                          -\rho_x^{\otimes k}\|_{\rm TV}=o(1).
                       \quad}                                    \tag{2}
$$
In particular the approximation holds with probability tending to one at **individual** pairs of center and displacement tuple, for every fixed tolerance. Examples include $0,l,2l,\ldots,(k-1)l$ with l a common random step of order J, and $0,l^2,2l^2,\ldots,(k-1)l^2$ at scale $J=L^2$. The distance in (2) controls all symbol patterns at once, even for the growing alphabet of first arrivals. A high probability of identical symbols when drawing independently from the same empirical measure is compatible with (2).

For a complex function g on a finite cyclic group G and integer $s\ge1$ write
$$
       \|g\|_{U^s(G)}^{2^s}=
           \mathbb E_{u,h_1,\ldots,h_s\in G}
             \prod_{\omega\in\{0,1\}^s}
              \mathcal C^{|\omega|} g(u+\omega\cdot h),
$$
where $\mathcal C$ denotes conjugation. For a test $|\phi|\le1$ of the symbols put $g_{x,\phi}(u)=\phi(f(x+u))-\int\phi\,d\rho_x$ on representatives $0\le u<J$. For every fixed s,
$$
        \boxed{\qquad
           \mathbb E_x\sup_{|\phi|\le1}
              \|g_{x,\phi}\|_{U^s(\mathbb Z/J\mathbb Z)}^{2^s}
                              \longrightarrow0 .
                    \qquad}                                      \tag{3}
$$
In this display the supremum of a norm can be taken over tests chosen separately at each center. The cube average is nonnegative by grouping the final increment into a squared mean.

For integer X, $B=1$, and one fixed bounded real invariant f of mean p under the inputs of Arcsine, define $F_X(i)=f(X+i)$ on $0\le i<X$. Then
$$
         \boxed{\qquad
               \|F_X-p\|_{U^s(\mathbb Z/X\mathbb Z)}\to0
                         \quad\text{for every fixed }s\ge1 .
                    \qquad}                                      \tag{4}
$$
The same holds for complex f by applying the covariance calculation to its real and imaginary parts in the proof. In particular a nonconstant invariant Boolean label would have the same limiting frequencies as independent bits of its mean on cyclic additive cubes of every fixed dimension, despite substantial correlations for small fixed shifts.

## 2. Pairwise control for the sampled shifts

Put $d=2-\log_2 3$, $\lambda=d/2$, $N=R/\lambda$, $n=2\lfloor(\log_2 J)/d\rfloor$. Given integer displacements, take a full binary-period draw through n from the starts $u+D_i$. At each pair mark the steps on shared runs at equal grade of length at least $l_N=\lceil N^{1/10}\rceil$ as in [Contact §1](CONTACT.md). We claim the expected total marked length divided by N tends to zero, averaging the draw and the displacements. This remains true after changing the displacements by any fixed deterministic translations, for example subtracting prescribed integer multiples of J. This assertion in the first case about point masses uses the original support length $O(J)$ of each difference.

For the point-mass case, it helps to allow the original support length $O(A)$ and maximum atom $A^{-1+o(1)}$ with $\log_2 A\asymp R$ and $\log_2 A\ge\log_2 J-o(R)$. Use [Levels §2](../dual/LEVELS.md) on a shifted interval of that length. Here are the details of the adjustment. Write $p_v$ for the first arm's count and $w_v=v-(\log_2 3)p_v$. On all but $o(1)$ probability uniformly in the integer difference, the intrinsic corrections through n are bounded by $N^5$ and
$$
            |w_v-\lambda v|\le \sqrt N\log^2 N .
$$
For $r_v=\lfloor\max_{j\le v}w_j\rfloor$ we also have $|r_v-w_v|=O(\log N)$, and an increment of $w_v$ over any interval of length $h\ge l_N$ is $(\lambda+o(1))h$ uniformly. These estimates follow by first moments for the corrections and binomial tails on the first arm's parities, including a union bound over intervals, exactly as in Levels. If an equal-grade shared run begins at v and has length h, then the difference E of the launches satisfies
$$
                |2^{-w_v}E-2^h j|\le2N^5
                           \quad\text{for an integer }j .             \tag{5}
$$
This uses only the low parity digits, since the common slope cancels at equal counts.

For any dyadic parent of length $2^{r_{v+h}}$, (5) permits at most polynomially many children of length $2^{r_v}$. Indeed the centers have spacing $2^{w_v+h}$, the radius is $2N^5 2^{w_v}$, and $r_{v+h}\le r_v+h$. The ranges $[r_v,r_{v+h})$ for disjoint marked runs are disjoint and their total length is at least $(\lambda-o(1))$ times the total marked length, up to $O((N/l_N)\log N)=o(N)$. Start the subdivision at scale $\log_2 A+o(N)$ enlarged if needed to cover $r_n$, using at most two dyadic parents to cover the original translated support interval. A run list, including the needed dates, counts and integer scales, has at most $2^{o(N)}$ possibilities. Consequently a total marked length of at least $\epsilon N$ on the regular event restricts E to at most
$$
                         A2^{-\lambda\epsilon N+o(N)}
$$
integer values, for each fixed $\epsilon>0$. The point-mass bound gives probability $o(1)$. Boundedness of the normalized length proves the assertion in this case.

For the polynomial case it suffices to test each candidate date and count. Discard the first and last $\epsilon N$ dates for fixed small $\epsilon>0$. At an interior date v with $|p_v-v/2|\le\sqrt N\log N$ put
$$
                       G=3^{p_v}2^{-v-l_N}.
$$
Then $G\to0$ and $GL^e\to\infty$ uniformly in these cells. For a uniform l the phases $G(P(l)+c)$ are therefore asymptotically equidistributed modulo one uniformly in the cell and c. Indeed at a fixed nonzero integer frequency, failure of cancellation would give $\|hG\|\ll L^{-e}$ with a bounded positive integer h by [Offsets (6)](../dual/OFFSETS.md), contradicting those two limits. The translation only changes a unit phase. By a continuous majorant of an arbitrarily small neighborhood of zero, the probability over l that $\|G(P(l)+c)\|\le2N^5 2^{-l_N}$ is $o(1)$ uniformly in the cell.

A marked run forces this test on each of its dates having at least $l_N$ shared steps ahead, counting the current step. The first arm count at any fixed date has its ordinary binomial distribution **independently of the displacements**, by translation of the binary draw. Thus summing the preceding probabilities with those binomial weights costs $o(N)$ interior dates in expectation, and the marginal tails have negligible cost. The last $l_N$ steps of each marked run cost only $O(l_N\sqrt N)$ in expectation, because the number of visits to zero in the embedded mixed walk is $O(\sqrt N)$ in expectation as in [Replicas §3](REPLICAS.md). Let $\epsilon$ decrease to zero. This proves the claim for both kinds of differences.

## 3. From binary separation to patterns

For any deterministic sequence of displacement tuples with all mean marked lengths $o(N)$, [Contact §3](CONTACT.md) gives integrated total variation convergence to the product of the conditional marginals at width J, under its stated shell assumptions. For integer starts and integer offsets, a uniform real translation on $[0,J]$ followed by the floor gives exactly the uniform integer translation. The preceding section gives the same conclusion averaged over the random tuples: otherwise select a subsequence with the sum of normalized mean marked lengths tending almost surely to zero by Markov and diagonal extraction. Apply the deterministic conclusion there and bounded convergence. Only finitely many pairs are involved.

For every deterministic shift $|D|\le C'J$ the empirical law on $x+D+[0,J')$ with $J'$ integral and $cJ\le J'\le C'J$, $c>0$, differs from $\rho_x$ by $o(1)$ in integrated total variation, uniformly. To see this, use [Full shift (3)](FULLSHIFT.md) for the two single marginals. Their binary dates differ by $O(1)$ and may be coupled by reusing the fair parity stream, so the two terminal indices differ by $O(1)$. The lower multipliers differ by a factor $3^m2^{-h}$ with $m,h$ bounded, by the definitions of $b_l$ and q. Both lower shells are at available rank $(1-b+o(1))R$. At each fixed realization these two bounded changes of grade and date cost $o(1)$ by the pair registration in Full shift §2. The displacement on the lower shell is $O(1)$ and costs $o(1)$ as well by the ordinary bounded-shift estimate. This proves the claim, including integer centers as in Full shift §5. It gives (2) without wrapping.

For the cyclic version of (1), split the u range into at most $k+1$ consecutive pieces on each of which all wraps are constant. Each shift becomes $D_i-c_i J$ with the integers $c_i$ in a fixed finite set. For every possible such list the preceding pair estimates hold before restricting to any pieces. Ignore pieces shorter than $\epsilon J$ at total cost $O_k(\epsilon)$. On each remaining piece of length $J'$ begin u at its left endpoint. The constant translation of all offsets by this endpoint does not change their differences or the full-period joint count law. The date changes by $O_\epsilon(1)$ under $J\mapsto J'$, so the mean marked length is still $o(N)$ (clipping can additionally affect at most one threshold length). Apply the deterministic argument uniformly by subsequences, including the marginal comparison at $J'$, and then average as above. Let $\epsilon\downarrow0$ to obtain (2).

For (3) use all $2^s$ vertices $D_\omega=\omega\cdot h$ with independent uniform increments on $0,\ldots,J-1$. Every pair difference has maximum atom $1/J$ by conditioning on one differing entry, and all displacements are $O_s(J)$. On the product law in (2) the expectation of the product of centered tests vanishes. Its absolute value on the true joint law is bounded by $2^{2^s+1}$ times the total variation distance, uniformly in the test. Average over h and x to obtain (3).

## 4. The full octave and individual typical steps

Keep the assumptions for (4). The following more general conclusion also holds. Take k fixed bounded real or complex invariant labels $f_i$ with means $p_i$, under the same inputs for the real and imaginary parts. Let $|D_i|\le CX$, with every pair difference satisfying either sampling hypothesis in §1 with **X in place of J**. Then
$$
   \mathbb E_{\mathbf D}
       \left|\mathbb E_{0\le v<X}\prod_i f_i(X+[v+D_i]_X)
                           -\prod_i p_i\right|=o(1).                         \tag{6}
$$
This includes arbitrary fixed-length progressions with a common sampled step, and the same cube displacements giving (4). For a fixed finite alphabet use symbol indicators for all words to obtain convergence in total variation in mean over these displacement tuples.

For the proof use a shorter width $J=\lfloor X^b\rfloor$, initially at fixed $0<b<1$. Translate v in the inner average by a common independent uniform $0\le u<J$. This preserves the average exactly. Freeze each wrap at its value for $u=0$. The cost is $O_k(J/X)$ since v is uniform, with constants also depending on the label bounds. We may assume $|f_i|\le1$ by scaling. At each fixed tuple the possible wrap lists are finite in number depending on k and C. The resulting starts have form
$$
                       x+u+D_i-c_iX,\qquad x=X+v ,
$$
with $x+D_i-c_iX\in[X,2X)$. To check the shell conditions for the conditional comparison, partition the x interval into four fixed quarters. For any wrap list valid somewhere in a quarter all its shifted bases on that whole quarter lie between $X/2$ and $3X$. A nonnegative integrated error on the valid subset is thus bounded using the full quarter. The restriction to tuples admitting that wrap list can be kept only after estimating the expected marked length; in that estimate use the fixed translations $-c_iX$ without restricting the tuples.

By §2 every pair has expected marked length $o(N)$ through the date n for width J. In the point-mass case take $A=X$. In the polynomial case $GL^e\to\infty$ still holds since $e\log_2 L=R+o(R)$ and the tested dates end at $n\sim bN$. Consequently [Contact §3](CONTACT.md), as in §3 above, permits replacing the conditional joint law on the u window by the product of its conditional marginals, in total variation averaged over x and the tuples. This uses the version allowing large displacements. The resulting product test is
$$
                        \prod_i A_J f_i(x+D_i-c_iX),\qquad
          A_J f_i(y)=J^{-1}\sum_{0\le u<J} f_i(y+u).
$$
In the x average each of these shifted base points, with its correct wrap, is uniform in $[X,2X)$. For a real label the ordinary-window variance of [Arcsine §1](ARCSINE.md) gives
$$
       \mathbb E_{X\le y<2X}|A_J f_i(y)-p_i|^2
              \longrightarrow
           (p_{ii}-p_i^2)\frac2\pi\arcsin\sqrt{1-b} ,
$$
where $p_{ii}$ is the mean of its square. The same calculation for real and imaginary parts bounds complex errors. Thus the mean cost of replacing the factors by $p_i$ goes to zero on first letting X increase and then $b\uparrow1$. This proves (6). Apply it to all cube vertices with the centered functions, conjugating as indicated, to obtain (4).

## 5. Polynomial phases on the integer frequency variable

For clarity, a direct consequence on the full octave is
$$
       \sup_{\deg P\le j}
       \left|X^{-1}\sum_{i=0}^{X-1}(F_X(i)-p)\exp(2\pi i P(i))\right|
            \to0                                                           \tag{7}
$$
for every fixed $j\ge0$, with real polynomials P. We include a proof avoiding any periodicity assumption on P. Put $g=F_X-p$ on the integer interval and zero elsewhere. At order $s=j+1$, the cube sum on this interval, with each variable summed over the integers and normalization $X^{-s-1}$, tends to zero. To see it take $h_l\in[-X,X]$ independently uniform. On the interval where all vertices $v+\omega\cdot h$ belong to $[0,X)$ the same proof of (6) works without wrapping, with normalization $1/X$ on v. That feasible set is an interval, so translating v by the common u loses just $O_s(J/X)$ at its ends. The conditional comparison on fixed quarters works for all tuples with a nonempty feasible portion there. The bound on each single marginal error still holds by enlarging its translated subset to the whole octave. Outside the indicated ranges for v and h at least one vertex is outside the support. This proves the assertion, allowing the fixed normalization change in h.

Regard g and $g\exp(2\pi i P)$ as zero-extended on the cyclic group of order $4X$. Every cube supported on the interval has an integer lift to an ordinary cube: take the edge differences from the base in $(-X,X)$, which uniquely represent all parallel edges since every endpoint belongs to $[0,X)$. Thus the polynomial phase cancels in the $s$-fold cube product by finite differences, and its normalized $U^s$ power equals that of g, a fixed multiple of the preceding interval sum. Finally $|\mathbb E G|\le\|G\|_{U^s}$ on a finite cyclic group by successive Cauchy–Schwarz, or by induction using the cube recursion and Jensen on the last increment. Apply this to the phase-weighted extension, restoring the factor four in the mean. This yields (7) uniformly over the coefficients.

The convergence statements give no rate in the degree or the number of terms. They permit deterministic short-range dependence on ordinary labels and do not show that every positive trajectory reaches 1.
