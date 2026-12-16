# A summable two-pair bound without a power loss

**PROPOSED, conditional on the affine pair estimate (P) of [Gradient](GRADIENT.md).** We use the common binary registration of [Two groups](../dual/TWOGROUP.md), the first-contact division of [Cross](../dual/CROSS.md), and the trit numerator comparison in [lean_assurance_lab, paper 355, C1356](https://rstation.ai/problems/collatz/papers/355). The last comparison is proved here in the needed range. The estimates below do not use the Brownian stage comparison or a quantitative clock theorem. The only external probability estimate needed is (P), which we take as stated without independent certification.

## 1. Estimate and sum over the grades

Let $R$ be large, $Y\ge2^R$, and $y$ uniform in $[Y,2Y]$. Let $m,h$ be positive integers with
$$
        1\le m\le R/100,\qquad |h-m\log_2 3|\le10,\qquad
        \lambda=3^m2^{-h}.
$$
For the shortcut map start one pair at $\lfloor y\rfloor+a_i$, the other at $\lfloor\lambda y\rfloor+b_i$, $i=1,2$, where the integer offsets satisfy the following rule for some integer $w\ge1$.

* Each $a_i$ is any measurable function of $y\bmod2^w$, and each $b_i$ any measurable function of $\lambda y\bmod2^w$. The remainders include the fractional parts.
* All four offsets have absolute value at most $2^w$. For fixed offsets of size at most $K$ one can take $w=\lceil\log_2(2+K)\rceil$.

The shifts need not preserve uniform measure. Replacing the size bound by $2^{Cw}$ with a fixed $C>1$ only costs a factor depending on $C$, by increasing $w$. A counted merger inside a pair means equality of states and cumulative odd counts at the same date. Write $P_m$ for the probability that both pairs fail to merge internally through $\lfloor R/4\rfloor$. Then
$$
 \boxed{\quad
 P_m\ll w^5
 \begin{cases}
    \displaystyle\frac1{m^2}
          \left[(m^2/R)^{3/4}+\frac{\sqrt{\log(2m)}}{\sqrt R}\right],
                                  &1\le m\le\sqrt R,\\[6pt]
    R^{-1},                       &\sqrt R<m\le R/100 .
 \end{cases}
 \quad}                                                         \tag{1}
$$
The absolute implied constant is ineffective only to the extent that (P) is. The exponent $3/4$ in the continuation can be replaced by any fixed exponent strictly between $1/2$ and $1$, with the corresponding change of constant. For coincident multipliers use the single-pair bound $P_0\ll w/\sqrt R$.

In particular for nonnegative weights $\omega_m$ with $\sum_m\omega_m\le1$ and $\max_m\omega_m\le C/\sqrt R$,
$$
                  \sum_m\omega_m P_m\ll_C w^5/R                 \tag{2}
$$
on the stated range including zero. Indeed $\sum_{m\le\sqrt R} m^{-1/2}\ll R^{1/4}$ and $\sum_{m\ge1}\sqrt{\log(2m)}/m^2<\infty$. The constants in (1) are uniform if the real interval is at a larger height. For a label comparison, auxiliary choices of bounded offsets can be integrated after the estimate as in [Middle §3](../dual/MIDDLE.md).

## 2. Registration and bounds on the offsets

If $w\ge\sqrt R$, (1) and the single-pair bound are trivial. Assume $w<\sqrt R$ henceforth. Use a complete binary period, paying an absolute factor as in Two groups §2. In detail, translating $y$ by $2^{h+\lfloor R/4\rfloor}$ translates each group by a multiple of $2^{\lfloor R/4\rfloor}$, preserving all the tested mergers. The period is much smaller than $Y$ for large $R$. Equivalently set
$$
        y=B+2^h U,\qquad 0\le B<2^h ,
$$
with $B$ uniform real and $U$ independently binary Haar. This expression specifies the integer starts by using $\lfloor B\rfloor+2^h U$ and $\lfloor\lambda B\rfloor+3^m U$, respectively. Each unshifted integer separately is Haar. Revealing the low $w$ bits of that integer and its real fractional part fixes its offsets, after which the shifted starting integer has fresh upper bits. For the second group this also follows given $B$, since the slope $3^m$ in $U$ is odd. For the first group, when $h\ge w$ the offsets are already known from $B$. Run the first group for $h$ steps before starting the second. At common date $s$, actual dates are $l_i=h+s$ in group one and $l_i=s$ in group two. In this note $i$ can index any of the four arms. The grades are $G_i=p_{h+s}$ in the first group and $G_i=m+p_s$ in the second, with counts taken on the actual inputs. Once $B$ and the first $s\ge w$ bits of $U$ are known, each current arm is $3^{G_i}$ times the unread quotient plus an integer. Its next parity is a predictable permutation of one fresh fair bit. Work to common horizon $H=\lfloor R/8\rfloor$, which is inside the requested deadline.

For any pair of current grades with gap $g\ge0$ write the higher state as $3^g$ times the lower plus $c$ and set $V=|c|/3^g$. We use
$$
          \Pr(\text{no counted merger in the next }t
                           \mid\text{current history})
             \ll\frac{1+g+\sqrt{\log(2+V)}}{\sqrt{1+t}}.         \tag{P}
$$
For cross pairs use the registered grades. This is (P) of Gradient since the lower state is Haar in the unread quotient.

We first note the single-pair estimate $P_m\ll w/\sqrt R$, also valid for $m=0$. Reveal the low $w$ bits and fractional part of the first unshifted start. Both offsets are fixed, and after $w$ steps the grade gap is at most $w$. The two states are affine in the unread quotient with odd slopes and intercepts $\exp(O(w))$ in absolute value. Apply (P) through the remaining dates. We can therefore assume $m\ge C_0 w^2$ for a sufficiently large absolute $C_0$ and increase $C_0$ to meet any absolute lower threshold for $m$. Otherwise the single-pair estimate implies (1) for $m\le\sqrt R$, and for $m>\sqrt R$ the right side dominates a constant.

For $s\ge m$ write the current states formally as
$$
             Z_i(s)=3^{G_i}2^{-s}(U+B/2^h)+C_i(s).
$$
In this equation the common factor is used only to cancel it on taking a relative difference. Concretely $C_i$ is the ordinary real affine offset $R_{l_i}$ plus the launch rounding and fixed offset multiplied by the real gain $M_{l_i}=3^{p_{l_i}}2^{-l_i}$. Thus
$$
     |C_i|\le R_{l_i}+(1+2^w)M_{l_i},\qquad
     V\le |C_i|+|C_j|,\qquad
     \sup_{s\ge m}\mathbb E\sqrt{|C_i(s)|}\ll1 .                \tag{3}
$$
For the last assertion, the first $w$ dates give quantities at most $\exp(O(w))$ deterministically. On the fresh suffix of length $l-w$ the expected square root of the multiplier is $\beta^{l-w}$ with $\beta=(1+\sqrt3)/(2\sqrt2)<1$, and the expected square root of its affine offset is bounded by the affine recursion. The initial terms are absorbed since $l\ge m\ge C_0 w^2$. Thus $\mathbb E\sqrt{R_l}\ll1$ in this range as well. In particular
$$
       Z_*=\sup_{s\ge m,\ i}|C_i(s)|/(1+s)^4,\qquad
                      \mathbb E\sqrt{Z_*}\ll1.                  \tag{4}
$$
All suprema may equally be restricted to the horizon. These estimates control **relative** intercepts even near the registration scale $m$.

## 3. A bound while the two groups have separated grades

For $s\ge m$ let $L_s$ denote the event that both pairs are internally unmerged at $s$, and that at every common date $u\in[m,s]$ all grades of group two exceed all grades of group one by more than $u^{1/4}$. Denote the two signed internal gaps by $D_1,D_2$. We claim
$$
     \Pr(L_s)\ll w^2/s,\qquad
     W(s):=\mathbb E[\mathbf1_{L_s}|D_1(s)D_2(s)|]\ll w^2
                  \quad(m\le s\le H) .                          \tag{5}
$$
For the proof it suffices to bound both quantities on the dyadic dates $s=2^j m$ and use monotonicity for the probability. The estimates below for changes over a doubled interval apply unchanged to a final shorter interval for $W$.

**Initial cost.** The first group survives its $h$ initial steps with probability $O(w/\sqrt m)$, on information in $B$. Given $B$ the second group survives to $m$ with probability $O(w/\sqrt m)$ by the same single-pair argument, uniformly even given the low $w$ bits of $U$. Thus $\Pr(L_m)\ll w^2/m$. The expected square of either internal gap at $m$ on $L_m$ is $O(w^2)$. For the first group's initial gap at common date zero, the squared bound before imposing second survival is
$$
      O\left(w^2+\sum_{j<h}w/\sqrt{1+j}\right)=O(w\sqrt m),
$$
by stopping the gap martingale after the first $w$ actual bits at the first counted merger or date $h$. Multiply by the conditional probability of second survival. The changes of either gap in the first $w$ common dates cost at most $w^2\Pr(L_m)\ll w^2$ in squared expectation on $L_m$. For either group's further gap increment from $w$ to $m$, stop its martingale at the second group's merger or $m$, whichever comes first, leaving the increment zero if already merged in the second group. Conditional on $B$ and the first $w$ bits the squared expectation is bounded by $\sum_{j<m}O(w/\sqrt{1+j})=O(w\sqrt m)$ by (P) at common date $w$. On the event of interest there was no stopping before $m$. Multiply by the probability of the first group's initial survival. This proves the squared bounds and $W(m)\ll w^2$.

**Cancellation of the cross products.** Fix $m\le t\le H$ and dates in $[t,2t]$ up to the horizon. Let $E_i(u)$ be the centered parity of arm $i$ at date $u$, with values $\pm1/2$. For any fixed $A>0$, except on a set of probability $O_A(t^{-A})$, every cross pair $i,j$ satisfies
$$
         \left|\sum_{u\in I} E_i(u)E_j(u)\right|
                           \ll_A t^{1-1/20}                    \tag{6}
$$
for every subinterval $I$ on which $L_u$ holds. The same exceptional cost allows us to assume throughout the stage
$$
     |D_i(u)|\ll_A\sqrt{t\log t},\qquad
            |C_i(u)|+R_{l_i}\le t^{C_A} .                       \tag{7}
$$
Here $D_i$ ranges over the internal gaps in the first bound, and $i$ over the four arms in the second. These follow from the marginal binomial tails after the first $w$ bits and (3), since $w\le\sqrt{t/C_0}$. Also bound the offset of the suffix after the initial $w$ steps by $t^{C_A}$ by its half moment. Assume for each arm its suffix count is at most $0.6(l_i-w)$, and in group one $p_{h+u}\ge m+w$. The latter uses $h+u\ge(1+\log_2 3)m-O(1)$, so these count exclusions have exponentially small cost in $t$.

To prove (6), start a block of $b=\lfloor t^{1/5}\rfloor$ steps at any one date $u$. On $L_u$ the higher arm is in group two, with own count $p=p_u$ and cross gap $g=m+p-p_{h+u}^{\rm low}>t^{1/4}$. For the high arm use only the suffix after its first $w$ actual steps, of length $l=u-w$ and count $p'$. On the good conditions $g\le p'\le0.6l$, so $3^g\le2^l$. Its suffix numerator $N$ satisfies
$$
              0\le N\le t^{C_A}2^l,\qquad
                                N\equiv2^l c\bmod 3^g
$$
by the affine equation on the suffix, subtracting the multiple of the lower state. At fixed $p'$, the suffix word is determined by $N$, since its input class modulo $2^l$ is $-3^{-p'}N$. Each suffix word has probability $2^{-l}$ by the fresh upper bits after the adaptive offsets have been fixed. Thus for fixed $p',g$ and specified $c$ the joint probability on these current bounds is $O(t^{C_A}3^{-g})$. This is an unconditional estimate before fixing the current history. It also holds when imposing $L_u$.

Since $|c|\le 2t^{C_A}3^g$ and $2^b\le3^g$, each residue of $c$ modulo $2^b$ has mass $O(t^{C'_A}2^{-b})$ after summing over $p',g$. More precisely this bound holds even when the chosen residue may depend on $p',g$. Given the history the lower state is Haar, and the two next $b$-bit residues are $x,3^g x+c$. Thus the mass on each pair of residues, with the current bounds, is $O(t^{C'_A}2^{-2b})$. By the parity bijection the two words obey this same upper bound. For independent fair words the probability that the product sum exceeds $b^{3/4}$ in absolute value is $O(e^{-c_1\sqrt b})$ by the bounded-variable tail bound. The polynomial factor and a union over all block starts and cross pairs preserve arbitrary inverse powers. Partition any interval $I$ into complete blocks and one remainder. This gives (6) since $t b^{-1/4}+b\ll t^{1-1/20}$. Only current prefix conditions were used in the comparison of the two words.

**Drift of the product.** For one internal gap, the expected number of departures from zero in the next $t$ dates, given the present state with $V\le t^{C_A}$, is $O_A(\sqrt{\log t})$. Indeed wait for the first gap zero in this period. At this time the state difference is an integer $c'$, and the expected number of further departures is at most $A(c')\ll\sqrt{\log(2+|c'|)}$ by Gradient §2. If the initial lower and higher arms have future multipliers $M_1,M_2$ and offsets $R_1,R_2$ at this tie, then $M_1=3^g M_2$. Hence $|c'|\le V M_1+R_1+R_2$. The maxima of the multipliers and offsets over these $t+1$ possible times have expected square roots $O(1+t)$ by the uniform half moments, even given the entry history. Jensen's inequality gives the asserted logarithmic cost.

Write $Y_i=|D_i|$ for the two internal gaps, $\Delta$ for a one-step increment and $J_i$ for the indicator of a departure from gap zero. Its occurrence is determined before reading the next bit. Thus $\mathbb E[\Delta Y_i\mid\text{past}]=J_i$. On the surviving portion of the stage, the two terms $Y_1\Delta Y_2+Y_2\Delta Y_1$ in the product increment consequently have expected sum equal to that of $Y_1J_2+Y_2J_1$. The tested event at each date is $L_u$, known before the bit. For the remaining term $\Delta Y_1\Delta Y_2$, each $\Delta Y_i$ equals a signed $\Delta D_i$ except for an error bounded by $2J_i$, using a fixed sign at zero. Each sign changes at most twice per zero departure plus two end changes. Therefore (6) bounds the absolute value of the sum of these product increments on the surviving portion by
$$
                 C_A t^{1-1/20}\left(1+\sum_u(J_1+J_2)\right).
$$
Indeed on intervals of constant signs $\Delta D_1\Delta D_2$ is a sum of four cross products with signs. The event $L_u$ cuts out an initial interval of the stage. The same bound covers the drift terms with $J_i$ by (7). On the exceptional set the total cost is at most $O(t^2)$ deterministically. We may take $A$ arbitrarily large. Apply the departure estimate at the entry date $t$ on the good current intercept bounds, using the deterministic estimate otherwise. On stopping we can discard the nonnegative terminal product. Hence for some absolute $\delta>0$,
$$
                 W(2t)\le W(t)+C t^{1-\delta}\Pr(L_t)+O(t^{-3}). \tag{8}
$$
For example $\delta=1/40$ suffices.

If both gaps at $t$ exceed $\epsilon\sqrt t$, the probability of this event together with $L_t$ is at most $W(t)/(\epsilon^2 t)$. Otherwise apply (P) to a smaller gap from $t$, excluding the same bad current intercepts. For small enough fixed $\epsilon$ and all sufficiently large $t$ this gives
$$
                   \Pr(L_{2t})\le C W(t)/t+
                              \tfrac14\Pr(L_t)+O(t^{-3}).         \tag{9}
$$
On the dyadic sequence $t_j=2^j m$, (9) bounds $t_j\Pr(L_{t_j})$ by a constant times $w^2+\max_{i\le j}W(t_i)$. By (8) each next value of this latter quantity increases by a factor at most $1+C t_j^{-\delta}$ after enlarging the constant. Their product is bounded. This proves (5).

## 4. Cost of the first loss of separation

Take a deadline $m\le T\le\min(m^2,H)$. Stop at the first date $\sigma\in[m,T]$ of loss of strict group separation in §3, or at $T$ if none occurs. Keep only histories with both pairs internally surviving to $\sigma$. At a loss after $m$ the groups are still strictly ordered, since each grade changes by zero or one, and the separation threshold before this step exceeds one. Loss at $m$ has probability $O(e^{-c m})$ by the marginal binomial tails, since the expected separation before the first-bit allowances is $m-h/2\gg m$.

We claim that losses after $m$ and through $T$ cost $O(w^2/m^2)$ in probability and $O(w^2)$ in the expectation of the squared grade diameter at the loss. When $T=m^2$, the same two bounds hold for histories retained without a loss. Write $\mathcal M_i(s)=p_{l_i}-l_i/2$. For $m\le t\le m^2$ and $v\ge1$, the following maximal estimate holds:
$$
 \Pr\{L_t,\ \max_{t\le u\le2t,\ i}|\mathcal M_i(u)|>v\sqrt t\}
       \ll (w^2/t)e^{-c v^2} + e^{-c v^2\sqrt{t/m}} .          \tag{10}
$$
To prove it split the path backwards into dyadic intervals with starts $t,\lfloor t/2\rfloor,\lfloor t/4\rfloor,\ldots$ until the next start would be below $m$. On an interval starting at $a\ge m$ and of length at most $2a$, allow centered fluctuations $c_0 v\sqrt t(a/t)^{1/4}$ with $c_0$ small. Since $L_t$ implies $L_a$, by (5) and the fresh fair marginal bits the cost is $O((w^2/a)\exp(-c v^2\sqrt{t/a}))$ using the martingale maximum inequality. Summing gives the first term of (10). The initial piece through the last of these starts, of total length $O(m)$ including registration, has the second cost by the unconditional marginal tail, allowing the initial $O(w)$ bits. The sum of all allowances is at most $v\sqrt t$. This proves (10), also with any fixed positive lower bound for $v$ by changing the constants.

On a dyadic interval $(t,2t]$ with a first loss, $L_t$ holds and the maximum in (10) is at least $c_1 m$, since $m-h/2\gg m$ and $(2t)^{1/4}=o(m)$. The probability is therefore
$$
                  O((w^2/t)e^{-c m^2/t}+e^{-c\sqrt m}).
$$
The squared grade diameter at the loss is bounded by a constant times $m^2$ plus the square of the same maximum. Integrating (10) above the threshold gives the same estimate multiplied by $O(m^2)$ after decreasing $c$. Summing for $t=m,2m,4m,\ldots$ through $m^2$ proves the loss bounds. For no loss through $m^2$ use (5) and integrate (10) at $t=m^2$, treating the range $v\le1$ by (5).

When $m>\sqrt R/8$, take $T=\min(m^2,H)$. The cost of survival without a loss through $T$ is $O(w^2/T)$, and the loss probability is $O(w^2/m^2)$. Both suffice for (1). Henceforth $m\le\sqrt R/8$. Then $T=m^2\le H/4$ for large $R$. The loss at date $m$ itself, for which ordering is not assured, costs $O(e^{-c'm}/\sqrt H)$ for survival to $H$ by (P) on one internal pair from date $m$. Indeed the current gap is $O(m)$, and $\log(2+V)$ has bounded expectation by (3). Apply Cauchy–Schwarz to its square root on the exceptional event.

Let $E$ denote the remaining retained event at the stopping time $\sigma$, and let $D_*$ denote the diameter at that time. We now have an ordered list of two groups, with
$$
                \Pr(E)\ll w^2/m^2,\qquad
                \mathbb E[\mathbf1_E D_*^2]\ll w^2.             \tag{11}
$$

## 5. An elementary three-arm bound

For three arms in the common binary filtration with strictly ordered initial grades and adjacent gaps $x,y>0$, the probability of avoiding every grade tie through $n$ further dates is at most
$$
                            C xy/(1+n).                         \tag{12}
$$
There is no intercept restriction. We include the proof since a power loss here would be expensive when summing small $m$.

First an absolute gap $a\ge1$ avoids zero for $n$ dates with probability $O(a/\sqrt{1+n})$, independently of its intercept. It suffices to take $a\le\sqrt n$. The gap at mixed moves before first hitting zero is a simple symmetric walk on the positive integers killed at zero. Its chance of avoiding zero for $n$ such moves is $O(a/\sqrt n)$ by reflection. The expected physical time through the first $n$ mixed moves or the hit of zero, whichever comes first, is $O(a\sqrt n)$. To verify the latter bound, at each mixed height $k>0$ the expected time through the next move is at most $4+v_2(k)$ by the shared-run argument of Gradient §5. Up to mixed date $a^2$ use the unrestricted walk bound
$$
   \mathbb E[\mathbf1_{Y_j>0}(4+v_2(Y_j))]
            \ll 1+\log(2+a+j)/\sqrt{1+j}
$$
for the walk started at $a$. Indeed the chance of any residue modulo $2^l$ is $O(2^{-l}+(1+j)^{-1/2})$ by unimodality and the maximal binomial mass, and it suffices to sum the divisibility tests through $\log_2(a+j)$. This costs $O(a^2)$. At $j\ge a^2$ the killed point mass at $k>0$ is bounded by
$$
            C a(1+k/\sqrt j) j^{-1} e^{-c k^2/j}.
$$
Use reflection and telescope the $a$ successive differences of unrestricted binomial masses, each bounded at position $l$ by $C(1+|l|)j^{-3/2}e^{-c l^2/j}$ by the binomial ratio and tail bound. Since $\sum_{1\le k\le L}(4+v_2(k))\ll L$, summation costs $O(a/\sqrt j)$ per date. This proves the expected-time estimate. Markov's inequality and the probability of avoiding zero for $n$ mixed moves give the physical-time bound.

Now stop the product of the two adjacent gaps at the first grade tie. It is a nonnegative supermartingale as in Gradient §4, since both gaps are martingales and the product of their increments is nonpositive. At date $t$, if both gaps exceed $\epsilon\sqrt t$, the surviving probability there is at most $xy/(\epsilon^2 t)$. Otherwise the additional cost of avoiding a tie to $2t$ is at most $C\epsilon$ by the preceding two-arm estimate. Choosing $C\epsilon<1/4$ and iterating as in (9) on dyadic dates proves (12).

## 6. Continuing after separation

Set $p_*=w^2/m^2$. From the history in (11) order the four arms as $A,B,C,D$ by increasing grade, in their two groups, breaking ties inside a group arbitrarily. We first dispose of close internal pairs. For any of the three chosen pairs $AB,BC,CD$, let $J$ be its first grade tie at or after $\sigma$, including the entry date. We use
$$
       \mathbb E[\mathbf1_E\sqrt{\log(2+V_J)}]
                                \ll p_*\sqrt{\log(2m)} .         \tag{13}
$$
In this estimate paths can be continued with the same infinite binary input. The time $J$ is almost surely finite by the first part of §5. For $u\ge1$, the chance on $E$ of $J-\sigma>u$ is at most $C\min(p_*,\,\mathbb E[\mathbf1_E D_*]/\sqrt u)\ll p_*\min(1,m/\sqrt u)$ by (11). Thus $\mathbb E[\mathbf1_E\log(2+J)]\ll p_*\log(2m)$ since $\sigma\le m^2$. By (4) the same bound holds for $\mathbb E[\mathbf1_E\log(2+Z_*)]$, integrating the minimum of $C p_*$ and the exponential tail of this logarithm. Use $V_J\le2(1+J)^4 Z_*$ and Cauchy–Schwarz to obtain (13).

If either internal pair first reaches equality of grades by $3H/4$, apply (P) at that first tie for survival to $H$, at cost
$$
                       O(p_*\sqrt{\log(2m)/H})
$$
by (13), even if it was tied upon entry. From here on both internal gaps must stay positive through $3H/4$. Let $\nu$ be the first grade tie among the four starting at $\sigma$, capped at $H/2$. Up to this point their order cannot change. The probability on $E$ of no tie before $H/2$ is $O(w^2/H)$ by (12) on the first three arms and (11).

At a first tie before $H/2$ only the middle contact $B,C$ remains to consider. If they have not merged countedly by $5H/8$, the cost is $O(p_*\sqrt{\log(2m)/H})$ by (P) and (13). If they merge by then, the arms $A,B=C,D$ must be strictly ordered at merger and stay so until $3H/4$. No order of the middle arms between contact and merger is assumed.

To estimate the squared diameter at the merger, start a stopped clock at $\sigma$, run to $\nu$, and only at a first middle contact before $H/2$ continue until counted merger of $B,C$ or $5H/8$, whichever comes first. Call its terminal date $\eta$. From (12), conditional on the history at $\sigma$, the tail of $\nu-\sigma$ at $u\ge1$ is at most $\min(1,C D_*^2/u)$, since while there is no tie the first three arms stay ordered. For any fixed $1/2<\beta<1$ integrate the weaker bound $C_\beta(D_*^2/u)^\beta$ up to $H$ to obtain
$$
  \mathbb E[\mathbf1_E(\nu-\sigma)]
    \ll_\beta H^{1-\beta}\mathbb E[\mathbf1_E D_*^{2\beta}]
    \ll_\beta p_*\,H^{1-\beta}m^{2\beta}.
$$
For the additional time at middle contact, integrate (P) from the tie and use (13). This gives
$$
             \mathbb E[\mathbf1_E(\eta-\nu)]
                    \ll p_*\sqrt{H\log(2m)} .
$$
Every signed difference of grades is a martingale with jumps bounded by one. Therefore the expected squared diameter at $\eta$ on $E$ is bounded by a constant times
$$
               \mathbb E[\mathbf1_E(D_*^2+\eta-\sigma)]
$$
by bounded-time stopping of the six squared increments. Apply (12) at the actual merger on the histories still under consideration. The remaining duration to $3H/4$ is at least $H/8$ up to integer rounding. Together with the previous alternatives the resulting bound is
$$
           O_\beta\left(
             \frac{w^2}{m^2}
             \left[(m^2/H)^\beta+\sqrt{\log(2m)/H}\right]\right).
$$
Taking $\beta=3/4$, including the small-$m$ case of §2 and $H\asymp R$, proves (1). All estimates at first contact use the history then available. The future restrictions on the internal pairs are used only as necessary conditions for the event being bounded.
