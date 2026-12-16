# When one prescribed ordinary displacement has the typical limit

**PROPOSED, conditional on [Far shift](FARSHIFT.md), [Meeting](../dual/MEETING.md), [Diffusion](../dual/DIFFUSION.md) and their stated inputs.** The proof uses the stopped mixed-clock estimate and the pair bound in [Two groups](../dual/TWOGROUP.md). The treatment of grade ties follows the binary holding-time method of [Bridge arcsine §§3–4](../bridge/ARCSINE.md). Here we test ordinary launches along one shifted line with no averaging of the prescribed integer displacement. We use variable step lengths and keep the rank factor even when applying an estimate at a large fixed number of steps.

## 1. An arithmetic test

Write $\alpha=\log_2 3$, $d=2-\alpha$, and $\|u\|=\operatorname{dist}(u,\mathbb Z)$. Let $R\to\infty$, $B\ge1$, $X=B2^R$ and use a uniform integer x on $[c_1 X,c_2 X)$ with $0<c_1<c_2$ fixed. Compare the trajectories from
$$
           x,\qquad \lfloor\lambda x\rfloor+D,\qquad
           \lambda=3^M2^{-\nu},\quad |\log_2\lambda|=O(1),\quad
           (2M-\nu)/\sqrt R\to s .
$$
The parameters $D,M,\nu$ are integers. Require $\lambda x+D$ to stay between fixed positive multiples of X. Put
$$
 H_R=\min(\log_2(2+|D|),R),\qquad
                  H_R/R\to 1-a,\qquad 0\le a\le1.
$$
For each fixed $\epsilon,K,\eta>0$ consider the integer pairs $(t,p)$ with
$$
        0\le t\le 2(H_R-\epsilon R)/d,\qquad
        p\ge0,\qquad |p-t/2|\le K\sqrt R .
$$
Our arithmetic condition is
$$
    \boxed{\quad
       \#\left\{(t,p)\text{ in this range}:             \left\|D3^p/2^t\right\|\le 2^{-\eta\sqrt R}\right\}
                                      =o(R^{3/2}) .\quad}                     \tag{A}
$$
A negative upper bound on t means the set is empty. The test is on ordinary binary digits. For example when $t>\eta\sqrt R+1$, closeness in (A) forces a long run of zeros or ones near the high end of the lowest t digits of $|D|3^p$, allowing the endpoint convention for a dyadic rational. If $D$ has a large initial power of two as a divisor, many pairs can fail this test.

**Meeting.** For $B\to\infty$ assume (A). Let $\mathcal I_B$ denote existence of an integer common to the two lists before their first respective states at most B. Then
$$
                  \boxed{\qquad \Pr_x(\mathcal I_B)\to\Psi_a(s).\qquad}      \tag{1}
$$
The same conclusion holds for equality of first states at most B, requiring both to exist. As in [Additive](ADDITIVE.md), for a standard normal Z,
$$
   \Psi_0(s)=0,\qquad \Psi_a(s)=\mathbb E\operatorname{erfc}
        \left(\sqrt{d/(8a)}\left|s+2\sqrt{(1-a)/d}\,Z\right|\right)
                        \quad (a>0).
$$
In particular $\Psi_a(0)=(2/\pi)\arcsin\sqrt a$.

**Orbit labels.** For $B=1$ and fixed real invariant $|f_i|\le1$ with natural means $p_i,p_{12}$ of $f_i,f_1f_2$, (A) gives
$$
       \mathbb E_x f_1(x) f_2(\lfloor\lambda x\rfloor+D)
          \to p_1p_2+(p_{12}-p_1p_2)\Psi_a(s).                              \tag{2}
$$
The same statement applies at any fixed finite cutoff B for labels invariant above it. Existence of the means is part of the inputs in Diffusion.

Consequently a failure of these limits along a sequence of prescribed displacements requires, on a subsequence, at least a constant times $R^{3/2}$ pairs in (A) for some fixed positive $\epsilon,K,\eta$. This is a necessary arithmetic condition for such a failure. It need not be sufficient. In particular the rounding observations of [Dyadic shift](DYADICSHIFT.md) show why the distinction between an arithmetic family and a typical offset matters.

## 2. The small-gap binary experiment

Assume $a<1$ and fix $0<\epsilon<(1-a)/2$. In the comparisons below the accumulated loss z in log height satisfies
$$
                  0\le z\le H_R-\epsilon R .
$$
For $i=1,2$ take integers $Q_i,T_i$ with
$$
       G_i=3^{Q_i}2^{-T_i},\quad
       \log_2G_i=-z+O(1),\quad
       |T_i-2Q_i|\le K_0\sqrt R .
$$
Here $K_0$ and all implicit bounds in this section are fixed, and $Q_i,T_i\ge0$. Assume the relative grade and date
$$
               m=M+Q_2-Q_1,\qquad h=\nu+T_2-T_1
$$
are **bounded**. In each of the two groups take any two bounded integer offsets at
$$
              \lfloor G_1 x\rfloor,\qquad
              \lfloor G_2(\lambda x+D)\rfloor
$$
respectively. In this experiment use uniform real x on the source interval. We claim, uniformly under the fixed bounds, that
$$
       \Pr(\text{both pairs remain internally distinct in value and count
              through }\lfloor cR\rfloor) = o(R^{-1/2})                       \tag{3}
$$
for every fixed sufficiently small $c=c(\epsilon)>0$. Here remaining distinct means the two pairs of data (endpoint, count) have not become equal within the given internal pair. Each start is at height at least a constant times $B2^{\epsilon R}$.

Use the common calendar with initial dates $T_1,\nu+T_2$ and initial grades $Q_1,M+Q_2$. Let u denote time after the later initial date. At $u=0$ the arms of each group have already used $j_i$ steps, with $0\le j_i\le|h|$. Reveal the fractional part and then low binary digits of the real variable
$$
           y=3^{\min(Q_1,M+Q_2)}2^{-\min(T_1,\nu+T_2)}x.
$$
Both multipliers in y at entry are nonnegative integer powers of three divided by nonnegative integer powers of two. The constant shift $G_2D$ in the second input causes no change in this property. The length of the y interval is comparable to $2^{-z}X$ with the fixed comparisons. Full periods through $|h|+\lfloor cR\rfloor$ digits therefore suffice for upper bounds, or have exponentially small end error. At common time u the endpoints have odd slopes in the unused quotient. Thus on complete periods they have the shared binary filtration of Two groups §1. The actual grades may be reduced by the common initial minimum without changing any gap.

For an arm of group i let $p_i(u)$ be its own odd count through $j_i+u$ steps. Its value is
$$
      3^{Q_i+p_i(u)}2^{-(T_i+j_i+u)}x_i+B_i(u),
           \qquad x_1=x,\quad x_2=\lambda x+D ,
$$
where $B_i$ includes the bounded initial rounding and offset. It obeys [Multiplicity (2)](MULTIPLICITY.md), the elementary half-moment contraction. We use bounded prefixes at registration, so $\mathbb E\sqrt{|B_i(u)|}\ll1$ uniformly. Within either group these corrections control the normalized relative intercept as in Two groups. Between different groups the large additive displacement is still visible.

## 3. Time spent close to zero between groups

For the estimates after a positive fraction of R steps, we need the following conditional fact. At a common date $u_0\le cR$ suppose
$$
     |p_i(u_0)-(j_i+u_0)/2|\le K_1\sqrt R,
              \qquad |B_i(u_0)|\le R^{10}                                   \tag{4}
$$
on every arm, with fixed $K_1$. Given such a history and any fixed pair of arms in different groups, uniformly through $u\le cR$, the number of mixed steps from $u_0$ is
$$
                             (u-u_0)/2+o_{\Pr}(R).                             \tag{5}
$$
A mixed step has unequal parities. This statement allows the two grades to cross. The condition on the corrections holds at entry of this comparison outside a probability $O(R^{-5})$ by §2. From such an entry the probability of any later absolute correction exceeding $R^{30}$ through $cR$ is $o(1)$ conditionally by the same contraction and a union bound.

By (A) one can choose an integer $l_R$ with
$$
             \log R=o(l_R),\qquad l_R=o(\sqrt R)
$$
such that the count in (A) with tolerance $2^{-l_R/2}$ is $o(R^{3/2})$ at loss parameter $\epsilon/2$ and every fixed K. Indeed take $l_R$ asymptotic to a sufficiently slowly decreasing multiple of $\sqrt R$ by diagonalization over $K=1,2,\ldots$ and the fixed positive tolerances on the square-root scale. More explicitly, take $l_R=\lceil\sqrt R/n\rceil$ in successively later ranges, choosing each range to ensure the count with $\eta=1/(2n)$ and $K=n$ is at most $R^{3/2}/n$, and $\sqrt R/n\ge n\log R$.

At an equal grade between groups, put $t=T_2+j_2+u$, $p=Q_2+p_2(u)$. The coefficients of x in §2 agree. If the next $l_R$ moves are shared then the endpoints agree modulo $2^{l_R}$ by the parity bijection. Hence on the retained correction bound
$$
                         \left\|D3^p2^{-t-l_R}\right\|
                             \le2R^{30}2^{-l_R}\le2^{-l_R/2}.                 \tag{6}
$$
Here $t+l_R\le2(H_R-\epsilon R/2)/d$ for small enough c and large R. Indeed $T_2=2z/d+O_{K_0}(\sqrt R)$ by the gain identities. By (4) and the conditional binomial maximal bound, with probability arbitrarily close to one all later counts obey $|p-(t+l_R)/2|\le K\sqrt R$ for a sufficiently large fixed K. These assertions are uniform over the stated histories.

The number of dates admitting (6) on the observed path is $o_{\Pr}(R)$. For the first $\kappa R$ dates from $u_0$, use just that length, with $\kappa>0$ arbitrarily small. At each later date the probability of any particular p is $O_\kappa(R^{-1/2})$ by the maximum binomial mass on the second arm conditional on the entry history. Distinct dates give distinct $t+l_R$. Sum over the exceptional pairs counted above and use Markov's inequality. First take R large at fixed K and $\kappa$, then enlarge K and decrease $\kappa$. A final incomplete run of length below $l_R$ needs no test.

At a nonzero absolute grade gap j, a run of l shared moves requires $(3^j-1)y'+c'\equiv0\bmod 2^l$ for the fresh Haar lower state $y'$ and the current integer intercept $c'$. The probability is at most $2^{2+\log_2 j-l}$ as in Two groups §3. Thus all such runs cost at most $O(\log R)$ steps apiece with probability tending to one. At gap zero a shared run of length at least $l_R$ has all but at most $l_R$ of its dates charged by (6), by testing every starting date admitting the run. The embedded mixed signs are successive fair walk signs, extending independently after any end. The expected number of visits of that walk through $O(R)$ moves to $\{-1,0,1\}$ is $O(\sqrt R)$ uniformly in its starting position. Consequently the total physical time spent at those three levels is $o_{\Pr}(R)$, since $l_R=o(\sqrt R)$.

Now use the block argument of [Bridge arcsine §4](../bridge/ARCSINE.md). Partition into deterministic blocks of $\lfloor R^{1/4}\rfloor$ dates. Blocks touching one of the three levels cost $o_{\Pr}(R)$ time, since apart from the occupation just bounded there are at most two incomplete blocks per visit in mixed time. On the remaining blocks the expected absolute discrepancy of the mixed count from half the length, multiplied by avoidance of the three levels, is little-oh of the block length uniformly given the history at the block start. This is the proof of [Sharp (4)](SHARP.md) using Two groups (3) and the shared-run estimate, with initial gaps $O(R)$ and log gap $O(\log(R^{1/4}))$. Summing the absolute errors over blocks gives (5) at all dates, including partial blocks.

## 4. The two surviving pairs

We prove (3). Put $T=\lfloor cR/2\rfloor$ on the common calendar and take a large fixed integer $A\ge2$. Use $u_0=\lfloor T/A^2\rfloor$. Let $E_0$ be survival of both internal pairs at $u_0$. It has probability $O(1/\sqrt{u_0})$ by one pair bound from the bounded starts. Write $g_1,g_2$ for the two absolute internal grade gaps at $u_0$. We have
$$
     \mathbb E\left[\mathbf1_{E_0}
                   \prod_{i=1}^2(1+(g_i/\sqrt{u_0})^4)\right]
                            \ll 1/\sqrt{u_0}.                                  \tag{7}
$$
The constant is independent of A. For each arm and each fixed $k>1$ the k-th absolute moment of its centered count at $u_0$, restricted to $E_0$, is $O_k(u_0^{(k-1)/2})$. Indeed split into dyadic time blocks $[j,2j]$ starting after registration. For the j-block use the larger event of survival of one pair to j, of probability $O(1/\sqrt j)$, and the conditional centered binomial moment $O_k(j^{k/2})$ for the increments. Sum the k-th roots by Minkowski including the bounded initial steps and a final partial block, as in [Prefix (6)](PREFIX.md). This proves (7) by the eighth moments. For each fixed A it also shows that failure of the count bounds (4) on $E_0$ costs $O_A(K_1^{-8}/\sqrt R)$.

Under (4) and $E_0$ the conditional probability of both pairs surviving to T is bounded, for sufficiently large R, by
$$
             C_* A^{-2}\prod_{i=1}^2 (1+(g_i/\sqrt{u_0})^4)                   \tag{8}
$$
with $C_*$ independent of A. Here is the modification of [Two groups §3](../dual/TWOGROUP.md). Stop the four centered grade processes only at an **internal** gap at most one. Each such gap started from $O(1)$ offsets, and its relative intercept at this stop has polynomial size except for the conditional exceptions already charged after (4). The pair bound makes survival after a stop with a positive fraction of R still available negligible. For a fixed pair across groups the predictable cross products of the centered increments are $1/4$ on shared and $-1/4$ on mixed steps. Estimate (5) gives the required vanishing of the rescaled off-diagonal brackets up to the internal stop even if the two different groups have made contact. For an internal pair the stopped clock comparison of Two groups §3 already gives this, since its initial gap is $O(R)$.

Continue all increments independently after the stop. The martingale functional central limit argument of Two groups §3 now gives the same four independent Brownian limits of variance rate $1/4$ for the centered processes on the time scale $u_0$, on the fixed interval up to $A^2-1$. For bounded normalized initial gaps one may take subsequential limits. A path without a stop has both oriented limiting gaps nonnegative, and a first contact within a vanishing terminal time has vanishing cost by continuity of Brownian hitting probabilities at a positive terminal time. If a limiting gap starts at zero, the chance of staying nonnegative is zero. Thus the surviving probability is bounded in the limit by the product of the two Brownian survival probabilities. For a normalized initial gap v each is at most $C(1+v^4)/A$ by reflection. If a normalized gap exceeds $A^2$ the trivial probability one already fits (8). Compactness for the other gaps gives (8) with a single enlarged absolute constant, with threshold in R allowed to depend on the fixed parameters including A and $K_1$.

By (7)–(8) the cost at T multiplied by $\sqrt R$ is $O(1/A)$, plus $O_A(K_1^{-8})+o(1)$ for the discarded entry histories. First send R to infinity, then $K_1$ to infinity and A to infinity. Since the requested individual deadlines are later than T, this proves (3).

## 5. The ideal comparison with variable step sizes

Use real x and labels $g_i(x)=f_i(\lfloor x\rfloor)$ as in Far shift. In the meeting problem use any assignment of signs to the first-arrival symbols, including nonarrival. All estimates will be uniform in those assignments. For now assume $1/4\le\lambda\le4$. Other fixed compact ranges reduce to this by scaling the first variable by a bounded integer power of two and changing the ratio inversely. The even identity and the bounded-offset pair estimate give error $o(1)$ for the floors under this change, and the rank and index parameters change by at most a bounded amount. One can retain X and change the fixed shell constants in this argument.

Let $H$ be a sufficiently large fixed integer. Use the target
$$
               n_*=\left\lfloor(H_R-\epsilon R)/d\right\rfloor,
                  \qquad z_*=dn_* .
$$
The two ideal coordinates start with $Q_i=T_i=0$, gain one and $z=0$. Write
$$
       V_i=T_i-2Q_i,\qquad e_i=z+\log_2G_i,\qquad
       m=M+Q_2-Q_1,\qquad h=\nu+T_2-T_1 .
$$
At every stage $e_i\in[-1,0]$ and $3^m2^{-h}=\lambda G_2/G_1\in[1/8,8]$. Stop if $z\ge z_*$ or if either $|V_i|>K_0\sqrt R$, with $K_0$ fixed and large. Otherwise choose
$$
                 n=\max(H,\lfloor |m|/200\rfloor).
$$
Use independent fresh ideal clocks at levels $dn+e_i$. Add their counts and dates to $Q_i,T_i$ and replace z by $z+dn$. The overshoot property proves the assertion on $e_i$ inductively. Before the last step $|m|=O_{K_0,s}(\sqrt R)$, since
$$
             dm=2M-\nu+V_1-V_2-\log_2(\lambda G_2/G_1).
$$
Thus the total n used is $O(R)$ deterministically, and the overshoot in z is $O_{K_0,s}(\sqrt R)$ with R sufficiently large depending on H. The ideal clocks use two independent streams of fair bits.

At a stage compare the source integral of $g_1(G_1x)g_2(G_2(\lambda x+D))$ to its conditional ideal update. For $|m|\ge200H$ apply [Far shift (1)](FARSHIFT.md) in the variable $G_1 x$, or interchange coordinates if needed. All positions are comparable to $2^{-z}X$ and at least $\epsilon R-O(1)$ bits above B, so the error is
$$
                            O_{\epsilon,K_0,s}(R^{-1/2}|m|^{-1/8}).
$$
For $|m|<200H$ use Far shift §5. Its actual product tests meet the hypotheses of (3), and the ideal product tests there add only bounded counts, dates, log-gain changes and offsets depending on H. The proof of (3) is unchanged for those bounds. Thus the error in this case is
$$
                     O_{P,\epsilon}(H^{-P}R^{-1/2})
                                +o_{H,K_0,\epsilon,s}(R^{-1/2})                \tag{9}
$$
for any fixed P. In these estimates all source integrals are evaluated on their original full shell. No distribution of actual integer states conditional on earlier ideal choices is assumed.

For completeness, the expected number of stages in **each** band $l\le |m|<2l$, $l\ge200H$, or in the entire small region $|m|<200H$, is $O(\sqrt R)$ uniformly in l and H. For a step with parameter n the increments of $V_i$ have conditional mean zero, variance comparable to n and fourth moment $O(n^2)$. This follows by stopping the fair sign sum as in [Prefix (5)](PREFIX.md). The lower variance follows from the minimum duration $dn-1$, and the fourth moment follows from $\tau-2Q=dn+O(1)-dQ$ and Prefix (4). Thus $V_i$ are martingales with total expected squared displacement $O(R)$ at the stop. In particular the chance of the artificial $K_0$ exit is $O(K_0^{-2})$ by the maximal inequality, with an absolute constant for large R at fixed parameters.

Set $U=2M-\nu+V_1-V_2$. For each band use a convex function equal to $U^2/(2l)$ on $[-10l,10l]$ and extended linearly on the two rays. For the small region take $l=200H$. On the region in question $|U|\le 3l$ and $n\asymp l$ with absolute comparisons. The conditional mean increment of the convex function is bounded below by a positive absolute constant: the quadratic remainder on $|\Delta U|\le l$ contributes $\mathbb E[(\Delta U)^2\mathbf1_{|\Delta U|\le l}]/(2l)$, and the omitted second moment is $O(n^2/l^2)$ by the fourth moment. At all other histories convexity gives nonnegative expected increment. Its total expected change is at most $10\mathbb E|U_{\rm stop}-U_{\rm start}|=O(\sqrt R)$ by the Lipschitz bound. This proves the count assertion.

Telescope the comparison to the stop. The large bands, taken at dyadic l, cost $O_{\epsilon,K_0,s}(H^{-1/8})$ in total. The small region costs $O_{P,\epsilon}(H^{-P})+o_{H,K_0,\epsilon,s}(1)$. We may charge the entire exit event by $O(K_0^{-2})$. The limits below use R large first at fixed $\epsilon,K_0,H$, then H and $K_0$ arbitrarily large in that order.

## 6. Recovering the terminal law

On paths reaching the target with $|V_i|\le K_0\sqrt R$, we have
$$
           |T_i-2n_*|+|Q_i-n_*|=O_{K_0,s}(\sqrt R)
$$
by $\log_2 G_i=-dQ_i-V_i=-z+e_i$. The two streams of fair binary digits can be read at deterministic time $2n_*$ instead. More precisely let $W_i$ be twice the count through that time on stream i minus $2n_*$. Then $-V_i-W_i=o_{\Pr}(\sqrt R)$ on the retained event by the maximal inequality on the deterministic intervals of length $O_{K_0,s}(\sqrt R)$ around $2n_*$. Concatenation of the ideal blocks reads exactly the same streams up to $T_i$, since each block is stopped using only digits already read.

Put $r=R-dn_*$, so $r/R\to a+\epsilon>0$. In the terminal integral one can replace each gain by
$$
                              2^{-dn_*+[W_i]_d},                              \tag{10}
$$
where brackets mean reduction to $[0,d)$. Indeed changing $\log_2 G_i$ to $-dn_*+[-V_i]_d$ is a shift by $dj$ with integer $|j|=O_{K_0,s}(\sqrt R)$. Use the integrated comparison [Arcsine (4)](ARCSINE.md) at available rank r for cost $o(1)$ as in Additive (6). Changing the circle index further from $-V_i$ to $W_i$ costs $O((1+|V_i+W_i|)/\sqrt r)$ by telescoping the unit rotation comparison of Arcsine (5), with a trivial constant bound as well. This has expectation $o(1)$ on the retained paths. These comparisons apply separately on each of the two fixed-factor shells, including the displaced one, by domination after changing variables. The integral after (10) is bounded, so we can restore the omitted paths at the exit cost above. In particular $W_1,W_2$ are now independent, and $W_i/\sqrt R$ converge to independent centered normals of variance $2(1-a-\epsilon)/d$.

Suppose first $a>0$. Since $H_R=\log_2(2+|D|)$ eventually, the physical displacement in the second terminal argument after (10) is at most $O(2^{\epsilon R})$. The integrated cost of removing it is $O(\sqrt{\epsilon/a})+o(1)$ by the pair estimate at rank r. The two terminal arguments are now on a common real line through zero, with bounded log ratio and integer rotation displacement
$$
                           2M-\nu+W_2-W_1 .
$$
Use [Additive (4)](ADDITIVE.md) for the symbol test after averaging over equal independent signs assigned to the symbols, or [Arcsine (1)](ARCSINE.md) with its fixed-density and wrap comparisons for the orbit labels. The common real variable after the first scaling is uniform on a fixed-factor interval of rank $r+O(1)$ above B. The circle density comparison is uniform under a bounded translation of the fixed log interval, by compactness in $L^1$. Truncate the scaled integer displacement to a large fixed compact set and then use tightness. The normal limit in the preceding paragraph gives $\Psi_{a+\epsilon}(s)$ in place of $\Psi_a(s)$, with the usual mean and covariance factors in (2). Send $\epsilon$ to zero to get the stated answers.

For $a=0$ there is no need to remove D. Use Cauchy–Schwarz between the two independent averages in (10) on the original x integral. For the symbols take the unit coordinate vectors of the first-arrival labels. The squared norm of each averaged vector, integrated on the respective shell, is bounded by a fixed constant times $\Psi_\epsilon(0)+o(1)$. Indeed dominate by a fixed-factor enlargement after changing variables, expand with two independent copies of $W_i$, and apply Additive (4) to their ratio just as above with $s=0$. In the orbit-label case center the labels by their means and use Arcsine (1) in the same computation. Thus the centered products tend to zero as $\epsilon\downarrow0$. Applying the same argument with one label constant accounts for the marginal terms, or use the individual mean theorem on the two fixed-factor shells. This proves both answers at $a=0$. For $a=1$ the displacement has log size $o(R)$, removable directly by the pair estimate. Then Additive (4) and Arcsine (1) already give the result.

Finally, the meeting calculation has so far used equality of first-arrival symbols including failure. Nonarrival in either marginal has probability $o(1)$ by Additive §2. Passing from real to integer x changes the second floor by a bounded amount, negligible by the bounded-shift pair estimate. Equality of first states at most $2B$ implies a common state above B, while a common state above B implies equality of symbols at B. Changing B to $2B$ decreases R by one and preserves (A), by slightly decreasing its fixed $\epsilon$ and $\eta$ and enlarging K. This proves (1). These results do not supply a test for whether an individual positive integer escapes.
