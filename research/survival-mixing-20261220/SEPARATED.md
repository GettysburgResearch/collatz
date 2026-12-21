# Independent destinations on different powers of three with one shared input

**PROPOSED.** The single-progression argument of [PR 230, Flow][flow] and the map comparison in [PR 248, Reference][ref] are used here with their written assumptions. The mark conclusion additionally uses [Single §§1–4][single]. We give the new separation proof. [PR 230, Joint][joint] concerns distinct fixed rational multipliers *outside* the same powers-of-two-and-three class. The multipliers below are inside a single such class, at linearly separated exponents, and the horizons may differ. [Blocks](SLABS.md) uses this on deterministic families of launches.

## 1. Claim

Take just one $W$ uniform on the integers of $[2^n,2^{n+1})$, and use a fixed finite number of arms
$$
    X_i=3^{a_i}W+b_i,\qquad a_i\ge0,\qquad
    a_i/n\to A_i<\infty,\qquad 0\le b_i\le C3^{a_i}.
$$
All coefficients are ordinary integers. Assume the $A_i$ are pairwise distinct. Write $\gamma=\log_2 3$, $\rho=1-\gamma/2$.

1. On arbitrary fixed horizons $0\le s\le S_i<(1+\gamma A_i)/\rho$ the centered trajectories
$$
             (Q_{\lfloor ns\rfloor}(X_i)-\lfloor ns\rfloor/2)/\sqrt n
$$
converge jointly to **independent** Brownian motions of variance rate $1/4$, with linear interpolation. The corresponding additive intercepts are simultaneously polynomial in $n$ up to those dates outside arbitrarily small limiting probability on choosing the exponent large enough.
2. For any fixed Boolean marks $f_i$ of ordinary means $p_i$ invariant above fixed cutoffs, the vector $f_i(X_i)$ converges to **independent** Bernoulli variables of parameters $p_i$. In particular this holds for membership in any specified components. For each fixed target, on visits, the first-visit time differs from $(n+\gamma a_i)/\rho$ by $O_{\Pr}(\sqrt n)$ and its grade differs from half this prediction by $O_{\Pr}(\sqrt n)$, in the unconditional exceptional-probability sense. With arbitrarily high probability each arm reaches a fixed finite set within these clock tolerances.

Both statements hold uniformly when $a_i\le Cn$ and $|a_i-a_j|\ge\epsilon n$ for $i\ne j$, with uniform positive slack for the first, by taking subsequences. We make no assertion of total variation independence of whole parity strings.

## 2. The arithmetic step

We use ordinary absolute value and the standard absolute values at two and three. Write $S=\{\infty,2,3\}$ and $|p|_p=1/p$. Here is a useful detail of the [rational Subspace Theorem][st]. Consider a fixed number of nonzero rationals
$$
             Y_i=h_i 2^{u_i}3^{v_i},
       \qquad h_i\in\mathbb Z,\quad |u_i|+|v_i|=O(n),\quad
             \prod |h_i|\le 2^{\eta n}.
$$
If there is a fixed rational relation on an infinite sequence, pass to a minimal support among all fixed relations recurring on subsequences. On that support
$$
      \mathcal H=\prod_{p\in S}\max_i |Y_i|_p
                           \le 2^{\eta n+o(n)} .                   \tag{1}
$$
Indeed write the relation with all coefficients nonzero and eliminate one coordinate. At each of the three places take as forms the coordinates **other than a largest one** on the original support, fixing these indices on a subsequence. In the remaining dimension they are independent. Their product at the vector is bounded by
$\prod |h_i|/\mathcal H$. Clearing common powers of two and three does not change the product by the product formula. The integer height is at most $2^{O(n)}$, and passing to primitive coordinates can only decrease the product. A violation by a fixed exponential factor therefore gives another fixed relation among the retained coordinates by the Subspace Theorem, contradicting minimal support. For a two-term relation the product on the one surviving variable is bounded below by a positive constant after clearing, giving (1) directly. The same argument permits an additional arbitrary nonzero integer coordinate when its absolute value is included in the bound on the product of the $h_i$.

The application first eliminates the possible large nearest integer using two-adic orders. On indices of the displayed form alone one has
$$
    \mathcal H \ \ge\
       2^{\max u_i-\min u_i-\eta n},\qquad
    \mathcal H \ \ge\
       3^{\max v_i-\min v_i}2^{-\eta n}.                           \tag{2}
$$
For example, use the coordinate with largest $u_i$ at infinity, the smallest $u_i$ at two and the smallest $v_i$ at three. The possible losses in the last two factors are at most $\prod|h_i|$ together, even if the two chosen indices coincide. This is the reason for using the product of coefficient bounds instead of the same loss once per interval.

### The affine records

For the moment replace the sample by any interval of $V=2^{\omega n+o(n)}$ consecutive $W$, $\omega>0$, and suppose
$$
                  \min_i(\omega+\gamma A_i-\rho S_i)>0.           \tag{3}
$$
Use a finite collection of short intervals within the separate arm horizons, with starting dates on the scaled time axis at least $s_0>0$ fixed in advance. Require strict separation only **within each arm**. Denote each interval's actual starting date by $t_j$, its integer length by $l_j$, its arm by $i(j)$, and its least prospective grade by $q_j=t_j/2+O(\sqrt n)$. The shifts $b_i$ give fixed phases. The relevant slopes for the analogue of Reference (6) are
$$
                 z_j=3^{a_{i(j)}+q_j}2^{-t_j-l_j}.
$$
We claim the joint records become independent uniform provided $\sum_j l_j/n$ is below a sufficiently small fixed $\delta>0$, depending on $s_0$, the slack and slope separations, independently of the number of intervals. The error in total variation goes to zero for each fixed collection.

In detail, take $\eta>0$ small relative to $s_0$, $\omega$, the margin in (3) and all nonzero differences $|A_i-A_{i'}|$, then $\delta<\eta/4$. For the fixed collection take $\xi>0$ so small that total coefficient budget $\sum_j(l_j+\xi n)\le\eta n$, and that $\xi$ is less than a quarter of the minimum positive starting date and of every separation required within an arm. For integers $|h_j|\le 2^{l_j+\xi n}$ not all zero we claim
$$
                 \left\|\sum_j h_j z_j\right\|
                               \ge 2^{4\eta n}/V                 \tag{4}
$$
for large $n$, shrinking $\eta$ in advance so that the margin in (3) is greater than $10\eta$. Norm here means distance to the nearest integer. Otherwise pass to fixed nonzero support and include the negative of the nearest integer if nonzero. Use all coordinate forms at two and three. At infinity replace the nearest-integer coordinate, or one of the others if absent, by the sum. In the first case the product of the form values is at most $2^{5\eta n}/V$: the large nearest integer enters at only the finite places with absolute values at most one. In the second case divide the same bound by the absolute value of the replaced term, at least $2^{(-\omega+9\eta)n}$ by (3) and the choice of $\delta$. Both estimates are exponentially small. As above, the Subspace Theorem forces a fixed rational relation, with dimension one excluded by the same lower bound.

Take a minimal recurring support. If it includes the nearest integer, the other terms alone may not satisfy a relation. To handle this case use the proof of (1) with a different choice of forms. At infinity omit the nearest integer, at two omit a coordinate of **largest two-adic norm**, at three omit that same nearest integer. After elimination the product is bounded above by
$$
             \prod_j |h_j|\,\big/\max_j |h_j z_j|_2 .
$$
The maximum in the denominator is at least $2^{(s_0-\xi)n}$ since the $l_j$ contribution covers the coefficient size. Take $\eta<s_0/4$. This gives a new relation on fewer terms as before, a contradiction. We only require the small-total-length assertion on times bounded away from zero. Section 3 removes the initial gap after removing the total-length restriction.

Now (1) and (2) apply with $u_j=-t_j-l_j$ and $v_j=a_{i(j)}+q_j$. The end dates in a minimal relation differ by at most $(2\eta+o(1))n$ and the ternary exponents by at most $(2\eta/\gamma+o(1))n$. Since each length is at most $\delta n$, the starting dates differ by at most $(2\eta+\delta+o(1))n$. It follows that the corresponding $A_i$ differ by at most $2\eta/\gamma+\eta+\delta/2$. We chose $\eta$ so small that the relation must lie on a single arm. Within one arm the two-orders of the terms are in $[-t_j-l_j,-t_j+\xi n]$, separated by growing gaps. Fixed nonzero coefficients cannot cancel a unique least order. This proves (4).

For each interval, the record stores the integer part of $3^{q_j}2^{-t_j}X_{i(j)}$ modulo $2^{l_j}$ and its fractional part on a grid with $3^{D_j+\lceil\sqrt n\rceil}$ cells, where $D_j=O(\sqrt n)$ covers the grade spread of interest. This is an equal-cell partition of the corresponding circle coordinate of slope $z_j$. To see total variation convergence, convolve independently by Fejér kernels of orders $\lfloor2^{l_j+\xi n}\rfloor$. All nonconstant coefficients of the convolved law are $O(2^{-4\eta n})$ by the geometric sum and (4). There are at most $2^{\eta n+o(n)}$. The perturbation exceeds $2^{-l_j-\xi n/2}$ with exponentially small probability, by the kernel tail bound. The smoothed coordinate is within that distance of a cell endpoint with probability $o(1)$ by the grid size and the uniform comparison. Thus the unsmoothed cell labels give the same conclusion. Each additional prospective grade reads off the integer part after multiplication by a power up to $3^{D_j}$. Lost floors cost $O(3^{-\lceil\sqrt n\rceil})$ per grade under uniform labels, as in Reference. These estimates also cover any polynomial number of grades on the same grid.

## 3. Removing the budget and then the initial gap

Here we specify the probability arguments we import to ensure that the dependence of the budget on $s_0$ is harmless.

* For each arm use the prospective maps of [Reference (5)][ref] starting at times at least $s_0$. The actual starting formula there is replaced by $\lfloor3^{g}2^{-t}X_i\rfloor$. The record just proved gives the same uniform integer low bits and independent uniform fractional coordinate. Thus the polynomial residual and near-order bounds of Reference §3 apply to the entire grade range on **one arm**, with arbitrary polynomial initial offsets, on each short piece. No order between distinct arms is used. This also holds with any given starting interval of the sample subject to (3).
* On each strip of times $[s_0,S_i]$ take a fixed partition into pieces shorter than the budget, and all subdivisions and inward approximations used in [Reference §§4–5][ref]. Pass to limiting maps on rational inputs as there. Their marginals have mean the input and variance one quarter of the duration, and each map is nondecreasing. The rational bracketing proof of inward continuity applies within each strip. Hence the limiting maps on any collection of subpieces with total length below the budget and disjoint interiors **within each strip** are independent, by §2. Composition over subdivisions holds by bracketing at incoming grades independent of the next submap. These are exactly the hypotheses of [Flow §1][flow] on the disjoint union of the strips.
* Apply the total-length removal there, concatenating the strips and never subdividing across a seam. Briefly, a bounded Lipschitz test of finitely many evaluations of one piece is a function of $M$ independent submaps. Resampling one costs $O(M^{-1/2})$ in mean square by the one-point variance and preservation of expected absolute distance by later independent monotone maps. Thus projection to interactions of at most $M^{3/4}$ submaps gives $o(1)$ error in $L^2$. Products over fixed lists of pieces, including squares of such projections, now factor by the small-total-length property. Cauchy–Schwarz and telescoping remove the projections. This proves independence for all the required pieces for any fixed $s_0$.
* Start each strip at scaled grade zero, meaning actual grade $\lfloor ns_0/2\rfloor$. Composing the maps gives independent Brownian increments by the one-point laws and independence. For the actual trajectories take $s_0<\min(\omega/2,\min S_i)$, omitting trivial horizons. Through $s_0$ the low bits of each arm are marginally asymptotically uniform since the slope is odd, with polynomial intercepts and maximum scaled fluctuations $O_{\Pr}(\sqrt{s_0})$. No independence of this first part from the strips is needed. If the true scaled input lies between $-\delta_0$ and $\delta_0$, bracket it by the flows from $-2\delta_0$ and $2\delta_0$ on the same strip. At the first step near-order applies at positive separation. At later steps one may use arbitrarily small fresh outward perturbations of the brackets at each cut. Their propagated expected gap at any specified time is $4\delta_0$ plus the sum of the perturbations, by independence and the mean identity. More formally, at fixed $s_0$ take subsequential limits also for the true cut grades. They are tight by the marginal [Flow] theorem applied with the actual sample interval length as parameter. A true limiting input bracketed weakly by lower and upper values has output bracketed by the limiting images whenever the map is continuous at the two bracket endpoints. This follows from near-order against fixed rational inputs strictly outside the endpoints and then letting those rationals approach. The bracket endpoints have that continuity by independence of the strip submaps. Iterate over the finitely many cuts. This gives the same $4\delta_0$ estimate without a factor for the number of subpieces.

Send $s_0$ to zero with $\delta_0=s_0^{1/4}$ for any fixed finite list of observation dates. This proves the independent finite-dimensional limits. Marginal path tightness follows from the same short-piece argument as Reference §5 or [Joint §§3–4][joint] with one arm. The latter allows exactly this slope $3^{a_i}$ on the interval of length $V$ with arbitrary translations and positive launches. Polynomial residual bounds use a single fixed small $s_0$ and the same finite propagation on each strip, with an exponent chosen after fixing the allowed error. This proves part 1 and the local version under (3).

## 4. Marks and clocks

Choose $B=\lfloor\kappa n\rfloor$ with $\kappa>0$ fixed small. Stop arm $i$ at its own first predicted log crossing below $B+1$ as in [Rotation §3](ROTATION.md), near
$$
                    t_i=(n+\gamma a_i-B)/\rho .
$$
The adjusted grade $k=a_i+Q_j$ then has centering $a_i+t_i/2$ and dividing by $\sqrt n$ after centering gives a normal limit of variance $(1+\gamma A_i-\kappa)/(4\rho^3)$. These variables are independent in the limit. Indeed we may use the predictor $3^k2^{-j}W$ near the crossing since $b_i/3^{a_i}$ is bounded, with effect $O(2^{B-n+O_{\Pr}(\sqrt n)})$ on the predicted state. Use the same crossing substitution and path tightness as in Rotation. The lower bound using the multiplier on $X_i$ prevents an earlier small state. Mean conditional convergence on cells of length $\lfloor 2^{n-B-n^{2/3}}\rfloor$ follows by freezing each arm a little before $t_i$ so that (3) holds with strict slack for every arm, and then using full-sample tightness as in Reference §6.

Use the rounding of Rotation §3 and [Single §3][single] with each arm's own grade bins and anchor. For a fixed finite list the bad-cell costs add. The common phase is $v=\log_2(W/2^n)$ and the representatives have labels at phase $R^k v$ at octave $B$. Independent normal grades on the $\sqrt n$ scale imply product limiting mark probabilities by [Single (3)][single] as $\kappa\downarrow0$, approximating the normal densities by interval functions. The bounded phase weight $(\log 2)2^v$ is allowed. Passing from integer $W$ to its uniform real unit cell costs $O(2^{B-n})$ for each independently selected rotation of a step function with $O(2^B)$ jumps. This proves the mark assertion.

For the clock assertion use the fixed-time rounding in [Threshold §4](THRESHOLD.md) separately at $\lfloor t_i\rfloor$, with adjusted grades $k$ centered at $a_i+t_i/2$. The same anchor size and cell variation estimates hold, since $n+\gamma a_i-\rho t_i=B$. Apply [Renewal §3.1][renew] on the rounded octave representatives exactly as in [Order §3](ORDER.md). The remaining time to a fixed finite set is $B/\rho+O_{\Pr}(\sqrt n)$ and the centered grade there is $O_{\Pr}(\sqrt n)$. On visits to the specified target the same bounds follow by first-hit tightness on the representatives. This proves the rest of part 2.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[joint]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[st]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
