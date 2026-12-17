# A finite schedule of separations and mergers on the binary period

**Proposed theorem with research inputs.** A list of shifts of the form
$$
             \sum_\ell c_{i\ell}2^{h_\ell}3^{k_\ell}
$$
can encode a whole sequence of changes in a Brownian limit. The coefficients are integers. Each column is relevant on just one interval of the limiting time axis. The intervals can overlap. While a column is relevant, two coordinates with different coefficients in that column move independently. When no relevant column distinguishes them, they join at contact. They can split again later.

We allow one more common multiplier $2^H3^J$ of subexponential size. The limit holds in mean over **one** exponent in this multiplier. Even a short window suffices, using the rational [EffectiveSubspace statement][es] from the [MIT project][mit]. We do not verify that external result here. The precise hypothesis used below is [Bands §5, (9)][b]. We use the conditional square-root estimate of [Release §2][r] and the geometric estimates of [Triangles][t], with their stated inputs. For the binary processes we use the pair bound and martingale comparison of [Two groups §1][g] and [Replica law §3][p]. These results apply on full periods, possibly much longer than the original shell. The passage to **ordinary integers**, including the effect on permanent labels, is given in [Colors](COLORS.md).

For comparison, [Shifts][s] uses the geometric estimates for translated rational inputs of trit-power denominator. [Deterministic][d0] obtains a pair law for ordinary starts under a digit hypothesis, and [Dyadic shift][dy] exhibits an effect of an initial common power of two. Here we do not assume the digit hypothesis, and a common power of two need not be the only one. The time at which each column starts to distinguish coordinates is generally different from the time at which it ceases to do so.

## 1. Statement

All logarithms are binary. Put
$$
       \gamma=\log_2 3,\quad s=\gamma/2,\quad
       w=1-s,\quad d=2w,\quad R\to\infty,\quad N=R/w .
$$
The shortcut is $T(2v)=v,\ T(2v+1)=3v+2$, and $Q_n$ counts odd departures through n steps. Use a fixed number of arms, indexed by i, and a fixed finite list of columns, indexed by $\ell$. Take fixed integers $c_{i\ell}$. The nonnegative integers $h_\ell,k_\ell$ can vary with R. Require
$$
 \frac{h_\ell+\gamma k_\ell}{R}\longrightarrow \alpha_\ell\in(0,1],
   \qquad \frac{h_\ell}N\longrightarrow\beta_\ell,
   \qquad |(h_\ell+\gamma k_\ell)-(h_j+\gamma k_j)|\to\infty
                               \quad(j\ne\ell).                    \tag{1}
$$
Thus $0\le\beta_\ell\le w\alpha_\ell$. Equal limiting values of $\alpha$ are allowed. The empty list is also allowed.

Choose a parameter $\omega$ with a law depending on R. With it take nonnegative integers $H,J$ satisfying
$$
 H+J=o(R),\quad Y=\gamma(J+H/2)+4
 \ \text{in an interval of length }O(W),\qquad
       \sup_z\Pr(Y\in[z,z+1])=O(1/W),                              \tag{2}
$$
where for a fixed $0<a<1/6$,
$$
            R/(\log R)^a\le W=o(R).
$$
For example take either H or J zero and the other uniform over $\lceil W\rceil$ consecutive nonnegative integers of size $o(R)$. These and the following size and convergence hypotheses are uniform on the parameter set. Put
$$
 D_i=2^H3^J\sum_\ell c_{i\ell}2^{h_\ell}3^{k_\ell}.
$$
Use real x and the launches
$$
 X_i=\lfloor a_i(x+D_i)\rfloor,\qquad
  a_i=3^{M_i}2^{-\nu_i},\qquad
 |\log a_i|=O(1),\qquad
       (2M_i-\nu_i)/\sqrt N\to z_i,                                \tag{3}
$$
with $M_i,\nu_i$ integers. These can depend on $\omega$ and are $O(\sqrt N)$.

Use the **full binary period** of [Replica law §1][p]. Take $3^{\min M_i}2^{-\min\nu_i}x$ uniform real on any full period of length $2^{\lceil N\rceil-\min\nu_i}$. Read this variable's fractional part and then its integer part from the low bits upward. Arm i enters at date $\nu_i$ with grade $M_i$. At calendar dates v after all entries put
$$
  P_i(v)=M_i+Q_{v-\nu_i}(X_i),\qquad
          Z_i(v/N)=(2P_i(v)-v)/\sqrt N.                           \tag{4}
$$
Interpolate linearly, starting at zero time with the first available value if necessary. The possible initial adjustment of $O(\sqrt N)$ dates does not affect the limit, by the fair marginal parities.

Call a column **active** at $t\in(0,1)$ if $\beta_\ell<t<\alpha_\ell$. On each open interval between successive boundary times, group arms having equal coefficients in every active column. The limiting rule on that interval is the following.

* Start with the current positions. Within each group, coordinates run as independent standard Brownian motions until they meet, and move together from their first meeting. This includes equal starting positions.
* Different groups move independently given the entering positions. On passing to the next interval update the groups and use fresh Brownian motions. A class of equal positions may therefore split.

Use the initial positions $z_i$ and continuity at the boundary times. Denote the resulting vector of paths by Z. Then
$$
 \boxed{\displaystyle
  \mathbb E_\omega\,\mathrm{dist}_{\rm BL}
       \big(\mathcal L((Z_i)_{i}\mid\omega),\ \mathcal L(Z)\big)
                                     \longrightarrow0 .}          \tag{5}
$$
Here the first law is (4), the metric is bounded Lipschitz distance for the uniform path norm and the expectation takes the distance **before** averaging. With the empty list we need neither (2) nor the arithmetic input.

## 2. The geometric obstruction for a whole sum

Consider one pair of arms distinguished in an open time interval. Work on a fixed closed subinterval $I$ of its interior, avoiding all boundary times and time zero. After discarding zero differences, write the displacement as $2^H3^J D$, where
$$
       D=\sum_{\ell=1}^m U_\ell,\qquad
       U_\ell=c_\ell2^{h_\ell}3^{k_\ell},\qquad c_\ell\ne0 .
$$
The sign is immaterial. By (1), for large R the real magnitude of any nonempty fixed-coefficient sum of the $U_\ell$ is asymptotic to its largest term in magnitude, after including those coefficients. In particular D is nonzero. Also for every fixed nonempty subset and nonzero bounded-height rational coefficients $b_\ell$ on that subset,
$$
    v_2\left(\sum b_\ell U_\ell\right)
                    \le \min_{b_\ell\ne0} h_\ell+o(R).            \tag{6}
$$
To verify this, clear the bounded denominators and factor out $2^{\min h_\ell}$. If the remaining sum has two-order at least $\epsilon R$, in dimension at least two apply [Bands §5][b] to the remaining terms. At two replace the coordinate of one term of minimal two-order by the sum, and use coordinate forms elsewhere. That minimal two-order is $O(1)$ and the product of absolute values is at most $2^{-\epsilon R+O(1)}$, since the parts of the individual terms outside two and three are bounded. Primitive scaling cannot increase the product. The primitive log height is $O(R)$ and tends to infinity by the separated real ratios. The fixed-parameter conclusion is a nonzero bounded-height relation, impossible by those same ratios. Dimension one is immediate. The proof also works by the qualitative rational Subspace Theorem.

Use the finite family of [Triangles (1)][t] for the integer D, with distinct records
$$
  \xi=2^u3^{-q}\operatorname{nearest}(D3^q2^{-u}),\qquad
                  1\le u\le\lceil 2N\rceil,\quad
                  0\le q\le\lceil 3N\rceil ,
$$
omitting $\xi=0,D$ and records with nonpositive side length. Let $E_y$ be the real line outside their open horizontal sections. A section has the form
$$
   \max\{(B_\xi-y)/s,(C_\xi+y)/w\}<x'<R_\xi,\qquad
   B_\xi=-\gamma v_3(\xi),\quad C_\xi=\log(8|D-\xi|),\quad R_\xi=v_2(\xi).
$$
This family and D are independent of $H,J$.

For each fixed $c>0$, **every** interval of length $cW$ inside $NI$ contains a point of $E_y$, for all $|y|=o(R)$ uniformly over any such range. We may also enlarge I slightly and retain the assertion. Indeed otherwise a single disjoint open section contains that interval. Write $u_0$ for its left end, meaning the left end of the tested interval. Then
$$
 v_2(\xi)\ge u_0+cW,\qquad
 \gamma v_3(\xi)\ge -s u_0-y,\qquad
       \log|D-\xi|\le w u_0-y-3.                                  \tag{7}
$$
Use the vector $(-\xi,U_1,\ldots,U_m)$, coordinate forms at two and three, and at infinity replace the first coordinate form by the sum. The form product in [Bands §5][b] is at most $C2^{-cW}$ by (7). These coordinates are integral outside two and three, so clearing denominators and passing to primitive coordinates cannot increase the product.

The primitive binary log height h is $O(R)$ by the record ranges. It is also $\gg R$. In fact some distinguishing column is active throughout I. Its two-exponent lies at least a fixed multiple of R below $u_0$, so by (7) the two-orders of that term and $\xi$ differ by $\gg R$. Take the parameter in [Bands §5][b] to be $\lceil C'R/W\rceil$ with a sufficiently large fixed $C'$. This meets the required product bound. The logarithm of its threshold $B(m+1,\lceil C'R/W\rceil)$ is
$$
                O\big((\log R)^{6a}(1+\log\log R)^7\big)=o(\log R),
$$
so $h>6B$ eventually. Hence there is a nonzero bounded-height relation. Its coefficient at $\xi$ must be nonzero, by (1). Thus $\xi=\sum b_\ell U_\ell$ for coefficients from a fixed finite set.

By the last bound in (7), each term with limiting $\alpha_\ell$ above I must have $b_\ell=1$. Otherwise the largest noncancelled term of $D-\xi$ would exceed the bound by an exponential factor. This includes an active term, so (6) contradicts the first bound of (7). This proves the claimed existence of uncovered points. The argument uses the common S-unit factors only through the bounded factors outside two and three and the separated real ratios.


## 3. From short averaging to a measure on a macroscopic interval

Fix $2/3<\rho<1$. For an interval of length $T=\lfloor\delta N\rfloor$ with $\delta>0$ fixed and small, centered at $x_0\in NI$ and contained in the slight enlargement of $NI$, we need the following test at $y=Y$ of (2). Except with $\omega$-probability $O(\eta)+o(1)$, for each fixed $\eta>0$ there is a probability measure $\mu$ on
$$
 E_Y\cap[x_0-T/8,x_0+T/8],\qquad
             \mu(K)\ll_\eta ((1+|K|)/T)^\rho                    \tag{8}
$$
for every interval K. The constants here are independent of $\delta$. No uniform event over the choice of the tested interval is required.

Here are the details. Partition $[x_0-T/8,x_0+T/8]$ into consecutive pieces of length W, ignoring the last remainder. In each full piece choose a point of $E_{y_0}$ very near the center, within $W/100$, at the midpoint $y_0$ of any y-interval of length $\epsilon W$ needed to cover the range in (2). This is possible by §2. Choose a fixed $\epsilon>0$ small enough for [Triangles (3)][t], whose support allowance is $P\epsilon W$ with absolute P. By that result, except on a set of length $\eta\epsilon W$, each height of this y-interval has a measure in the **middle half** of the piece, with the bound in (8) at scale W. The finite number of y-intervals can be chosen disjoint except at ends. The moving-point assertion of [Triangles §4][t] transports each such measure a distance of one in y with a bounded increase of the constant and still within its full piece. Thus the number of exceptional unit cells over the covered range is $O(\eta W+1)$, since a unit cell containing even one good height now works throughout. By (2) the chance of failure in this piece is $O(\eta)+o(1)$.

By averaging, with the asserted exceptional probability at least half the full pieces work. Average their measures with equal weights. An interval of length at most W meets at most three pieces, giving mass
$O_\eta((W/T)((1+|K|)/W)^\rho)$. For longer intervals up to length T use $O(|K|/T)$. This proves (8). In particular the constant is not lost as $W/T\to0$.

## 4. When the two arms are distinguished

At any date after entry, the current state on arm i has the form
$$
       3^{P_i(v)}2^{-v}(x+D_i)+B_i(v).                            \tag{9}
$$
Here $B_i$ begins with a rounding error of absolute value at most one, and follows the affine multipliers and offsets of that arm. Conditional on the shared history each next parity individually is a fresh fair bit, as the slope on the unread binary quotient is an odd power of three. Thus
$\mathbb E(|B_i(v+j)|\mid\mathcal F_v)\le |B_i(v)|+j/4$.
The parity comparison between two arms is determined by the history before that bit. The signed grade gap moves by a fresh symmetric unit sign when the parities differ and otherwise stays fixed. Its absolute value has conditional expected increment one at a departure from a tie and zero elsewhere. The expected number of such departures on an interval of length L is therefore at most $\sqrt L$ by the martingale second moment. From nonzero gap of magnitude g the conditional chance of no tie for l steps is $O(g/\sqrt{1+l})$ by [Shifts (7)][s]. These statements also hold with offsets in the affine inputs.

On the active interval I of §2 we claim
$$
    \mathbb E_\omega\,\mathbb E_{\rm per}
        \#\{v\in NI:P_i(v)=P_j(v)\}=o(N).                        \tag{10}
$$
Use blocks of $T=\lfloor\delta N\rfloor$ dates in $NI$, omitting partial blocks and the last two. For the block starting at $v_0$, use (8) with $x_0=v_0+3T/2$. For large R the support is inside $[u-H+T/4,u-H+2T]$ for any tie u in the block, since $H=o(N)$. In the block stop at the first tie u for which
$$
       |P_i(u)-u/2|\le A\sqrt N,\qquad
       |B_i(u)|+|B_j(u)|\le N^6,                                  \tag{11}
$$
with fixed A. We will use the conditional estimate
$$
 \mathbb E(\text{departures between }u\text{ and }v_0+3T
                  \mid\mathcal F_u)\gg_\eta \sqrt T .            \tag{12}
$$
In particular its constant does not depend on A or $\delta$.

This is the two-scale argument of [Release §2][r] with x-coordinate $v-H$, grade-coordinate $q=J+P_i(v)$, and initial height $Y=\gamma(J+H/2)+4$. We give the verification because here the displacement D need not exceed the entire binary period. The elementary frequency test needed there is
$$
   x'\in E_{\gamma(q-l/2)+4},\quad 1\le l-x'\le3
       \quad\Longrightarrow\quad
                \|D3^q2^{-l}\|\ge2^{-12}.                        \tag{13}
$$
We use distance to the nearest integer. This follows as in [Shifts (2)][s]. A smaller distance would give a record with $R_\xi\ge l,\ B_\xi\le\gamma q$ and $C_\xi\le l-\gamma q-9$, covering the point. For the uses below $l=v-H$ and $q=J+v/2+O_{A,\delta,\eta}(\sqrt N)$ on the slight enlargement of $NI$. These are within the chosen integer ranges when used. The nearest integer cannot be zero since some term has $\alpha$ above the interval and hence $|D|3^q2^{-l}$ is exponentially large by (1). The record cannot equal D since by (6) some active term gives $v_2(D)<l$.

For clarity put $U=\lceil\sqrt T\rceil$. At a later tie v with $|B_i(v)|+|B_j(v)|\le N^{10}$ and a count within $O_{A,\delta,\eta}(\sqrt N)$ of $v/2$, suppose we have a probability measure on
$$
   E_{Y_v}\cap[v-H+U,v-H+C_1 U],\qquad
   Y_v=\gamma(J+P_i(v)-(v-H)/2)+4
$$
with interval bound $C_2((1+|K|)/U)^\rho$. Here and below the inner scale constants may depend on all fixed parameters. Round each point $x'$ up to the first date $t=v+2r$ with $t-H\ge x'+1$. Bound (13) applies with $l=t-H,\ q=J+P_i(v)+r$. With probability bounded below the new count increment p on arm i through this date satisfies $0\le r-p\le C_3\sqrt U$, by the binomial law. Outside an event of conditional probability $o(1)$ the last $b=\lceil C_4\sqrt U\rceil$ steps have at most $0.55b$ odd departures on that arm and both errors at $t-b$ are at most $N^{14}$, by (9). If every step there started at a tie and retained it, then (9) and integrality of the state difference at t would give
$$
       \|D3^q2^{-l}\|\le 3^{C_3\sqrt U} 2N^{14}(3^{0.55}/2)^b .
$$
Indeed the displacement at equal grade is $D3^{J+P_i(v)+p}2^{-l}$ up to the error difference, so multiplying by the integer $3^{r-p}$ gives the asserted test. This contradicts (13) for sufficiently large fixed $C_4$.

Thus with positive conditional probability the window contains a step starting at nonzero gap or departing from a tie. Write $a_j^*$ for the conditional departure probabilities from the tie v, temporarily using j as a date. Splitting at $t-b$ and using the tail after the last departure gives
$$
       1\ll\sum_{v\le j<t-b} \frac{a_j^*}{\sqrt{t-b-j}}
                       +\sum_{t-b\le j<t}a_j^* .
$$
Average over t with the rounded measure. The first coefficients are $O(U^{-1/2})$ by dyadic summation since $\rho>1/2$. The others are $O(U^{-\rho/2})$. This proves at least a constant times $U^{\rho/2}$ expected departures within $C_1 U+5$ dates, as in [Release §2][r].

Now draw $x'$ with law $\mu$ of (8), independently of the future from the first qualifying tie u. For that point choose a uniform integer v with
$$
                    L_0 U\le x'-(v-H)\le(L_0+1)U,
$$
taking $L_0$ sufficiently large and fixed. For large N, $v-u$ lies between $T/5$ and $2T$. Given the history at u, $Y_v$ has mean $Y_u$, standard deviation $O(U)$ and largest atom $O(1/U)$ on a lattice of spacing $\gamma$. Move $x'$ horizontally in the uncovered set from Y to $Y_u$ at cost $O_{A,\delta}(U)$ by [Triangles §4][t]. Apply [Triangles (3)][t] again on a y-interval of length $C U$ centered at $Y_u$ with C large and a small constant exceptional proportion. The lattice atom bound, Chebyshev inequality and transport through bounded distances give an inner measure at $Y_v$ with probability at least $0.9$. Its support is within $O_{A,\delta}(U)$ of $x'$. Hence taking $L_0$ sufficiently large places it in the inner range above for a fixed $C_1$. The retained heights have the required count bound, and the error bound at v fails with probability $o(1)$ by (9). These are marginal assertions, before imposing a tie at v.

For conditional departure probabilities $a_j$ from u, the nonzero-gap tail at v and the inner bound on favorable histories tied at v therefore give
$$
       1\le C_5\sum_{u\le j<v}\frac{a_j}{\sqrt{v-j}}
                  +C_6 U^{-\rho/2}
                         \sum_{v\le j\le v+C_1U+5}a_j .
$$
Here $C_5$ is absolute and $C_6$ may depend on the fixed parameters. Averaged over $x',v$, the v law gives intervals of length $L\ge U$ mass $O_\eta((L/T)^\rho)$ and each atom mass $O_\eta((U/T)^\rho/U)$ by (8). The shift by $L_0 U$ has no effect on these bounds. The first coefficients are therefore $O_\eta(T^{-1/2})$, and the second are $O_{A,\delta,\eta}(T^{-3\rho/4})=o(T^{-1/2})$. This proves (12), since all the dates fit by $v_0+3T$ by the support location and $H=o(N)$.

Each departure contributes to at most four such blocks. The expected number of blocks with (8) and a qualifying tie is thus $O_\eta(\sqrt{N/T})$. The blocks lacking (8) cost $O(\eta N)+o(N)$ dates on averaging over $\omega$. At each date failures of (11) cost probability $O(A^{-2})+o(1)$ by the marginal binomial law, (3) and (9) for sufficiently large A. Together with the omitted blocks this gives a bound on the expected fraction in (10) of
$$
              O(\delta+\eta+A^{-2})+O_\eta(\sqrt\delta)+o(1).
$$
Take R large, then A large, $\delta$ small and $\eta$ small. This proves (10).


## 5. When no active column distinguishes the two arms

Fix a closed interval inside an open time interval of constant groups, with no boundary times. Suppose i and j are in the same group there. At a tie v in this interval at grade P, each column with unequal coefficients is one of two types.

* An early column has $H+h_\ell-v\gg N$. Its contribution to the state difference in (9) is the integer
  $$
    (c_{i\ell}-c_{j\ell})\,2^{H+h_\ell-v}3^{J+k_\ell+P}.
  $$
  Here $P>0$ for large N because the entry grades are $O(\sqrt N)$ and the marginal counts are within $o(N)$ of half time, on the good event below.
* A late column has $\alpha_\ell$ below the interval. Its contribution to that difference tends to zero exponentially if $P=v/2+o(N)$.

Use the event that $|P_i(v)-v/2|\le N^{2/3}$ and $|B_i(v)|\le N^6$ on the interval for all arms. Its probability tends to one by (9) and the marginal binomial laws. At the first tie satisfying these bounds for i and j, subtract from arm i the sum of the early integers displayed above. The remaining state difference is an integer of size $O(N^6)$. The two new states at this date are affine functions of the common fresh suffix, with the same odd slope. By the pair bound [Two groups (2)][g] at most $\lceil N^{1/4}\rceil$ more dates suffice to make both their grades and their states coincide, except with conditional probability $o(1)$. If the comparison extends a little beyond the interval one may continue the full period with fresh digits. The subtracted translation preserves every remaining parity through the end of the interval. Indeed it is divisible by $2^l$ where l exceeds the number of remaining dates, by the strict margin in the early condition. Consequently the original counts agree thereafter through the end of the interval, though the ordinary state values can differ.

This gives a useful expectation identity even for nearly tied initial grades. On any such closed subinterval $[a',b']$, the expected number of departures from a tie is $o(\sqrt N)$, uniformly in $\omega$. To see this, stop at the first tie, if any. From that tie the expected number of remaining departures equals the expected absolute grade gap at the end. The probability of violating the bounds at the stop tends to zero. In the good case the gap at the end is zero with probability $1-o(1)$, or at most $\lceil N^{1/4}\rceil$ when fewer than that many dates remained. The second moment of the additional signed gap beyond a stopped tie is at most $N+1$ by the martingale variance bound. Cauchy–Schwarz handles all the exceptions, proving the estimate. Thus the expected absolute difference of the normalized positions has increment $o(1)$ across the subinterval.

## 6. Identification of the process

Pass to a sequence of parameter choices for which the expected fractions in (10) tend to zero on every rational closed subinterval of every distinguished interval, for every pair. These are the only restrictions on the choices needed here. The martingale limit argument in [Replica law §3][p] applies on every fixed time range strictly below one. Equivalently each coordinate has fair signs, the jump sizes after scaling vanish, and the off-diagonal predictable quadratic variations differ by $o_{\Pr}(1)$ from the normalized lengths spent in long runs of shared parities at tied grades. The latter assertion uses the stopped mixed-clock estimate of [Two groups §1][g]. At nonzero gap the valuations of the slope difference are $O(\log N)$ and long shared runs there have geometric tails beyond that bound. The embedded walk visits $\{-1,0,1\}$ only $O(\sqrt N)$ times in expectation. These are the hypotheses of the block comparison in [Replica law §3][p], which requires no bound on the additive displacement. No smoothing of the arithmetic parameter occurs inside this binary experiment.

Take a subsequential limit. Each coordinate is a Brownian motion with the prescribed start in the common filtration. For distinguished pairs the bracket vanishes in the open interval by (10). For all pairs the bracket can increase only at equal positions, by the run description and continuity. In an interval where a pair is in the same group, §5 and uniform second moments show that its absolute position difference is a nonnegative submartingale with constant expectation. By continuity this applies up to the two ends of the interval. It is a martingale, so remains zero after any hit of zero.

These conditions determine the law. At the start of each interval keep one representative of each coincident class **within** each group. Up to the first further meeting within a group their vector has identity bracket rate. Continuing with independent Brownian increments after that stopping time and using the continuous martingale characterization proves the required independent law up to the meeting, also conditionally on the past. At the meeting discard duplicate representatives and repeat. Only finitely many such steps are needed. Different groups may cross without joining. Repeat at each boundary time. Tightness up to time one follows directly from the fair marginal walks, so this determines the whole path limit. This proves convergence on the chosen sequences.

Finally (10), Markov's inequality and a diagonal selection show (5). Otherwise on a subsequence a positive proportion of choices would have distance bounded below, and one could still choose such a parameter at each R while imposing vanishing expected fractions on successively longer finite lists of the rational tests. That contradicts the convergence just proved.

[t]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/TRIANGLES.md
[r]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/RELEASE.md
[s]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/SHIFTS.md
[b]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/BANDS.md
[es]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
[mit]: https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html
[g]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/TWOGROUP.md
[p]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/bridge/REPLICA_LAW.md
[d0]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/DETERMINISTIC.md
[dy]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/DYADICSHIFT.md
