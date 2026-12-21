# Linear one-way space bounds up to the contraction scale

**PROPOSED, with substantial dependencies.** Write $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. Let $X$ be uniform on ordinary positive $n$-bit integers. Split it into $p$ low digits and $d=n-p$ high digits. For fixed $\eta>0$ suppose
$$
             p,d\ge\eta n,\qquad N\ge n,\qquad p-\mu N\ge\eta n.   \tag{1}
$$
Predict the parity of $T^N X$ with any fixed positive average advantage. The proposed cost in **either direction** of one-way communication is $\Omega(n)$ bits or qubits, allowing arbitrary finite prior entanglement. Thus a single streaming pass in either order needs linear memory. For every fixed $1\le \tau<1/\mu=4.81884\ldots$, this includes $N=\lfloor\tau n\rfloor$ at a suitable cut. The scale $n/\mu$ is the time for the nominal fair-parity log drift to consume the input length. The argument requires a fixed margin and does not include the critical window.

[Section 7](#7-a-late-query-bound-in-a-terminal-active-band) also proposes a linear lower bound on expected bit probes in the same time range, using an additional estimate on simultaneous bit flips.

The stronger affine statement is for $f_N(3^A X+b)$, where $f_N(x)=(-1)^{T^N x}$, $0\le A\le Cn$ is integral, $b\ge0$ is fixed and the final margin in (1) is replaced by
$$
                           p+\gamma A-\mu N\ge\eta n.              \tag{2}
$$
A consequence for the [least-ancestor population](ANCESTORS.md) is given in §6.

The proof uses [FLOW §§1–4][F] of PR 230 for prospective count maps and its dependencies, [PR 222's mixed-family estimate][M], the rational Subspace Theorem and [Terminal (3)](TERMINAL.md) via [Oneway](ONEWAY.md). The shorter arguments at [the input length](ONEWAY.md) and [below $(1+\gamma/2)n$ by a fixed linear margin](REVERSE.md) avoid the prospective-map step. Neither this result nor the earlier ones imply linear space for a reader making arbitrarily many passes.

## 1. A final record independent of the earlier macroscopic counts

Here is the form of FLOW needed below. Use two launches
$$
                  x_1=3^a v+b_1,\qquad x_2=3^a v+b_2
$$
on the **same** uniform $0\le v<V$ with $\log_2 V\asymp n$, $0\le a=O(n)$ and positive integer translates. An endpoint zero can be removed at negligible cost for a nonnegative translate by deleting $v=0$ for both and shifting $v$. Let $J\asymp n$ be the date to predict on these launches, with
$$
                         \log_2 V+\gamma a-\mu J\gg n.             \tag{3}
$$
Take a sufficiently small fixed $\lambda>0$ depending on the margins and use $H=\lfloor\lambda n\rfloor$, $u=J-H$. After subsequence selection all scaled parameters may be assumed convergent. Write
$$
                   Z_i=(Q_u(x_i)-u/2)/\sqrt n.
$$
Each marginal has a centered normal limit of variance $\lim u/(4n)$ by FLOW. We do not need the joint count law.

Fix $K>0$. Let $g_*$ be an integer below the grade interval $u/2+[-K,K]\sqrt n$, by $O(1)$, and $D=O_K(\sqrt n)$ large enough to cover the interval above $g_*$. Use the record
$$
    3^{g_*}2^{-u} x_1=w+\theta,\quad w\in\mathbb Z,\quad0\le\theta<1,
 \qquad \left(w\bmod 2^{H+1},\ \lfloor3^{D+\lceil\sqrt n\rceil}\theta\rfloor\right).
                                                                    \tag{4}
$$
Put $\Delta=b_2-b_1$. For $g=g_*+e$ the two prospective launches for the last $H$ steps are the floors
$$
             3^e w+\left\lfloor3^e\theta+
                         1_{i=2}3^g 2^{-u}\Delta\right\rfloor .     \tag{5}
$$
The record determines these modulo $2^{H+1}$ up to a vanishing-probability error. In fact an ambiguous phase cell for any one floor occurs with probability $O(3^{-\lceil\sqrt n\rceil})$ under uniform phase cells, uniformly in $\Delta$. There are only $O_K(\sqrt n)$ floors.

**Record assertion.** The law in (4) is within $o(1)$ in total variation of the independent uniform coordinates. For every finite list of bounded functions of that record, allowed to vary with $n$ and the two translates, any joint subsequential distributional limit of the function values and $(Z_1,Z_2)$ makes those two vectors independent.

Here are details of the second assertion, since the low word supplying the record need not have enough entropy to supply independent bit tapes at every date.

* Use the maps of [FLOW (8)][F] on earlier short intervals on each arm. Use its scaling by $\log V$ or rescale to $n$, with fixed limiting ratios, and use its moving-cut convention. At any common positive starting date the minimum grade, the single phase and the translated floors as in (4)–(5) supply both arms. The slope in the joint grid estimate of FLOW §2 is unchanged by the translates. Use the extra $\lceil\sqrt n\rceil$ trits of phase precision for the floor ambiguities. This fits the $O(\sqrt{\log V})$ allowance. The extra bit at the final record costs only one date of precision. Condition (3) gives a fixed small total duration budget for the joint grid estimate. Take $\lambda$ below one quarter of that budget. For strictly separated intervals at positive times within budget, their map vectors and the bounded final record functions are asymptotically independent. This follows in total variation for the underlying finite records for any fixed finite list of map evaluations.
* Take further joint subsequential limits on the countable array of rational map inputs and subdivisions used in FLOW §4, together with the bounded record functions. The order, polynomial offsets, continuity under inward deletion and short-interval composition assertions of FLOW §§3–4 apply marginally to each arm, hence simultaneously for this fixed pair. In particular shrinking the **earlier** intervals inwards and passing to the limit gives independence of the vectors and the final functions within the small total budget even at touching cuts and time zero. The final record need not be approximated by a shorter record.
* To remove the budget on the earlier intervals use [FLOW §1][F]. In detail, test each earlier interval by a bounded Lipschitz function of finitely many evaluations on both arms. Upon subdivision into $m$ pieces the submap **pairs** on that interval are independent. Resampling one pair changes the expected absolute value of each evaluation by $O(m^{-1/2})$ in the sense of expected absolute difference. Indeed its own arm has the variance bound for the resampled step and later independent monotone maps preserve expected absolute gaps. Thus the mean square change of the bounded test is $O(m^{-1/2})$. In its orthogonal product decomposition the sum of the squared norms weighted by subset size is $O(\sqrt m)$. Truncation at $m^{3/4}$ gives vanishing $L^2$ error. For a fixed number of earlier intervals, every product of truncated terms, and every product of their squares, involves subintervals of total duration $O(m^{-1/4})$. Together with the unchanged final record these are within budget for large $m$. The product of the truncated tests on any subset of intervals has $L^2$ norm at most one if the original tests are bounded by one, by that same independence. Cauchy–Schwarz therefore permits telescoping the truncations even with a bounded final function in the expectation. This proves joint independence of the earlier map vectors across disjoint intervals and from the final functions.
* Following the actual trajectories through a fixed short partition up to $u$ now works arm by arm by the rational brackets of FLOW §4. The limiting grades are measurable functions of the earlier maps. With probability tending to one, each actual state at $u$ differs from the floor at its actual grade in (5) by at most $n^B$ for some fixed $B$. This last comparison uses the simultaneous polynomial-offset bounds of FLOW (6) propagated through a fixed partition. One may first restrict the intermediate scaled grades to any large fixed compact range, with arbitrarily small tail cost, and choose $B$ for that range.

This proves the record assertion without any assumption of independence of the two earlier paths. The same reasoning allows a fixed finite list of prescribed bits of $v$ if the joint grid estimate with those bit coordinates is available as in [Flips §3](../landing/FLIPS.md). In that version the marginal map conclusions must hold under those prescriptions as well, by the same inward deletion and bounded-density transfer as there.

## 2. Passing from macroscopic grades to exact terminal parities

Partition $[-K,K]$ into a fixed finite collection of half-open bins of width at most $\xi>0$. At each bin choose a deterministic representative integer grade $g$ in its scaled range, rounding with at most one integer of error. In the ideal record take $w$ uniform modulo $2^{H+1}$ and independently $\theta$ continuous uniform on $[0,1)$. Use (5) to define the sign after $H$ steps at each representative. Denote the ideal expected sign product for representatives $g_1,g_2$ on their respective arms by $L(g_1,g_2)$.

For an arm and one bin, with ideal probability at least
$$
                       1-O(\xi/\sqrt\lambda)-o(1)                  \tag{6}
$$
**every** grade in that bin and every integer perturbation of its floor by at most $n^B$ have the same terminal sign. Include the representative among the grades. Indeed start at the smallest grade $g_0$ in that set. With $\theta$ fixed, the random integer at $g_0$ modulo $2^{H+1}$ is uniform, and the other floors are its powers-of-three multiples plus $\lfloor3^e\vartheta\rfloor$ where $\vartheta$ is the fractional part at $g_0$ and $0\le e\le \xi\sqrt n+O(1)$. This identity uses the real translated quantity inside (5), on either arm. The residuals relative to the common real center $\vartheta$ are at most $1+n^B$. Apply the [sparse-family estimate of PR 222][M] as in [FLOW §3 and its final grade-bin argument][F]. The initial log weight is $O_B(\log n)$ and the grade spread is at most $\xi\sqrt n+O(1)$. The probability of more than one surviving counted label at $H$ is $O_B((1+\log n+\xi\sqrt n)/\sqrt H)$, proving (6). Equivalently after $O_B(\log n)$ dates the expected sum of adjacent-pair costs is $O_B(1+\log n+\xi\sqrt n)$, and the scalar counted-merger bound on the remaining tape gives this inequality. The event of different terminal signs is read by $H+1$ bits.

Apply §1 to the finite list of signs and bad-bin indicators. They are functions of (4) up to the vanishing floor ambiguity, also under the ideal law. The marginal limiting grades have continuous distributions, so the actual bin choices are independent of these final functions in the limit. In particular the failure cost in (6) is averaged with bin probabilities, **not summed over all bins**. On a good chosen bin, the actual state is among the compared perturbations by the polynomial-offset estimate. Writing $\pi_{c_1,c_2}$ for the actual probabilities of the two scaled grades lying in a pair of bins, with representatives $g(c_i)$, this gives
$$
 \left|\mathbb E f_J(x_1)f_J(x_2)-
           \sum_{c_1,c_2}\pi_{c_1,c_2} L(g(c_1),g(c_2))\right|
       \ \le\ O_B(\xi/\sqrt\lambda)+o(1)+\text{tail cost}.          \tag{7}
$$
The tail cost can be made arbitrarily small before choosing $\xi$ by fixing large grade ranges at the cuts. The $o(1)$ holds for each fixed choice of these parameters, by the subsequence argument. Thus a uniform bound on the finitely many ideal correlations suffices even if the joint limiting distribution of the two starting grades is unknown.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[M]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate

## 3. Very few translations give a large ideal correlation

Put $P=2^{H+1}$. For every fixed $\epsilon>0$ the following set has at most $P\exp(-c_\epsilon H)$ elements for large $H$, uniformly in integers $|r|\le H$:
$$
       \left\{l\bmod P:
          \left|\mathbb E_{y\bmod P} f_H(y) f_H(3^r y+l)\right|
                               \ge\epsilon\right\}.                \tag{8}
$$
Negative powers mean inverses modulo $P$. One can exchange the arms to make $r\ge0$, which permutes the intercepts. The proof is [Oneway §1](ONEWAY.md) with the second input $3^r y+l$. Indeed a uniform $y$ and an independent uniform $l$ give two independent residues, so restriction to any $\exp(-o(H))$ fraction of possible $l$ still gives mismatch fraction tending to $1/2$ for the first $H-\lfloor H^{1/3}\rfloor$ departures. At fixed $l$ the two slopes are odd, so the same walk coupling applies to the difference of the **counts**. The effective gap has the additional deterministic translate $r$. The probability of a window of width $4H^{1/3}$ still vanishes uniformly in that translate by convergence of the standardized count difference to a continuous normal limit. The absolute effective gap is at most $2H$, so [Terminal (3)](TERMINAL.md) completes (8).

At any fixed $\theta$, change variables in the uniform $w$ of the ideal record to the first representative's launch. The multiplier for the second arm is $3^{g_2-g_1}$, and the new intercept is
$$
   \left\lfloor 3^{g_2-g_*}\theta+3^{g_2}2^{-u}\Delta\right\rfloor
              -3^{g_2-g_1}\left\lfloor 3^{g_1-g_*}\theta\right\rfloor
                   \pmod P.                                       \tag{9}
$$
Thus we need to spread the term involving $\Delta$ over all residues of a **short** tape. This is where a positive linear margin in (2) is used.

**Progression bound.** Suppose $D,L,R$ are integers with $L,R,D=O(n)$, $L\gg n$, $D\ge H+1$, $R\ge0$, and
$$
         \gamma R+L-D\ge c n,\qquad H\le L/4
$$
for some fixed $c>0$. For any fixed arc of length at most $5/P$, the number of integers $|t|\le 2^L$ satisfying
$$
                       3^R t/2^D\bmod1\ \text{in that arc}
$$
is $O(2^L/P)$, uniformly in the arc. To see this, for $1\le l\le P/100$ one has
$$
                   \|l3^R/2^D\|\ge 2^{-L+c'n}
$$
for sufficiently small fixed $c'>0$. Otherwise $U=l3^R$, $V$ the nearest multiple of $2^D$, have $|U-V|<2^{D-L+c'n}$, $V/U\to1$, $V\ne U$ since $l<2^D$. The product of the local absolute values for the forms $U,U-V$ at infinity and coordinates at two and three is at most $l|U-V|2^{-D}\le 2^{H+1-L+c'n}$. This contradicts the [Subspace Theorem, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) by the same finite-lines argument as [Reverse §2](REVERSE.md). For the arc count use a Fejér kernel of order $\lfloor P/100\rfloor$. Its mean on the progression is $1+o(1)$ by summing the normalized geometric bounds in spacing order, at cost $O(2^{-c'n}\log P)$. It is $\gg P$ on the arc when centered there.

Suppose now that for a family of possible second translates, indexed by distinct integers $|t|\le2^L$, we have
$$
              \frac{3^{g_2}2^{-u}\Delta}{P}
                  =3^R t/2^D+O(1/P)                              \tag{10}
$$
with the indicated margins. The additive error in units of one residue will be at most one in our uses. For any fixed $\theta$, the progression bound and (8) show that at most $O(2^L e^{-c_\epsilon H})$ of these $t$ yield absolute conditional correlation at least $\epsilon$. Integrating over $\theta$ and using Markov, at most $O_\epsilon(2^L e^{-c_\epsilon H})$ choices yield $|L(g_1,g_2)|\ge 2\epsilon$. A fixed finite union over the bins preserves exponential sparsity.

It follows from (7) that for every fixed $\epsilon_0>0$, **all but $2^L e^{-c_0 n}$ choices** of $t$ give
$$
                      |\mathbb E f_J(x_1) f_J(x_2)|<\epsilon_0     \tag{11}
$$
for some $c_0>0$ and sufficiently large $n$, with fixed margins. Explicitly, if there were at least $2^{L-o(n)}$ counterexamples along a subsequence, fix convergent scaled parameters, a short $\lambda$, large grade ranges and then a sufficiently small $\xi$ so that the limiting errors in (7) cost less than $\epsilon_0/2$. The ranges and polynomial exponent can be chosen uniformly from the marginal FLOW bounds. Take $2\epsilon<\epsilon_0/3$. There is then a sequence of counterexamples with every ideal bin correlation below $2\epsilon$. Apply §§1–2 on that sequence to obtain a contradiction. This step requires no numerical rate for FLOW and does not condition its prospective grids on exceptional inputs.

## 4. The two directions

Write $X=v+2^p z$ for the original ordinary input, with $0\le v<2^p$ and $2^{d-1}\le z<2^d$. We will apply (11) to correlations over a uniform **receiver** input for two fixed values of the sender input. The baseline sender value is arbitrary in each retained class.

**High to low.** Fix $z$ and compare $z'=z+t$. Apply §§1–3 on the random low $v$ with $V=2^p$, $a=A$, $b_1=b+3^A2^p z$, $\Delta=3^A2^p t$ and $J=N$. The slack (3) is exactly (2). In (10) we have
$$
               L=d,\qquad R=A+g_2,\qquad D=N-p+1 .
$$
In particular $D\ge d+1$ and
$$
      \gamma R+L-D=\gamma A+n-\mu N-\gamma H/2+O_K(\sqrt n+1).
$$
Choose $\lambda$ sufficiently small for the required margins. Thus for every $z$ the exceptional partners in (11) are exponentially sparse among all $d$-bit values.

**Low to high.** For each $v$ put
$$
      q=Q_p(3^A v+b),\qquad y(v)=T^p(3^A v+b).
$$
The parity bijection and odd slope give a fair word of length $p$. Discard rows with $|q-p/2|>n^{2/3}$ or correction $y(v)-3^q(3^A v+b)/2^p>n^{10}$, at cost $o(1)$ by [Renew §1](RENEW.md). Discard count classes of retained probability less than $n^{-3}$ too. Reveal $q$ and fix any remaining class. Compare $v$ and $v'=v+t$ in that class. The two targets now have $J=N-p$ steps on
$$
                     3^{A+q} z+y(v),\qquad 3^{A+q} z+y(v').
$$
Subtract $2^{d-1}$ from the high input and incorporate its fixed contribution in the translates. Here $V=2^{d-1}$, $a=A+q$ and the slack in (3) is
$$
                 n+\gamma A-\mu N+O(n^{2/3}+1).
$$
Furthermore $\Delta=3^{A+q}t/2^p+O(n^{10})$. At a prospective representative this error contributes $O(n^{10}3^{g_2}/2^u)=o(1)$ **in units of one residue**, since $u=J-H\gg n$ and $g_2=u/2+O_K(\sqrt n)$. In (10) use
$$
              L=p,\qquad R=A+q+g_2,\qquad D=N+1 .
$$
Then $\gamma R+L-D=\gamma A+p-\mu N-\gamma H/2+O_K(n^{2/3}+1)$, giving the required margins. Thus for every retained row the exceptional partners within the same count class number at most $2^p e^{-c_0 n}$.

## 5. Information and memory

In either direction let $S$ be the sender's word, $W$ the independent receiver's word and $F(S,W)$ the sign to predict after the indicated restrictions. The law of $S$ has maximum atom at most $n^{O(1)}2^{-L}$ with $L$ from §4. For **any** distribution on the same allowed words with atom bound $2^{-L}e^{c_0 n/2}$, (11) implies
$$
     \mathbb E_W |\mathbb E_S F(S,W)|^2
      =\mathbb E_{S,S'}\mathbb E_W F(S,W) F(S',W)
      \le\epsilon_0+e^{-c_0 n/2},                                 \tag{12}
$$
where $S,S'$ are independent copies. Indeed condition on $S$ before summing over exceptional partners.

Apply the entropy proof in [Oneway §2](ONEWAY.md) with (12) and $\lfloor c_0 n/(8\ln 2)\rfloor$ independent receiver challenges, decreasing $c_0$ if needed. Conditional cells of probability at least $e^{-c_0 n/4}$ preserve the atom bound, and all smaller cells have exponentially small total probability. The entropy per label before receiving the message is at least $1-\sqrt{\epsilon_0}-o(1)$ given all challenges and earlier labels. A fixed advantage $\nu>0$ would make the conditional entropy with the receiver register at most $h_2(1/2-\nu)$ per label. Choose $\epsilon_0$ small enough to get a positive gap. Data processing and the bound of twice the transmitted qubits on information give the asserted linear cost. In the low-to-high case any fixed overall advantage survives with at least half its value on some retained count class. The proof is uniform over these classes. Classical expected costs follow by truncation. A sequential reader sends the entire state once across the cut.

## 6. A least-ancestor version

Take the uniform population of [Ancestors (1)](ANCESTORS.md) on $n$-bit launches through date $r$, with $h=n-r\ge c n$. Suppose $N\ge n$ and $\mu N\le(1-\epsilon)n$ for fixed $\epsilon>0$. Choose $d=\lfloor c' n\rfloor$ with $0<c'<\min(c/2,\epsilon/2)$. Give both parties the lowest $r$ bits $x$ for free. Split the remaining $h$-bit word $z$ into $p=h-d$ low and $d$ high digits. On any positive-score $x$ the target is $f_{N-r}(3^A z+b)$ with $A=Q_r(x)$, $b=T^r x$. The affine margin is
$$
                 p+\gamma A-\mu(N-r)\ge n-d-\mu N\gg n
$$
since $\gamma A>r$. The case $r=0$ uses equality. Apply the affine result on each such $x$ with input length $h$.

To pass from uniform $z$ to the actual law, use the fixed-$K$ selector of [Ancestors §§1,4](ANCESTORS.md). In either direction the sender can add their part of $z$ modulo $3^K$ in $O(K+1)$ bits, so the receiver can discard unselected residues by tossing a fair coin. The signed average including the selector is therefore $o_K(1)$ on each uniform $z$ for an $o(n)$-qubit protocol. Sum over the $O(M_r)$ possible low words in the notation of Ancestors and apply its (2) and (4), then send $K$ to infinity. This proves the linear one-way bound on the conditional population in both directions.

The most delicate additional input in this note is the extension in §1 of the short-total-time independence argument to the **bounded terminal functions**, followed by simultaneous fusion of all possible polynomial perturbations in §2. The elementary autocorrelation replay does not test either limiting argument. The proof addresses one-way communication and parity at a specified date. No hardness of the convergence decision is inferred.

## 7. A late query bound in a terminal active band

The same final record gives a second application with the additional tie-occupation input of [Flips §5](../landing/FLIPS.md). This time assume $N\ge n$, $0\le A\le Cn$, $b\ge0$ and choose constants $0<\alpha<\beta<1$ satisfying
$$
                    \alpha n+\gamma A-\mu N\ge\eta n.               \tag{13}
$$
On uniform $n$-bit $X$, the squared Walsh spectrum of $f_N(3^A X+b)$ concentrates at relative degree $1/2$ on the positions in $Y=[\alpha n,\beta n]$. In particular any fixed advantage requires $\Omega(n)$ expected probes **within this band**, even quantumly with free access elsewhere. For $A=0$ and any fixed $\tau=N/n<1/\mu$, such a band exists. Here is a proof retaining the additional dependencies explicitly.

Toggle two positions $i<j$ in $Y$. Work first with $j-i\ge\zeta n$ for fixed $\zeta>0$ and condition on the original two bits. The two launches are then $3^A X+b$ and its translate by $3^A(\pm2^i\pm2^j)$. Both translates in the representation of §1 using $v=X-2^{n-1}$ are positive for large $n$. We need the analogue of [Terminal (5)](TERMINAL.md) even under those two bit conditions.

For clarity we give the required grid qualifications. Use $V=2^{n-1}$ and the slope $3^A$ in §1. In [Flips §3](../landing/FLIPS.md) the torus slopes for the records now carry the extra factor $3^A$. In the proof of [FLOW (4)][F] this factor has part outside two and three equal to one and changes no two-order. It increases the lower bound on a single nonzero term by $3^A$. Thus the same proof adjoining the two bit coordinates works whenever every earlier interval tested has endpoints separated from the two bit dates, using total duration and smoothing margins small compared with
$$
                     \min(1-\beta,\ 1+\gamma A/n-\mu N/n).
$$
The height remains $2^{O_C(n)}$. In the nearest-integer-zero case the record terms are bounded below using the second margin, and the bit terms using the first. Taking subsequences with fixed scaled bit limits, choose short partitions with interior cuts avoiding those two dates. For a record interval containing a bit date, it is insufficient just to move its endpoints away from the bit. Instead cut the early path **at** both bit dates and use only subintervals lying on one side in each strict-separation test. The inward deletion argument of §1 then applies to these pieces with the original bit prescriptions, since exceptional events and small marginal fluctuations for the deleted strips transfer at bounded density. All short-time marginal limits on the pieces follow from the strictly separated record laws and this deletion. Use subdivisions of each such piece in the projection proof. The final interval is strictly after both dates. This justifies §1 in this setting, including independence from the limiting earlier grades. The slopes at time zero still have odd coefficient on $v$.

Choose a small fixed $\sigma>0$, and later $0<\lambda\ll\sigma$, with $u=N-H$, $H=\lfloor\lambda n\rfloor$. Consider the short interval of length $\lfloor\sigma n\rfloor$ ending at $u$. Both bits are active there with positive fixed margins by (13) if $\sigma,\lambda$ are small. The following is the only extra grade input. In spatial average over such pairs, the limiting scaled grade difference at $u$ has small-ball probability in $[-a,a]$ bounded by $O(a/\sqrt\sigma)$, uniformly as $\lambda$ decreases with $\sigma$ fixed.

Indeed for fixed rational prospective input grades on that short interval, the independent-normal increment comparison of [Flips §§4–5](../landing/FLIPS.md) applies. Group positions by $j-i$ and signs as there. At a tie its (7) has the additional factor $3^A$ in the main term. Shift the board row by $A$ as in [Terminal §6](TERMINAL.md), increasing the height bound to a fixed multiple of $(1+C+N/n)n$. If $t$ is the current date and $K$ the common grade, the two required margins are $t-j\gg n$ and $\gamma(K+A)-t+j\gg n$ on $|K-t/2|\le n^{2/3}$. The band centers shift by the same $A$ for all locations. The two-orders in the rounded approximation remain separated. Thus the discarded-band estimate, lower drift at retained ties and $o(n)$ expected tie time averaged over locations of Flips §5 apply unchanged. Its off-tie estimate then gives independent normal increments of variance $\sigma/4$ after scaling by $\sqrt n$. One can discard a vanishing fraction of locations along subsequences simultaneously for a countable grid of rational inputs by the diagonal argument of Flips §6.

The incoming pair of scaled grades is independent of that interval's limiting vector of maps by the projection argument of §1. At independent real inputs the rational comparison extends by marginal monotonicity and continuity at each deterministic input. Thus whatever the incoming pair, its difference acquires an independent centered normal increment of variance $\sigma/2$. This proves the required small-ball bound. Equivalently any alleged positive excess on a positive fraction of position pairs would yield a sequence with convergent scaled locations and all rational comparisons valid, contradicting this transition.

Apply (7) with bin width $\xi\ll a$. Outside the small-ball event the representative grade gap is at least $a\sqrt n/2$. In the ideal record, condition on $\theta$ and use the shared uniform $w$ in (5). The effective gap of these two arms is a martingale of steps bounded by one. By Azuma its absolute value at $H-\lfloor H^{1/3}\rfloor$ is above $2\lfloor H^{1/3}\rfloor$ except at cost $O(e^{-c a^2/\lambda})$ for fixed parameters and large $n$. The gap is at most $2H$ for large $n$, since the two starting grades have spread $O_K(\sqrt n)$. Apply [Terminal (3)](TERMINAL.md) on the remaining tape. Consequently the limiting average absolute pair correlation is at most
$$
           O(a/\sqrt\sigma)+O(e^{-c a^2/\lambda})
                         + O_B(\xi/\sqrt\lambda)+\text{tail cost}.
$$
With $\sigma$ fixed, choose $a$ small, then $\lambda$ small, the grade ranges large and finally $\xi$ small. Sending $\zeta$ to zero removes the close-pair exclusion. This proves the required averaged cancellation, also with either original bit prescription fixed. The Walsh second-moment identity and query truncation of [Terminal §5](TERMINAL.md) now apply on the actual leading-bit slice.

See also [Parity §6](../landing/PARITY.md) for the proposed full degree distribution on ordinary starts. The argument here still works after multiplying by any unit complex product of individual digit phases, since the factor in the flip correlation depends only on the two prescribed digits. Hence [Ancestors §§2,4](ANCESTORS.md) transfer the linear expected query bound to the population of §6. Use $h$ as the input length and $N-r$ as the horizon, with $A=Q_r(x)$ and choose $\alpha<\beta<1$ sufficiently near one uniformly in $x$. The margin follows from $h+\gamma A-\mu(N-r)\ge n-\mu N$. This application needs all the qualifications of §§1–2 and Flips, in addition to the population estimate. It does not identify the distribution of degrees outside the selected band.
