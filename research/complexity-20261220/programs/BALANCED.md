# Hard parity prediction on contracting ordinary trajectories

**PROPOSED.** Combine the [switch compiler](PHYSICAL.md), the [logspace simulation](../space/RECORDS.md#1-deterministic-simulator) and the modifications below. We credit [Stérin's draft](../sources/computation.md) for the polynomial-width computation strategy and the six-step padding. The purpose here is to impose a condition on **every contiguous window** of the ordinary shortcut trajectory while retaining the computation. This gives a total decision problem with a uniform logarithmic-space upper bound.

## 1. Statement

Let $X$ be a positive $n$-bit integer with no leading zeros. Use $T(x)=(3^e x+e)/2$ for $e=x\bmod 2$. Let $Q_j$ be the number of odd departures up to but excluding time $j$. Fix a positive integer $C$ and write $b(n)=\lceil\log_2(n+1)\rceil$. Say $X$ passes the window test if

$$
 \left|Q_{i+l}-Q_i-l/2\right|\le l/10
 \quad(0\le i\le i+l\le n,\ l\ge C b(n)).                             \tag{1}
$$

Define a total language by accepting exactly when the test passes and $T^n(X)$ is odd.

* For each fixed $C$ this language belongs to **uniform L**.
* For all sufficiently large fixed $C$ it is **L-hard under nonuniform TC⁰ many-one reductions**. The reductions always pass the test, including on no instances. For an ordinary logspace decider the descriptions of the reduction circuits can be constructed in deterministic polynomial time.
* Under these same nonuniform reductions the language is hard even for L/poly, hence complete for L/poly. That statement uses advice on the reduction side. No uniform constant-depth hardness claim follows.
* For any desired fixed $a>0$ one may enlarge $C$ so the test passes on all but $O(n^{-a})$ of the $n$-bit inputs. This is a worst-case hardness result inside a high-density set. It gives no average-case lower bound.

In fact every passing trajectory has, for all sufficiently large $n$,

$$
     T^j(X)>2^{n/2}\ (0\le j\le n),\qquad
     T^{i+l}(X)\le 2^{-l/30} T^i(X)\ (l\ge C b(n),\ i+l\le n).
$$

Thus the hard prediction does not need any long climb or a visit to small values. First descent is early on these instances. See [REDUCTION](REDUCTION.md) for a different construction in which first descent itself carries the computation.

## 2. The test and the simulator

For each segment in (1) the affine multiplier is at most $(3^{3/5}/2)^l\le2^{-l/24}$. A shorter segment has multiplier at most $(3/2)^{Cb(n)}$. Thus all segment multipliers are polynomial. Apply [RECORDS §1](../space/RECORDS.md#1-deterministic-simulator) through $n$, rejecting on overflow with cap $n2^{Cb(n)}$. This never rejects a passing input. On a run with no overflow the exact counts are available, so one can check (1) by rerunning the simulation for each pair of indices using logarithmic space. Return the parity at time $n$ only on passing inputs.

The lower count bound gives $T^j(X)\ge 2^{n-1-j}3^{2j/5}$ for $j\ge Cb(n)$, and $2^{n-1-j}$ suffices earlier. Both imply the asserted exponential floor. Above this floor each odd step introduces a relative factor at most $1+2^{-n/2}/3$ beyond its multiplier. Even $n$ such factors together cost at most $2^{l/120}$ for large $n$ and $l\ge1$. This proves the window contraction. Finally the first $n-1$ parities of a uniform $n$-bit input are independent fair bits by the triangular parity bijection. The last bit changes any centered count by at most $1/2$ relative to the count on the preceding $l-1$ bits. Hoeffding's inequality and a union bound over $O(n^2)$ intervals prove the density claim.

## 3. The extra constraint during compilation

Use the notation of [PHYSICAL](PHYSICAL.md) with $w\ge\max(2m,g)$, $U$ a sufficiently large fixed power of $w$ divisible in its exponent by four, $R=U^2,\ A=U^8,\ D=U^{11},\ B=U^{12},\ F=U^{14}$. The clock is $K=g(F+O(U^{12}))$. Take the even steering length $L$ from [DERANDOMIZATION](DERANDOMIZATION.md), increasing its fixed polynomial exponent as needed. Choose $L$ first and then $U\ge(wL)^{10}$. All asymptotic claims concern large $w$.

Use bins of length $b_*=C_*\lceil\log_2 w\rceil$ within specified segments, dropping the last incomplete bin. Require each full bin on each record to satisfy
$$
                       |u-b_*/2|\le b_*/20.                           \tag{2}
$$
Here $u$ counts odd departures. Take one sufficiently large absolute integer $C_*$. Under fair fresh bits every current arm has independent fair parities marginally, since its next unread coefficient is odd. The probability of violating any full bin inside a given segment of polynomial length is smaller than any specified inverse polynomial in $w$ by choosing $C_*$ large enough. Only finitely many fixed exponents are needed here. This includes all records at once, **even when some are omitted from the steering score**.

Require (2) separately for each steering block, and for the two parts $B,F-B$ of the final merger. These requirements are compatible with the original choices. The probabilistic steering event in [STEERING](../logspace_audit/STEERING.md) has probability at least $1/(2000w)$, and the joint merger event in PHYSICAL has probability $1-o(1)$. The deterministic versions are given in §6. We now replace the two parts of the gate that would otherwise use long, strongly biased words.

### From a small gap to a switch

At the end of the approach, the selected pair satisfies $Y=3^dX+c$ with $d=2R+O(U)$ and $\log(2+|c|)=O(R)$, $c\in\mathbb Z$. Allow $J_*=U^5$ steps. By the [pair estimate (P)](../logspace_audit/PAIR.md), with probability $1-O(U^{-1/2})$ the two records become equal with equal exponent within that time. Stop **one step before** the first such absorption. This predecessor necessarily has $(d,c)=(1,1)$ in increasing exponent order. At a tie with nonzero offset a simultaneous equal-parity step preserves nonzero offset, and the only way to enter an absorbed tie from a positive gap is $d=1$ with the lower input odd and the upper even, giving $(c-1)/2=0$.

Replace the absorbing step by the four-step route of PHYSICAL,
$$
       (1,1)\to(2,2)\to(2,1)\to(1,-1)\to(0,-1),
$$
choosing lower parities $0,0,1,1$. Reverse orientation to get the desired tie of offset one. The preceding random prefix obeys (2) on all its complete bins by intersecting with the high probability event for $J_*$ steps. The bits of the route and the seven exact switch bits stay unrestricted.

### Launching the pair after the switch

The switch outputs in increasing offset order have $(d,c)=(0,1)$. Choose lower parity zero for one step, giving $(1,2)$. Use fair fresh bits up to the first gap in $\{0,R\}$, for at most $J_*$ steps. The changing gap is a simple symmetric walk, with expected waiting time up to and including a change bounded by $H_*=5+\lceil\log_2 R\rceil$ at every interior level. This follows from [DERANDOMIZATION (2)](DERANDOMIZATION.md). In embedded moves the expected number to exit from 1 is $R-1$ and the chance to hit $R$ is $1/R$, by the usual linear and quadratic gambler's ruin formulas. The expected physical duration is at most $H_*(R-1)$. Consequently success by the deadline has probability at least
$$
              1/R-H_*(R-1)/J_*=\Omega(1/R).
$$
Require (2) and also require the odd count of every unaffected copy at **every prefix** of the $J_*$ bits to deviate from half its length by at most $U^{11/4}$. Hoeffding and a union bound cost $o(1/R)$. A successful stopped word exists. All complete bins of the stopped word satisfy (2).

The copies of an unaffected slot now have exponent difference at most $8+2U^{11/4}<U^3$. Modify the clamp in PHYSICAL §5 from $[-4R,4R]$ to $[-U^3,U^3]$. The initial score is zero. The separation proof still works, since included copies have gaps greater than $U^3>L$. It leaves copy gaps at most $U^3+U$, still $o(U^{25/4})$. Distinct groups stay separated by $\gg D$ through both replacement procedures and the amplification, which together cost $O(J_*+AL)=o(D)$. The time since the switch before the $B$ bits is now $O(J_*+AL)=o(B)$. All displacement bounds at the merger cut, count requirements, additive bounds and restoration estimates remain valid. Thus the packing, spacings and endpoint forms of PHYSICAL still hold.

## 4. From bins to arbitrary windows

Inside a segment on which (2) holds, every subinterval of length $l$ has centered count of absolute value at most $l/20+O(b_*)$ by discarding the two endpoint fragments. Consecutive steering blocks can be treated as a single phase at cost $l/16+O(b_*)$ on each subinterval. Indeed the complete interior blocks have length $L\gg b_*$, so their per-block error is absorbed by $(1/16-1/20)L$. The same argument applies to every physical arm through that phase.

Each gate has a bounded number of phases including the two stopped segments, the bounded-length exact routes, the steering phases and the two merger segments. Hence every partial gate has centered count bounded by $l/16+O(b_*)$. Every **whole** gate has the same bound without the additive error, since its position change is $O(wD)=o(F)$ and duration at least $F$. This telescope follows directly from $p=a-t/2$ along an occupant, including an exchange. Any interval across a list has at most two partial gates. The estimate $l/16+O(b_*)$ therefore holds uniformly for all intervals of all physical histories.

## 5. Reading at exactly the bit length

Use the reversible list of [REDUCTION §1](REDUCTION.md) with initial label zero and final slot zero for acceptance or one for rejection. At time $K$ the two possible outputs are
$$
               X_i(h)=b_i+3^{A_i}h,\qquad i=0,1,
$$
for terminal continuation $h$. The positive gap $d=A_1-A_0$ is polynomial. Of $h=0,1$ choose a value for which $j=v_2(X_1(h)-X_0(h))\le v_2(3^d-1)=O(\log w)$. Such a value exists by subtracting the two differences. The outputs have the same first $j$ parities and opposite parities at time $j$ after the program. Adding $2^j$ to $h$ flips both parities at that date. Fix $h$ so the accepting parity is odd.

Put $k=K+j$, $N=2^k$. The packed seed from PHYSICAL (1), with $H_K=h$, is required only modulo $2N$. Take a representative $y$ in $[9N/2,9N)$ not divisible by three. The interval contains at least two successive representatives modulo $2N$, and they cannot both be multiples of three. Write $y=9q+c$ with $N/2\le q<N$ and $c\in\{1,2,4,5,7,8\}$. Use the six-step padding from [Stérin's draft](../sources/computation.md),
$$
  (r,c)\in\{(4,1),(8,2),(24,4),(34,5),(49,7),(48,8)\},
  \qquad X=64q+r,\qquad T^6(X)=9q+c.
$$
Direct substitution verifies all six identities. The seed has exactly $n=k+6$ bits and its parity at time $n$ gives the specified answer. In addition to the program, a window sees at most $6+j=O(\log w)$ arbitrary steps. Since $w\le n$, increasing $C$ yields (1) from §4. Choose a fixed sufficiently large minimum $w$ to include short source lengths. The encoding uses a sum of literal-selected constants and arithmetic including division by nine and a bounded number of candidate tests. All are available in TC⁰ as in REDUCTION. None uses the evaluated permutation.

## 6. Deterministic generation of the extra constraints

Here we give implementation details to establish the stated construction time. Use the potentials of [DERANDOMIZATION](DERANDOMIZATION.md). The extra conditions are enforced by optimizing a weighted sum of conditional expectations. All forecasts are for fair remaining bits on a single record at a time, so they are exact binomial sums. All integer powers below may be formed exactly. The number of operations and bit lengths are polynomial.

### Steering with bins at no loss of support

Recall the algorithm of DERANDOMIZATION §1–3. At ordinary bit decisions the linear score has zero drift and the occupation penalty decreases in expectation until a good date is reached or a phase finishes. At a good date a short word of length $k_0=t+1=\Theta(\log w)$ gives an expected gain of at least $0.4/w$ when its first $t$ bits are fair and the last bit maximizes the score. This distribution has density at most two relative to the fair word distribution. Distinct short words chosen this way occupy disjoint intervals, even across successive phases.

For each full bin and record maintain a penalty equal to
$$
  2wL\cdot 2^{a}\cdot\Pr(\text{bin violation}\mid\text{bits fixed so far}),
  \qquad a=\lceil b_*/k_0\rceil+2
                 -\#\{\text{chosen short words touching the bin}\}.
$$
The exponent stays between zero and an absolute constant, by disjointness. The total initial penalty is $o(1)$ by taking $C_*$ large. Subtract all these penalties from the adjusted score throughout the algorithm. At an ordinary fair bit the penalties have the same expectation. When selecting a short word, decrement $a$ on touched bins. The expected penalty under the biased word rule is then at most its former value by the density bound. A bin wholly in the future retains the same conditional probability, by fairness of the future individual parities. A bin wholly in the past is fixed. Thus exhaustive optimization of the adjusted score still obtains the required expected gain. At a good date one can drop the nonnegative occupation penalty before optimizing this word.

The proof per phase in DERANDOMIZATION §2 now applies to score minus bin penalties, which are carried continuously through the phases. In particular the loss from initializing each occupation penalty is still $o(1/w)$. After $100w^2$ phases the score minus bin penalties is at least $10w-o(1)$. For the balancing suffix in §3 also subtract the original terminal count penalties. At suffix start these new penalties are exponentially small, just as before. At its end the score minus all penalties exceeds $w$. Since the score never exceeds $wL/2$, even one failed full bin is impossible. We preserve the steering requirement and (2) simultaneously.

### Obtaining the pre-switch pair

The long random approach to absorption in §3 here can be replaced by two deterministic segments. Start with a burn of $U^{5/2}$ steps. Ensure the new additive term measured just from this burn on each selected record is at most $U^3$ and the count deviations of the two records are at most $U^{3/2}$. Enforce (2) on all slots. Use the sum of additive expectations divided by $U^3$, count violation probabilities and all bin violation probabilities. Initially this is $o(1)$ since the expected additive contribution is one fourth the duration. Select the smaller conditional value at each bit. If the pair absorbed during the burn, truncate before that first absorption and take the four-step route. This preserves (2) on complete bins of the retained prefix.

Otherwise the post-burn gap is $g=O(R)$ and the integral offset $d$ satisfies $|d|/3^g=O(U^3)$, now using the notation of DERANDOMIZATION §4. Indeed the two burn counts differ by $O(U^{3/2})=o(R)$ so the orientation persists at the end. The original offset of logarithmic size $O(R)$ is contracted by $(3^{0.6}/2)^{U^{5/2}}$, and the two new additive terms are bounded as required.

Set the account barrier in DERANDOMIZATION §4 to $M_*=U^{9/4}$, with $H_*=5+\lceil\log_2 M_*\rceil$. The initial account is
$$
        O(M_* H_* (1+U^{3/2}+R))=o(U^{9/2}).
$$
Allow $J_*-U^{5/2}$ steps. Add $U^{9/2}$ times the sum of conditional bin violation probabilities on this segment for all records, starting new bins. The total is still $o(U^{9/2})$ and cannot increase if the smaller updated value is chosen. A barrier hit costs at least $H_* M_*^2$, and no hit or absorption through the time allowance costs at least the time allowance. Either would exceed the initial amount. Thus absorption occurs and the retained prefix through one step before absorption satisfies (2) on all its complete bins. The split at the burn gives just one more endpoint error in §4.

### Launching deterministically

At an interior gap $g$ let $h$ be the conditional expected time through the next change as in DERANDOMIZATION (2). Put
$$
          P=H_*g(R-g)+h,\qquad H_*=5+\lceil\log_2 R\rceil .
$$
Set $P=0$ at the two endpoints. At a hold the expected decrease of $h$ is one. At a move the expected quadratic decrease is $H_*$ while $h$ changes from one to at most $H_*$. The stopped gap is a martingale. Hence up to exit or the deadline the score
$$
  \frac{g}{R}-\frac{\text{elapsed steps}+P}{J_*}
       -2\sum\Pr(\text{violation}\mid\text{bits fixed so far})
$$
is a submartingale. The forecasts cover all full bins and all spectator prefix deviations specified in §3 on the entire time allowance. Compute each binomial probability separately. The initial score is positive by the same bounds as in §3. Choose the bit giving the larger updated value. Positivity at the stopping date forces exit at $R$ strictly before the deadline. No already completed bin or prescribed prefix can have failed.

### Final merger

In DERANDOMIZATION §5 the first $B$ steps use a sum of nonnegative terms initially $o(1)$. Add the bin forecasts for these steps with coefficient one. The remaining $F-B$ steps have a budget of $o(F)$, so use coefficient $F$ for the forecasts on that segment. With $C_*$ sufficiently large both initial estimates are preserved, as are the conditional drift inequalities. The cut bound (6) there uses only $o(B)$ pre-cut overhead, a copy gap $o(U^{25/4})$ before the $B$ steps and the stated switch displacement bound, all valid here.

This completes the polynomial-time construction of the advice. The constants required even by the steering table are large. The proof establishes an asymptotic reduction, with no claim about practical seed lengths.
