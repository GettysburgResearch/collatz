# A positive fraction of critical growth prefixes avoid every nearby meeting

**PROPOSED.** This concerns ordinary binary inputs, both arrival clocks and all downward displacements in an interval. It complements the [same-clock, all-source count](../growth/SYNCHRONOUS.md). The methods are different. Here the excluded interval can grow with the input length but need not cover every smaller start. The fair input distribution is conditioned on survival, exactly at the critical slope. In particular this is not a result under a parity bias strictly above the critical slope.

## 1. Statement

Write $T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $\alpha=\log_3 2$. For $n$-bit positive integers set
$$
 \mathcal A_n=\{x: T^j(x)>x\text{ for }1\le j\le n\}.
$$
There are absolute constants $C,c>0$ such that for all $M\ge1$, putting $b=\max(2,\lceil\log_2(M+1)\rceil)$ and $n\ge Cb\log b$, at least a fraction $\exp(-Cb\log b)$ of $\mathcal A_n$ satisfy
$$
 T^i(x)\ne T^j(x-d)\qquad
 (1\le d\le M,\quad 0\le i,j\le n). \tag{1}
$$
Quantities indexing trajectories are integers. In particular, for **any fixed number of nearby smaller starts**, the fraction missed by all these comparisons stays bounded away from zero as $n\to\infty$. If $b\log b=o(n)$ the surviving population has the full exponential rate $h_2(\alpha)$ of $\mathcal A_n$. Constants in separate estimates below can change independently.

The only imported arithmetic estimate is the standard fixed-logarithm consequence of [Matveev's theorem](https://doi.org/10.1070/IM2000v064n06ABEH000314) for the positive rational numbers $2,3$. The count-gap walk uses the technique of [PR 242, LINEAR §2](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md), now with a changing bias and with separation as the objective. The costs of the initial separation and of conditioning the remaining word are given separately.

## 2. Ordinary clocks and compatible words

Let $Q_j(x)$ count odd departures through the first $j$ steps. Write $T^j(x)=3^{Q_j(x)}2^{-j}x+B_j(x)$, where $0\le B_j(x)\le(3/2)^j-1$ from the affine recurrence. By the fixed-logarithm estimate, $|r\log3-s\log2|\gg n^{-C_1}$ for $|r|,|s|\le n$, except when both are zero. The logarithms are linearly independent over the rationals by unique factorization. Therefore for sufficiently large $n$, membership in $\mathcal A_n$ is equivalent to
$$
 Q_j(x)>\alpha j\qquad(1\le j\le n). \tag{2}
$$
Indeed the additive contribution divided by $x$ is at most $2(3/4)^n$. Likewise, a meeting in (1) for $x\in\mathcal A_n$ has common height at least $x$. Dividing by this height, both multiplicative contributions are within $2(3/4)^n$ of one. Thus
$$
 |(Q_i(x)-Q_j(x-d))\log3-(i-j)\log2|
 \ll (3/4)^n+M/2^n.
$$
By increasing $C$, $M\le 2^{n/2}$ and this forces $i=j$ and equal counts. If the departure words up to that time agree, the two endpoints differ by $3^{Q_i(x)}2^{-i}d$. It is enough to ensure that, once the first mismatch has occurred, the gap $Q_j(x)-Q_j(x-d)$ stays strictly positive. The common start time zero is harmless.

A word of $k$ departure bits of $x$ is equivalent to a residue modulo $2^k$. Toggling the next input bit flips the corresponding parity by the odd multiplier. The parities on the other arms are therefore known given this word, and whether each next parity agrees with the distinguished arm is known **before** the next parity is selected.

## 3. Moving a count gap

At each date choose the next departure of $x$ to be odd with a prescribed probability $p\ge1/2$, independently over dates. Consider $x-d$ for one $d$. At a mismatch the gap $g=Q_j(x)-Q_j(x-d)$ moves up with probability $p$ and down with probability $1-p$. At an agreement it holds. At a positive gap the probability of at least $l$ successive holds in a constant-bias period is at most
$$
 p^{\max(0,l-v(g))},\qquad v(g)=v_2(3^g-1)\le 2+\log_2 g. \tag{3}
$$
Indeed, as functions of the unread input both states have slopes powers of three differing by a factor $3^g$. Agreement of $l$ parities requires congruence modulo $2^l$, prescribing at least $l-v(g)$ input digits when positive. These prescribe as many distinguished parities. This also proves that the walk observed at changes and stopped at zero has independent signed steps up to stopping when the bias is constant. No independence across offsets is assumed.

## 4. A short deterministic initial segment

We construct a word of length $P=O(b\log b)$ satisfying (2), with final surplus $Q_P-\alpha P>1$, and no return of any gap to zero after its first mismatch. Furthermore, writing $g_d$ for the final gaps, the word satisfies
$$
              \sum_{d=1}^M (0.94)^{g_d}\le e^{-c b}. \tag{4}
$$
We may first increase $b$ to an absolute minimum, enlarging $C$ in the theorem. Begin with $b$ ones. All gaps are then positive, with no prior return to zero. The starts $x-d$ have distinct parity words of length $b$ different from the all-ones word. Thus for $0<z\le1$ the sum of $z^g$ over current gaps is at most $(1+z)^b-1$.

Use stages indexed by $l=0,1,\ldots$ with $z_l=\min(0.94, 2^l/(100b))$, stopping after the first $0.94$. At stage $l$ use bias $p_l=1-z_l/16$ for
$$
 N_l=\left\lceil A b z_l(\log b+1/z_l)\right\rceil
$$
steps with $A$ a large absolute constant. The total length is $O_A(b\log b)$. For the analysis, kill each gap at its first zero, thereafter contributing zero weight. A killed gap still represents an actual failure in our final test.

For any $z\in[(1-p_l)/p_l,1]$ the weight $z^g$ is a supermartingale during the stage, even if at the first zero one instead freezes its weight at one. The factor at a mismatch before killing is $p_l z+(1-p_l)/z$. Consequently the probability of any new kill in that stage, conditional on its start, is at most the sum of $(z_l/8)^g$ over arriving live gaps. Here $z_l/8\ge (1-p_l)/p_l$. In stage zero the bound is at most $\exp(1/800)-1$. Thereafter $z_l/8\le z_{l-1}$, so we can charge the risk to the preceding final weight.

At $z=z_l$ the factor on a change is $z_l+(1-z_l^2)/16<0.95$. In any block of $D_l=\lceil C_2(\log b+1/z_l)\rceil$ steps of this stage, a live gap changes at least once with probability at least $1/2$. Indeed throughout the construction $g=O_A(b\log b)$, so (3) gives the assertion for an absolute $C_2$ and $b$ sufficiently large depending on $A$. At the first change use the factor $0.95$, then the supermartingale bound for the remaining steps. Thus each whole block decreases the expected live weight by a factor at most $0.975$. At entry the expected total live weight at $z_l$ is at most $(1+z_l)^b$, since the same weight was a supermartingale throughout earlier stages. The expected total live weight at exit is at most
$$
 e^{b z_l}(0.975)^{\lfloor N_l/D_l\rfloor}
 \le 2\exp(-c_2 A b z_l)
$$
for $A$ large with an absolute $c_2>0$. Summing this over stages gives less than $1/10$ after increasing $A$, by the geometric growth of $b z_l$ before truncation. Including the first stage risk, the probability of any kill is less than $1/5$. By Markov, (4) holds for the live weights with probability tending to one.

Finally all stage biases exceed $0.94>\alpha$. The initial $b$ ones supply surplus $(1-\alpha)b$. Hoeffding and a union bound over subsequent times show that the probability the surplus ever falls to one or below is $o(1)$. For example at date $b+j$ the mean surplus exceeds the threshold by at least $c_3(b+j)$ for large $b$, giving a summable exponential bound. Intersect the successes and fix a single initial word. Every gap then exceeds two for large $b$ by (4).

## 5. A critical remaining bridge

Let $p=\alpha$. On a fresh word with independent Bernoulli($p$) bits put $S_j=Q_j-pj$. For length $s\ge1$ write
$$
 E_s=\{S_j>0\ (1\le j\le s),\ Q_s=\lceil ps\rceil\}.
$$
We need the elementary estimates
$$
 \Pr_p(E_s)\gg(s+1)^{-3/2},\qquad
 \Pr_p(h+S_j>0\ (1\le j\le s),\ h+S_s\in[u,u+1])
 \ll \frac{(1+h)(2+u)}{(1+s)^{3/2}} \tag{5}
$$
for $h,u\ge0$. For the first, the binomial probability at $\lceil ps\rceil$ is $\gg s^{-1/2}$ by Stirling. Among the rotations of any such word at least one has strict positive partial sums, by starting just after the minimum of the centered sums at dates $0,\ldots,s-1$. There are no ties since $p$ is irrational. Averaging rotations gives the additional factor $1/s$.

For the second estimate split the word in thirds. A mean-zero walk with these increments or their negatives starting at $h$ stays nonnegative through $l$ steps with probability $O((h+1)/\sqrt{l+1})$. To see this, take $R=\lceil\sqrt l\rceil$ and suppose $h<R$. Stop at the first crossing below zero or above $R$, or by $l$. The chance of crossing the upper side first by then is at most $(h+1)/(R+1)$ by the martingale property. The expected stopped duration is at most $(h+1)(R+1-h)/[p(1-p)]$ by the constant drift of $(x+1)(R+1-x)$, nonnegative through the crossing. This proves the bound by Markov. Apply it to the first third starting at $h$ and to the reversed last third with negated increments starting at $u+1$. For the middle third the terminal interval costs another $O((1+s)^{-1/2})$ by the maximum binomial atom. Independence of thirds gives (5).

If $\tau$ is a stopping time for the new digits, completion of the bridge after $\tau\le s$ has probability at most $C_4(1+\tau)/(1+s-\tau)^{3/2}$ since $S_\tau\le \tau$ on a valid prefix. Thus
$$
 \Pr_p(\tau\le s\mid E_s)
 \le C_5\mathbb E_p[1_{\{\tau<\infty\}}(1+\tau)^{5/2}], \tag{6}
$$
using $(1+s)/(1+s-\tau)\le1+\tau$. Extend the independent digits indefinitely for the right side.

For one gap starting at $g\ge2$ let $\tau$ be the first future time it reaches one. Consider its $k$th change, padding waits after stopping by zero. Let $L_k$ be the time used through that change or the stop. By (3) and Minkowski,
$$
 (\mathbb E L_k^5)^{1/5}\ll k(1+\log(g+k)).
$$
The probability of first hitting one at change $k\ge g-1$ is at most
$$
 \left(2\sqrt{p(1-p)}\right)^k
 \left((1-p)/p\right)^{(g-1)/2}.
$$
This follows by counting at most $2^k$ sign sequences with net difference $1-g$. Cauchy–Schwarz for $(1+L_k)^{5/2}$ on each event and summation over $k$ yield
$$
 \mathbb E_p[1_{\{\tau<\infty\}}(1+\tau)^{5/2}]\ll(0.94)^g .
$$
Indeed $2\sqrt{p(1-p)}<1$, $g\le k+1$ in the sum and $((1-p)/p)^{1/4}<0.94$. By (4) and (6), conditional on $E_s$ the chance that **any** gap reaches one is $O(e^{-cb})$. This estimate is uniform in the length of the bridge.

## 6. Counting

Take $s=n-1-P\ge n/2$ by choosing $C$ large. Use the fixed initial word, then a successful bridge. The final top input bit is set to one, enforcing ordinary length $n$. Its parity effect is unrestricted. The accumulated surplus was above one and every gap at least two, so the last bit cannot spoil the conditions. By §2 these inputs satisfy (1).

All words in $E_s$ have the same $p$-probability, within constant factors of $2^{-s h_2(p)}$. The lower bound just constructed is therefore $\gg 2^{s h_2(p)}s^{-3/2}$. Conversely the total number of length-$n$ words satisfying (2) is $O(2^{n h_2(p)}n^{-3/2})$. Indeed for a word with terminal surplus $h$ its counting weight relative to the $p$-law is $2^{n h_2(p)}((1-p)/p)^h$. Apply the second bound of (5) on each unit interval and sum the exponential tail. The ratio is at least $\exp(-C b\log b)$ as asserted.

These obstructions say nothing about eventual behavior on a fixed input. They limit attempts to cover the critical surviving set by nearby shifts with arrival deadlines at the input length. The starts in the lower bound can change with the horizon.
