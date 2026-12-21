# The gap after flipping one bit on a uniform tape

**PROPOSED, with one geometric input.** On the binary tape we need the comparison for the initial pair itself. There is no need to establish active-interval transitions for two arbitrarily chosen prospective starting grades. The [reference transfer](REFERENCE.md) is what makes this enough for the ordinary problem.

Use $T(2x)=x,\ T(2x+1)=3x+2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, and $Q_j$ for the odd count in $j$ steps. Use one binary Haar input $x$ and its translate $x+2^i$, including carries, with $i/n\to z\in(0,1)$. Every finite observation uses a finite uniform residue system. Put
$$
      D_t=Q_t(x+2^i)-Q_t(x),\quad
      a_i=i+\left\lfloor\gamma i/(2\mu)\right\rfloor
          =\lfloor i/\mu\rfloor .
$$
At date $t$, let $M_t$ indicate unequal parities of the two current states, and put $L_t=\sum_{s<t}M_s$. We will use the following precise input from [PR 232, TOWERS §§1–4][T]:
$$
       \mathbb E\sum_{i\le t<a_i}1_{\{D_t=0\}}=o(n).               \tag{1}
$$
It is needed on sequences of indices avoiding a set of $o(n)$ exceptions in every fixed proportional range $\delta n\le i\le(1-\delta)n$. Here and below $\delta>0$ is fixed. Section 1 explains the quantifiers. The two remaining analytic ingredients in this note are the elementary pair bound [Pair (P)](../logspace_audit/PAIR.md) and an incidence estimate proved in §2, following [PR 232, SPECTRUM §2][P]. This last reference is different from the angular result with the same filename in PR 230.

**Conclusion.** For each fixed $S>0$, the two interpolated paths
$$
                  (Q_{\lfloor nt\rfloor}-\lfloor nt\rfloor/2)/\sqrt n,
                            \quad 0\le t\le S ,
$$
converge jointly on the stated sequences. Both begin at zero with variance rate $1/4$. They agree to $z$, have independent Brownian increments from $z$ to $z/\mu$, then independent increments until they meet and common increments thereafter. Restrict this description at time $S$ if necessary. The conclusion first concerns a deterministic **additive** shift. No bit-conditioning claim is needed here.

## 1. The needed part of the exponent theorem

For clarity the only part of TOWERS required in (1) is its (6) for $g=1$. Namely, for a fresh Haar input $y$,
$$
   \sum_{M/4\le k\le2M}
      \mathbb E\sum_{t<\lceil\gamma k/\mu\rceil}
                  1_{\{Q_t(y)=Q_t(y+3^k)\}}=o(M^2).              \tag{2}
$$
In particular this does not concern a pointwise estimate at every exponent. The [geometric audit](GEOMETRY.md) treats the route to (2).

Here is a direct averaging reduction without the maximal-interval argument in TOWERS §4. After the $i$ equal departures, the first remaining state is Haar conditional on the low $i$ bits and the difference of states is exactly $3^k$ with $k=Q_i(x)$. The law of $k$ is binomial with parameters $i,1/2$. The absolute discrepancy of the lengths $a_i-i$ and $\lceil\gamma k/\mu\rceil$ has mean $O(\sqrt i+1)$. For $M\le i\le2M$ the mass outside $M/4\le k\le2M$ is exponentially small. For each fixed $k$,
$$
            \sum_{i\ge0}2^{-i}\binom{i}{k}=2
$$
by the binomial generating function, or by counting the expected visits to $k$ of a process with fair zero or one increments. Thus the sum of the left sides of (1) over $M\le i\le2M$ is at most twice (2) plus $O(M^{3/2})$, hence $o(M^2)$. Cover the proportional range by a bounded number of such intervals. Markov with a slowly shrinking tolerance proves the asserted exceptional-set version of (1). Even a new proof giving only (2), with no Brownian statement, would suffice.

## 2. Unequal counts force a fair disagreement frequency

For the moment take any integer shift. The two states at date $t$ are affine in the unread binary input with odd slopes $3^{Q_t},3^{Q'_t}$. Whether the parities differ is known on the prefix of length $t$ and each parity is then marginally fair. Thus $D_t$ is a martingale with jumps of size one on different parities. For each fixed $S$ we claim, uniformly in the shift,
$$
       \max_{t\le Sn}\left|2L_t-\sum_{s<t}1_{\{D_s\ne0\}}\right|
                                    =o_{\Pr}(n).                 \tag{3}
$$
We detail the incidence argument, using a large-deviation test in place of Shannon entropy.

Fix a horizon $N$. The expected number of moves away from zero before $N$ is $\mathbb E|D_N|\le\sqrt N$, by the conditional drift of $|D|$ and the martingale second moment. Thus the expected number of boundaries of $J=\{0\le t<N:D_t\ne0\}$ is $O(1+\sqrt N)$. Mixed departures at zero are negligible on scale $N$.

At a nonzero level $d$, agreement of the next $r$ departures requires equal state residues modulo $2^r$ by the parity bijection. Their affine difference has slope of two-order $\nu(d)=v_2(3^{|d|}-1)\le2+v_2(|d|)$. Therefore the conditional probability of agreement for that long is at most $\min(1,2^{\nu(d)-r})$. The expected length of a visit including the next mixed departure is at most $\nu(d)+2$. At successive mixed departures the gap jumps by fresh fair signs. One can preassign these signs from a separate independent queue, appending unused signs to obtain a complete simple walk, irrespective of whether the walk ever moves again at zero.

For fixed $\ell\ge1$, let $P_\ell$ be the order of 3 modulo $2^\ell$, so $P_\ell\asymp2^\ell$ by repeated squaring. From any date, condition on its history. The expected number of subsequent dates in $J$ in any one direction $3^{D_t}\bmod2^\ell$ is at most
$$
                  C\big((1+\ell)N2^{-\ell}+\sqrt N\log(2+N)\big). \tag{4}
$$
Indeed sum the expected visit lengths on the containing residue class $d\equiv a\bmod P_\ell$ over at most $N+1$ visits of the completed jump walk. Each actual visit is a stopping-prefix event, so its conditional mean length bound can be used before dropping the restriction to actual visits. Over nonzero $|d|\le2N$ in a real interval of length $R$ in that class, the sum of the weights $\nu(d)+2$ is $O((1+\ell)R/P_\ell+\log(2+N))$. For the class zero this follows by counting multiples of successive powers of two. For other classes use $v_2(|d|)\le \min(O(\ell),O(\log(2+N)))$. The standard binomial point bound for walk step $j$ from level $d_0$ is
$$
         \frac{C}{\sqrt{j+1}} \exp\left(-c(d-d_0)^2/(j+1)\right).
$$
Sum in bands of width $\sqrt{j+1}$ using the preceding weight estimate and then sum over $j\le N$. This gives (4).

For fixed $K$ consider at each $t\in J$ the conditional law on the pair of state residues modulo $2^K$. It is uniform on a line of slope $3^{D_t}$ with its intercept determined by the prefix. Let $P$ be the sum of these line laws divided by $N$. For two slopes $A,B$, the inner product of the two line laws times $4^K$ is at most
$$
                 1+\sum_{\ell=1}^K 2^\ell 1_{\{A=B\bmod2^\ell\}},
$$
by counting solutions of the intersection congruence. Sum over ordered pairs of dates, conditioning first at the earlier one and using (4) for its known slope. The diagonal costs $o(1)$ for fixed $K$. We obtain
$$
          \limsup_{N\to\infty}\mathbb E\big[4^K\sum_w P(w)^2\big]
                                  \ll(1+K)^2.                     \tag{5}
$$
Replace $P$ by the empirical mass of actual $K$-letter parity word pairs at these dates, using the parity bijection on each state. The conditional probabilities are just the line laws after permutation. For a fixed pair of words each centered indicator, with the predictable selection $t\in J$, is measurable at $t+K$ and conditionally centered at $t$. Hence its empirical average has variance $O(K/N)$. At fixed $K$ this replacement preserves (5).

For $\epsilon>0$, the fraction of all $4^K$ pairs of words whose mismatch proportion is outside $1/2\pm\epsilon$ is at most $2e^{-2\epsilon^2K}$ by Hoeffding. Cauchy–Schwarz and (5) bound their expected empirical mass in limsup by $O((1+K)e^{-\epsilon^2 K})$. On the other word pairs the mismatch proportion is within $\epsilon$ of $1/2$. Averaging mismatch indicators across the $K$ dates of the word differs from using just the first date by $O(K(1+\#\text{boundaries of }J)/N)$, which vanishes in expectation at fixed $K$. We may use extra binary digits beyond $N$ for the word test. Send $N$ to infinity, then $K$ to infinity and $\epsilon$ to zero. This proves $2L_N-|J|=o_{L^1}(N)$ uniformly in the shift. A fixed fine grid and monotonicity of the two cumulative counts prove (3).

## 3. A return at the nominal cutoff is already enough

For the particular shift $2^i$, let $\tau$ be the first date $t\ge a_i$ with $D_t=0$. On any fixed linear horizon, from this tie the pair joins in both count and state after $o_{\Pr}(n)$ more steps if the tie occurs. This is a statement about the probability of failure on the whole experiment, not a bound conditional on a rare event.

In fact at every $t\le Cn$ both marginal counts are within $n^{2/3}$ of $t/2$ and both additive intercepts at most $n^{10}$ with probability tending to one, by the fair binomial tails and the square-root contraction in [Reference §3](REFERENCE.md). At a tie after $a_i$ the offset is the integer
$$
                    3^{Q_t(x)}2^{i-t}+E'_t-E_t ,
$$
where $E_t,E'_t$ are the intercepts. Its logarithmic size is $O(n^{2/3})$ on those good prefixes, since $i-\mu t\le1$ there. The unread first state is Haar. At the stopping date, when the **observed** offset has the stated size, [Pair (P)](../logspace_audit/PAIR.md) gives failure to join in $\lfloor n^{5/6}\rfloor$ more steps with probability $O(n^{-1/12})$. We have not conditioned the future on the good event. We may continue the tape beyond our horizon to test this. Thus the number of further mixed departures up to any fixed linear horizon is $o_{\Pr}(n)$. This argument works even at $a_i$ itself, where the offset need not be polynomial.

## 4. Identifying the limiting clocks

The first $i$ departures match. After that, take two independent simple walks $A,B$ starting at zero, independent of the initial prefix. On an equal departure use the next sign from $A$ for both centered parities $2b-1$. On an unequal departure use the next sign from $B$ for the second centered parity and its negative for the first. This generates the correct binary input by the unique compatible fresh bit. For $j\ge i$, the centered count changes from $i$ on the two arms are respectively
$$
       \tfrac12(A_{j-i-L_j}-B_{L_j}),\qquad
       \tfrac12(A_{j-i-L_j}+B_{L_j}) .                            \tag{6}
$$
In particular $D_j=B_{L_j}$. By (1) and (3), uniformly from $i$ through $\tau$ on bounded linear horizons,
$$
                       L_j=(j-i)/2+o_{\Pr}(n).
$$
There are no ties strictly between $a_i$ and $\tau$. After $\tau$ the clock $L_j$ changes by $o_{\Pr}(n)$ by §3.

We justify passage through the random return. Use any fixed horizon $R>\max(S,1/\mu)+1$. By Donsker and the clock estimates, take subsequential almost sure representations of the scaled walks, their small errors and the capped time $\min(\tau/n,R)$. Write $B^*$ for the limiting standard Brownian motion of $B$ in jump time. The starting jump time for the search tends to $v_0=(z/\mu-z)/2>0$, where $B^*(v_0)\ne0$ almost surely. The limiting capped return must equal
$$
                  \min\left(R,\ z+2\inf\{v\ge v_0:B^*(v)=0\}\right).
$$
A smaller limiting return below the cap would force a premature Brownian zero by uniform convergence. A larger one is impossible because immediately after its first such zero Brownian motion takes both signs, and the integer walk with jumps of size one cannot cross from positive to negative or conversely without hitting zero. Until the first return the clock is uniformly close to $(j-i)/2$, so it visits every intermediate integer jump index. If the search has not returned by the cap the same argument applies up to it. This proves the return assertion without treating the random clock as independent of its signs.

The limiting initial common motion has variance rate $1/4$. By (6) from $z$ up to the return the two independent Brownian queues run at half speed, giving independent motions with that same variance rate. After the return the difference clock is frozen at a zero, and $A$ runs at speed one, giving common increments. The limiting return uses only $B^*$, so independence of the fresh common increments also follows from independence of the two Brownian queues. This proves the conclusion.

## 5. Ordinary toggle and the return probability

Apply [Reference (3)](REFERENCE.md) to the pair $X,X+2^i$ on the octave $[2^n,2^{n+1})$ conditioned on bit $i$ being zero. Toggling this bit gives the second input exactly. Conditioning on bit one simply exchanges the two arms with the same pair law. The conclusion of §4 therefore holds on ordinary starts up to any fixed $S<1/\mu$, including the conditional localization of Reference §6 when $\mu S>z$. This is convergence of paths, **not** convergence of exact equality events on the ordinary sample.

At $S=(1-\kappa)/\mu$ with $0<\kappa<1-z$, the limiting probability of common position is
$$
        C_\kappa(z)=\frac2\pi\arcsin
                     \sqrt{\frac{1-\kappa-z}{1-\kappa-\mu z}}.    \tag{7}
$$
Indeed it is the probability of a zero of $B^*$ between jump times $(z/\mu-z)/2$ and $(S-z)/2$, or equivalently the probability of a return of the difference of the independent motions between $z/\mu$ and $S$. The reflection principle conditional on the Gaussian starting value gives (7). The probability $C_0(z)$ at the nominal endpoint is used only via $\kappa\downarrow0$ after all large-sample limits.

[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/SPECTRUM.md
