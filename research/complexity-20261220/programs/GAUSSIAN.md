# Hardness at square-root fluctuations on every window

**PROPOSED.** This strengthens [BALANCED](BALANCED.md). A positive ordinary input can carry a logspace computation while every contiguous interval of its first bit-length many shortcut steps has an odd count consistent with the usual simultaneous binomial tail bound. The construction moves the ordered positions much more slowly than in [PHYSICAL](PHYSICAL.md). At each block we enforce a small restoring drift and control all partial sums after subtracting that drift. A nearly coincident spectator copy need not participate in the drift rule.

We use [PHYSICAL](PHYSICAL.md) for the switch architecture and its attribution to [Stérin's draft](../sources/computation.md), [DERANDOMIZATION](DERANDOMIZATION.md) for deterministic directional steering and absorption, [BALANCED](BALANCED.md) for the stopped approach, launch and endpoint, and [RECORDS §1](../space/RECORDS.md#1-deterministic-simulator) for the uniform upper bound. This is a written proof proposal, with very large polynomial exponents.

## 1. Result

For positive $n$-bit $X$ take $T(x)=(3^e x+e)/2$ where $e=x\bmod2$. Write $Q_j$ for the number of odd departures strictly before time $j$ and $b(n)=\lceil\log_2(n+1)\rceil$. For each fixed positive integer $C$ define the condition
$$
   |Q_{i+l}-Q_i-l/2|\le C\sqrt{l\,b(n)}
     \qquad (0\le i\le i+l\le n).                                    \tag{1}
$$
Consider the total language of inputs satisfying (1) for which $T^n(X)$ is odd.

* It is in uniform deterministic logarithmic space.
* For every sufficiently large fixed $C$ it is L-hard, and even L/poly-complete, under **nonuniform TC⁰ many-one reductions**. For a uniform L source the reduction circuits have deterministic polynomial-time generators. Their outputs always satisfy (1), including rejections.
* For each fixed $a>0$, taking $C$ sufficiently large makes the fraction failing (1) at most $O(n^{-a})$. Consequently this is worst-case hardness on a set that passes a high-probability test. There is no assertion about typical computational difficulty.

Indeed for $l\ge100 C^2 b(n)$, (1) gives the test in BALANCED §1. This proves the trajectory bounds there, including contraction on every such interval by a factor at most $2^{-l/30}$, above a floor of $2^{n/2}$ for all large $n$. Apply the simulator and overflow rule of BALANCED §2 and check (1) directly by squaring, using repeated simulations in logarithmic space. The density estimate follows from the independent fair first $n-1$ parities and Hoeffding's inequality over all intervals, allowing the remaining parity to contribute $1/2$ in absolute centered count.

We prove hardness by a modified compiler in §2–6 below.

## 2. Shorter supporting words with all-window control

Use $w\ge\max(2m,g)$ for $m$ slots and $g\ge1$ switches, $h=\lceil\log_2 w\rceil$, and $L$ a sufficiently large even polynomial in $w$ as in DERANDOMIZATION. The physical time of one steering block will be $L$. There are at most $w$ physical arms at any time, including both copies of unaffected slots. Each has its current record $b_i+3^{a_i}H$ in the common unread variable. All exponents are integers bounded by a fixed polynomial and each arm separately has independent fair departures when the unread bits are fair.

The following oracle accepts any subset of arms with exponent separations greater than $L$ and a rational vector $\lambda$ on this subset. It returns a word of $L$ bits. Let $z_i$ denote each centered odd count in the block. Then
$$
 \lambda\cdot z\le-\|\lambda\|_2,\qquad
 |u-l/2|\le C_0\sqrt{l h}\quad\text{on every interval in the block}      \tag{2}
$$
for **all** arms in the second inequality, with $u$ the interval count. The fixed integer $C_0$ can be taken as large as needed below. The oracle runs in deterministic polynomial time.

Here are details for the extra interval requirement. Use DERANDOMIZATION §1–3. An exceptional word of $t+1=O(h)$ bits is prescribed after reaching a good date, with at most one such word per phase and at most $100w^2$ phases. After each such word insert $w^8$ ordinary steps before beginning the next phase. This still leaves the prescribed prefix shorter than $L/20$ for the choice there, since $L\ge w^{2K_0+20}$ with $K_0>20$.

On all ordinary steps, including these insertions, record the parity in a retained sequence for each arm. Skip each exceptional word entirely in these sequences. Forecast every violation of $|u-l/2|\le C'\sqrt{lh}$ on the retained sequences through an imagined total of $L$ retained steps. Use the conditional binomial probabilities for future retained bits. Their initial sum is at most $2wL^2\exp(-2(C')^2 h)$, so choose a fixed $C'$ to make this sum times $2wL$ smaller than $o(1)$. Subtract $2wL$ times the sum of these forecasts from the adjusted score in DERANDOMIZATION throughout, including the balancing suffix. On an ordinary step each forecast is a martingale under a fair bit. On a skipped word no forecast changes. In particular the maximizing choice of an exceptional word still gives its full gain, and at inserted ordinary steps one can optimize score minus forecasts with nonnegative gain. All phase estimates and the final count penalty in that proof remain valid. The final score exceeds $w$ after penalties and cannot exceed $wL/2$ before penalties. Thus no completed retained interval has failed. Forecasts for unused future positions can simply be discarded.

Any original interval shorter than $w^8$ meets at most one skipped word. This costs at most $\min(l,t+1)/2=O(\sqrt{lh})$ in centered count. A longer interval loses at most $100w^2(t+1)=O(\sqrt l)$ steps in total. The retained part is itself contiguous. This proves (2), increasing $C_0$ as required. The zero direction may be replaced by any single included coordinate, or all steps taken by ordinary conditional expectations if the subset is empty.

## 3. Slow steering of moving positions

Use the constants
$$
 U=(wL)^{12},\quad R=U^2,\quad D=U^{11},\quad N=D^2,\quad
 B=U^{12},\quad F=U^{14},\quad J_*=U^5 .
$$
Use three steering stages per gate. Each has exactly $N$ blocks, or $P=NL$ physical steps. In a stage write $p_i(r)=a_i(r)-(\text{clock at block }r)/2$ at block boundaries $0\le r\le N$. Then $p_i(r+1)-p_i(r)=z_{i,r}$, its centered block count. Assign an affine target path $\tau_i(r)$ to each arm, starting at its actual position. Assume total target travel at most $4D$ per arm, so its constant block velocity satisfies $|\nu_i|\le4D/N$.

In an ordinary stage all arms are included. In a stage with spectator copies keep one fixed representative of each pair included. Include the other arm also whenever their absolute position difference exceeds $L$ at the start of the block. The two targets of a pair must have the same endpoint. All included pairs of arms must have separation greater than $L$. In §5 we check this condition by induction, using the bounds on all prefixes proved here.

Set
$$
 \mu=Lh/U,\qquad \alpha=4w\mu,\qquad \beta=\alpha L .
$$
For an included arm use the prescribed drift and allowance
$$
 m_{i,r}=\nu_i-\mu\,\operatorname{sgn}(p_i(r)-\tau_i(r)),\qquad
 c_{i,r}=0.
$$
At an omitted arm take $m_{i,r}=0,\ c_{i,r}=\beta$. Use $\operatorname{sgn}(0)=0$. Thus $|m_{i,r}|\le 2\mu$ and the Euclidean norm of the drift vector is at most $\alpha$. The numbers are rational and $0<\alpha<1$. We shall choose words such that (2)'s interval restriction holds in each block and, simultaneously, for each arm and every interval $I$ of $s$ complete blocks,
$$
  \left|\sum_{r\in I}(z_{i,r}-m_{i,r})\right|
       \le C_1\sqrt{s L h}+\sum_{r\in I}c_{i,r}.                     \tag{3}
$$

### A rational potential for all partial sums

The following construction avoids any assumption of independence between arms. For each arm, interval $I$ and sign $\sigma=\pm1$, start one account at one. Pick a positive dyadic $\theta$ between half and all of
$$
             \frac{1}{1+C_0}\sqrt{\frac{h}{sL}},\qquad q=1+\theta .
$$
Use that account's $\theta,q$ for all its blocks. At a block of the interval multiply the account by
$$
  \frac{q^{\sigma z_{i,r}}}{E_\theta+\sigma\theta m_{i,r}
                                    +\theta c_{i,r}+\theta^2 L},
  \qquad
  E_\theta=q^{-L/2}\left(\frac{1+q}{2}\right)^L .                   \tag{4}
$$
The denominator is positive for large $w$. Indeed $E_\theta\ge1$ is the exact expectation of $q^{\sigma z}$ on a fair block and $m_{i,r}=o(1)$. Leave accounts unchanged outside their intervals.

Add a penalty $W=w^{10}N^3$ per violation of (2)'s interval bound by any arm in any block. Before fixing a block use the fair forecast of these penalties inside that block. Use the unconditional fair forecast for future blocks. It is independent of the entering records. Take $C_0$ large enough, after fixing the polynomial exponents of $L,N$, that the initial sum of all forecasts is $o(1)$ by Hoeffding. The initial total of accounts and forecasts is below $W$.

At a new block let $A$ denote each active account's current value and $d$ its denominator in (4). Consider two ways of filling the block.

1. Use fair bits. The expected account multiplier is $E_\theta/d$. The local penalties have exactly their forecast expectation.
2. Use a word of (2) on the included arms for the direction with coordinates
$$
               \lambda_i=\sum_{\text{active accounts of }i}
                                  A\sigma\theta/d .
$$
There are no local penalties. For every arm, included or omitted, the resulting word satisfies
$$
 q^{\sigma z}\le 1+\sigma\theta z+ 4\theta^2 L^2 e^h .
$$
Indeed $|\theta z|\le h$ by (2) for the full block, $|\log q-\theta|\le\theta^2/2$ and $|z|\le L/2$.

Mix the second choice with probability $\alpha$ and the first with probability $1-\alpha$ solely to compare expected values. Since $4\alpha L e^h\le1$ for large $w$, the expected numerator in (4) is at most
$$
                  E_\theta+\alpha\sigma\theta z+\theta^2 L
$$
with $z$ from the second choice. For omitted arms $\alpha|z|\le\beta=c_{i,r}$, paying for the middle term. Summing the remaining account changes over included arms gives at most
$$
             \alpha\lambda\cdot z-\lambda\cdot m\le0
$$
by (2) and $\|m\|_2\le\alpha$. Thus the expected total cannot increase. The future penalty forecasts remain unchanged under both ways of filling the block.

Select the better of the supporting word and a deterministic word attaining at most the fair expectation. The latter is obtained one bit at a time by minimizing conditional expectation. Each term in (4) uses the binomial law of the remaining count of one arm. Each local interval penalty is a binomial tail with any already prescribed count. The denominator and starting value of each active account are fixed before the block. Hence all needed quantities are rational with polynomial bit lengths. Products across blocks, and sums over the polynomial number of intervals, also have polynomial bit lengths. This procedure keeps the total below $W$ and prevents every local violation.

Finally, $\log E_\theta\le L\theta^2/8$ by Hoeffding's exponential moment bound. For the denominator $d$ of (4),
$$
 \log d\le \log E_\theta+
    (\sigma\theta m+\theta c+\theta^2L)/E_\theta
 \le \sigma\theta m+\theta c+3\theta^2 L .
$$
The last step uses $|m|\le1,\ \theta\le1$ and $1-1/E_\theta\le\log E_\theta$. The log numerator is at least $\sigma\theta z-\theta^2L$. At the end of the interval the account is below $W$, giving
$$
 \sigma\sum_{r\in I}(z_{i,r}-m_{i,r})
    \le (\log W)/\theta+4s\theta L+\sum_{r\in I}c_{i,r}.
$$
As $\log W=O(h)$, this proves (3). The same proof works after every prefix for all intervals already ended. It needs no separation hypothesis on future blocks.

## 4. What the drift guarantees

Within an interval of $s$ successive included blocks of a given arm, subtract the target velocity from the position changes. Its position error $e=p-\tau$ is pulled toward zero at speed $\mu$ per block, with cumulative noise at most $C_1\sqrt{s Lh}$ by (3). While the error has one strict sign its increase in absolute value in that direction is at most
$$
            -s\mu+C_1\sqrt{sLh}\le C_1^2 Lh/(4\mu)=O(U).
$$
At a sign crossing or a departure from zero its size is at most $L$ after the crossing step. Taking the last such crossing proves that over any interval of continuous inclusion the absolute error is bounded by its initial size plus $O(U)$, uniformly at every boundary.

This bounds every permanently included arm by $O(U)$ since its initial error is zero. A secondary copy is bounded the same way up to its first omission. At that date its actual distance from the representative is at most $L$, so their target distance is $O(U)$. This target distance can only decrease because the two affine targets end together. At every later omission the secondary error is again $O(U)$ by comparison with the representative. Its next step adds at most $L$. Restarting the continuous-inclusion bound just after the last omission proves
$$
              |p_i(r)-\tau_i(r)|=O(U)                                \tag{5}
$$
at every boundary on all arms. There is no accumulation per omitted block.

We next prove a square-root count bound over any interval of $s$ blocks, with physical length $l=sL$. If $l\ge U^2/h$, (5) and the target motion bound give
$$
 |p_i(r+s)-p_i(r)|\le O(U)+4Ds/N=O(\sqrt{lh}),
$$
since $D=\sqrt N$ and $s\le N$. If $l<U^2/h$, the drift cost $2s\mu\le2\sqrt{lh}$ is admissible. This proves the bound by (3) on any fully included interval. Even with omissions the allowance $s\beta$ is admissible for $l\le L^2$, since $s\le L$ then and $L\beta=o(1)$.

For the remaining intervals with omissions and $l>L^2$, split before the first and just after the last omitted block of the arm. Both outer pieces are wholly included. In the middle, subtract the increment of the representative. The discrepancy is at most $3L$, by distance at most $L$ at entry and $2L$ at exit. The representative satisfies the fully included bound. This proves the claim for every block interval. Adding the two possible partial blocks using (2) yields
$$
                   |u-l/2|=O(\sqrt{l h})                            \tag{6}
$$
on every physical interval in the stage. Here and below the finitely many errors from splitting an interval are summed by Cauchy–Schwarz.

## 5. A gate with three slow steering stages

Keep the initial forms $3^{iD}H_0$, ordered by slots at gate boundaries, with positions $p_i=iD+O(U)$. Each gate has the following stages. All constants in the $O(U)$ boundary bound can be chosen from (5), which starts each stage's error at zero and so does not charge prior errors again. Intercepts and position bookkeeping are exactly those of PHYSICAL §2.

**Approach.** Interpolate all actual positions to the grid, replacing the selected two endpoints by points $R$ on either side of their grid midpoint. This is one slow steering stage of duration $P$. All target gaps are at least $2R$ for sufficiently large $w$ and all actual gaps exceed $L$ by (5). This can be checked inductively at block starts. The selected exponent gap is now $2R+O(U)$, and all other gaps are $\gg D$.

The displacement in the selected relation $Y=3^d X+c$ is integral as in PHYSICAL (4) and satisfies $\log(2+|c|)=O(R)$. Here is a useful general estimate. With (6), the multiplier on an interval of length $l$ is bounded by
$$
       2^{-l}3^{l/2+O(\sqrt{lh})}\le 2^{O(h)-\delta l},
       \qquad \delta=(1-\tfrac12\log_2 3)/2>0 .                       \tag{7}
$$
Thus additive contributions measured from zero within the segment are polynomial in $w$ by summing suffix multipliers. The same estimates hold on any fixed number of concatenated segments satisfying (6). A completed stage of length $P$ has multiplier below $1/2$. In particular the contributions on the fixed history at gate boundaries stay polynomial, starting at zero, since each completed gate below has this contraction and a polynomial additive contribution. Within the current approach they are therefore also polynomial, proving the displacement bound.

**Tie, switch and launch.** Use [BALANCED §3 and §6](BALANCED.md), replacing the bin restrictions with (6) on every interval of each sampled or optimized segment. As there, use $J_*=U^5$ steps to achieve absorption and truncate one step before it. Append the four exact steps to get a tie of unit offset. Use the seven-step switch $74+\epsilon,75+\epsilon$, followed by one step taking the lower output even to get gap one. Force the gap to reach $R$ before zero within $J_*$ steps. The two stopped words satisfy (6), and so do the bounded-length exact pieces with an adjusted constant. The deterministic arguments there carry over directly, using the conditional forecasts of **all interval violations** instead of full-bin violations. A fresh segment of length at most $F$ has total expected violation count at most
$$
                      2w F^2\exp(-2C_2^2 h)
$$
for a threshold $C_2\sqrt{lh}$. Choose the fixed $C_2$ so this is smaller than each required inverse polynomial. Truncation preserves the requirement on all retained intervals. None of these segments uses the skipped-word rule in §2. The duration is $O(J_*)=o(D)$ and unaffected copies have initial separation at most $O(J_*)$ within their groups. No finer control of this separation is needed.

**Separation.** Interpolate from all actual positions at this instant to grid points $iD$, directing both versions of each spectator to the same grid point. The selected pair starts in the proper exponent order at gap $R$ and ends with target gap $D$. Distinct groups including the two selected positions have target separations at least $R$ throughout by linear interpolation. Their actual gaps are therefore greater than $L$ at block starts by (5). The omission rule of §3 ensures the same for all included copies within groups. Each arm travels at most $4D$ in target distance. This second steering stage takes $P$ steps. Crucially, each spectator pair now has exponent gap $O(U)$ by (5), despite the length of the steering.

**Common merger.** Use a final $F$-step block as in DERANDOMIZATION §5, with (6) enforced by the same forecasts as for the stopped words. The first $B$ bits can still give deviations at most $U^{25/4}$ and new additive terms at most $U^{25/2}$. We check the altered time scales in the cut estimate explicitly.

At the start of the seven exact steps each unaffected pair differed by $\Delta=\pm3^{a_i-a}$ with $|a_i-a|=O(wD)$. The time from that start to the beginning of the $B$-bit block is now $l_0=P+O(J_*)$, **larger** than $B$. At the cut use total counts $q_1\ge q_0$ since the switch. Both equal $(l_0+B)/2+O(\sqrt{(l_0+B)h})$ by (6) over a fixed number of segments. Their difference is $g=O(U^{25/4})$ by the pre-block gap $O(U)$ and the prescribed deviations in the $B$ bits. The ordered displacement $d=Y-3^g X$ is integral by PHYSICAL (5), since $q_1>|a_i-a|$. In $d/3^g$ the switch-start term
$$
                       2^{-l_0-B}3^{q_0}\Delta
$$
is exponentially small by (7) and $wD=o(P)$. Additive terms from the $l_0$ steps are polynomial by (7), and their subsequent multipliers over $B$ steps are exponentially small. The two new additive terms are bounded by construction. Thus
$$
                    |d|/3^g=O(U^{25/2})
$$
exactly as needed in DERANDOMIZATION (6).

The remaining $F-B$ bits merge all copies with the same pair accounts as there. Include the new interval penalties with weight one on the first segment and $F$ on the second. The initial-budget estimates are unchanged. At the end, displacements of individual positions over the merger are $O(\sqrt{Fh})=o(D)$ by (6). Therefore different groups remain ordered. The two settings of each spectator give one and the same affine record in the suffix.

**Restoration.** Interpolate from the post-merger positions to the grid using the third duration-$P$ stage. All gaps are $\gg D$. This recovers the gate boundary requirements. Every segment has (6), hence so does the whole gate, proving also the bound on canonical additive terms used at the next approach.

## 6. Packing and the full clock

The gate duration is $3P+F+O(J_*)$ and the number of stages and auxiliary segments in each gate is bounded by an absolute constant. Each gate starts from the same ordered slot list for every previous switch setting. The substitutions and polynomial-size rational encoding of [PHYSICAL (1)–(2)](PHYSICAL.md) therefore hold with the new clock. The centered boundary errors are $O(U)$. All absolute exponents stay bounded by $O(wP+wD)$, a fixed polynomial justifying the short-word oracle. If the spacings are needed, $t_{j+1}-t_j=3P+F+O(J_*)$ and $a_{j+1}-a_j=(t_{j+1}-t_j)/2+O(wD)$, so the same decoder inequality holds.

For an interval across multiple gates there are at most two partial gates. For all the complete gates **as one interval**, the cumulative centered count is the final position minus the initial position of the occupant, of magnitude $O(wD)$. With just one completed gate we already have $\sqrt{Ph}=D\sqrt{Lh}\gg wD$. This proves (6) for the entire program with one fixed constant.

Finally take the logspace program of [REDUCTION §1](REDUCTION.md) and the exact padding and orientation of [BALANCED §5](BALANCED.md). The two possible terminal exponents are distinct. At most $O(\log w)$ additional steps, including the six initial steps, give parity readout at exactly the bit length. Even an arbitrary interval of $O(h)$ steps has centered count at most $O(\sqrt{lh})$ for its length $l$. As $w\le n$, the resulting seeds satisfy (1) for one sufficiently large absolute $C$. The polynomial-time generator and the nonuniform TC⁰ many-one reduction use the same arithmetic as in those notes. No choice of compiler constants depends on the values of the controls. This proves the stated result.
