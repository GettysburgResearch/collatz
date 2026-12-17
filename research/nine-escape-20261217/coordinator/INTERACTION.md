# Rapid convergence for distinct branches of the ternary Syracuse law

**P9, PROPOSED written proof.** This concerns random ternary addresses with Haar measure. The inputs are the uniform cone estimate of [Transfer §§1–3](../nine/TRANSFER.md), which can use [Towers](../nine/TOWERS.md), and [the p-adic Subspace Theorem][st]. For the last arithmetic step §5 uses a quantitative consequence from [Defects §1](../dependence/DEFECTS.md). Section 6 gives a proof with only the qualitative theorem. [Weaver, paper 146/v1][w] gives linear upper and lower bounds for collision energy and a formula for the tail constant. Here we propose an asymptotic with a constant second term. We will only use that paper to identify the leading coefficient in terms of its tail constant.

Let $G_i$ be independent with $\Pr(G_i=j)=2^{-j}$ at positive integers j. Write
$$
 S_i=\sum_{j\le i}G_j,\quad A_i=3^i2^{-S_i},\quad
 Z_i=\frac13\sum_{j=1}^i A_j,\quad
 h_n(y)=3^n\Pr(Z_n\equiv y\bmod 3^n).
$$
Write $h_0=1$. Let $h_{n,g}$ include the restriction $G_1=g$ in that probability for $n\ge1$. Use probability Haar measure $dy$ on $\mathbb Z_3$ and define
$$
 E_n=\int h_n^2\,dy,\qquad
 \mathcal D_n(y)=\sum_{g\ne f} h_{n,g}(y)h_{n,f}(y).
$$
All sums of distinct pairs are ordered. The $h_{n,g}$ converge in $L^1$ to densities $h_g$. With $\mathcal D=\sum_{g\ne f}h_g h_f$, for **every** $B>0$,
$$
 \sum_{g\ne f}\|h_{n,g}h_{n,f}-h_gh_f\|_1\ll_B n^{-B},
 \qquad
 \boxed{\displaystyle E_n=\Lambda n+c+O_B(n^{-B})},                 \tag{1}
$$
where $0<\Lambda=\int\mathcal D\,dy<\infty$. In particular the energy in each new trit tends rapidly to a positive limit. With the tail theorem and formula of [Weaver §8][w],
$\Lambda=2(\log3-\frac43\log2)\kappa$ in natural logarithms, where
$\kappa=\lim_{t\to\infty}t^2\Pr_{\rm Haar}(\sum_g h_g>t)$.
We do not evaluate these constants.

The new estimate below controls two long expanding prefixes with *different first inverse gaps* in the same ternary cylinder. After matching the ends of their binary clocks, the two inputs are related by an affine map on the unread bits. A bias of $3/4$ makes it costly to disagree frequently. If disagreements are too sparse the integer differences between the two paths violate a divisibility bound.

## 1. A record cut

Use $\sigma=7/4$. For a word w of d gaps write $u=S_d$, $A=A_d$, $Z=Z_d$, $C_w=2^u Z$. Its forward shortcut tape consists of u bits with ones at the positions $u-S_i$ counted from zero. In particular its first bit is one. Its affine rule is
$$
                T^u X=(3^d X+C_w)/2^u ,
       \qquad T(x)=(3^{x\bmod2}x+(x\bmod2))/2.
$$
The tape fixes the input residue modulo $2^u$, and the parity at each step is a permutation of the next unread binary bit depending on the past. These facts follow immediately by iterating the rule and using that three is odd. At fixed d and u the integers $C_w$ are distinct by the input bijection.

Let $t_i$ be the sum of the first i gaps read in reverse order, hence in order of the forward path. Call w a record when $t_i<\sigma i$ for $1\le i\le d$. Allow also the empty word. Put
$$
 H_m(y)=3^m\Pr(S_i\ge\sigma i\ (1\le i\le m),\ Z_m\equiv y\bmod 3^m).
$$
These converge uniformly with error $O_B((1+m)^{-B})$ for every B. This follows by summing the convolution defect in Transfer (4) over clocks, then over lengths. With a first-gap mark the same holds in the sum norm of marks, uniformly in y. Indeed a multiplier of modulus at most one depending on $G_1$ stays on both of the long prefixes in the proof of Transfer (4). It changes no bounds in Transfer (5), the failure estimate or the two-row comparison. Take the supremum over multipliers after summing the clocks.

Cut an n-gap word at the **first** minimum of $S_i-\sigma i$ over $0\le i\le n$. The prefix is a record and the rest obeys the weak cone defining H. Conversely these two tests characterize that cut. Thus
$$
 h_n(y)=\sum_{d=0}^n\sum_{w\ \mathrm{record},\,|w|=d}
       A\,\mathbf1_{y\equiv Z\bmod 3^d}\,H_{n-d}((y-Z)/A).        \tag{2}
$$
Here $|w|$ counts gaps, and one evaluates the argument only on the cylinder. A first-gap mark is on w if $d>0$ and otherwise on H.

Write $R_{d,u}$ for the sum of the weights $A\mathbf1_{y\equiv Z\bmod3^d}$ of records with d gaps and u bits, and $R_d=\sum_u R_{d,u}$. We have $\|R_d\|_1\ll e^{-cd}$ for $d\ge1$, by the fair geometric lower tail $S_d<\sigma d$. This proves $L^1$ convergence in (2), also with marks, to the analogous infinite sum using $H_\infty$. The only issue with taking products is the following assertion. Write $R_{d,g}^*$ for $R_d$ restricted by first gap g. For positive d and e, put $N=\max(d,e)$. We will show
$$
          \sum_{g\ne f}\int R_{d,g}^* R_{e,f}^*\,dy
                                      \ll_B (1+N)^{-B}.          \tag{3}
$$

## 2. Removing extreme clocks and real offsets

Put $D=C_w/3^d=Z/A$. At any y, for fixed d and u, the permissible D are nonnegative, distinct and spaced at least one apart since $C_w\equiv 2^u y\bmod3^d$. On a subset of records the square of their number at y is at most the sum of $1+2D$ over them, by ordering. Consequently the squared $L^2$ norm of the corresponding part of $R_{d,u}$ is at most
$$
             \sum_w 3^d 4^{-u}(1+2D).                            \tag{4}
$$
Here $3^d4^{-u}$ is the probability of w for independent gaps of law $3\cdot4^{-j}$. Denote this law by a star. Forward, these are the successive waiting distances from an initial one to later ones in a tape of independent bits with bias $3/4$ after position zero.

For some $\delta>0$ we have $\mathbb E_*[\mathbf1_{\rm record}D^{1+\delta}]\ll1$ uniformly in d. Indeed
$$
 D=\frac13\sum_{i=0}^{d-1}\frac{2^{t_i}}{3^i},\qquad
 \mathbb E_*\left[\left(\frac{2^{t_i}}{3^i}\right)^{1+\delta}
                   \mathbf1_{t_i\le\sigma i}\right]
 \le (2^\sigma/3)^{\delta i}\Pr(S_i\le\sigma i).
$$
The power one changes the tilted gaps back to fair ones. Take $\delta$ small and apply Minkowski. Thus (4) gives a bounded norm at each clock and a squared norm $O(R^{-\delta})$ from $D>R$.

For (3) there are $O(N^2)$ pairs of clocks. Fix a desired power saving and work with one pair. By Cauchy–Schwarz we may impose $D,D'\le N^J$ for sufficiently large fixed J, losing an arbitrarily small inverse power of N. At one clock the remaining supremum is at most $(1+N^J)A$ by spacing, and the integral at most $1/A$ by (4) or the tilted word weights. Thus we may also impose
$$
                 N^{-K}\le A/A'\le N^K                         \tag{5}
$$
for sufficiently large fixed $K$ after J. Throughout, polynomial factors in N can depend on J and K.

## 3. Put the two forward paths on the same clock

Order the words by **bit length** $u\le v$, with d and e gaps respectively. Write $w,w'$ for them and take
$$
 b=v-u,\qquad h=e-d,\qquad h_+=\max(h,0),\quad h_-=\max(-h,0).
$$
By (5), $|b-h\log_2 3|\le K\log_2 N$. For intersecting cylinders define
$$
 C=C_w,\quad C'=C_{w'},\qquad
 c=(2^b C-C')/3^{\min(d,e)}\in\mathbb Z.                          \tag{6}
$$
The integral for this word pair is $AA'3^{-\max(d,e)}$. Divided by the tilted probability $3^e4^{-v}$ of $w'$ this is
$(A/A')3^{e-\max(d,e)}\le N^K$. It suffices to bound the probability of the longer tape admitting such a partner, counting multiplicity, by every inverse power.

Generate the v bits of $w'$ as independent bits of bias $3/4$, at the end testing the initial one and the terminal gap convention. More precisely, also draw an independent bit with probability $3/4$ of one at position v and require a one at each of positions zero and v. Each admissible word then receives $3/4$ times its tilted mass. Let Y have those forward shortcut parities, using the binary residue bijection.

After reading just the first b bits of Y there are only polynomially many candidate integers c. In fact
$$
 |c|\le (2^b3^{h_-}+3^{h_+})N^J,\qquad
 c\equiv3^{h_+}Y\pmod{2^b}.                                     \tag{7}
$$
For the congruence use $C'\equiv-3^eY\bmod2^v$ in (6), and for the count use (5). One can enumerate them before seeing the remaining bits. For each candidate, define the input X by
$$
             2^b3^{h_-}X=3^{h_+}Y-c.                            \tag{8}
$$
The equation is integral in the binary integers. Ordinary integer lifts of Y can always be chosen so X is integral too, by imposing the additional congruence at $3^{h_-}$. This does not restrict any binary bits. For an actual pair the first u bits of X must be w, since (6)–(8) give $3^d X+C\equiv0\bmod 2^u$. Thus each candidate gives at most one w. The terminal states then agree exactly by (6). No probability law on the lifts is needed.

Let $j=Q_b(Y)$, where Q counts forward ones, and use synchronized rows
$$
 X_i=T^iX,\quad Y_i=T^{b+i}Y,\quad
 X_i=3^{r_i}Y_i+c_i,\qquad r_i=h+Q_i(X)-Q_{b+i}(Y)
                       \quad (0\le i\le u).                     \tag{9}
$$
The known relation (8) and the prefix formula for $Y_0$ give a rational $c_0$ with $|c_0|\le 2^{O(b+|h|+\log N)}$. These coefficients at row i depend only on the parity bits before that row. If the two new bits are $a_i,a'_i$ on X and Y respectively, then
$$
  r_{i+1}=r_i+a_i-a'_i,\qquad
  2c_{i+1}=3^{a_i}c_i+a_i-3^{r_{i+1}}a'_i .
$$
The coefficients $c_i$ have odd denominators by (9) and the integer lifts. Also $c_i$ is an integer whenever $r_i=0$. The two bits are either equal or opposite as a **predictable** function of the previous bits, because $3^{r_i}$ is a binary unit. In particular, on a disagreement the conditional law of $a_i-a'_i$ gives $+1$ with probability $1/4$ and $-1$ with probability $3/4$.

If M counts disagreements, conditional on the b bits and on the choice of candidate, successive conditioning gives
$$
 \mathbb E\left[3^{(Q_u(X)-Q_v(Y)+j)/2}(2/\sqrt3)^M\right]=1.   \tag{10}
$$
For an actual pair the count difference in the exponent before halving is $j-h$. These estimates use the independent bits before any final tests. If $b>(\log N)^2$, then $j-h\ge c_1 b$ except with probability $O(e^{-c_2 b})$ by the binomial tail and $\log_3 2<3/4$. Equation (10) rules out that case too at exponential cost. In the other case $b,|h|\ll(\log N)^2$. We can further assume $b,|h|\ll_{J,K,B}\log N$ at the cost of any desired power, using the very same argument once $b$ exceeds a sufficiently large constant times $\log N$. We work with this latter bound below. In particular $u,v\ge N-O(\log N)$, and by (10) we need only rule out
$$
                           M\le L\log N                         \tag{11}
$$
for an arbitrarily large fixed L. Indeed $j-h\ge-O(\log N)$.

## 4. Long periods of agreement

Work at one of the remaining candidates. We discard events of probability smaller than any prescribed power, increasing constants to absorb the polynomial number of candidates and weights.

* All intervals of the synchronized Y tape of length at least $\log^2 N$ have one proportion at least $0.70$, by the binomial tail and a union bound.
* There is no interval of $\lceil\log^2 N\rceil$ consecutive agreements on which $r_i$ is nonzero. At a given starting row with $r_i\ne0$, agreement for l steps requires $X_i-Y_i\equiv0\bmod2^l$ by the parity bijection. By (9) this fixes $Y_i$ modulo $2^{l-O(\log N)}$ if possible, since $v_2(3^{r_i}-1)=O(\log N)$ for $0<|r_i|\ll N$ by factoring powers of three. Thus it specifies at least $l-O(\log N)$ fresh Y bits. Their probability is at most $(3/4)^{l-O(\log N)}$. Take a union bound.
* The final forward gap of Y is less than $N/4$, again by the product law. Since the two final gaps are different, the forward tapes must disagree at the one nearest the end among their respective last ones. This occurs after row $N/2$ for large N. In particular, at any row $i\le N/2$ with $r_i=0$, the integer $c_i$ is nonzero. Otherwise equality would persist thereafter.

Under (11) at most $O_L(\log^3 N)$ rows have $r_i\ne0$ or a disagreement, since the exponent stays constant between disagreements. At any row $i\le N/2$,
$$
                   |c_i|\le 2^{3i+O_L(\log N)}.                 \tag{12}
$$
Indeed $|r_i|\le |h|+j+M=O_L(\log N)$ throughout and the displayed recurrence for $c_i$ suffices. All constants here may depend on the fixed thresholds of §2.

## 5. A sparse list is impossible

Use the signed-list lemma of [Defects §1](../dependence/DEFECTS.md), with all its hypotheses. We spell out the construction since a long run with equal grades can have a nonzero integer difference, in which case the single-run probability argument in §4 gives no saving.

Take disjoint windows $[R,64R)$ for $R=64^l$, $R\ge\sqrt N$, $64R\le N/2$. There are $\gg\log N$ windows. In each take a row $s\in[R,2R]$ followed by $\lfloor\sqrt R\rfloor$ steps with both equal grades ($r_i=0$) and agreeing bits. The exceptional row count gives such a run. Choose $t\in[60R,63R]$ with $r_t=0$. Set $n_0=t-s$. Then $0<|c_s|\le2^{6R+O_L(\log N)}$ by (12).

Between s and t partition at every row of equal grades. In a resulting interval $[i,j)$ the two paths have the same number q of ones. Hence
$$
        2^{j-i}c_j=3^q c_i+\delta_{ij},
$$
with $\delta_{ij}$ the difference of the two forward offsets on that interval. Its absolute value is at most $2\cdot3^{j-i}$ by the offset formula. An interval of length one has zero error. Each longer interval contains a disagreement and the sum of all their lengths is $O_L(\log^3 N)$. Write $q(i,j)$ for the Y count from i to j in synchronized coordinates. Iteration gives
$$
    2^{n_0} c_t=3^{q(s,t)}c_s+
               \sum_{[i,j)}2^{i-s}3^{q(j,t)}\delta_{ij}.         \tag{13}
$$
Discard zero errors and multiply by the sign of $c_s$. The log cost of $|c_s|$ and all nonzero coefficients is at most $6R+O_L(\log^3 N)<n_0/2$ in binary logs. The exponents at two and three have the required weak orders and $q(s,t)\le n_0$.

For every nonzero error, $i-s\ge\lfloor\sqrt R\rfloor$. Its ratio in absolute value to the first term is at most
$$
      2^{i-s}3^{-q(s,i)}|\delta_{ij}|
       \le 2^{-(0.70\log_2 3-1)(i-s)+O_L(\log^3 N)}
$$
using the interval frequency bound. Their sum tends uniformly to zero, as required for strict dominance. Thus all the signed-list tests hold. At least half of the disjoint windows have $O_L(1)$ errors by (11). Their lengths $58R\le n_0\le62R$ occupy unboundedly many different dyadic bins as N grows, contradicting the finite bin bound in Defects. This rules out (11) on the retained event. Together with §§2–4 this proves (3).

## 6. A version using only the qualitative Subspace Theorem

Here is an alternative to the last appeal to Defects. It uses [the p-adic Subspace Theorem, Theorem 9.2][st] in fixed, possibly large, dimension. Suppose there are such pairs for an unbounded sequence of N. For each N take one of the windows of §5 with a bounded number of errors. Pass to a subsequence where that number is fixed and each $(i-s)/n_0$ in (13) has a limit. Group the terms with equal limiting position, including the first term at position zero.

Within any group factor out the smallest power of two and the smallest power of three as shown in (13). The remaining coefficient is an integer of size at most $2^{o(n_0)}$ except for the initial group, where it is at most $2^{6R+o(n_0)}$. Indeed within a group all differences in exponents are $o(n_0)$ by the length bound on the longer intervals. Drop groups with zero sum, retaining the initial group by dominance, and pass to a fixed dimension again. For the retained group values $V_1,\ldots,V_l$ in order,
$$
             |V_{i+1}/V_i|\longrightarrow0 \quad(i<l).
$$
In fact the distinct limiting positions have positive separation, and on the separating intervals $2^{\rm length}3^{-\rm count}$ decays exponentially by §4. The relevant interval goes from the last error endpoint of the earlier group (or s if none) to the first starting row of the later group. These endpoints differ from the limiting positions scaled by $n_0$ and translated by s by only $o(n_0)$. The earlier factored coefficient has modulus at least one, and every later one is $2^{o(n_0)}$ at most.

The sum is divisible by $2^{n_0}$. One term alone is impossible since the initial group starts at exponent zero at two and its integer coefficient has absolute value below $2^{n_0}$. At infinity and at three use coordinate forms on this vector, and at two replace the initial coordinate by the sum. Their product of local absolute values is at most $2^{-n_0+6R+o(n_0)}$ by cancellation of the displayed powers and the divisibility. The maximum height is at most $2^{4n_0}$. The Subspace Theorem puts the vectors on finitely many proper rational subspaces. This contradicts the separated magnitudes by taking the first nonzero coefficient of any fixed vanishing linear form. Thus the quantitative theorem is optional.

## 7. Finish the energy calculation

Expand each product in (1) using (2). Its integral summed over distinct first gaps is bounded at depths $d,e>0$ by a constant times (3). If exactly one depth is zero use the uniform marked bound for the cone and the exponentially small $L^1$ bound on the other $R_d$. This controls the terms with $\max(d,e)>n/2$ by every inverse power, both for the finite expression and its infinite counterpart. For the remaining depths, replace each cone by its uniform limit. The error tends to zero faster than any power in the required sum of norms by the same majorants and §1, using the marked version for a zero depth. This proves the first assertion of (1).

Now
$$
 h_{n,g}(y)=3\cdot 2^{-g}\mathbf1_{2^g y\equiv1\bmod3}
                             h_{n-1}((2^g y-1)/3).
$$
Changing variables gives $\sum_g\int h_{n,g}^2=E_{n-1}$ since $\sum_g 3\cdot4^{-g}=1$. Therefore $E_n-E_{n-1}=\int\mathcal D_n\,dy=\Lambda+O_B(n^{-B})$. The limit is positive. Indeed $h=\sum_g h_g$ is bounded below almost everywhere on ternary units by $H_\infty$ and [Shells (7)](../dependence/SHELLS.md). For $y=(3x+1)/2$ with $x\equiv1\bmod3$, both first inverse gaps one and three have unit preimages x and $4x+1$. Thus the two limiting terms overlap on positive Haar measure. Summation proves (1) with $c=1+\sum_{n\ge1}(\int\mathcal D_n-\Lambda)$, using a larger B for the remainder.

## Scope

The [finite replay](check_interaction.py) checks the word pairing, synchronization, signed difference expansion and exact increment identity. The probability and Diophantine bounds are written steps. On the original escape question a particularly dangerous contribution is concentrated on **one** incoming branch at each of a sequence of ordinary integer addresses. Those contributions are carried forward in the part of energy that repeats $E_{n-1}$. The estimate (1) controls the interaction of different branches in Haar average. It does not give the weighted pointwise bound of [Increments](../nine/INCREMENTS.md) or settle the $11/63$ question.

[w]: https://rstation.ai/problems/collatz/papers/146/v1
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf

