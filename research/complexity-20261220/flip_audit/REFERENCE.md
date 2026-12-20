# A comparison with a long binary tape at the same dates

**PROPOSED alternative proof for review.** The purpose is to transfer a path theorem for shifted binary inputs to the **same shifts** of ordinary integers. The auxiliary sample has many more bits. A transfer of the entire departure strings is generally impossible. The comparison concerns only a finite number of paths of centered, scaled counts.

Use $T(2x)=x,\ T(2x+1)=3x+2$ and $Q_j(x)$ the number of odd departures in the first $j$ shortcut steps. Write
$$
       \gamma=\log_2 3,\qquad \mu=1-\gamma/2.
$$
For a fixed $S>0$ put
$$
   G_n(t,y)=\frac{Q_{\lfloor nt\rfloor}(y)-\lfloor nt\rfloor/2}{\sqrt n},
                 \qquad 0\le t\le S,                              \tag{1}
$$
interpolating linearly at the grid points. Thus each fair-tape marginal has limiting variance rate $1/4$.

The method is [PR 230, FLOW §§1–4][F] and [JOINT §§2–4][J]. The additional observation is that the *unidentified joint maps on individual short intervals* can be compared between two samples. This avoids proving an independent-increment comparison for a fresh short interval at **every** pair of starting grades. We give the details, including the bit conditioning and the use of the same unit $n$ on both samples. [Haar](HAAR.md) uses this with a single power-of-two shift.

## 1. Transfer statement

Let $X$ be uniform on an interval $I_n$ of $V_n$ consecutive integers with $\log_2 V_n/n\to\rho>0$. Use fixed finitely many integer displacements $b_1(n),\ldots,b_m(n)$ such that $X+b_a$ is positive for each input. They can be arbitrary deterministic sequences and can include zero. Optionally condition on any prescribed values of a fixed finite list of bits of $X$, with indices $i_j$ satisfying $i_j/n\to z_j$, the $z_j$ distinct in $(0,\rho)$. Suppose
$$
                                 \mu S<\rho .                      \tag{2}
$$
Let $U$ be a uniform binary integer through $\lceil nS\rceil+1$ bits, without any bit conditions. It is harmless to realize $U$ by a consecutive interval of length $2^{\lceil nS\rceil+1}$ sufficiently far to the right that all shifts are positive. The path law does not depend on this translation by the parity bijection.

**Claim.** In bounded-Lipschitz distance for the uniform topology on the continuous paths,
$$
  d_{\rm BL}\big(
      \mathcal L((G_n(\cdot,X+b_a))_{a=1}^m\mid\text{prescribed bits}),
      \mathcal L((G_n(\cdot,U+b_a))_{a=1}^m)\big)\to0.              \tag{3}
$$
The *same* $U$ is used for every component. There is no assertion that the components are mutually independent. The assertion is uniform over choices of translation of $I_n$ and the displacements, in the sense of holding along every such sequence.

For each fixed bounded grade range at the finitely many cuts of a sufficiently short partition, except with vanishing probability the actual states up to $nS$ have residuals of size at most a fixed power of $n$:
$$
           T^j(X+b_a)= 3^{Q_j(X+b_a)} 2^{-j}(X+b_a)+O(n^D).        \tag{4}
$$
More precisely, for any error tolerance one can choose the range large enough, and then $D$ sufficiently large, for the limiting upper probability of failure to be below that tolerance. All exponents in later applications can be fixed before taking $n$ large.

If $\rho=\mu S$ with $\max_j z_j<\rho$, (3) still holds **in mean conditional distance** on a partition of a longer sample with strict slack into intervals of length $2^{\rho n+o(n)}$. See §6. No claim about a single prescribed short interval at equality is made.

## 2. Comparing the elementary records

Use intervals $[s,t]$ of fixed positive but sufficiently small length. Write $u=\lfloor ns\rfloor,\ h=\lfloor nt\rfloor-u$ and $g(z)=\lfloor u/2+z\sqrt n\rfloor$ for a deterministic scaled input $z$. At $s>0$ the prospective starting integer for component $a$ is
$$
                     y_a(z)=\lfloor 3^{g(z)}2^{-u}(X+b_a)\rfloor .
$$
Its prospective map sends $z$ to
$$
                   \frac{g(z)+Q_h(y_a(z))-(u+h)/2}{\sqrt n}.       \tag{5}
$$
Allow integer zero at these auxiliary starts. At $s=0$ only input zero is used with the actual initial integer. Define the same maps on the longer sample, with identical bases, times, grades and displacements. The parameter $n$ in these formulas never changes to the longer sample's bit length.

Take a finite list of inputs on any one interval with $s>0$. Use a least grade $k$ and a maximum spread $D=O(\sqrt n)$, enlarging the range if needed. Define
$$
           3^k2^{-u}X=w+\theta,\qquad w\in\mathbb Z,\quad0\le\theta<1.
$$
One record is
$$
             (w\bmod 2^h,\ \lfloor 3^{D+\lceil\sqrt n\rceil}\theta\rfloor).
                                                                    \tag{6}
$$
For $g=k+e$ each input to (5) is
$$
             3^e w+\lfloor 3^e\theta+3^{g}2^{-u}b_a\rfloor .        \tag{7}
$$
Thus a single record works for all arms. Uniformly in the translate inside the floor, at most $O(3^e)$ phase cells can contain a floor transition. Under the uniform cell law their total probability is $O(3^{-\lceil\sqrt n\rceil})$ per input. This remains negligible for a polynomial number of inputs.

We check the following joint record estimate from [FLOW (3)–(4)][F]. For a fixed finite list of **strictly separated intervals at positive times**, each avoiding all prescribed bit dates $z_j$ with a positive distance, and with sum of lengths less than a fixed sufficiently small $\lambda>0$, the joint law of the records in (6) is within $o(1)$ in total variation of the product of uniform laws, also after the bit conditions. The uniform law here is exactly the same for both samples.

For the shorter sample use the torus slopes $3^k2^{-u-h}$ for the intervals and $2^{-i_j-1}$ for the bit coordinates, the latter with two-cell partitions. Take $c>0$ sufficiently small compared with $\rho-\max(\mu S,\max z_j)$, omitting the maximum over bits if necessary. Choose $\lambda<c/20$. Use integer coefficients bounded by $2^{h+\xi n}$ for intervals and $2^{\xi n}$ for bits, with $\xi>0$ so small that the number of coordinates times $\xi$ is below $c/20$ and the separated time ranges and positive starting dates have margins greater than $3\xi$. Every nontrivial sum of these slopes with those coefficients has distance at least $2^{cn}/V_n$ from the nearest integer for all sufficiently large $n$.

For detail, suppose this separation fails. Fix the nonzero support along a subsequence. Clear the power-of-two denominators in the summands and in the nearest integer by a common $2^B$, denoting the resulting integer coordinates by $Y_l$ and, if nonzero, $Y_0$ for the nearest integer. At two and three use the coordinate forms. At infinity, if $Y_0$ is present use the other coordinates and their sum minus $Y_0$. If it is absent replace one summand by the sum. At each place the forms are linearly independent. In the first case the product of the local absolute values is at most
$$
                  2^{cn}V_n^{-1}\prod_l |d_l|,
$$
where $d_l$ are the integer coefficients. Indeed the common denominator cancels, all powers of three cancel, and the nonarchimedean factors of the nearest integer before clearing are at most one. In the second case the same bound is divided by the absolute value of the replaced summand before clearing. This is at least $2^{-\rho n+3cn}$ by (2) and the bit margins. Since $\prod_l |d_l|\le 2^{cn/10+o(n)}$, both bounds are exponentially small at heights at most $2^{O(n)}$. In dimension one with nearest integer zero the summand bound already suffices. Otherwise the [rational $p$-adic Subspace Theorem][S] forces a fixed rational relation on a subsequence. Passing to primitive coordinates can only decrease the product. Before clearing, the two-orders lie in the intervals $[-u-h,-u+\xi n]$ or $[-i_j-1,-i_j-1+\xi n]$, and the nearest integer has nonnegative two-order if present. These ranges have linearly growing gaps, so a fixed nonzero relation would have a unique least two-order. This is impossible.

Fejér convolution on the torus now gives the record estimate. Each nonconstant coefficient inside the chosen frequency box is $O(2^{-cn})$ by the geometric sum on an interval, uniformly in its location. The product smoothing kernel with the specified maximal orders therefore gives density $1+o(1)$ uniformly. On an interval coordinate the smoothing displacement exceeds $2^{-h-\xi n/2}$ with probability $O(2^{-\xi n/2})$ by the Fejér tail, while the smoothed coordinate is within that distance of a cell boundary with probability $O(3^{D+\lceil\sqrt n\rceil}2^{-\xi n/2})$. The bit coordinates use the same argument with $h=0$ and only two cells. Thus cell labels coincide except with vanishing probability. Under the product uniform law the prescribed bits cost exactly a fixed factor, proving the conditional comparison. For the longer sample use the same proof without bit coordinates and with $\rho$ replaced by $S$. Decrease $\lambda$ to work on both.

In particular, on any one such interval the two **vectors of maps** have asymptotically the same finite-list distributions, since the readout (7) is identical in the two experiments. They need not have a unique limiting vector law as $n$ varies.

## 3. Why arbitrary grades chosen by the past are allowed

Here are the order and residual details used below. They follow [FLOW §§3–4][F] and the [PR 222 mixed-family estimate][M]. The local scalar input is [Pair (2) and (P)](../logspace_audit/PAIR.md). We include the reduction to avoid any independence assumption on the incoming grade.

At a fixed positive interval start allow **all** integer grades $|g-u/2|\le K\sqrt n$ and offsets $|c|\le n^B$ in the starting integers $\lfloor3^g2^{-u}(X+b_a)\rfloor+c$. Work first on one arm, unconditionally on the bits. Estimate (6) applies on a single short interval, without needing to avoid any bit dates when we impose no conditions. It permits a uniform $w\bmod 2^h$ and an independent continuous uniform $\theta$, with all floors correct except with vanishing probability. For one arm the fractional part $\vartheta$ of the real first input at the smallest grade is fixed given $\theta$ and its integer part is uniform modulo $2^h$. Thus this family has form
$$
                      3^e w'+\lfloor3^e\vartheta\rfloor+c
$$
with that same uniform $w'$. Each individual tape is fair and independent in time. At each date, the residual from the real prediction evolves by $R'=(3^b R+b)/2$ at a fresh departure $b$. Thus
$$
                \mathbb E\sqrt{|R'|}\le
                    \frac{1+\sqrt3}{2\sqrt2}\mathbb E\sqrt{|R|}+1 .
$$
The multiplier is less than one. A union bound on polynomially many starts and dates yields simultaneous polynomial residuals, allowing a larger fixed exponent. These tests are prefix tests because the unread slope cancels. If the phase record is rounded, use its two endpoints with the same actual floors, taking cells without any floor ambiguity. Each initial error changes by at most one, and linearity of the propagated error gives the bound throughout the cell.

We also need simultaneous near-order. For every fixed $\alpha>0$, a pair initially ordered by a gap at least $\alpha\sqrt n$ in this one family has reversed gap at most $o(\sqrt n)$ at every later date of the short interval, except on one event of vanishing probability for the entire family.

For a proof, on the uniform tape call two arms joined when effective grades and affine functions of the unread digits agree. Such a pair remains joined. At each date keep one copy of each such label, let $B_j$ be the grade range and $W_j$ the sum of $1+\sqrt{|R|}$ over the retained labels. The initial weight is polynomial. Residuals at each grade differ by integers, so the count with $|R|\le C_0$ is $O_{C_0}(1+B_j)$. The preceding contraction, with $C_0$ sufficiently large, gives
$$
                  \mathbb E W_{j+1}\le r\,\mathbb E W_j+
                            C_1\mathbb E(1+B_j),\quad r<1 .
$$
In particular at $j_0=\lceil C_2\log n\rceil$ with $C_2$ large the expected weight is $O_K(1+\sqrt n)$, since $B_j\le 2K\sqrt n+2j+2$. Sort the labels at $j_0$ by grade. For neighbors at gap $d\ge0$ the normalized offset is $3^{-d}R_{\rm high}-R_{\rm low}$. The sum of their scalar costs $1+d+\sqrt{|\text{normalized offset}|}$ is $O(1+B_{j_0}+W_{j_0})$. Apply Pair (2) conditionally to each neighbor over the remaining part of the first $m_0=\lfloor n/(\log n)^2\rfloor$ dates. At $m_0$ the number of distinct labels is at most one plus the number of neighboring pairs still unjoined. Its expectation is $O_K(1+\log n)$. This proves the requisite small-family estimate directly.

With high probability there are at most $(\log n)^2$ retained labels at $m_0$. Up to that date all centered count changes are simultaneously $o(\sqrt n)$ by the marginal Hoeffding bound and a polynomial union, so every initially separated pair is still ordered. After $m_0$, on each remaining pair's first grade tie, the slope difference vanishes and the observed integer displacement is polynomial on the good residual event. When at least $\lceil n^{1/3}\rceil$ dates remain, apply Pair (P) at that stopping prefix whenever the observed displacement is polynomial, without conditioning on future residuals. The chance of failing to join in that delay is $O(\sqrt{\log n}/n^{1/6})$. Sum over at most $(\log n)^4$ pairs. If fewer dates remain, or during the delay, a reversal costs at most that many dates. This proves simultaneous near-order. The comparisons use only the $h$ binary digits after cancellation of the unread slope in the label tests.

Both the residual and order conclusions transfer to each bit-prescribed sample by the fixed density cost, and hold for the finitely many arms simultaneously. At time zero the only input is the original launch, for which the same residual bound follows directly from the short fair tape before bit conditioning.

## 4. Limits of the map vectors and independence across time

Choose a fixed partition of $[0,S]$ into pieces of length strictly below $\lambda$, cutting at every prescribed bit date in the interior. Extra fixed observation dates can be included. Use all rational scaled inputs to (5), with only zero at time zero. Include in the countable array the pieces, all equal subdivisions needed below and inward approximations by positive rational interior endpoints strictly avoiding the bit dates. Close under the same operations. Every coordinate is tight by the one-arm binomial bound before conditioning and the bounded density cost. Pass to a common subsequence on which both experiments have limiting arrays. Statements below about pathwise limits may be realized by almost sure coordinate convergence on a coupling of the countable array. The original input can be sampled conditionally on that finite-support array at each $n$. By further subsequence selection the high-probability comparisons in §3 hold eventually for each fixed interval, range, exponent and rational separation.

Each limiting map is nondecreasing on rational inputs by §3. On a strictly interior short interval its one-point law is normal with mean the input and variance one quarter the duration, by §2. For all short pieces, including endpoints, one also has continuity at any deterministic input almost surely and the same one-point law. We justify this assertion and the inward approximation at once.

First use the unconditioned one-arm comparison. Order and the normal marginal hold at every short piece with positive start by the one-interval proof, and at start zero the required law holds at input zero. A nondecreasing limit on the rationals extended by right limits is continuous at every fixed input almost surely, since the expected spread at rational brackets is their input separation. For fixed input $z$, shrink $[s,t]$ inward to $[s',t']$. On the actual prospective arm over the whole short piece the centered changes in the deleted ends, scaled by $\sqrt n$, exceed any $\delta>0$ with limiting upper probability $O((s'-s+t-t')/\delta^2)$ by the marginal fair tape. At $s'$ the arm is within a polynomial offset of its floor by §3. When its centered grade is within $\delta$ of $z$, its output at $t'$ is bracketed up to $o(1)$ by the maps from $s'$ at $z\pm 2\delta$, by near-order. Their limiting expected gap is $4\delta$. This proves inward continuity in probability, by first shrinking the deleted pieces and then sending rational $\delta$ to zero. The same applies at start zero with the actual input. All these error probabilities transfer to the bit conditions by bounded density. In particular one can use the **unconditional** bracket gap bound here, so no conditional law at a touching time is presupposed. The conditional laws on strictly interior pieces then give the asserted normal marginals for the full pieces and the same monotone-extension argument applies.

It follows from §2 by inward approximation that in both limiting arrays the vector map on each piece has the same law in the two samples. Moreover vectors on any collection of pieces with disjoint interiors and total duration less than $\lambda$ are independent within either array. Composition on any short piece holds almost surely at each fixed rational input. Indeed the intermediate limiting grade is independent of the next map vector by this small-total-length independence. Each original arm there is in the polynomial-offset family. Squeeze the output between images of two rational brackets of its limiting grade, using near-order at a fixed positive scaled separation first and then continuity at the independent grade. Repeat through the subdivision. This remains a coordinatewise argument, never asserting order between different displacements.

We recall why the total-length budget can now be removed, as in [FLOW §1][F]. For each of $b$ fixed disjoint pieces test a finite list of vector evaluations by a bounded Lipschitz function of modulus at most one. Subdivide that piece into $M$ equal parts. Its test $Y$ is a function of the $M$ independent **vectors** of submaps. Replacing one vector independently changes the expected absolute difference of each evaluation by $O(M^{-1/2})$ in the following sense. Immediately after the replacement this bound follows by the marginal variance at the common independent incoming grade. Every subsequent independent nondecreasing map preserves expected absolute distance by its mean. Therefore the test's mean-square resampling cost is $O(M^{-1/2})$ by Lipschitz continuity and boundedness.

For the orthogonal product decomposition $Y=\sum_{A\subseteq[M]}Y_A$, obtained by applying identity minus coordinate average on $A$ and averaging on its complement, it follows that
$$
             \sum_A |A|\|Y_A\|_2^2=O(\sqrt M).
$$
Indeed half the resampling cost in one coordinate is the energy of terms using it. Truncation at $|A|\le M^{3/4}$ has vanishing $L^2$ error in the actual marginal law. Each term of a product of such truncations, or of their squared moduli, involves subintervals of total duration $O_b(M^{-1/4})$. The expectations factor across the original pieces by small-total-length independence. In particular the $L^2$ norm of any subproduct of truncations is at most one. Telescope the substitutions using Cauchy–Schwarz and the pointwise bound on untranslated tests. This proves independence of the original vector maps across the entire partition.

## 5. From map vectors to the true paths

Propagate the genuine trajectories through the partition by the same rational-bracket argument. At every cut the incoming vector of limiting grades is now independent of the next map vector. The polynomial residuals propagate by §3 with a larger fixed exponent after each of finitely many pieces. This proves (4) and identifies the limiting laws at any fixed finite list of times as compositions of the map vectors. Those laws coincide between the samples, whether or not the vector map laws were unique before passing to the subsequence. Each component separately has Brownian finite-dimensional laws of variance rate $1/4$.

For tightness, use a short partition of mesh at most $\delta$ with $O(1/\delta)$ pieces, including the prescribed cuts. By the individual Brownian finite-dimensional laws a fixed large compact grade range contains all incoming grades with high probability uniformly as $\delta\downarrow0$ after $n\to\infty$. For any fixed tolerance $\epsilon>0$ bracket incoming grades by a fixed deterministic mesh of spacing $\epsilon/20$, choosing endpoints at distances between $\epsilon/20$ and $\epsilon/5$. The order comparison holds at **every** intermediate date. For any mesh arm the centered variation through its whole short piece exceeds $\epsilon/2$ with probability $O(e^{-c\epsilon^2/\delta})+o(1)$ by maximal Hoeffding before conditioning. Take a union over the fixed mesh, finitely many arms and $O(1/\delta)$ pieces. To control the modulus one can take a regular mesh of time step $\delta$ with the fixed cuts inserted, so an interval of length $\delta$ meets at most a bounded number of pieces for small $\delta$. This proves tightness as in JOINT §3. The endpoint interpolation can use a slightly larger horizon satisfying (2). The common-subsequence comparison now proves (3).

## 6. Localization at the boundary

Suppose a longer ordinary sample satisfies (2) and is partitioned into shorter cells of length $2^{\mu S n+o(n)}$ with a final negligible remainder. Assume all prescribed bit limits lie strictly below $\mu S$. Conditional on any one full cell and the bit values, (3) holds through $S-\delta$ for each fixed small $\delta>0$, uniformly by subsequences. Freeze the two paths after $S-\delta$ in that comparison. Averaging the conditional bounded-Lipschitz error of this freezing over cells, with their actual conditional probabilities, costs at most the expected path change truncated at two on the original sample. This tends to zero as $\delta\downarrow0$ after $n\to\infty$ by tightness. The long uniform tape has the same tightness by its individual fair trajectories. This proves the claimed mean conditional comparison. In particular, when the reference path law converges, the conditional probabilities of any fixed continuity set converge in mean to its limiting probability.

The proof permits an arbitrary fixed number of translates. Identifying the comparison law for a prescribed list is a separate problem on the long tape. Large bit-dependent shifts can be included by splitting into the finitely many prescribed-bit events first.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[J]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
[M]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate
[S]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
