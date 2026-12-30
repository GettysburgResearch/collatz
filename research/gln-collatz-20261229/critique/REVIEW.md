# Review of the signed cutoff argument

This is a narrow review of PR 267 at **9de11e92e6ac5314d19a4537510e239667053400**.
Every bare filename in the first column is under
`research/gln-collatz-20261229/counts/` at that exact head.
The separate input **P** is PR 237 at
**efcae98dabea40e84f4e789d51dfd77a0c828f80**,
`research/delayed-parity-20261212/local/PROGRESSIONS.md`, claim (1)
for modulus 3. I checked the use of P as a hypothesis. Its proof and
the estimates supporting it are outside this review.

| Source and claim | Narrow verdict |
|---|---|
| Binary.md (7)–(11) including the §4 checks | VERIFIED |
| Path.md (17)–(20) | VERIFIED |
| Binary.md (12), (13), §5 circle criterion | VERIFIED as implications from P |
| Path.md converse and §5 | VERIFIED as implications from P |
| Split.md (21) and vanishing for empty family | VERIFIED as implications from P |
| Persistent.md (22) and §2 periodic refinement | VERIFIED as implications from P |

No upper bound sufficient for Collatz follows from this audit.
See [Motion](Motion.md) for a shorter proof and stronger constants
proposed separately.

## Arithmetic and normalization

All starts are positive ordinary integers. Write
$T(2u)=u$, $T(2u+1)=3u+2$ and count odd departures $Q_t$ in
the first $t$ steps. Equation (7) uses $1\le x\le 2^t$, so the
zero binary residue has representative $2^t$. Changing an input by
an odd multiple of $2^j$ keeps its first $j$ parities fixed and
changes the parity at step $j$. This proves the claimed multiplicities
including both extreme rows.

In (9) the inverse even input of $y$ is $2y$. An odd inverse
exists just for $y\equiv 2\pmod3$, and equals $(2y-1)/3$.
For $x\le 2^{t+1}$ the last such endpoint is $3\cdot2^t-1$.
The term $(1+d/m)/2$ at a nonempty count is exactly $3/2$ times
its weighted fraction of eligible endpoints, leaving the positive
error $1/x-1/(x+1/3)$ and two extra endpoint periods.
In the extra periods the high test costs at most a constant times
$2^{-t}\sum_{k\ge .63(t+1)-1}\binom tk$, summable. For the low
injections a fair walk from level $\le .63i+1$ to level $\ge\beta j$
has probability at most
$$
 (4/3)^{1-(\beta-.63)j}
 \left((7/6)(4/3)^{-.63}\right)^{j-i}.
$$
The factor in parentheses is below one. Even cost $O(i+1)$ per
injection sums to a finite total over all targets $j$ and dates
$i\le j$.

The least failure $M$ or least member of a nonempty family in Split
stays at or above $M$. Thus for an odd launch in that family the
minimum $h$ in Binary §4 bounds it below by $M/(Ch)$, with
$C=1.0001$ valid by $(1+1/(3\cdot2^{34}))^{31}<C$. In each
residue the first summand plus an integral at spacing $2^{31}$
bounds the reciprocal squares. The script's initial state has
one odd and minimum one, including time zero. The recurrence
partitions exactly the $2^{30}$ words starting odd. Domination
by $1/(3x^2)$ permits passage to the limit on successful starts
without a uniform stopping time.

In (11), at the first hit of a specified record the future bits
remain independent. Each further gain count $j$ can match at most
one later record, and its elapsed time is strictly below $7j/4$.
The ratio $(h+1)/(2(h+1-j))$ of consecutive probabilities is at
least one up to the time used in the bound. The geometric tail
begins at $j=1001$. The resulting lower bound for (8) is
$2((.63-4/7)/(1-4/7)/(15/2)-.016)=1/225$ in units of $1/M$.

## Cutoff and persistence

In Path §2 the unmarked formula uses the running maximum
*including* the current date. Equality with the old record is
unmarked, so one must add the extra unit there. At a marked date
the next marked count must be strictly higher. These facts give
(18) and the two increment bounds including ties.

The reverse minimum gives $K_t=\min(b_t,K_{t+1}-X_{t+1})$.
The only loss in (19) is at $k=b_t$, since $K_{t+1}\le b_t+1$.
On the 32-step survival event a crossing later requires the
supermartingale to reach at least one. The script uses this
weaker crossing level, which is safe. Equation (20) follows by
summing the displayed tilt above over future dates, with the
leading constant adjusted for a two-unit shift.
The heat pairing has the signed term at $k+1$, hence cutoff
$K_{t+1}-1$. The clamp costs a summable expectation even for
signed rows. Replacing the probability by $.184$ gives
$343/18750>.018$ for the final coefficient. The terminal pairing
is nonnegative and occurs on the same side as the loss.

For infinite time the minimum is attained almost surely by the
strong law. In Persistent the first truncated variable for $t<u$
uses bits $t+2$ through $u+1$ at most, whereas the other variable
starts at $u+2$. The probability of changing the former is
exponentially small by $b_{i+d}-b_i\ge 4d/7-1$. With bounded
tails from P this gives summable covariance, variance $O(N)$,
and almost sure convergence of the centered means by using
squares then bounded interpolation. Path §5 needs only the
bounded reverse Fatou inequality.

On an eventually periodic reference, shifting the running maximum
one period preserves the record flags after a finite prefix,
because the score per period is strictly positive. Lower
quantiles of $K_t$ preserve both increment bounds by stochastic
order, even at atoms. The common quantile coupling need only
preserve the one-date laws. Each fixed input in the stated
rational family is eventually periodic up to the same linear drift.
A common period exists for each finite launch truncation. Uniform
tail control then gives an actual limit of the averages, allowing
bounded convergence over the quantile. This yields an eventually
periodic *cutoff*. It does not realize a prescribed cutoff by
any one ordinary integer.

## Endpoint projection and circle criterion

For an interval of length $H$ in a truncated octave $[U,2U)$
one has $H\le 2^t$, so P's lower restriction on $t$ holds.
For $H\ge\sqrt U$ the signed vector has sum norm
$O_A(U(\log U)^{-A-2})$ including the $O(1)$ discrepancy from
three times the size of one class. For shorter intervals the
trivial bound suffices. Abel summation and then summing octaves
prove (12), with the same proof retaining the endpoint or
restricting to an endpoint set. In particular an invariant
family $D$ with $x\in D\iff Tx\in D$ can be selected at time $t$.
No arbitrary restriction on launch residues is justified this way.

For completeness, on one escape all states are distinct. In
$[2^j,2^{j+1})$ the number of visited states $v$ with
$Q_j(v)\ge .6j$ is $O(2^{(1-\eta)j})$ for some $\eta>0$
by the same tilt over one parity period. For the rest,
$T^j v\le 2\cdot 3^{.6j}+(3/2)^j$, by expanding the affine
updates. Those endpoints are distinct, so the reciprocal sum
over the entire orbit converges. Multiplying the updates now
gives $Q_t- t\log_3 2\to +\infty$ on each escape.
A cycle has strict negative displacement per lap in this
coordinate by the positive affine correction. Its slope exceeds
$.63$ in the nonstandard case by the verified floor. Thus all
regional membership claims hold pointwise eventually, enough
for the two truncations by (12). This justifies both directions
in Split, including the clamp at the irrational line.

Finally, in (13) choose a fixed truncation $X$ so the discarded
norm is below $1/(500M)$. On the at most $X$ high coordinates
retained, the original vector has positive lower mean absolute
mass by (8). Squaring and averaging proves (13). The circle
criterion uses bounded convergence in $L^2$ along each parity
and Parseval on the moving tail. The frequencies of all retained
high terms are at least $.13t$. Convergence of individual
coefficients alone would leave these tails uncontrolled.

## Bounded replay

I inspected and reran the following PR 267 sources at the frozen
head in the directory named above.

- `check_path.py`, functions `escape` and `heat`. Walk lower
  $0.1847959878617415$, gain $0.018510903348876014$, exact heat
  checks to 12, all 226 admissible 12-bit paths compared with
  the dynamic program, $V_{13}\simeq-0.18102383716953688$.
- `check_binary.py`, functions `correction` and `visits`.
  Correction $0.015886736405614475$, visit partial
  $7.443978558068143$, tail bound $0.013046248012726455$.
- `floor.cpp`, `main` and `drops`, compiled with
  `g++ -O3 -std=c++17 -Wall -Wextra`. Passed through $2^{34}$,
  retained 7,495 residues, checked 491,184,825 larger starts,
  maximum 31 blocks.

For the last check $B=2^{18}$. The odd small launches include every
odd $1<r<B$, and for $q\ge1$ the slope in $q$ after $j\le18$
steps on $Bq+r$ is $2^{18-j}3^{Q_j(r)}$. Thus the residue skip
after a strict drop at $q=1$ requires exactly the nonincreasing
difference condition checked by the program. All short precomputations
fit in 64 bits, for example $T^j y+1\le(3/2)^j(y+1)$.
The full-block multiplication is guarded and the fallback
single-step multiplication is also guarded. An unresolved case
would have terminated the run. Evens drop immediately including
the upper endpoint. Strong induction gives the floor. These
bounded replays do not establish an all-depth upper bound.
