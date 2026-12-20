# The heat coefficient is a sum of real intervals on ternary fibres

**PROPOSED, source-qualified.** Use $T(2v)=v$, $T(2v+1)=3v+2$, odd departure count $Q_t$, $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. This identifies the general endpoint coefficient of [Heat (3)](../signed/HEAT.md), including its total mass when infinitely many cycles are allowed. An application proves summability after inserting a negative power of the terminal state in the displaced count series. Removing that weight remains open.

The basic identity uses Heat §§2–4, including the **uniform** error in its recurrence, the fixed-hit tightness of [Renewal §3.1](../flip_audit/RENEWAL.md), and the interval convergence of [PR 246, Diagonal §2][diagonal]. All are proposed inputs. Further dependencies are stated at their uses.

## 1. Exact coefficient, possibly infinite

Take $D=[a,b)$, $0<a<b<\infty$, and a fixed $0\le f\le1$ on the positive integers. Write $R_{t,j}=2^t/3^j$,
$$
       a_{t,j}(D,f)=\frac{1}{R_{t,j}}
             \sum_{x\in R_{t,j}D}1_{Q_t(x)=j} f(T^t x).
$$
Heat gives $C(D,f)\in[0,\infty]$ such that
$$
          \sqrt{\pi t/2}\ a_{t,j}(D,f)\longrightarrow e^{-2z^2}C(D,f)
              \qquad\text{if}\quad (j-t/2)/\sqrt t\to z.
$$
For independent positive gaps with $\Pr(G_i=l)=2^{-l}$, let
$$
     S_i=\sum_{k=1}^iG_k,\qquad Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i},
     \qquad M_j^y=3^j\Pr(Z_j\in\cdot,\ Z_j\equiv y\bmod3^j).
$$
Here the congruence uses the dyadic rational modulo a power of three. At every positive integer y, Diagonal §2 gives weak convergence of $M_j^y$ to a finite atomless measure $\mathcal F^y$ on the real line. Then
$$
     \boxed{\displaystyle
              C(D,f)=\sum_{y\ge1} f(y)\,
                     \mathcal F^y\big((y-b,y-a]\big).}              \tag{1}
$$
At finite j the half-open orientation in (1) matters. In the limit the endpoint convention can be changed for each y. All intervals in this note are fixed before the central limit.

### Fixed y and varying dates

Use $f=1_{\{y\}}$ in this paragraph. For $j\ge1$,
$$
                  \sum_{t\ge j} a_{t,j}=2M_j^y((y-b,y-a]).          \tag{2}
$$
Indeed a legal word of j gaps gives a unique odd start $x=(y-Z_j)2^{S_j}/3^j$ reaching y in $S_j$ shortcut steps. Forward it has one odd departure and then $G_i-1$ halvings, in reverse gap order. The normalized launch is $y-Z_j$. Conversely every visit of grade j from an odd start is obtained exactly once, including visits after earlier laps. Its weight is $3^j2^{-S_j}$. Prepending l even steps multiplies x by $2^l$ and the weight by $2^{-l}$ without changing the normalized launch. This is the factor two in (2).

We can recover the mass of (2) using only the central local limit **after averaging over grade**. For large N average both sides over $N\le j<2N$. In the range $|t-2j|\le K\sqrt j$ with fixed K, put $v=(t-2j)/\sqrt j$. The normalized Gaussian factor of Heat becomes $e^{-v^2/4}+o(1)$, and $\sqrt{\pi t/2}\sim\sqrt{\pi j}$. If $C(D,1_{\{y\}})$ were infinite the sum on even a fixed positive-width v interval would diverge, contradicting (2). For a finite coefficient convergence is uniform on bounded v intervals by taking convergent subsequences. The central contribution tends to
$$
              \frac{C(D,1_{\{y\}})}{\sqrt\pi}
                       \int_{-K}^{K} e^{-v^2/4}\,dv .
$$

Here are the tails, which are essential to the equality. At $t>8j$ there are at most $\binom tj$ inputs at this endpoint and grade by inverse uniqueness. Summing the weights is bounded by
$$
      3^j(2/3)^{8j}\sum_{t\ge j}\binom tj(3/4)^t
                   =4\,[9(2/3)^8]^j.
$$
For $t\le 8j$ the relevant $x\le b2^{16N}$. At fixed x there is at most one visit if y is nonperiodic. If y is periodic with period P and q odd departures, the normalized launch at successive visits is multiplied by $3^q2^{-P}=2^{-A}$ with $A>0$. Since at the first visit it is at most y, a contributing visit is at most $O_{D,y}(1)$ laps after the first. Thus over **all** t and j there are only $O_{D,y}(1)$ contributions per x of weight at most $b/x$ each.

In the octaves up to $b2^{16N}$ apply fixed-hit tightness to the first visit to y. On an octave of bit scale l, the first time minus twice the first grade is $O_{\Pr}(\sqrt l)$ on visits, counting exceptional inputs unconditionally. The bounded extra laps cost $O_{D,y}(1)$. Since $\sqrt l=O(\sqrt N)$ here, the reciprocal weight of starts giving $|t-2j|>K\sqrt j$ is $o_K(1)N+o_N(N)$, taking N large first. Indeed each sufficiently high octave has arbitrarily small exceptional proportion for sufficiently large K, and boundedly many low octaves cost $O_K(1)$. This proves the needed tail for the average divided by N. Letting K grow makes the central integral factor equal to two, exactly canceling the two in (2). Diagonal's interval convergence proves (1) for one state.

### Summing the answer over y

The passage to arbitrary f would not follow from pointwise limits of nonnegative entries alone. Use the source expansion [Heat (8)](../signed/HEAT.md). Its initial and boundary sources are nonnegative linear combinations of the entries at individual y. Tonelli's theorem applies to them. For each signed error $e_{i,l}$ of Heat (5), the bound there holds uniformly for **every** $0\le f\le1$ at that site. Indeed the translated progression bound takes a supremum over all bounded endpoint tests. Apply it once to the set of y with positive error and once to the set with negative error. Thus
$$
          \sum_y|e_{i,l}(1_{\{y\}})|\ll_{D,B}(1+i)^{-B}
$$
for every B at each interior site. There are $O(i)$ such sites per date and the survival factors in Heat (8) are at most one. The signed part is absolutely summable, including the sum over y. Summing the two parts proves (1) even with infinite total mass.

## 2. Summability is independent of the launch interval

Give each primitive positive cycle C its basin density $p_C$, period $P_C$ and lap correction in bits $A_C=P_C-\gamma q_C$, where $q_C$ is its odd count. Under the additional [Point](POINT.md) inputs, including Balance and Renewal's positive visit density, we have
$$
    \boxed{\displaystyle
     C(D,f)<\infty\quad\Longleftrightarrow\quad
             \sum_C \frac{p_C}{A_C}\sum_{y\in C} f(y)<\infty .}    \tag{3}
$$
In particular, finiteness for one such D gives finiteness for **every** bounded interval separated from zero. By Heat (4) the same holds for convergence of the series $\sum_{m\ge1}a_{5m,3m}(D,f)$, using its additional maximal-moment input.

To see this, nonperiodic $y>1.7b$ give zero by Balance. Indeed a path to such y cannot repeat or visit 1, and its nominal final value is below b. For a periodic y above that threshold take $\theta=0$ in [Point (15)](POINT.md). The coefficient for one y in Heat is the corresponding probability coefficient multiplied by $b-a$. At any phase the inner sum in Point (15) obeys
$$
        \sum_{\substack{\log_2 a\le u<\log_2 b\\u\equiv v\bmod A_C}}
                    2^u=\frac{b-a}{A_C\ln 2}+O_D(1).
$$
This follows by partition into intervals of length $A_C$ and monotonicity. Natural density in the outer reciprocal sum therefore gives
$$
   \mathcal F^y((y-b,y-a])
              =\frac{\mu(b-a)p_C}{A_C}+O_D(p_C).                  \tag{4}
$$
This estimate uses no angular law. The constants after taking the individual limits are uniform in y. By [Point (4)](POINT.md), $p_C\gg A_C$. The sum of basin densities is at most one, so only finitely many cycles have $A_C$ above any positive constant. The main term dominates on all other cycles after choosing this constant small in terms of D. Finitely many states contribute finite quantities to both sides. This proves (3).

## 3. A negative power of the endpoint suffices

For instance take $f(y)=1/y$. On a cycle, group the states following each odd departure up to and including the next odd state. The reciprocals in this stretch sum to at most twice the reciprocal of its final odd state. Hence
$$
              \sum_{y\in C}1/y\asymp A_C
$$
by summing $\log_2(1+1/(3z))$ over the odd states z. Thus (3) gives a convergent series for this f regardless of how many cycles exist.

## 4. A stronger bound using the observed minimum

There is a finite weight that can be increased by a power. For a launch x and date t write
$$
       M_t(x)=\min_{0\le i\le t} T^i x,\qquad
       M(x)=\min_{i\ge0}T^i x .
$$
The series below uses **only** $M_{5m}$, so the minimum is found during the count. Under the additional inputs of [Entrance §1](../basin/ENTRANCE.md), for every $0\le\delta<.08873$,
$$
 \boxed{\displaystyle
    \sum_{m\ge1}(27/32)^m
       \sum_{\substack{x\in(32/27)^mD\\Q_{5m}(x)=3m}}
               \frac{M_{5m}(x)^\delta}{T^{5m}x}<\infty .}         \tag{5}
$$
This is weaker than raising the endpoint itself to $-1+\delta$. A start can pass through a small state before entering a cycle with a much larger minimum. The minimum tail of Entrance would not justify that stronger conclusion.

More precisely, define for each cycle C
$$
       p_C^{(\delta)}=\lim_{V\to\infty}\frac1V
             \sum_{x\le V,\ x\text{ enters }C} M(x)^\delta .
$$
For any fixed $0\le\delta<1$ this limit exists. On the basin the minimum is bounded by the cycle minimum, and the weighted basin label is invariant on every step from above that fixed bound. Apply [Renewal §6](../flip_audit/RENEWAL.md). With the same inputs as (3) and Heat (4), the series in (5) converges **if and only if**
$$
                            \sum_C p_C^{(\delta)}<\infty.          \tag{6}
$$
Thus the stronger Entrance estimate is needed only to prove finiteness of (6) in the displayed numerical range. Indeed the finite uniform source satisfies $\Pr(M(x)>Y)\ll Y^{-.08873}$ by Entrance. Summing the dyadic tails bounds the $\delta$-moment uniformly for $\delta<.08873$. Then (6) follows by taking finite sets of cycles and increasing them.

### Why the heat comparison survives the extra path observation

Use the path test
$$
      F_t(x)=f(T^t x)M_t(x)^\delta/(T^t x),\qquad 0\le f\le1 .
$$
It is between zero and one. In [Heat (5)](../signed/HEAT.md) replace the original endpoint weight by this test. On deleting an initial piece of the path whose states are all at least R, the difference in test values is at most $R^{\delta-1}$. Indeed a change of minimum requires the remaining minimum to be at least R, and even the larger test is then at most that bound. In particular this controls removal of the initial launch from the minimum on either branch.

For the class comparison on the next interval of size H, wait $l=\lceil(\log_2 H)/8\rceil$ steps. Every discarded state is at least $c_D H/2^l$ by $T(v)\ge v/2$ and the interval being separated from zero at its own scale. Evaluate the remaining minimum only after this wait. The test then depends on the count and state at the wait, so Renewal (14) applies. Restore the full minimum with the same error. Since H is exponentially large in t in the strip of Heat, all additional errors are exponentially small for fixed $\delta<1$. The lower-edge estimate uses only $F_t\le1$. Thus Heat (3)–(4) and the absolute summability argument following (2) here still apply, uniformly over terminal selectors f.

### The individual coefficients

To compute the contribution of one periodic $y>1.7b$ use [Point (11)–(15)](POINT.md) at $\theta=0$ with the extra test, without using an angular measure. At every comparison before the cut the interval size is at least $2^{c t^{2/3}}$. The waiting argument just given lets us remove the part of the minimum before the cut at a total cost smaller than every fixed inverse power. Thus the weights in Point (13) acquire precisely $M_d(x)^\delta/y$, where x is the integer at the cut and d the remaining length. All exceptional-set upper bounds in that proof survive since the weight is at most one.

On a contributing term, $3^{Q_d(x)}2^{-d}x\in D$. Since $y>1.7b$, the path has repeated by Balance and already traversed the entire eventual cycle. Therefore $M_d(x)=M(x)$ on **each** term. In the finite harmonic expression Point (15) the multiplier $M(x)^\delta/y$ is the same for all admissible laps from x. Applying the same Riemann estimate as for (4) and partial summation now gives the heat coefficient at this y as
$$
         \frac{\mu(b-a)p_C^{(\delta)}}{A_C y}
                              + O_D\big(p_C^{(\delta)}/y\big).    \tag{7}
$$
At a fixed small y the coefficient is finite by $F_t\le1$ and (1) for a singleton. Nonperiodic targets above $1.7b$ are impossible. On all but finitely many cycles the main term in (7) dominates uniformly. Summing over the cycle and using $\sum_{y\in C}1/y\asymp A_C$ gives (6).

## 5. What an endpoint-only failure would force

One can be more precise about replacing the observed minimum. Write $h_C$ for the least positive input reaching C and $m_C$ for the least member of C. Under the preceding inputs, including [Entrance §§1–2](../basin/ENTRANCE.md), set $\eta=.08873$. For $0<\alpha\le1$ we have the implication
$$
 \begin{aligned}
   h_C\ge m_C^\alpha\quad\text{for all but finitely many C}
   \quad\Longrightarrow\quad
   \sum_{m\ge1}a_{5m,3m}(D,y\mapsto y^{-1+\beta})<\infty
            \qquad(0\le\beta<\alpha\eta^2).                       \tag{8}
 \end{aligned}
$$
In particular, if the endpoint series diverges at **every** positive exponent improvement, there must be feeding inputs with arbitrarily large bit-length expansion already at the *smallest* member of their eventual cycles. The hypothesis in (8) is open.

First, for each $0<\kappa<\eta$ the number $N(Y)$ of all periodic states at most Y satisfies $N(Y)\ll_\kappa Y^{1-\kappa}$. Use the translated estimate at slope $\sigma<1/\gamma$ from Entrance §2, input 1. Put $l=\lceil\log_2(2Y)\rceil$, $\lambda=1-\gamma\sigma>0$. For each periodic $x\le Y$ take the first maximum of $\sigma i-Q_i(x)$ over $0\le i\le340l$, at date v. Every nonempty suffix of the prefix to $z=T^v x$ has multiplier at most $2^{-\lambda\cdot\mathrm{length}}$. Consequently
$$
      z\le 2^{-\lambda v}Y+C_\sigma,\qquad
                C_\sigma=1/(2(1-2^{-\lambda})).
$$
For $v<170l$ the next $170l$ letters at z have $Q_i(z)\ge\sigma i$ at every prefix. The possible z lie in $[1,2^l]$ for large Y, so there are $O(Y^{1-\eta})$ of them. Otherwise $z\le Y^{1-170\lambda}+C_\sigma$. At fixed v, T iterated v times is injective on the union of all cycles. It follows that
$$
 N(Y)\ll(1+\log Y)\left(Y^{1-\eta}+N(Y^{1-170\lambda}+C_\sigma)\right).
$$
Induction gives the asserted bound since $\kappa<\eta$ and $\lambda>0$ is fixed. Dyadic summation now gives $\sum_{y>Y,\ y\ \mathrm{periodic}}1/y\ll_\kappa Y^{-\kappa}$.

For $0<\beta<\alpha\eta^2$ choose $\kappa<\eta$ with $\delta=\beta/(\alpha\kappa)<\eta$. For a single cycle, split at $Y=A_C^{-1/\kappa}$. Below Y use $\sum_{y\in C}1/y\ll A_C$ from §3 and above Y use the preceding dyadic bound. This gives
$$
     \sum_{y\in C}y^{-1+\beta}\ll_{\beta,\kappa}
                             A_C^{1-\beta/\kappa}.
$$
The least member of C is odd and contributes $\gg1/m_C$ to $A_C$. Thus the summand on the right of (3) is bounded by a constant times
$$
         p_C m_C^{\beta/\kappa}\le p_C h_C^\delta\le p_C^{(\delta)}
$$
apart from the specified finite exceptions. The last inequality uses $M(x)\ge h_C$ throughout the basin. Now (6) gives (8), with $\beta=0$ already handled in §3.

**Scope.** The weights in (5) can be tiny. The argument supplies no positive constant lower bound on them on the counted subset of trajectories. Summability for weight one, equivalently finiteness of the positive cycles for this count test, remains open.

[Finite checks](check_fibres.py) compare truncations of (2) including the exact omitted even-prefix factor, test the allowed number of laps, and check the path-weight error at every cut of a finite collection of ordinary trajectories. The checks do not certify weak limits or convergence of the series.

[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
