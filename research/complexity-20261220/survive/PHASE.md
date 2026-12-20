# Relative phase mixing on a linear scale

**PROPOSED.** The following argument would upgrade the small-interval estimate of [PR 252, Long](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LONG.md) to **two-sided** mixing with arbitrary polynomial relative accuracy. See [Survival](SURVIVAL.md) for the ordinary-integer application.

The new ingredient is the cost of describing the *positions* of sparse carries. For a fixed frequency, a change between two long stretches with constant centers constrains a random arrival time. A combinatorial estimate combines these constraints even for very uneven lengths. It is essential that the usable time resolution can be as large as the **minimum of the square root of the left length and the right length itself**.

## 1. Statement

Draw a word $w$ of $t$ independent Bernoulli letters with common parameter $p$ in $[1/3,2/3]$. Write $Q_j$ for the number of ones strictly before position $j$, starting at position zero, $q=Q_t$, and
$$
 D=\sum_{j:w_j=1}2^j3^{q-Q_{j+1}},\qquad
 \theta=\frac{[2^{-(t+s)}D]_{3^{q+K}}}{3^{q+K}}\pmod 1 ,
$$
using the least nonnegative residue and integers $0\le s,K\le t$. This is the phase for the shortcut $T(2x)=x$, $T(2x+1)=3x+2$.

Choose a deterministic band of consecutive disjoint adjacent pairs of letters. Its length and its distances to the two ends are all at least $\nu t$ letters, with $\nu>0$ fixed. Reveal a record $Z$ of everything except the orientations of mixed pairs in the band, retaining every pair sum. At each mixed pair one may also specify any allowed subset of the two orientations, depending on $Z$. Let $E$ require these restrictions, with an optional additional test of $Z$.

**Claim.** There exists $\delta>0$ depending only on $\nu$ such that for every fixed $A>0$,
$$
 \mathbb E\sup_{|I|\ge2^{-\delta t}}
 \left|\frac{\Pr(E,\ \theta\in I\mid Z)}{|I|}
                 -\Pr(E\mid Z)\right|\ll_{A,\nu} t^{-A}.          \tag{1}
$$
The supremum is over circular intervals. The error is averaged over records, with the supremum **inside** the average. No lower bound is required on the probability of a particular record or of its allowed orientations. Thresholds are ineffective.

We use the [rational $p$-adic Subspace Theorem, Evertse 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) in the following form. For fixed independent lists of rational linear forms at each of infinity, 2 and 3, integer vectors of height $H$ with product of the local absolute values of all the forms at most $H^{-\varepsilon}$ lie in a finite union of proper rational subspaces. Here each list has as many forms as the dimension, and $H$ is the maximum of the ordinary absolute values of the coordinates. No other arithmetic theorem is needed.

## 2. Centers and a description of the frequency

Use one subband of $N\asymp t$ pairs. Index its dates by $i=0,\ldots,N-1$, with first letters at positions $j_i=j_0+2i$. The starting count is provisionally fixed with $Q_{j_0}\ge c_0t$ for fixed $c_0>0$. Throughout,
$$
 a_i=t+s-j_i,\quad b_i=1+K+Q_{j_i},\quad
 g_i=[h2^{-a_i}]^{\rm centered}_{3^{b_i}},\quad U_i=2^{a_i}g_i.
$$
Thus $a_i$ goes down by 2 and $b_i$ goes up by the pair sum. We have
$$
 2^{a_i}\mid U_i,\qquad 3^{b_i}\mid U_i-h,\qquad
 |U_i|<2^{a_i}3^{b_i}/2 .                                       \tag{2}
$$
Take integer frequencies $0<|h|\le2^{\xi t}$, with $\xi>0$ sufficiently small compared with $\nu,c_0$ and $N/t$. In particular $U_i\ne0,h$. Call a date active if $|g_i|>3^{b_i}/14$, and let $m$ count active dates. The carry
$$
 z_i=(g_{i+1}-4g_i)/3^{b_i}
$$
is an integer in $[-6,6]$ and vanishes if both dates are inactive, since $(9+4)/14<1$. So there are at most $2m$ actual changes of center.

Form a partition of the dates as follows. From the first remaining date take **all** dates through the last occurrence of its center. Repeat with the remaining suffix. Each part $[c_i,e_i]$ now indexed by $i=1,\ldots,r$ has the same center $C_i$ at its two ends. Interior dates need not have that center. The $C_i$ are pairwise distinct. Each $c_i$ is a start of an actual constant run in the original sequence, and $r\le2m+1$. Write
$$
 d_i=e_i-c_i+1,\qquad l_i=1+\lfloor\log_2 d_i\rfloor,\qquad
 L=\sum_{i=1}^r l_i .
$$

**Description bound.** For any fixed sequence of pair sums and any $u\ge1$, the number of frequencies with $L\le u$ is at most $2^{C u}$ for an absolute $C$, for all sufficiently large $t$.

Indeed record the $d_i$ in order and the single carry at each boundary $e_i$ for $i<r$. A positive integer of binary length $l_i$ takes at most $2l_i$ bits in a self-delimiting code. This list determines
$$
 U_{N-1}-U_0=\sum_{i<r} 2^{a_{e_i+1}}3^{b_{e_i}}z_{e_i}.
$$
If two different frequencies yield this same difference then $V=\Delta U_0=\Delta U_{N-1}$ and $d=\Delta h$ satisfy
$$
 2^{a_0}\mid V,\quad 3^{b_{N-1}}\mid V-d,\quad
 |V|<2^{a_{N-1}}3^{b_{N-1}},\quad 0<|d|\le2^{\xi t+1}.
$$
In particular $V\ne0$. The product of the forms $X,Y$ at infinity and 2 and $X-Y,Y$ at 3 on $(V,d)$ is at most $2^{\xi t+1-2(N-1)}$. This saves an exponential while height is $2^{O(t)}$. The Subspace Theorem gives finitely many lines, impossible since $|V/d|\to\infty$. This proves the bound.

**Minimum length.** Uniformly over the nonzero frequency range and all pair sums as above,
$$
                       L/\log t\longrightarrow\infty.            \tag{3}
$$
To prove this suppose along a sequence $L\le C_*\log t$. There are $O(\log t)$ parts in all and only boundedly many with length $\ge\sqrt t$. Take a subsequence fixing the latter number and making their lengths divided by $t$ converge. Retain those with positive limiting fraction. The remaining parts have total length $o(t)$. Denote the retained endpoints and centers in order by $c_i,e_i,C_i$ again, now for $1\le i\le v$ with $v$ fixed. The gap from $e_i$ to $c_{i+1}$ is $o(t)$. For two such neighbors, by (2),
$$
 2^{a_{c_{i+1}}}3^{b_{e_i}}\mid C_{i+1}-C_i,\qquad
 0<\frac{|C_{i+1}-C_i|}{2^{a_{c_{i+1}}}3^{b_{e_i}}}
                        \le 9^{c_{i+1}-e_i}.
$$
Thus $v_2(C_{i+1}-C_i)=a_{c_{i+1}}+o(t)$.

Apply the theorem to $(C_1,\ldots,C_v,h)$ with the coordinate forms at infinity and 2, and with $C_i-h$ and $h$ at 3. The product is bounded by
$$
 |h|\prod_i 2^{a_{e_i}-a_{c_i}}\le 2^{\xi t-2N+o(t)} .
$$
The entire saving from the retained lengths is available against **one** factor of $|h|$. A fixed nonzero rational linear relation must now hold along a subsequence. In the coordinates $h,C_1,C_2-C_1,\ldots,C_v-C_{v-1}$ this is impossible. Their 2-adic valuations are separated by distances tending to infinity, since $v_2(h)\le\xi t$, $v_2(C_1)\ge a_{c_1}$, all $a$ are at least $\nu t$, and successive retained starts are separated by a positive fraction of $t$. After multiplication by fixed nonzero rational coefficients a unique minimum valuation remains. This contradiction proves (3).

## 3. How many long parts can avoid a test?

Use $\epsilon=2^{-14}$ and a sufficiently large absolute integer $u_0$. For parts $i<j$ call the pair a test at integer level $u\ge u_0$ if
$$
 l_i\ge u,\quad l_j\ge u/8,\qquad
 w=c_j-e_i=1+\sum_{i<k<j}d_k
     \le 2^{\min(u/2,l_j)-\epsilon u}.                           \tag{4}
$$
For each $i$ admitting a test, choose one at its largest possible level $u_i$. Otherwise set $u_i=0$.

The following elementary estimate uses only the positive integers $d_i$.
$$
                  L\ll r+\log(2N)+\sum_i u_i.                    \tag{5}
$$
At level $u$, consider successive parts with $l\ge u$. Let $i$ be the left part of such a gap. Either it admits a test at level $u$, or the intervening parts satisfy $\sum l_k^2\ge 4u^2$.

To see this assume the intervening sum is smaller. For each of the 512 thresholds
$$
                  u/4-bu/4096,\qquad 0\le b<512,
$$
take the first part strictly after $i$ of height $l$ at least this threshold, going at most as far as the right part. If two successive choices coincide at $j$, the intervening heights are below the smaller threshold and their number is at most $4u^2$. Therefore $\log_2 w$ is at most that smaller threshold plus $\log_2(4u^2+1)$, giving (4) for large $u_0$. If the choices are all distinct, at least 511 intervening heights are at least $u/8$, impossible.

Consequently
$$
 \#\{i:l_i\ge u\}\le 1+\#\{i:u_i\ge u\}
                     +\frac1{4u^2}\sum_{l_i<u} l_i^2 .
$$
Sum over $u_0\le u\le1+\lfloor\log_2N\rfloor$. The last term contributes at most $L/4$ since $\sum_{u>l}u^{-2}\le1/l$. This proves (5).

A part will be called irregular if $b_{e_i}-b_{c_i}<2^{l_i-3}$. Let $\mathcal G$ index the chosen tests whose two parts are regular. Then
$$
 L\ll r+\log(2N)+\sum_{i\in\mathcal G}u_i+
                       \sum_{i\ \mathrm{irregular}}l_i.           \tag{6}
$$
Indeed a test starting at an irregular part can be charged to its own height. If several tests end at an irregular $j$, their levels, in order of increasing starting index, decrease at least geometrically. For $i<i'<j$ targeting $j$, $2^{u_{i'}-1}\le d_{i'}\le w\le2^{u_i/2-\epsilon u_i}$, so $u_{i'}\le u_i/2$ for large $u_0$. The first level is at most $8 l_j$. This proves (6). Thus overlapping target intervals cause no multiplicity problem.

## 4. Predicting a change from a fixed center

Fix $h$. In this section the pair sums are independent $\operatorname{Bin}(2,p)$, with the starting count given. Use the filtration just **before** each pair, so $b_d,U_d$ are known at date $d$. A run start is a stopping time when specified by its ordinal among actual runs.

At any such start $d$ we give a test depending only on two integer parameters
$$
 u\ge u_0,\qquad v=\min(\lfloor u/2\rfloor,l_j)\ge u/8-1 .
$$
For an actual regular pair (4) starting at $c_i=d$, use its $u,v$. We show that the test must succeed **by $e_i$**, yet its conditional probability of ever succeeding is $\le 2^{-c u}$ for some absolute $c>0$. It does not need to read any letters of part $j$. The parameters are supplied to the test, not inferred from future letters.

Set $U=U_d$ and $B=v_3(U-h)$, which is finite. Write $M=2^{v-12}$ and $W=2^{1+v-\epsilon u}$, so $1\le w\le W=o(M)$ in (4), uniformly as $u$ increases. At the hypothesized dates $x=e_i,y=c_j$ with $V=C_j$ we have
$$
 2^{a_y}3^{b_x}\mid V-U,\qquad
 0<|V-U|\le 2^{a_y}3^{b_x}9^w.                                \tag{7}
$$
As in §2, this uses (2) at $x,y$, including the size bounds. Now $b_{e_j}\ge b_y+2^{l_j-3}$, so $V\equiv h\pmod {3^{b_{e_j}}}$ and $v_3(V-U)\le b_x+2w<b_{e_j}$. Hence
$$
 B=v_3(V-U),\quad b_x\in[B-2W,B],\quad
 V\equiv h\pmod {3^{B+100M}},\quad B-b_d\ge 2^{u-3}>M^2 .       \tag{8}
$$

**The test.** Require $B-b_d>M^2$. Wait for the first date $\tau\ge d$ with $b_\tau\ge B-M^2$. Search dates $x\ge\tau$ for $b_x\in[B-2W,B]$ and the existence of integers $y,V$ with $1\le y-x\le W$, $y<N$, and
$$
 V\equiv h\pmod {3^{B+100M}},\quad
 2^{a_y}\mid V-U,\qquad 0<|V-U|\le 2^{a_y}3^B9^W .               \tag{9}
$$
The search uses only deterministic positions $y$ and hypothetical integers, never the actual path after $x$. Stop at the first success. Equations (7)–(8) ensure success by the left part's end.

**Its cost.** At $\tau$, if reached, $b_\tau\in[B-M^2,B-M^2+1]$. Condition on this stopped history. Except with probability $O(e^{-c_1u^2})$, every possible $x$ with the required count lies in
$$
             |x-\tau-M^2/(2p)|\le uM .
$$
Indeed the count increments are nonnegative, and the binomial tails at the two extreme times give the bound, extending the independent stream if needed.

Split this range into $O(u)$ sets of consecutive dates of length at most $M$. In any one set all possible solutions of (9) give the **same** $V$. For two such solutions, $|y-y'|\le M+2W$, and $V-V'$ is divisible by $2^{\min(a_y,a_{y'})}3^{B+100M}$. But by (9) its magnitude is strictly smaller than this modulus, since
$$
                      2\cdot4^{M+2W}9^W <3^{100M}.
$$
For a common $V$, since $3^B\mid V-U$, $a_y\le v_2(V-U)\le a_y+4W$, so all possible $x$ in the set lie within $O(W)$ dates of each other. Choose one representative $x_0$ from the possible dates for (9) **without** the count requirement. This choice is known at $\tau$. If the set gives a success then $|b_{x_0}-B|\ll W$ as the count increases by at most two per date. The maximum binomial atom over the $x_0-\tau\asymp M^2$ new draws of pairs is $O(1/M)$. Summing over the sets gives
$$
              O(e^{-c_1u^2}+u W/M)\le 2^{-cu}
$$
with $u_0$ large enough. This proves the conditional estimate including when $d$ is chosen by run number.

An irregular part of height $l\ge u_0$ also has a test succeeding by its end, with conditional cost $\le 2^{-cl}$. Check at $d+2^{l-1}-1$ for an increase smaller than $2^{l-3}$. This follows from the ordinary binomial lower tail. In either test a missing start or insufficient stream before success counts as failure.

## 5. Combining the tests and summing Fourier coefficients

For fixed $h$, any fixed $D\ge0$ and $B_0\ge1$,
$$
 \Pr(m\le D,\ L\ge B_0)
                  \le 2^{C_2(D+\log_2(2N))-c_2 B_0}              \tag{10}
$$
for absolute positive constants. Indeed, use one test from §4 at each left part of $\mathcal G$, and one at each irregular part of height at least $u_0$. They are assigned to different parts. By (6), their total levels $S$ (using $l$ as level for irregularity) satisfy $S\ge c_3 L-C_3(r+\log_2(2N))$.

These assignments need not be predictable. To bound their probability, take a union over schedules on the first $2\lfloor D\rfloor+1$ **actual** run starts. At a run number prescribe no test, an irregularity test, or a change test with its two parameters. For any fixed schedule require each test to succeed before the next assigned start. This is necessary for the schedule just constructed because its certificates end inside the respective parts. The next assigned start is a stopping time. By conditioning there on earlier successes and iterating, the schedule costs at most $2^{-c S}$. There are at most $u+2$ test choices of level $u$ per start. Summing $2^{-c S/2}$ over schedules costs at most
$$
             \left(1+\sum_{u\ge u_0}(u+2)2^{-cu/2}\right)^{2\lfloor D\rfloor+1}.
$$
Use the other half of the exponent on the required lower bound for $S$. This proves (10), without ever conditioning the random stream on the partition of §2.

In particular, for any fixed $\beta>0$ there are $\alpha>0$ and $C_4$ depending only on $\beta$ such that
$$
                       \mathbb E 2^{\alpha L-\beta m}\le (2N)^{C_4}.       \tag{11}
$$
For example split at $L=C_5(m+\log_2(2N))$ with $C_5$ sufficiently large for (10) to be at most $2^{-c_2 L/2}$ above this split on each $m,L$ cell. Choose $\alpha<\min(c_2/2,\beta/C_5)$.

A change from 10 to 01 at pair $i$ shifts $h\theta$ by $g_i/3^{b_i}$ modulo one, by the formula for $D$. Conditional on all the sums and outside letters, the mixed orientations are independent fair choices. Define
$$
 F_h=\eta^{\#\{\text{active mixed dates}\}},\qquad
 \eta=\cos(\pi/14),\qquad f_h=\mathbb E F_h
$$
on one subband at a fixed starting count. This bounds the conditional modulus contributed by its orientations, even with the allowed subsets in §1. A forced orientation contributes at most $1/2\le\eta$ in the unnormalized expectation. At each date activity is known before sampling its pair sum. Therefore for a fixed sufficiently small $\beta>0$ uniformly over the biases,
$$
              \mathbb E[F_h^2 2^{\beta m}]\le1,
$$
by multiplying conditional factors of at most $2^\beta(1-2p(1-p)(1-\eta^2))\le1$ at active dates. Two applications of Cauchy–Schwarz and (11) give
$$
 f_h^4\le (\mathbb E2^{-\beta m})^2
       \le \mathbb E 2^{\alpha L-\beta m}\ \mathbb E 2^{-\alpha L-\beta m}
       \le (2N)^{C_4}\mathbb E 2^{-\alpha L}.                     \tag{12}
$$
Choose a fixed integer $P$ with $\alpha P>C+1$ for the description bound in §2. Jensen's inequality and summation yield
$$
              \sum_{0<|h|\le2^{\xi t}} f_h^{4P}
                  \ll (2N)^{C_4 P} .                             \tag{13}
$$
Indeed the sum of $2^{-\alpha P L}$ is bounded pathwise by a convergent geometric series. Also (3) and (12) give $\max_h f_h\ll_A t^{-A}$ on this same nonzero range for every fixed $A$. The use of (3) here permits one fixed $\xi$ for all requested accuracies.

Split the band in §1 into $4P+1$ consecutive comparable subbands. All constants determining $P$ preceded this split. Fix $c_0=\nu/8$ and take $\xi>0$ small enough for §2 on **each** subband. The chance the starting count in the first is below $c_0t$ is exponentially small by Hoeffding. Shrink $\xi$ to make even $2^{\xi t}$ times this cost exponentially small. Otherwise expose the prefix, then sum over at most $(t+1)^{4P}$ lists of counts at subsequent starts. On each list bound the expectation of the product of $F_h$ by the product of their fixed-start expectations. Indeed take independent streams on the subbands at those starts and drop the indicators that the ending counts match the list. Hölder across the first $4P$ factors in the frequency sum, using (13), gives only a fixed polynomial cost. The last factor absorbs this and any prescribed power. We have proved
$$
 \mathbb E \sum_{0<|h|\le 2^{\xi t}}
   \left|\mathbb E(\mathbf1_E e^{2\pi i h\theta}\mid Z)\right|
                       \ll_{A,\nu} t^{-A}.                        \tag{14}
$$

## 6. Small intervals

Take $\delta=\xi/4$. For an interval of length $r\ge2^{-\delta t}$ and $\eta_0=2^{-2\delta t}$, use upper and lower continuous envelopes with linear ramps of width $\eta_0$ outside or inside the interval. For the upper bound one may take the constant 1 if the complement is too short. The integrals differ from $r$ by $O(\eta_0)$ and the absolute Fourier coefficients are $O(\min(r,1/(\eta_0 h^2)))$, by integration by parts or the total variation of the derivative. The tail beyond $2^{\xi t}$ thus costs $O(2^{-2\delta t})$. Apply (14) to the other nonconstant coefficients, each $O(r)$ with a bound uniform in the interval. Divide by $r$ and average. This proves (1), with either convention on endpoints.

### Scope

The measure in (1) comes from a fresh independent word **before** imposing any rare launch restriction. The permitted orientation tests are products on each record. Arbitrary joint tests on the hidden orientations could choose the phase interval itself. For example, retaining all parities leaves no randomness in the launch. The central arithmetic limitation is that every subband used in (13) still has to be longer, in symbols, than the logarithm of the frequency range. The argument supplies no estimate at the exponent needed to exclude a single infinite growing orbit.

## 7. Leaving short intervals visible

The **same** $\delta$ in (1) works if we leave all orientations visible in a union of at most $J$ deterministic intervals of at most $C_J t^{9/10}$ pairs each within the band, for any fixed $J,C_J$. Constants and thresholds may depend on $J,C_J$. This variant is useful when a comparison needs a short stretch on each side of a handful of exceptional dates. It also allows one to sum over polynomially many choices of the intervals, by increasing $A$ first. We give the details to ensure that $\delta$ need not shrink with the number of exceptions.

Keep the same subdivision of §5. Within a subband count activity only on the retained dates where orientations may be hidden. Use the partition of §2 **separately** on each maximal retained interval, and add their lengths $L$. The total number of parts and of actual run starts, with a restart at each interval, is at most $2m+J+1$.

Here is a useful consequence of the argument for (3). There cannot be a bounded number of disjoint intervals of pair dates covering all but $o(t)$ dates of the subband, carrying a common integer $0<|d|\le2^{\xi t+1}$ and, per interval $[l,r]$, an integer $C$ satisfying
$$
 2^{a_i}\mid C,\quad 3^{b_i}\mid C-d,\quad
                   |C|\le2^{a_i}3^{b_i}\qquad(i=l,r).
$$
Indeed pass to a subsequence and discard intervals of vanishing relative length as there. Merge consecutive remaining intervals with the same $C$, filling the gaps between them. Every gap is $o(t)$, so consecutive distinct $C$ values again have differences with 2-adic valuation $a_{\rm next\ start}+o(t)$, by the same calculation with a factor 2 in the size bound. Apply the same product estimate and independence argument with $d$ in place of $h$. The extra factor 2 and $o(t)$ losses do not affect the exponential saving. Here $b_i$ and $a_i$ still run on the **full** subband, including the visible intervals.

This immediately proves the description bound, since matching lists give a common difference $C=\Delta U_l=\Delta U_r$ per retained interval and $d=\Delta h$. Split the self-delimiting list at the known total lengths of the retained intervals. It also proves (3), since if $L=O(\log t)$ the parts of length at least $\sqrt t$ give precisely such a cover with $d=h$.

Sum (6) over the retained intervals, with the remainder bounded by $O(m+(J+1)\log(2N))$. In the scheduling argument index the actual run starts over the whole subband, counting the deterministic restarts, and run each test only within its retained interval. All the starts are still stopping times. The pair sums on visible intervals are included in the independent stream, with no conditioning on their outcomes. Thus (10) holds with $D+\log_2(2N)$ replaced by $D+(J+1)\log_2(2N)$ and the same constants. The exponent $\alpha$ in (11) and the description constant are unchanged, with only polynomial losses now depending on $J$. Hence $P$ and $\xi$ need no adjustment. In (12) take just the retained factors of $F_h$. All omitted factors have conditional modulus at most one. This completes the extension.
