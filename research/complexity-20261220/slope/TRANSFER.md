# The critical count after a change on one binary class

**PROPOSED, source-qualified.** We prove a uniform lower bound on the densities of the two exhibited basins and a one-input limit law for the modified positive shortcuts $U=U_+,U_0$ of [Plant](PLANT.md). All constants implicit in the two lower bounds are independent of r. The limits first use a **fixed** map, with the octave index tending to infinity.

The analytic dependencies are the sparse-band argument in [Phase §§2–3](../prediction/PHASE.md), the progression alignment including the fixed linear-form estimate in [Renewal §§5–6](../flip_audit/RENEWAL.md), and the strict inverse row estimates of [Renewal §7](../flip_audit/RENEWAL.md) for **T**. We adapt the sampler and row comparison below. This avoids assuming absorption or any behavior of an individual escaping path. The cited written inputs and this extension need independent review.

## 1. Result

For $X$ uniform on $[2^n,2^{n+1})$ in the integers, let $Q_t=Q_t(X)$ count the odd departures of U in the first t positions. Use
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 k_n=\lfloor n/\mu\rfloor,\qquad
 Y_n=\frac{(k_n-2Q_{k_n})_+}{\sqrt{k_n}}.
$$
Every component has a natural density. Membership means eventual meeting with a fixed orbit, allowing different dates. In particular the densities of attraction to the ordinary cycle and to the planted cycle satisfy
$$
        p_{1,2}\gg1,\qquad p_*\gg2^{-r}.                            \tag{1}
$$
Let H take the value $\max(0,c_C)$ on each cyclic component, of mass its density, and zero on the rest. Here $c_C$ is as in Plant. For an independent standard normal Z,
$$
                 Y_n\ \Longrightarrow\ H(-Z)_+,                    \tag{2}
$$
with convergence of all fixed positive moments. Thus both proposed upper bounds of [Spectrum §3](../response/SPECTRUM.md) fail quantitatively,
$$
\begin{aligned}
 \lim_n\left(\mathbb E Y_n^2-\pi(\mathbb E Y_n)^2\right)
    &=\tfrac12\operatorname{Var}(H)
      \ \ge\ \tfrac12 p_{1,2}p_*(1-h_*)^2\gg 2^{-r},\\
 \lim_n\left(\sqrt{2\pi}\,\mathbb E Y_n-2\mathbb E Y_n^2\right)
    &=\mathbb E[H(1-H)]
      \ \ge\ p_*h_*(1-h_*)\gg 2^{-r}.
\end{aligned}                                                       \tag{3}
$$
For the first line use independent copies, retaining only their two orders of hitting the two named cycles. For the second use $0\le H\le1$. This says nothing about the sign being strict for T.

## 2. A sampler with a finite binary state

Set $B=2^r$, $\ell=r+d$, $d=P+2$ as in Plant. Put $U(0)=0$. For chronological letters $w_0,\ldots,w_{m-1}$, write $q_i$ for their count strictly before i and $q=q_m$. Append the $\ell$ parity letters corresponding to a terminal binary residue $h\bmod 2^\ell$. Then
$$
 2^m U^m x=3^q x+D(w,h),\qquad
 D(w,h)=\sum_{i<m}2^i3^{q-q_{i+1}}\big(w_i+3\Delta_i\big).            \tag{4}
$$
Indeed $\Delta_i=\Delta(U^i x)$ vanishes at even inputs. By the all-depth parity bijections it is read from the $\ell$ letters starting at i, with the appended letters supplying any missing ones. For fixed q and h the values $D(w,h)$ are distinct modulo $2^m$ since that residue determines the initial x modulo $2^m$. The h dependence is important here.

Take an arbitrary fixed $A>0$. All estimates in §§2–3 below are uniform for $\ell\le A\log_2 m$, with constants allowed to depend on A. Use a uniform input on
$$
    x=b+2^\ell3^a u,\quad u\in [u_0,u_0+V),\quad u_0\ge0,\quad
    0\le b<2^\ell3^a,\quad V\ge 2^{m-1},\quad 0\le a\le m^{1/5}.
$$
For $m^{1/20}\le K\le m^{3/20}$ the joint law of $(Q_m,U^m x)$ differs in total variation by $O_{A,F}(m^{-F})$, for every fixed $F>0$, from this sampler.

* Fix the first $\ell$ departures according to b. Draw the rest of w fairly and independently and draw h independently uniformly modulo $2^\ell$. Retain q, h and $b'=2^{-m}D(w,h)\bmod3^K$. Noncentral $q\notin[.45m,.55m]$ can be declared errors.
* Let $b''$ be the representative in $[0,2^\ell3^K)$ matching h and $b'$ at their respective moduli. Output q and $b''+2^\ell3^K u'$, where $u'$ is uniform over consecutive integers with first value and length
$$
        u_0'=\lfloor u_0 3^{a+q-K}/2^m\rfloor,\qquad
        V'=\lfloor V3^{a+q-K}/2^m\rfloor .                          \tag{5}
$$

In particular, the next input law has the same prescribed form. Simply discarding h could change the law even at a fixed low trit.

### 2.1. Phase cancellation with a fixed guard

For the prefix calculation use blocks of m letters as above, with any fixed initial segment of length $f\le\ell$, any fixed h, and independent fair other letters. For $R=D(w,h)/3^q$, uniformly in the imposed count t,
$$
  \left|\mathbb E[1_{q=t}\exp(2\pi i\alpha R)]\right|
                         \ll_{A,F} m^{-F},\qquad
  \alpha=M3^{-j},\quad 3\nmid M,\quad 0\le j\le m^{1/3}.             \tag{6}
$$
Here M is an ordinary integer. We explain the changes to [Phase (2)](../prediction/PHASE.md).

Use groups of $L=2G+2$ bits after the fixed segment with $G=P+d+2$. A group is eligible when it has G zeros, a mixed pair, then G zeros. Its two possible strings give equal counts, and switching the pair changes **no** perturbation $\Delta_i$. To see this, a nonzero perturbation needs its first r letters to equal the periodic prefix in Plant. This prefix contains no P consecutive zeros. If the $\ell$-window sees a switched letter, its first r places either contain P guard zeros or, if starting at the pair, contain P zeros just after it. More explicitly, for a window beginning at least P places before the pair, the last d places of the window can hide at most d of the zeros immediately preceding the pair. There are at least P preceding guard zeros still in the first r places when the start is at least $P+d$ places earlier. A later start at or before a switched letter puts the following P guard zeros in the first r places for large r. In particular both switched steps themselves are unmodified. The shift of $q_i$ inside the pair affects no other summand.

Let $p_i=f+Li$, $N_i=q_{p_i}$. Conditional on group eligibility and the full contents of ineligible groups, the eligible switches are independent fair bits. The change of phase before exponentiating is
$$
                 z_i=\alpha\,2^{p_i+G}3^{-1-N_i}.
$$
Call a date white if $\|z_i\|>\tau$ with $\tau=(2^L+3^L+1)^{-1}$. This is known before drawing the group, whose eligibility has probability $2^{1-L}$. The same sequential binomial bound as in Phase §1 shows that $C\log m$ white dates suffice, except at cost $O_F(m^{-F})$, by taking C sufficiently large in terms of F and L. Each white eligible switch costs at most $\cos(\pi\tau)$ in the absolute conditional expectation.

Here are the parameters verifying the sparse-band argument for the white dates. There are $H=\lfloor(m-f)/L\rfloor$ groups. On intervals of length $v\ge\lceil(\log H)^3\rceil$, impose increments of N in $[.45Lv,.55Lv]$. Failure has probability $O_F(H^{-F})$. Put $d_i'=p_i+G-\gamma N_i$. Its regular increment is at least $.12Lv$, and both single-step changes are bounded by $2L$. On successive black dates nearest integers satisfy $3^{N_{i+1}-N_i}k_{i+1}=2^L k_i$. Thus the same dyadic rational u persists throughout a black stretch and
$$
      |\alpha-u|\le3\tau 2^{-d_i'},\qquad
      v_3(u)\ge1+N_i,\qquad 2^{p_i+G}u\in\mathbb Z.
$$
At dates $i\ge\sqrt H$ the following are exactly the three facts used by Phase §§2–3.

1. A stretch cannot cover i through $13i$. The distance at i is at least $3^{-j}2^{-p_i-G}$ by the three-order, whereas $d'_{13i}\ge 1.56Li-O(\ell)$ contradicts this lower bound.
2. The start t of a long stretch after a white date is the first nonnegative v with $2^{p_v+G}u$ integral. Otherwise the divisibility at three and the accuracy at the end would also give a black date at $t-1$.
3. At the end s before a white date, either $N_s$ is within $2L$ of $v_3(u)-1$ or $d_s'$ is within $2L$ of $\log_2(3\tau/|\alpha-u|)$. Otherwise the same rational still works at $s+1$.

For clarity, in the comparison of two completions in Phase §3 the spacing is now at least $3^{1+\min N_i}2^{-\max(p_i+G)}$ using the two dates under comparison. The remaining random count on v free groups is $\mathrm{Binomial}(Lv,1/2)$ with point masses $O(v^{-1/2})$. Thus leaving $\lfloor R_0^{7\beta/10}\rfloor$ free groups at a band of scale $R_0$ still gives cost $O(R_0^{-3\beta/20})$ for the two intervals of possible counts of length $O(R_0^{\beta/5})$. The grid, choice of empty length range and iteration on separated bands in that argument apply unchanged. This gives (6). The fixed constant L can be very large. It never grows with r.

### 2.2. From phases to a whole block

For a full aligned block with $u_0=0,V=2^m$, the free $m-\ell$ departures and h have the asserted law by the bijection at length $m+\ell$. At fixed count and h it suffices to lift
$$
                 2^{-m}(3^q b+D(w,h))\bmod3^{a+q}
$$
uniformly above the K lowest trits. We detail the modifications to [Renewal §2](../flip_audit/RENEWAL.md).

For the lift from trit level $j-1$ to j, $K<j\le a+q$, only frequencies prime to three remain. Split off the last $s=\lfloor1.75j\rfloor$ letters. The suffix is independent of the fixed leading letters for large m. Remove suffix counts $q_1>.95j$ at cost exponentially small in j. Also remove suffixes with $|D_1|/2^s>m^C$, where $D_1$ uses the actual h. This cost can be made an arbitrary inverse power by taking C sufficiently large. In fact absolute summands are bounded by $O(B)$ times the ordinary suffix products and the square-root moment of each length-i product is $((1+\sqrt3)/(2\sqrt2))^i$. Summation gives a polynomial bound uniform in h. The same argument for the full word can lose a further factor $2^\ell$ for the imposed leading letters.

At fixed $q_1$, split suffixes further by their **first** $\ell$ letters. This costs at most $2^\ell\le m^A$ classes and fixes the boundary in the prefix D. The prefix and suffix phases now factor. For $j\le q$, stop the prefix after its $(q-j)$th one, at position zero for $q=j$. Everything up to this cut contributes integral phase by the imposed count, including any boundary-dependent perturbations. The remaining prefix contains at least $j-q_1\ge.05j$ letters. Apply (6) there with a numerator prime to three, multiplied by the power of two from the cut. Sum with the true probabilities of the stopped histories. For $j>q$ apply (6) directly with denominator $3^{j-q}$, since $j-q\le m^{1/5}$ and the prefix length is at least a fixed positive fraction of m. In either case the prefix costs $O_{A,F}(j^{-F})$ with F arbitrarily large. The logarithmic restriction on $\ell$ persists after reducing the length because $j\ge m^{1/20}$.

For the suffix use subprobability weights $2^{-s}$ within a class. Distinctness modulo $2^s$ at fixed count and h gives at most $1+2^{s+1}m^C/3^j$ retained integers per residue modulo $3^j$. Since $2^s\gg3^j$, Parseval bounds the joint Euclidean norm of the suffix coefficients by $O(1+m^{C/2})$. The sum norm error of one lift is bounded by the Euclidean norm on the primitive frequencies, by Cauchy–Schwarz and Parseval. Sum over suffix classes, counts and levels, and average over h. These polynomial factors are absorbed by first choosing C and then F. Telescoping the lifts proves the residue approximation.

For ordinary representatives use
$$
    \frac{U^m x}{2^\ell 3^{a+q}}
      =\frac{u+b/(2^\ell3^a)}{2^m}
            +\frac{D(w,h)/2^m}{2^\ell3^{a+q}} .
$$
On central counts after trimming, a partial prefix of the block differs from the corresponding output cutoff only in an exponentially thin strip of the input. The same is true for the whole block at its upper edge. Outputs are nonnegative by construction. Translating a full input block by $2^{m+\ell}3^a$ translates the output by $2^\ell3^{a+q}$ since all perturbations are then unchanged. Whole blocks and differences of two partial prefixes now concatenate exactly as in [Uniform §1](../response/UNIFORM.md), up to rounding one high index at each exterior edge. This proves (5).

## 3. Uniform mass in strict inverse rows

Use the score $D_i^{\rm sc}=11i-20Q_i$, separate from the intercept in (4). In a row of length t ending at y keep the paths with final score strictly above every earlier one, including the empty path at $t=0$. For fixed grade j, use $R=2^t/3^j$ and give each retained input weight $1/R$. Let $A_t^U(y)$ be the sum over all grades and positive integer inputs. Write $\rho=2/3^{11/20}>1$. Every nonempty suffix of length i has forward multiplier at most $\rho^{-i}$. Hence $R\ge\rho^t$ and the inputs lie in
$$
                 [R(y-CB),R(y+CB)].                              \tag{7}
$$
This follows by summing the additive step errors, each $O(B)$ before the remaining suffix multiplier. For T alone B can be replaced by one.

### 3.1. A uniform tail estimate

With $t_0=\lceil2^{r/100000}\rceil$, for every fixed F,
$$
         \sup_{y\ge1}|A_{t+1}^U(y)-A_t^U(y)|
                      \ll_F t^{-F}\qquad(t\ge t_0).               \tag{8}
$$
All implied constants here are independent of r. In this range $B\le t^{100000}$ and $\ell\le100000\log_2 t+d$.

Indeed prefix an inverse step to the row. The even predecessor contributes $1/2$ of the old weight. The odd predecessor contributes $3/2$ times the old weight if $x\equiv2\bmod3$ at the old input x and $11t-20j>9$, subject only to the k omitted images for $U_+$. Omissions cost $O(k\rho^{-t})$ since each omitted x occurs only once at that t. Thus away from the low scores the increment uses the multiplier $\tfrac12(3\mathbf1_{x\equiv2\bmod3}-1)$.

For score in $(0,t/1000]$ the first $\lfloor t/100\rfloor$ departures must have odd fraction above $.53$ for large t by strictness. Apply the parity bijection and a binomial tail on (7). After weighting, the cost per grade is $O(B e^{-c t}+2^{t/100}\rho^{-t})$. For larger scores put $v=\lfloor t/22000\rfloor$. Every score through v is automatically below the final score. Thus membership at this grade and y is a test on $(Q_v,U^v x)$ alone.

On every interval of $2^v$ consecutive positive x the joint laws of this pair in the three classes modulo three are within $O_F(t^{-F})$ in total variation. To check this, take $m=\lfloor v/8\rfloor$ and partition into aligned blocks of length $3\cdot2^{m+\ell}$ with two negligible end pieces. At fixed starting binary residue modulo $2^\ell$ the three complete progressions on a block have the same sampler of §2 with $a=1$ and the same $u_0$. The fixed initial letters agree. The term $3^q b$ vanishes modulo $3^K$ and h is sampled independently. Thus the joint laws after m steps agree to the claimed accuracy. Subsequent counts and endpoints are functions of the pair at m. Average over the same binary residues in each class. The bound on $\ell$ permits a fixed A in §2.

Apply this comparison in complete $2^v$ intervals in (7), bounding the remainder trivially. After weighting, each grade costs $O_F(Bt^{-F}+2^v\rho^{-t})$ including the one-point class frequency discrepancies. Increasing F absorbs the polynomial loss and summation over grades. This proves (8), hence uniform convergence in y to a limit $A^U(y)$ for each map.

### 3.2. A cut that avoids dividing by a tiny cone probability

The key quantitative point is
$$
              A^U(5)\gg1,\qquad A^U(2b)\gg1                       \tag{9}
$$
uniformly for large r, using b from (1) of Plant. Both targets are units modulo three. Indeed $b=T^P a$ and the last step was odd. For **T**, [Renewal §7](../flip_audit/RENEWAL.md) gives $\sup_{t,y}A_t^T(y)<\infty$ and a uniform positive lower bound on $A_t^T(y)$ for unit y at all sufficiently large t.

We prune the T row at $t=t_0$ by dropping every start whose first t departures touch the changed class. Every remaining path and weight are unchanged for U. First, no dropped path can touch the class at distance $1\le i\le r-2P$ before either target. Otherwise the next $2P$ letters at the target would be part of the periodic repetition of w. At 5 the letters go into the alternating cycle after a bounded prefix, so the two P-blocks cannot agree since P is odd. At $2b$ the letters begin with zero followed by w, so periodicity would force that zero to be the last letter of w, which is one.

Fix a possible distance $i>r-2P$. A naive split at the changed input need not leave a strict prefix. Instead cut at the **first maximum** of $D^{\rm sc}$ over dates 0 through $t-i$, writing z for the state there. The part to z is strict. The remaining length L is at least i. Put $N=L-i$, so that the first N letters from z satisfy $Q_j(z)\ge11j/20$ for each $j\le N$, and $T^N z\equiv b\pmod B$. The whole remaining tail is strict and at fixed tail grade its z lie in an interval of length $O(R)$, where now $R=2^L/3^{Q_L(z)}\ge \rho^L$. For each z the total prefix weight is bounded by $A^T_{t-L}(z)=O(1)$. Its contribution after attaching this tail is thus $O(1/R)$.

Put $m=\lfloor r/20\rfloor$. If $N\ge m$, the first m letters have odd fraction at least $.55$. The weighted cost for these z is
$$
                    O(e^{-m/200}+2^m/R)
$$
by Hoeffding and the parity bijection. If $N<m$, use just the residue test. The next r letters after N are fixed, leaving at most $2^N$ classes modulo $2^{N+r}$ for z. The cost is $O(2^{-r}+2^m/R)$. Since $\log_2\rho>.12$ and $L>r-2P$, both bounds vanish exponentially even after summing over the at most $(1+t_0)^3$ choices of i, L and tail grade. Thus the entire pruned weight is $o(1)$. The retained weight and (8) prove (9).

### 3.3. Reading the rows as ordinary densities

For a fixed y with no positive return to itself, the inputs in its rows are distinct across t. Also $U(x)\ge c x$ from Plant, with $0<c<1$ absolute. Thus for $t\le\log_{1/c}(V/y)$ all inputs in the row are at most V. By (7), a path of weight $1/R$ contributes at least $1/(R(y+CB))$ to the sum of reciprocals of visiting inputs. For $y=2b$ this already gives lower logarithmic density $\gg 2^{-r}$. For $y=5$, the denominator $5+CB$ alone would lose the uniform constant. We next show why the sparse perturbations allow recovery of that constant.

In fact at **any** fixed target y the T row interval $[R(y-C'),R(y+C')]$ contains every retained U input whose last $j_0=\lceil 2r/\log_2\rho\rceil$ steps are unchanged. For the earlier changed steps, the contribution to the final additive error is $O(B\sum_{i\ge j_0}\rho^{-i})=O(1)$, and the remaining ordinary errors sum to $O(1)$. At y equal to 5 or $2b$, we may ensure such a final segment by keeping only the unchanged tails of length $t_0$ already used in §3.2. We justify that their mass stays positive for all larger t.

In the proof of (8), additionally require the last $t_0$ input states to avoid the changed class. At $t\ge2t_0$ this remains an endpoint test after the initial v steps. At $t_0\le t<2t_0$ it may inspect the first v steps, so we instead prune the T row directly at $t=2t_0$, with the same proof as §3.2. The summable estimate (8) now applies to all increments from $2t_0$ onward for the restricted U row. Consequently it has mass $\gg1$ throughout that range. Since $t_0\ge j_0$ for large r, the sharpened interval applies. Summing the reciprocal contribution gives lower logarithmic density $\gg1/(y+C')$ for both targets uniformly. They are both nonreturning because 5 enters the ordinary cycle and $2b$ is off the planted cycle. Natural densities exist by §4 below and equal logarithmic densities by partial summation. This proves (1).

For completeness even an unspecified nonempty component has positive density for each fixed map. Fix the binary residue zero modulo $2^\ell$ for y and take y sufficiently large compared to B. At such y every strict inverse word of grade j is valid on one ternary class modulo $3^j$. Indeed (7) on each suffix keeps all predecessors above the finite omitted set, choosing y above $CB$ plus the largest omission. Each odd inversion asks for one trit. Once the binary residue and earlier required trits are fixed, varying y by $2^\ell 3^j$ through a suffix of grade j varies its start by $2^{\ell+\text{length}}$, a unit modulo three. The inverse shifts in $x+\Delta(x)$ are fixed on the appropriate binary residue, since both argument maps commute with translation by $2^\ell$ and are bijections of binary residues. This proves the one-class assertion by induction.

Averaging the rows over high y of this binary residue and all ternary classes modulo $3^t$ gives the probability of strict positivity through t for the reversed fair walk with increments $11,-9$. The positive lower bound follows by a fixed initial run of 11's and an exponential moment as in Renewal §7. By uniform convergence in (8), $A^U$ is bounded below on a whole fixed ternary class of these high y. It is a unit class since multiples of three have only the all-even inverse path. From any unit u in the component, choose arbitrarily large e with $y=2^e u$ in the indicated binary and ternary classes. This uses that 2 generates the units modulo powers of three, as in Renewal §7. Take y off any eventual cycle. Summing its rows gives positive logarithmic density for visits and hence positive density for the component. Every component contains a unit since an odd departure gives one.

## 4. A clock and an ordinary mean for each fixed map

We finish the verification of (2), keeping r fixed. For clarity the remaining comparisons use §2 with the **binary residue retained at every restart**.

**Ordinary means.** For any bounded invariant label f, including a component indicator, the averages on the progressions of §2 with $u_0=0$ have a common limit, uniformly for $a\le (\log_2 V)^{1/6}$ as V tends to infinity. The same applies to labels invariant only above a fixed cutoff. Here are the details needed to use [Renewal §§4–6](../flip_audit/RENEWAL.md). Write $w=\ell+\gamma a+\log_2 V$. For $.2w\le m\le .8w$ the count differs from a fair binomial by fixing $\ell$ initial bits. The pair $(b',h)$ in §2 can be generated from h and the last $4K$ letters alone, except for probability $O(e^{-cK})$. With at least K ones there, earlier terms of (4) vanish modulo $3^K$. The pair law so obtained is independent of the launch parameters. Replacing the count by an independent $\mathrm{Binomial}(m,1/2)$ costs $O((\ell+\sqrt K)/\sqrt m+e^{-cK})$ by the binomial translation estimate, conditioning on those last letters and replacing them and the fixed initial letters by fair copies.

Consequently Renewal (10) holds with the averaged progression at height z now of length $\lfloor2^{z-\ell-\gamma K}\rfloor$, and offset $b''$ drawn from this pair law. For invariance above a cutoff, the fraction of starts whose path goes below it by m is exponentially small. Indeed $U(v)\ge v/2-C_r$ at every step, hence $U^i(v)\ge 2^{-i}v-2C_r$. The elementary continuity bound of Renewal (9) now has rounding error $O(2^{-\min(z,z')+\ell+\gamma K})$. These two formulas with $K=\lfloor w^{1/10}\rfloor$ are the inputs to the alignment of nearby heights by shifted binomials in Renewal (11)–(12), then its §6 summable comparisons. The added fixed $\ell$ cancels in the height update and leaves the power bounds unchanged. Partitioning ordinary inputs into their fixed low binary classes gives the same natural mean. A translated progression with $u_0/V$ bounded gives this limit as well by subtracting initial segments, discarding a prefix of relative length $o(1)$ if necessary.

**Approach to the floor.** Start the octave experiment separately in each low binary residue, with $a=0$ and $u_0=V=2^{n-\ell}$. Use $m=\lceil\log_2 V\rceil$, $K=\lfloor m^{1/10}\rfloor$ in §2. The ratio $u_0/V=1$ persists exactly under (5). On central counts the new m is between $2m/3$ and $.90m$ for large m, and the width update is
$$
                  w'=w-m+\gamma q+O(2^{-c m}).
$$
Use the count-driven width recursion also on actual trajectories. Until the width in bits m falls below M the cumulative TV and noncentral costs are $O_{r,F}(M^{-F})$. Each replacement retains the count, endpoint and parameters determining the future. It need not preserve the earlier interior letters. In particular for prefix deviations inside each block use a union bound which ignores previous prefix tests when bounding a later failure, as in [Uniform §2](../response/UNIFORM.md). At a model input the fixed leading $\ell$ letters cost at most $\ell$ in centered deviations and the remaining prefix law is dominated by twice the fair one. Outside probability $O_r(e^{-c u^2})+O_{r,F}(M^{-F})$ every block indexed by i from zero has maximal centered prefix count at most $\ell+C u\sqrt{(i+1)m_i}$ for $u\ge1$. Their sum is $O_r(u\sqrt n)$ because of geometric shrinkage.

At the exit date S,
$$
     \mu S=n-w_{\rm end}+\gamma(Q_S-S/2)+O(1),\qquad
                w_{\rm end}=O_r(M).
$$
The endpoint is at most $2^{O_r(M)}$ in the model, hence with the same exceptional cost on actual inputs. With $M=\lceil\sqrt n\rceil$ the centered maximum through $k_n$ is $O_r(u\sqrt n)$ outside the indicated exceptional set, since moving from S to $k_n$ costs at most $|S-k_n|$ additional steps. Integrate the tail using the deterministic $O(n)$ bound and arbitrarily large F. This gives all fixed normalized moment bounds needed below.

**Joint limit.** First use $M_n=\lceil n^{1/4}\rceil$ with exit date $S_0$. In the model the counts can be coupled to those of one fair stream with error at most $\ell$ per block, by replacing the prescribed leading bits. The total error $O_r(\log n)$ is negligible. The width identity and maximal inequality give $S_0=k_n+O_{\Pr}(\sqrt n)$, and replacing the centered stream count there by that at $k_n$ costs $o_{\Pr}(\sqrt n)$ by the same inequality over fixed multiples of $\sqrt n$ on either side. Thus
$$
       Z_n=\frac{S_0-k_n}{\sigma\sqrt n}\Longrightarrow N(0,1),
                      \qquad \sigma=\frac{\gamma}{2\mu^{3/2}} .
$$
This limit holds independently of any fixed finite set of component labels. In the model the last progression conditional on the clock and parameters has diverging width, with $\log_2 V_{\rm end}\ge2M_n/3-O(1)$, and its means converge uniformly as above. On true paths the labels are invariant. The TV error tends to zero.

Continue the recursion to a large fixed M, so $S-S_0=O(M_n)$ outside the exceptional cost. Only finitely many components meet the resulting fixed bounded floor. Their omitted probability tends to zero with M, so their natural densities exhaust mass one. We have
$$
       \frac{2Q_S-S}{\sqrt{k_n}}= Z_n+o_{\Pr}(1),\qquad
       \frac{k_n-S}{\sqrt{k_n}}=-\frac{\gamma}{2\mu}Z_n+o_{\Pr}(1)
$$
in this order of limits. If $S\ge k_n$, the centered count difference from $k_n$ to S is $o_{\Pr}(\sqrt n)$. Indeed the first block touching this segment has length $O_{\Pr}(\sqrt n+M)$ since a nonfinal block leaves at least its next length, and a final block has length $O(M)$. Sum the preceding prefix bounds with geometric shrinkage and $O(\log n)$ block indices. Thus $Y_n=o_{\Pr}(1)$ on this side.

For $S<k_n$, let $l=k_n-S$. On a cyclic component the next l departures have $q_C l/P_C+O_{r,M}(1)$ ones from the bounded endpoint. On an escape they have at least $l/\gamma-O_{r,M}(\log(l+2))$ ones. For the latter, write the log change as the sum of nominal increments and corrections $e(x)\le C_r/x$ over distinct positive states. The correction sum is $O_r(\log(l+2))$ and the final height is at least one. Substitution gives $Y_n-H(X)(-Z_n)_+\to0$ in probability, using the finite floor then letting M grow. The moment bounds already proved give convergence of moments. This completes (2) and (3).
