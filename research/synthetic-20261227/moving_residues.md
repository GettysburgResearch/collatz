# Moving residues on several Collatz paths

**Proposed results.** The arithmetic input is the classical rational $S$-adic Subspace Theorem. The bounds are asymptotic and ineffective.

### Main application to one orbit

Follow the positive shortcut map $T(x)=(3^e x+e)/2$, $e=x\bmod 2$. Use $h_t=\log_2 x_t$, $\gamma=\log_2 3$ and $\kappa=\gamma-1$. On a fixed escaping orbit take a prefix with $N$ odd departures, or use a primitive cycle with $N$ odd departures along any sequence with $N\to\infty$. Fix a finite set $P$ of odd primes and
$$
                 \alpha,\beta\ge0,\qquad 0\le a<\alpha+\beta<1 .
$$
Mark a date $t$ if some integers $\lambda\ne0,c$ with $\log_2|\lambda|=o(h_t)$ and $\log_2(1+|c|)\le a h_t+o(h_t)$ give $Z=\lambda x_t-c\ne0$ with
$$
          v_2(Z)\ge\alpha h_t,\qquad
          \sum_{p\in P}(\log_2 p)v_p(Z)\ge\beta h_t .
$$
All small error allowances are uniform at high dates. The coefficients may vary at every date. With $M_o,M_e$ the counts of marked odd and even departures respectively, we obtain
$$
 \boxed{\displaystyle
     (\gamma-\kappa\beta)M_o+\beta M_e
                 \ \le\ \kappa(1-\alpha-\beta)N+o(N).}            \tag{A}
$$
When $a=0$, **each prime can choose its own** $\lambda,c$ to maximize its contribution. For example, if the odd-prime sum alone must reach half the log height, at most $\kappa/(2\gamma-\kappa)\approx22.63\%$ of the odd dates can qualify, even ignoring the cost of marked even dates. The case $\beta=0$ recovers the one-path dyadic threshold of PR 259. The proof in §§6–7 also counts separated digit endpoints and bounds periodicity on both sides of an observed date. Splitting the required precision between 2 and the odd primes in advance matters.

The proof treats several paths and all the permitted linear combinations on the same space. Section 1 gives the flat-window consequences. Sections 2–4 state and prove the local rank bound for arbitrary profiles. The single-orbit application in (A) allows arbitrary changes of height and returns to low scales.

## 1. Consequences in a flat window

Take $d$ positive shortcut paths
$$
2x_{\ell,t+1}=3^{e_{\ell,t}}x_{\ell,t}+e_{\ell,t},
\qquad e_{\ell,t}=x_{\ell,t}\bmod 2,
\qquad 0\le t\le KH.
$$
Here $H\to\infty$, $K,d$ are fixed, and dates are integral. The paths may be windows at arbitrary lags on a single orbit. Use binary logarithms and fix $\gamma=\log_2 3$. In this section assume uniformly
$$
\log_2 x_{\ell,t}=b_\ell H+o(H),\qquad 0<b_\ell\le1,\qquad \max_\ell b_\ell=1.
$$
Write $B=\sum b_\ell$ and $B(a)=\sum(b_\ell-a)_+$. Fix any $\eta_H\downarrow0$. All witnesses below have the form
$$
N=\lambda\cdot x_t-c\ne0,\qquad \lambda\in\mathbb Z^d\setminus\{0\},
\quad\|\lambda\|_\infty\le2^{\eta_H H},\quad c\in\mathbb Z .
$$
There is no separation or independence assumption on the paths.

**Binary runs, with multiplicity.** For $0<\delta<1$ let $R_\delta(n)$ count the maximal constant runs of length at least $\delta H$ anywhere in the ordinary unpadded expansion of $|n|$, setting $R_\delta(0)=0$. Then
$$
\boxed{\displaystyle
 \sum_{t\le KH}\ \max_\lambda R_\delta(\lambda\cdot x_t)
 \ \le\ (1-\delta)B H+o(H).}                                      \tag{1}
$$
More generally, select pairs $(t,F)$ for which $F=v_2(N)\ge\delta H$ and
$$
                 \log_2(1+|c|)\le F-\delta H+o(H)
$$
uniformly. At a common date require distinct selected $F$ to be at least $\rho H$ apart for any fixed $\rho>0$. The same bound holds for the number of selected pairs. Even the forms witnessing different pairs at one date can change. Separation matters when counting arbitrary witnesses. Multiplication by $2^k$ for many $k=o(H)$ can otherwise yield many nearby exact orders from one test.

For (1), take one maximizing form per date, changing sign if needed. For a run of length $L$ ending at position $F-1$ with bits numbered from zero, the nearest boundary in the appropriate direction is an odd multiple of $2^F$. For zeros round down, using the preceding higher one. For ones round up, allowing the top of the expansion. The correction has absolute value at most $2^{F-L}$, and the resulting multiple is nonzero. Successive upper endpoints are at least $\delta H$ apart.

**Moving residues at a prescribed precision.** Fix $0\le a<b<1$ and impose $\log_2(1+|c|)\le aH+o(H)$. The number of dates with at least one witness satisfying $v_2(N)\ge bH$ is at most
$$
   \frac{1-b}{1-a} B(a)H+o(H)\ \le\ d(1-b)H+o(H).                 \tag{2}
$$
The same bound holds separately for the number of dates with
$$
          \sum_{p\in P}(\log_2p)v_p(N)\ge bH
$$
for any fixed finite set $P$ of **odd** primes. The two exceptional sets need not coincide. The sum over a mix of even and odd primes cannot simply replace either condition in (2), as §8 shows.

For a window of $N_{\rm dates}\gg H$ dates with $N_{\rm dates}/H\to\infty$ and the same uniform flatness, either count is $o(N_{\rm dates})$. Partition into blocks of length $KH$, let $H$ tend to infinity first and then $K$ tend to infinity. The leftover block contributes $O_\delta(KH)$ even in (1).

## 2. Arbitrary profiles and a component bound

Keep the setup for the paths, assuming only $\log_2 x_{\ell,t}=O(H)$ and
$$
                       \sum_{t<KH}1/x_{\ell,t}=o(H).
$$
The latter holds for distinct positive states by the harmonic sum bound and also for uniformly growing minima. Consider a **fixed finite** list of tests $N_j=\lambda_j\cdot x_{t_j}-c_j\ne0$ with the same coefficient bounds and $\log_2(1+|c_j|)=O(H)$. Fix a finite prime set $S$ containing $2,3$. Pass to a subsequence on which the following limits exist. All are in units of $H$.
$$
\begin{aligned}
\tau_j&=\lim t_j/H,&
h_{\ell j}&=\lim H^{-1}\log_2 x_{\ell,t_j},&
a_j&=\lim H^{-1}\log_2(1+|c_j|),\\
F_j&=\lim v_2(N_j)/H,&
D_j&=\lim H^{-1}\sum_{p\in S}(\log_2 p)v_p(N_j),&
E_j&=\tau_j+F_j .
\end{aligned}
$$
Also take limits $h_{\ell 0}$ of the initial heights (using test indices starting at 1), and $m_{\ell ij}$ of the minimum normalized log height between each pair of chosen dates, endpoints included. Stabilize the zero patterns of the coefficients. Discard tests with $D_j\le a_j$.

For $y>0$, use the indices $j$ where $\lambda_{j,\ell}\ne0$ and $h_{\ell j}-a_j>y$. Group two of these indices together when $m_{\ell ij}>y$. Write $n_\ell(y)$ for the number of groups and set
$$
                        C=\sum_{\ell=1}^d\int_0^\infty n_\ell(y)\,dy .
$$
This counts components of the height superlevel set on the full path, retaining only components used by a test reaching that level. Every intervening date matters for connectivity. The finitely many boundary levels are immaterial. A convenient upper bound on $C$ is the sum over paths of initial log height plus total upward variation, divided by $H$ and taken in the limit inferior. Indeed each new upward crossing at level $y$ can start one component. In a flat window $C\le B$, improving to $B(a)$ when every offset allowance is $a$. One may always enlarge individual $a_j$ before applying the result.

**Distinct binary endpoints.** For arbitrary profiles,
$$
             \boxed{\displaystyle
                 \sum_E\max_{j:E_j=E}(D_j-a_j)\le C .}              \tag{3}
$$
In particular finitely many tests with pairwise distinct limiting $E_j$ pay their total excess precision. This uses the full product over $S$.

**Common height changes.** If $h_{\ell j}-h_{\ell 0}=u_j$ is independent of $\ell$ whenever $\lambda_{j,\ell}\ne0$, there is a stronger statement,
$$
       \boxed{\displaystyle
       \sum_E\left|\bigcup_{j:E_j=E}[a_j-u_j,D_j-u_j]\right|
       \ \le C .}                                                  \tag{4}
$$
Here $|\cdot|$ denotes length. In particular flat profiles, including unequal constant heights, permit $u_j=0$. A single path always qualifies. Equality of the changes is needed only at the tested dates. The paths may have quite different intervening minima.

## 3. The rank input

The following argument from [MACRO §2](https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/radicals/MACRO.md) is included to specify exactly the arithmetic input. Work along a nonprincipal ultrafilter refining the subsequence. Let $\mathcal L$ consist of rational sequences of logarithmic Weil height $O(H)$ modulo equality along this ultrafilter, $k$ the subfield of height $o(H)$, and
$$
            \lambda_v(z)=\lim H^{-1}\log_2|z|_v
$$
using the ultralimit and product-formula normalization. Set $\lambda_v(0)=-\infty$. These functions have the ultrametric upper bound even at the real place and vanish on $k^*$. For a nonzero rational of height $O(H)$ every scaled log is bounded. On a fixed finite-dimensional $k$-span the bounds are uniform by the elementary height inequalities for sums and products.

For a finite-dimensional $k$-space $V\subset\mathcal L$ whose generators have denominator away from $S$ of log $o(H)$, and any $k$-basis $\mathcal B_v$ of $V$ at each $v\in S\cup\{\infty\}$, we have
$$
              \sum_{v\in S\cup\{\infty\}}\sum_{z\in\mathcal B_v}
                       \lambda_v(z)\ge0 .                          \tag{5}
$$
Fix a reference basis. Let $A_n$ be the rational span of the monomials of degree $\le n$ in the finitely many basis-change entries in $k$. Its dimension $a_n$ grows at most polynomially, so $a_{n-1}/a_n\to1$ along a subsequence. Multiply the reference basis by a rational basis of $A_n$. These coordinates are rationally independent in the ultraproduct. At $v$ use the forms giving $\mathcal B_v$ times a basis of $A_{n-1}$. They are independent fixed rational forms in the enlarged coordinates. Complete them by coordinate forms. The new log sum is $a_{n-1}$ times the left side of (5) plus $O(a_n-a_{n-1})$, with a constant independent of $n$, since all nonzero small scalars have scaled log zero.

If (5) failed, fix $n$ making the new sum negative. Clear common denominators away from $S$ at log cost $o(H)$. Clearing denominators at $S$ preserves the sum by the product formula and division by the common gcd cannot increase it. The resulting primitive vectors have ordinary log height $O_n(H)$ and the product of the fixed local forms is exponentially small. The [rational $p$-adic Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) puts these vectors in finitely many proper rational subspaces for large $H$ in the ultrafilter, which contradicts independence. In dimension one use the product formula directly.

For a finite set of distinct reals $m$ write
$$
                       M_m=3^{\lfloor mH/\gamma\rfloor}.
$$
These are independent over $k$ by their distinct scaled orders at 3. Every nontrivial $k$-linear combination has $\lambda_2=0$. Otherwise replacing one participating basis element by the combination at 2 alone would make (5) negative, as each $M_m$ is an $S$-unit.

## 4. Integrating ranks of local conditions

Let $Q_{\ell,t}$ be the number of odd departures before $t$ on track $\ell$. Set
$$
 Z_{\ell,t}=2^t3^{-Q_{\ell,t}}x_{\ell,t}
       =x_{\ell,0}\prod_{s<t}(1+e_{\ell,s}/(3x_{\ell,s})).
$$
The reciprocal sum hypothesis gives $\lambda_\infty(Z_{\ell,t_j})=h_{\ell 0}$ and
$$
\begin{aligned}
q_{\ell j}&=\lim \gamma Q_{\ell,t_j}/H
                 =\tau_j+h_{\ell j}-h_{\ell 0},\\
\lambda_\infty(Z_{\ell,t_i}-Z_{\ell,t_j})
                    &\le h_{\ell 0}-m_{\ell ij}.
\end{aligned}                                                       \tag{6}
$$
Indeed the difference is bounded by summing $O(H)$ increments, each bounded by the initial size times $2^{o(H)}$ divided by the current state.

Choose arbitrary real $r_j$ and a nonempty finite set $A\subset\mathbb R$. Form the rows
$$
 W_{jm}=M_m M_{r_j-\tau_j}2^{t_j}N_j,\quad m\in A,\qquad
 L_{jm}=m+r_j+a_j,\quad U_{jm}=m+r_j+D_j .
$$
Their total log over the finite places is $-U_{jm}$. The correction coming from $c_j$ has real log at most $L_{jm}$. Up to a nonzero scalar in $k$, each used state contribution is
$$
       M_{g} Z_{\ell,t_j},\qquad
       g=m+w_{\ell j},\qquad
       w_{\ell j}=r_j+h_{\ell j}-h_{\ell 0}.
$$
This follows from (6) since powers of 3 with exponent difference $o(H)$ have ratio in $k^*$. For track $\ell$ write $G_\ell$ for the union of $A+w_{\ell j}$ over the tests using that track.

Let $V$ be the span of all rows, $R=\dim_k V$, and write $\operatorname{rk}$ for rank in this span. We claim
$$
           \int_{\mathbb R}\operatorname{rk}
               \{W_{jm}:L_{jm}\le z<U_{jm}\}\,dz
         \ \le\ \sum_\ell |G_\ell|\int_0^\infty n_\ell(y)\,dy,     \tag{7}
$$
where $|G_\ell|$ is cardinality.

At each finite place choose the **same** row basis, greedily in order of decreasing $U$. Its number of rows with $U>z$ is $\operatorname{rk}\{U>z\}$ for every $z$. At infinity choose a basis adapted to the nested spaces $V_{\le z}=\{X\in V:\lambda_\infty(X)\le z\}$. This works because a finite-dimensional space has at most $R$ distinct finite log levels, as elements of distinct levels are independent. Set $R_\infty(z)=\dim V/V_{\le z}$. Equation (5) yields
$$
              \int_{\mathbb R}
                \big(\operatorname{rk}\{U>z\}-R_\infty(z)\big)\,dz
                 \le0 .                                           \tag{8}
$$
Both counts are $R$ far to the left and zero far to the right. This identity thus handles negative endpoints as well.

For the rows with $L\le z$ the corrections disappear modulo real log $\le z$. At a fixed $(\ell,g)$ set $y=g+h_{\ell 0}-z$. For $y\le0$ the state terms disappear too. For $y>0$ the used rows satisfy $y\le h_{\ell j}-a_j$. By (6) two occurrences in one component agree modulo real log $\le z$, up to small-field scalars. Thus their contributions take at most $n_\ell(y)$ dimensions outside finitely many boundary values. This calculation may be performed in the quotient of the ambient $\mathcal L$ and then restricted to $V$. Consequently, extending $n_\ell$ by zero at $y\le0$,
$$
          R_\infty(z)\le R-\operatorname{rk}\{L\le z\}
                   +\sum_{\ell,g\in G_\ell}n_\ell(g+h_{\ell 0}-z).
$$
The first term allows every remaining independent row. Since $\{L\le z\}$ and $\{U>z\}$ cover all indices, rank submodularity gives
$$
 \operatorname{rk}\{L\le z<U\}
          \le\operatorname{rk}\{L\le z\}+\operatorname{rk}\{U>z\}-R.
$$
Substitution into (8) proves (7).

To obtain (3), keep just one maximizing test per distinct $E$ and take $r_j=0$. All its $m$-copies have binary order $E_j$, and any nonzero combination for that fixed $j$ retains this order by §3. Different $j$ now have different orders. Thus all the retained rows are independent, giving $|A|\sum_j(D_j-a_j)$ on the left of (7). Take expanding integer boxes $A$ in a free abelian basis of the subgroup of $\mathbb R$ generated by the finitely many $w_{\ell j}$. This group is finitely generated and torsion free. Each translate by a fixed generator combination adds $o(|A|)$ boundary points in positive rank, so $|G_\ell|/|A|\to1$ for every used track. In rank zero take $A=\{0\}$. Increasing the set of tests can only increase the count of components met at each level. This proves (3).

For (4), take $A=\{0\}$ and $r_j=-u_j$. Now $w_{\ell j}=0$ on each used track, and $|G_\ell|=1$ there. At any level $z$ the active rows have rank at least the number of distinct $E$ among them, by their orders at 2. Integrating proves (4). This argument explains the distinction between (3) and (4). With several $m$-copies for each of several tests sharing an $E$, their combined rank need not equal the total number of copies.

## 5. From finite lists to counts of dates

In the flat case, every admissible witness for (1) or (2) has $D_j\le1$ in the limit. For (1) this follows from $|c|\le2^{F-\delta H+o(H)}$ and $|N|\ge2^F$, so $|\lambda\cdot x_t|\ge(1-o(1))|N|$. For (2) use $a<1$. Choose one witness per selected pair or date. On an arbitrary subsequence pass to a further subsequence on which the finite sets of triples
$$
                \left(t/H,\ v_2(N)/H,\ 
                H^{-1}\sum_{p\in S}(\log_2 p)v_p(N)\right)
$$
converge in Hausdorff distance in a fixed compact box. Empty sets are harmless. Any finite subset of the limit set can be realized simultaneously by tests on the subsequence, with further extraction for other parameters. Thus the inequalities of §2 hold for every such finite selection.

For (1) use $a_j=F_j-\delta$. The total $C$ is at most $B$. Distinct limiting $E$ each cost at least $\delta$ in (3), so there are at most $B/\delta$ of them. For each such $E$, let $A_E\subset[\delta,1]$ be the nonempty compact set of limiting $F$ at this endpoint. By (4),
$$
                        \sum_E |A_E+[-\delta,0]|\le B .            \tag{9}
$$
Indeed $D_j\ge F_j$, and the lengths of the unions of intervals can be approximated from below by finite selections. One way is to take a dense countable subset and use the open intervals. Their union has finitely many components of length at least $\delta$ and closing it adds zero length. For each $E$ the enlarged set contains both $A_E$ and the interval of length $\delta$ immediately below its minimum, and has length at most 1. Therefore
$$
        |A_E|\le |A_E+[-\delta,0]|-\delta
                    \le(1-\delta)|A_E+[-\delta,0]|.
$$
For all sufficiently large $H$, assign each selected pair to its nearest limiting endpoint $E$. At a common date there is at most one pair assigned to each $E$, since the assignment error tends uniformly to zero and distinct orders there are separated by $\rho H$. The normalized dates in that class approach the compact set $E-A_E$ uniformly. Covering it by finitely many intervals of total length arbitrarily close to $|A_E|$ bounds the limsup of the count divided by $H$ by $|A_E|$. Summing gives (1).

For (2) take $a_j=a$ and $S$ containing all primes used, including $2,3$. Every limiting $E$ costs at least $b-a$, and if $D_E$ is the maximum limiting $D$ there, then
$$
                          \sum_E(D_E-a)\le B(a).
$$
For the binary condition the possible limiting dates lie in $[E-D_E,E-b]$. For the odd-prime condition use $F\le D_E-b$, giving $[E-D_E+b,E]$. In either case the interval length is at most
$$
               D_E-b\le \frac{1-b}{1-a}(D_E-a).
$$
Summing and applying the same compact covering argument proves (2).

## 6. Counting at variable height

Consider a window with $L\le KH$ departures on each track and $\mu H\le h_t=\log_2 x_{1,t}\le C_0 H$ at every date, for fixed positive $\mu,C_0,K$. Here $h_t$ is in bits. Suppose the other tracks also have log height $h_t+o(H)$ uniformly. Write $Q_t$ for the number of odd departures of the first track before $t$ and let $e_t=x_{1,t}\bmod2$.

Use $\alpha,\beta,a,P$ from (A). Select any pairs $(t,F)$ with $0\le t<L$ admitting witnesses $Z=\lambda\cdot x_t-c\ne0$ with $\log_2\|\lambda\|_\infty=o(H)$ and
$$
\begin{aligned}
 F&=v_2(Z)\ge\alpha h_t,\qquad
       \sum_{p\in P}(\log_2p)v_p(Z)\ge\beta h_t,\\
 \log_2(1+|c|)&\le F-(\alpha-a)h_t+o(H).
\end{aligned}                                                       \tag{10}
$$
Require distinct selected $F$ at the same date to be separated by at least $\rho h_t$ for a fixed $\rho>0$. This includes one witness per marked date in (A). It also permits the higher digit runs counted by (1) with the threshold measured relative to the current height.

For $y>0$ let $n^a_{\ell,H}(y)$ count components of dates where $\log_2 x_{\ell,t}>y$ that contain a selected date with $(1-a)\log_2 x_{\ell,t}>y$. This time the integration variable is in bits. Put $w_t=\beta+(1-\beta)\gamma e_t$. We claim
$$
\begin{aligned}
 \sum_{(t,F)} w_t
   &\le \frac{1-\alpha-\beta}{1-a}
          \sum_{\ell=1}^d\int_0^\infty n^a_{\ell,H}(y)\,dy+o(H)\\
   &\le (1-\alpha-\beta)
       \sum_{\ell=1}^d\left(\log_2 x_{\ell,0}
         +\sum_{t<L}(\log_2 x_{\ell,t+1}-\log_2 x_{\ell,t})_+\right)+o(H).
\end{aligned}                                                       \tag{11}
$$
For the second inequality, each counted component contains at least one component of the superlevel set at $y/(1-a)$. Integrate the resulting bound by all components at this higher level and count upward crossings.

To prove the first inequality, observe that $F+\beta h_t\le\log_2|Z|\le h_t+o(H)$. Indeed the correction in (10) has log size smaller than $\log_2|Z|$ by at least $(\alpha+\beta-a)h_t-o(H)$. Pass to limiting records as in §5, retaining also the normalized height at each selected date. For fixed finite selections, the cost $C$ of §2 is at most the limit inferior of $H^{-1}\sum_\ell\int n^a_{\ell,H}(y)\,dy$. To see this, apply the bound after normalizing the level by $H$, using $a_j=F_j-(\alpha-a)h$ at a record with limiting height $h$. Since $a_j\ge ah$, all the groups counted in §2 appear in the full component count outside finitely many limiting boundary values. Adding marked dates can only increase the number of components met. Use Fatou's lemma, first passing to a subsequence realizing the limit inferior.

Choose $S$ containing $P,2,3$. In (4) reflect all intervals about zero and then translate by the common initial normalized height $h_*$, giving
$$
                        [h-D_j,\ h-a_j].
$$
This interval contains both
$$
         Y=(1-\beta)h-F_j\ge0,\qquad
         \frac{1-a}{1-\alpha-\beta}\,Y .
$$
In fact $D_j\ge F_j+\beta h$, $Y\le(1-\alpha-\beta)h$, and $h-a_j=Y+(\alpha+\beta-a)h$. Each interval costs at least $(\alpha+\beta-a)\mu$, so there are finitely many distinct $E$. For each $E$ let $Y_E$ denote the compact set of limiting $Y$. The union of the intervals there contains the dilation of $Y_E$ shown above. As in §5, all intervals have a common positive lower bound on their lengths, so finite selections suffice to approximate their union in length. It follows that
$$
     \frac{1-a}{1-\alpha-\beta}\sum_E |Y_E|
         \le\liminf\frac{1}{H}\sum_\ell\int n^a_{\ell,H}(y)\,dy .
$$
The reason this measures the correct dates is the identity
$$
     (1-\beta)\frac{h_t}{H}-\frac FH
       =(1-\beta)\frac{h_0}{H}
          +\frac{\beta t+(1-\beta)\gamma Q_t}{H}
          -\frac{t+F}{H}+o(1).                                   \tag{12}
$$
The middle numerator advances by exactly $w_t$ at each departure. Assign each pair to its nearest limiting $E$. A date contributes at most once per class by separation. In a given class the intervals starting at $(1-\beta)h_0/H+(\beta t+(1-\beta)\gamma Q_t)/H-E$ of lengths $w_t/H$ have disjoint interiors. By (12) they lie uniformly close to $Y_E$. Finite covers now give (11) along any subsequence. More formally, start with a subsequence of putative violations by a fixed multiple of $H$, extract converging counts and costs, and use the displayed limit-inferior argument there.

For one track this gives
$$
        \sum_{(t,F)}w_t
                 \le(1-\alpha-\beta)(h_0+\kappa Q_L)+o(H)          \tag{13}
$$
since even departures decrease log height and odd departures increase it by $\kappa+O(1/x_t)$. The error is uniform with the parameters fixed and common vanishing relative coefficient allowances. This is a subsequence argument, with no effective rate.

### Passing to a full orbit

We include the band argument from [PR 259, PRECISION §3](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/PRECISION.md). Total shortcut duration is $O(N)$ on a fixed escape by the log recurrence and the harmonic bound. The same holds on a lap of a cycle since the terminal height equals the initial height. The minimum over cycles tends to infinity, as a single state determines its cycle. If needed, repeat a cycle enough times that its initial height is negligible compared to the total number of odd departures. Repeat the selected tests as well, and divide by the repetition count at the end.

Fix large $q>1$ and then large $K$ compared with $q$. Use bands $[R,qR)$ in log height with $R=q^{j+v}$ for integer $j$ and one uniform random $v\in[0,1)$. Cut at band changes. Subdivide within each band after every $\lfloor KR\rfloor$ departures. The expected sum of the piece starting heights is
$$
                    o(N)+O(N/\log q)+O(qN/K).
$$
Indeed the probability of a cut between successive heights $h,h'$ from band changes is at most $|\log_2(h'/h)|/\log_2 q$, and $h'|\log_2(h'/h)|=O(1)$ at high dates. Each extra subdivision costs at most $qR$ after a full piece of length $\lfloor KR\rfloor$. On a fixed escaping trajectory discard a fixed initial segment first to make the remaining heights uniformly high. The final endpoint of a piece may lie one log unit outside its band, handled by using bounds $R/2,2qR$.

Apply (13) with $H=R$ on each piece. For fixed $q,K$ the errors can be made arbitrarily small relative to the starting heights. Sum, take expectations and let $q$ and then $K/q$ increase. This proves (A) and the version with separated pairs (10) for one track. For the latter version at low dates one counts only positive heights with finite coefficient bounds. Such fixed initial exceptions can always be discarded.

## 7. Independent short centers at the different primes

For $a=0$ in (A), at prime $p\in P\cup\{2\}$ one can separately choose $\lambda_p,c_p$ of log size $o(h_t)$ and use the valuation of $\lambda_p x_t-c_p\ne0$. This refers to the original count of dates in (A). To see why it works, write $r_p=c_p/\lambda_p$. We first show that given fixed $\epsilon>0$, except at $o(N)$ dates **all** such centers with $(\log_2 p)v_p(\lambda_p x_t-c_p)\ge\epsilon h_t$ agree as rational numbers.

Work in a window of §6 on one track. Fix two prime labels with distinct centers at some marked dates, and select a witnessing pair at each of those dates. Write $s<t$, $l=t-s$ and
$$
             T^l x_s=(3^q x_s+C_l)/2^l ,
$$
where $q$ counts odd departures and $C_l$ is the integer branch constant of log size $O(l+1)$. For either prime, the propagated rational $(3^q r_p(s)+C_l)/2^l$ has log height $O(l+1)+o(H)$ and differs from $x_t$ at that prime by order at least $\epsilon\mu H-l-o(H)$ in bits. This follows by applying the affine map to the difference and using the small height of the denominator. The new center $r_p(t)$ has at least $\epsilon\mu H-o(H)$ bits of precision. If $l\le c_*H$ for a sufficiently small fixed $c_*>0$, the propagated center must equal $r_p(t)$ exactly. Otherwise their nonzero rational difference would have larger positive order in bits than its log height permits.

Subtract the two propagated centers. Their nonzero rational difference has binary order decreased by exactly $l$, since the multiplier is $3^q/2^l$. Both endpoint differences have log height $o(H)$, so $l=o(H)$. Cover the window by boundedly many intervals of length at most $c_*H$. In each such interval all dates with distinct centers for these two primes have diameter $o(H)$. The same prime cannot have two distinct centers at a single date by the small-height argument. There are finitely many prime pairs. This proves a uniform $o(H)$ exception bound in the window and the same band summation gives $o(N)$ globally.

At any remaining marked date, discard primes contributing fewer than $\epsilon h_t$ bits each. At least one survives for small enough $\epsilon$. All surviving centers agree. Use one of their numerator-denominator pairs for every prime. This changes the surviving valuations by $o(h_t)$ since the denominators have small height. Apply (A) with each positive threshold decreased by an arbitrarily small constant covering these losses, keeping zero thresholds at zero. Then let $\epsilon$ and the decreases tend to zero. This proves the independent-center assertion.

**Parity interpretation.** Allow the next $\lceil\alpha h_t\rceil$ parity bits to be periodic with period $o(h_t)$. Require also a preceding block ending just before $t$ with at least $\lceil\beta h_t/\gamma\rceil$ odd departures and period $o(h_t)$. The two periods and their words may differ. A zero threshold imposes no condition on its side. The count of dates satisfying both tests obeys (A).

Indeed a period of length $p$ with $q$ ones has a rational realization $r=C_p/(2^p-3^q)$ at its starting phase by the affine period equation. At any rotated phase the same denominator works, of log size $O(p)$, and all numerators have log size $O(p+1)$. The denominator is odd, and for $q>0$ it is prime to 3. The next periodic block forces $2$-adic agreement with the appropriate phase to its full length, by the affine difference identity and the odd denominators at the far endpoint. A preceding periodic block with $m$ odd steps forces $3$-adic agreement to order at least $m$ at its end by the same identity in the forward direction. A zero-only period uses $r=0$. At high dates equality with the state is impossible by the height bound. Apply the independent-center result with $P=\{3\}$.

## 8. Sharpness and a failed strengthening

**Every split in the local varying-height law (13) is sharp.** Take $x_0=2^H-1$ for large integral $H$, $P=\{3\}$ and $Z_t=x_t+1$. Up to $H$ steps,
$$
      Z_t=3^t2^{H-t},\qquad h_t=H+\kappa t+o(1).
$$
All the first $H$ departures are odd. Stop after $L=\lfloor (1-\alpha)H/(1+\kappa\alpha)\rfloor$ departures. Up to bounded rounding errors the marked dates range from $\beta H/(\gamma-\kappa\beta)$ to $L$. Consequently both sides of (13) equal
$$
               \frac{\gamma(1-\alpha-\beta)}{1+\kappa\alpha}H+O(1).
$$
The large initial-height charge is essential in this example. It proves no sharpness for a single fixed escape or for large cycles.

For one path the constant $1-b$ in (2) is sharp for **both** separate conditions, even with $a=0$. The same example rules out a version of (2) using total $2,3$ valuation. These are genuine positive integer segments. The starting state changes with the scale.

Take integers $H\to\infty$, $p=\lfloor\sqrt H\rfloor$ and $q=\lceil p/\gamma\rceil$. Prescribe the repeating shortcut parity word $1^q0^{p-q}$. Its period branch is
$$
              x\longmapsto(3^qx+3^q-2^q)/2^p .
$$
Write $D=3^q-2^p>0$, $r_0=-(3^q-2^q)/D$, and $r_t$ for the rational iterates along the branch. They are periodic with $D r_t\in\mathbb Z$ of log size $O(p)$. For integrality, start at $r_p=r_0$ and apply the inverse affine maps $(2r_{t+1}-e_t)/3^{e_t}$. This gives odd denominators and the desired parity at every step. The forward formulas have denominators dividing $D2^p$, so the odd denominators divide $D$.

Choose the unique $x_0\in[2^H,2^{H+1})$ congruent to $r_0$ modulo $2^H$, which is possible since $D$ is odd. The positive orbit follows the prescribed parities up to $H$ departures. For $0\le t\le H$ we have
$$
   N_t=D x_t-D r_t=2^{-t}3^{Q_t}N_0,\qquad
   \gamma Q_t-t=O(p+H/p)=o(H).
$$
The discrepancy bound follows by summing over complete periods and one partial period. Thus $\log_2 x_t=H+o(H)$ uniformly. Since $2^H\mid N_0$ and $0<N_0\le 2^{H+o(H)}$,
$$
             v_2(N_t)=H-t+o(H),\qquad
             \gamma v_3(N_t)=t+o(H).
$$
The witnesses have subexponential coefficient and correction. Each of the two separate conditions in (2) therefore holds on $(1-b)H+o(H)$ dates. Their **summed** valuation is $H+o(H)$ throughout, so the mixed condition holds on all dates. This also gives sharpness for the more general separated-pair bound after (1) when $d=1$. It makes no sharpness claim for ordinary maximal digit runs in (1).

## 9. Relation to the source papers and the project

The methodological prompt was [Synthetic arithmetic cohomology I](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf), especially Example 1.2, Theorem 2.9 and the joint filtrations of Theorem 51.2. We ask for a simultaneous length of all local conditions on one common space. In (7) this length is the integral of the rank of the active rows. Changing real thresholds moves both the allowed residue size and the set of path components that can pay for it. Multiplication by powers of 3 permits different height changes on different paths at the cost of a boundary term that vanishes. The construction uses ordinary vector spaces and (5). It requires neither an identification of Collatz paths with synthetic objects nor any BSD assertion.

The closest project arguments located in the pass were these.

* [PR 237, FULL_DIGITS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/FULL_DIGITS.md) uses superlevel components and ranks to count ordinary runs on one simple odd trajectory at variable height.
* [PR 247, ALIGNED](https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/orbits/ALIGNED.md) treats arbitrary shifted flat paths, including polynomial tests of small coefficient height and total fixed-prime valuation.
* [PR 259, PRECISION](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/PRECISION.md) and [DROPS](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/DROPS.md) obtain precision-sensitive bounds for a single path with a moving dyadic residue.

This note combines moving corrections, simultaneous tests on several paths and the count of separated digit endpoints. The extra freedom in the corrections is important for arbitrary long runs above the low bits. These bounds restrict the local structure of a putative escape. They give no reason every escape must have enough such runs or residues to violate them.
