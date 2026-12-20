# The exponential cost of a bounded number of joint writes

**PROPOSED, 20 December 2026.** Consider a layer of independent ANDs held for later use inside one ordinary shortcut Collatz trajectory. The raw inputs can affect departures all the way through the layer, in any order. The restriction here is on where their **joint** effects in the affine trajectory formula can occur. No affine representation of the stored values, legal cube of intermediate configurations, isolated raw-input intervals, or one-write rule is assumed.

For any fixed number of joint intervals per output and a fixed common count schedule at the interval boundaries, the asymptotic lower bound is

$$
 B\ \ge\ \left(\frac{\log_2 3}{\log_2 3-1}\right)^{(1-o(1))w/b}.
$$

Here $w$ is the number of outputs, $B$ the physical deadline before readout, and $b$ the maximum number of intervals simultaneously active. The base is about $2.71$, independent of the fixed number of joint intervals. The threshold is ineffective. Variable counts and collective chunks of outputs are treated below.

[PR 249, DELAY](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/DELAY.md) gives an elementary explicit estimate with this base for disjoint single raw-influence intervals and a different nonlinear readout test. [FRONTIER](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/FRONTIER.md) handles multiple accesses to affine live bits. The proof here uses the $p$-adic Subspace Theorem to prevent repeated separated interactions from multiplying the hiding time by a fixed factor at each visit. The use of this theorem in [Cut](../space/CUT.md) concerns a different two-coordinate estimate.

## 1. Hypotheses and result

As in [Terminal §1](TERMINAL.md), use $T(2a)=a$, $T(2a+1)=3a+2$ on positive integers. Write $Q_t$ for the number of odd departures before date $t$, $p_t$ for the departure parity at $t$, and $\lambda=\log_2 3$. For an interval $I=[a,d)\subseteq[0,B)$ define

$$
 C_I=\sum_{t\in I}2^{t-a}p_t3^{Q_d-Q_{t+1}},
 \qquad N_I=3^{Q_B-Q_d}C_I .
$$

Thus $2^{d-a}T^d X=3^{Q_d-Q_a}T^a X+C_I$ and $0\le C_I\le3^{d-a}-2^{d-a}$ by induction. For any partition into intervals,

$$
              2^B T^B X=3^{Q_B}X+\sum_{I=[a,d)}2^a N_I.       \tag{1}
$$

There are $r$ groups. For each group separately fix all outside variables as desired and let two strings $x,y$ of length $m$ vary independently. The following tests are on this group, on actual assignments only. The length $m$ may vary from group to group.

* The seed is a sum of an $x$-function and a $y$-function modulo $2^{B+R}$. The residue at $B$ is $F(x\wedge y)$ modulo $2^R$ for an injective $F$. Separate masks depending on $x$ and on $y$ may also be added at the output. This includes any partition of the register in Terminal into disjoint groups, by fixing the other inputs.
* Mark at most $f$ disjoint nonempty intervals for this group. Markings are fixed on the group before choosing the varying inputs. At each physical date at most $b$ groups are marked.
* Color assignments with at most $M$ colors. The count $Q_B$ is constant within each color. On every rectangle of four entries of one color, the mixed difference of the **unmarked contribution** $\sum_{I\text{ unmarked}} 2^a N_I$ is zero, using the gaps between marked intervals for the unmarked partition. For example, it suffices that on each color each unmarked contribution be a sum of an $x$-function and a $y$-function. The colors are unrestricted functions. One may also make the seed decomposition, output code and masks depend on the color.
* For each marked interval $[a,d)$, the exponents $Q_B-Q_d$ on any such rectangle have at most $s$ distinct values, $1\le s\le4$. The unrestricted option is $s=4$. The synchronized option $s=1$ can always be obtained by adding these counts to the colors.
* Require $M^{-4}>(7/8)^m$. In particular $m=1$ suffices for a single color.

For the unmarked test a convenient sufficient condition is that at every unmarked step the parity and the number of odd steps **after** it jointly depend on just one party within a color. Different steps can use different parties. More generally a block executed with a common count and common later count can read arbitrary data of one party. Interleaving such blocks incurs no charge. A changing count that multiplies a subsequent independent contribution can itself be an interaction, even when each raw parity is a one-party function.

**Theorem.** For fixed $f,s$ and $B\to\infty$,

$$
 r\ \le\ \left(\frac{1}{\ln(s\lambda/(s\lambda-1))}+o(1)\right)b\ln B .    \tag{2}
$$

No restriction on the length of each marked interval is needed. The little-oh is uniform in $b,M,m,R$ and the choices of functions and schedules.

## 2. A mixed difference survives on one color

Take a largest color class in this group's input matrix. Its density is at least $1/M$. The probability that independently sampled uniform rows $x,x'$ and columns $y,y'$ give all four entries in that class is at least $M^{-4}$. Indeed it is the second moment over row pairs of their common column density. The first moment is the average squared row density of the columns. Apply Cauchy–Schwarz twice.

Write $\Delta$ for the sum on one diagonal minus the sum on the other. The probability that $\Delta F(x\wedge y)=0\pmod{2^R}$ is at most $(7/8)^m$, applied to the fixed code of this chosen class on the entire cube. Indeed fix the rows, $y$, and all bits of $y'$ except where $x_i=0,x_i'=1$. Three entries are known, so the fourth is determined if the difference vanishes. Injectivity fixes every remaining bit. Averaging the bound $2^{-\#\{i:x_i=0,x_i'=1\}}$ gives the claim.

Choose a monochromatic rectangle with nonzero output mixed difference. Lift the seed additively over the integers on this rectangle, adding a common multiple of $2^{B+R}$ for positivity if necessary. Changing the lift preserves the first $B$ departures and the terminal residue by stepwise division of a difference by two with odd multipliers. Now $D=\Delta T^B X$ is a nonzero integer. The common final count cancels the input part of (1). In each marked interval collect terms with equal exponent. This yields

$$
 2^B D=\sum_{j=1}^{l}2^{a_j}3^{u_j}c_j,
 \quad l\le sf,\quad 0\le u_j\le B-a_j,\quad
                  0<|c_j|\le 2\cdot3^{k_j}.                \tag{3}
$$

Here $a_j,k_j$ are the start and length of the interval supplying that term. The bound on $c_j$ follows because each sign occurs at most twice. An interval appears at most $s$ times. Remove nonempty zero subsums until none remain. At least one term remains because $D\ne0$. Let $a_*$ be the first retained starting date, $A=B-a_*$, and $K$ the total length of the distinct retained intervals. In particular $K\le A$.

## 3. A sparse divisibility lemma

For every fixed $f,s$ and $\delta>0$, for all sufficiently large $A$ in (3),

$$
                         A\le(s\lambda+\delta)K.               \tag{4}
$$

The qualification on $A$ applies **after** pruning vanishing subsums. This matters because a pair of exactly cancelling early interventions could otherwise move the first date arbitrarily far back.

Divide the pruned equation by $2^{a_*}$ and write its terms as $v_j=2^{t_j}3^{u_j}c_j$, $t_j=a_j-a_*$. Reindex so $t_1=0$. Then $\sum_j v_j=2^A D$, $\prod_j|c_j|\le2^{sf}3^{sK}$ and $\max_j|v_j|\le 2^{1+(1+2\lambda)A}$. Suppose there were counterexamples with $A\to\infty$. Pass to fixed dimension and a rational linear subspace $V$ of least dimension containing such a sequence of term vectors. The coordinate forms $X_j$ restricted to $V$ span its dual. No nonempty subsum of these forms vanishes identically, since it would vanish on the sequence. In particular $L=\sum_j X_j$ is nonzero.

**Basis choice.** There is a basis of coordinate forms including $X_1$ in which the coefficient of $X_1$ in $L$ is nonzero. Here is a proof to handle possible linear relations among the terms. Start with any coordinate basis containing $X_1$. Join two basis elements when both occur with nonzero coefficient in some coordinate form. Each coordinate form is supported in one connected component. The support of $L$ must meet every component, since otherwise the sum of all forms in an omitted component would vanish.

If $X_1$ is outside the support, choose a shortest path $e_0=X_1,e_1,\ldots,e_h$ to the support, and a coordinate form $Z$ witnessing the final edge. Replace $e_h$ in the basis by $Z$. In the new expression for $L$ the coefficient of $e_{h-1}$ is nonzero, because its old coefficient was zero and $Z$ uses both final vertices. The earlier edges of the path persist. Indeed their witnesses cannot involve $e_h$, since that would shorten the original path. Iteration reduces the distance to zero, proving the basis claim.

Let $J$ index this basis and use the coordinates $(v_j)_{j\in J}$. At infinity and at 3 take the coordinate linear forms. At 2 take the coordinate forms with the first replaced by $L$ expressed in the chosen basis. These are three fixed systems of independent rational forms. Normalize $|p|_p=1/p$. The product of their absolute values at the indicated places is at most

$$
 \begin{split}
 &2^{-A}
    \prod_{j\in J}\big(|v_j|\,|v_j|_3\big)
    \prod_{j\in J\setminus\{1\}} |v_j|_2
 \ \le\ 2^{-A}\prod_{j\in J}|c_j|
 \ \le\ 2^{sf+s\lambda K-A}.
 \end{split}
$$

The first omitted factor at 2 costs no $2^{t_1}$ since $t_1=0$. Large powers of three cancel at the place 3. Along the counterexamples the final bound is at most $2^{sf-\delta A/(s\lambda+\delta)}$. Thus it is bounded by a fixed negative power of the maximum coordinate norm for all sufficiently large $A$. The norm tends to infinity since $|L(v)|\ge2^A$.

Apply the [$p$-adic Subspace Theorem, Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2). In dimension at least two the projected vectors lie in a finite union of proper rational linear subspaces. The projection is an isomorphism on $V$, contradicting the minimal dimension. In dimension one $L$ is a fixed nonzero rational multiple of the coordinate. The product of the three absolute values for a nonzero integer coordinate, up to this fixed factor at 2, is at least one. This also contradicts exponential decay and proves (4).

## 4. Packing the intervals

Give each date $t$ weight $1/(B-t)$. All retained intervals of a group are among the final $A$ steps. Their $K$ dates weigh at least

$$
 \sum_{d=A-K+1}^A\frac1d \ \ge\ \ln\frac{A+1}{A-K+1}.
$$

For every $\eta>0$, first choosing $\delta$ sufficiently small in (4) and then taking $A$ sufficiently large gives weight at least $\ln(s\lambda/(s\lambda-1))-\eta$. The threshold $A_0$ depends only on $f,s,\eta$. At most $bA_0$ groups have smaller $A$, as each uses some marked date in that final interval. The total weight with multiplicity is at most $b(1+\ln B)$. Letting $B$ grow and then $\eta$ tend to zero gives (2).

## 5. Applications and boundaries

* Suppose counts are common at all marked endpoints and at the deadline, and all unmarked contributions are separately additive on each two-bit face. A single color and one pair per group suffice. This proves the displayed exponential estimate at the start. The two inputs of a pair may still appear arbitrarily often outside their marked intervals. For example, in a fixed-count letter scheme alternating one-party instructions carry no mixed charge even when all raw influence intervals overlap.
* If counts are arbitrary, for a group with $f$ intervals one may color by the final count and the counts at the right endpoints, at cost at most $(B+1)^{f+1}$ colors. Any $m>21(f+1)\log_2(B+1)$ suffices. One still has to show the unmarked condition on each color. If a register of $w$ pairs admits such a grouping into full groups of this size up to a remainder, and $f,b$ are bounded, then $w=O(\log^2(B+1))$. Counts may be omitted from the colors when they are already forced by other side information.
* A stronger-looking schedule bound with growing $f$ would require a **uniform quantitative replacement** for §3. The fixed-dimensional argument permits no such inference. The theorem also does not make a dense joint computation sparse. A group jointly influencing nearly every step may cost high congestion. [Terminal](TERMINAL.md) has no congestion assumption but gives a different necessary condition.

The first open construction here is a polynomial implementation that lets many groups interact throughout, on a state code that is only required to work on reachable configurations. Even such a register would still need an efficient sequence of sustained updates for a P-hardness reduction.
