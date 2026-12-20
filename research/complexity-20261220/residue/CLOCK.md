# Reading a first visit to 1 from bit-length descent questions

**PROPOSED.** The shortcut is $T(2a)=a$, $T(2a+1)=3a+2$. The only oracle bit is
$$
       G(X)=[T^iX<X\text{ for some }1\le i\le\ell(X)],
$$
where $\ell$ denotes binary length. We want the first date $\tau(x)$ at which the positive source $x$ reaches 1, with infinity allowed. The returned value for deadline $t$ is the exact date if $\tau(x)\le t$, and a miss otherwise. Assume $x\ge2$ and $t\ge1$, since $x=1$ and $t=0$ can be answered directly. Set $h=\ell(x)$.

**Main result.** There is a deterministic search with at most $2+\lceil\log_2 t\rceil$ adaptive questions, each of length $O(h+t)$. Alternatively, there are at most $2t$ nonadaptive questions of the same length. Testing whether **a specified date is the first** takes at most two nonadaptive questions. The latter two reductions use uniform $\mathrm{TC}^0$ for unary horizons. No assumption excluding cycles is needed.

The first question in the adaptive search has length **exactly $t+r(x)$**, $r=O(h)$, and copies the date of the first hit up to the fixed shift $r$ whenever the source reaches 1. For an escaping source this question always rejects. For a source reaching a nontrivial cycle it eventually always accepts. Consequently it detects **boundedness** in the limit, whereas the [separate Lean-checked family](../oracle/SIGNAL.md) detects a visit to **1** in the limit. Inspecting the two limiting bits at a fixed source distinguishes all three cases. We lack a computable horizon guaranteeing stabilization.

The arithmetic inputs are the **small** first row of [Balance](BALANCE.md) and the finite 13-odd-step prefix cover in [Deadline §2](../oracle/DEADLINE.md). The argument uses neither a large external delay record nor a separation theorem for logarithms. The cost is in oracle calls and query length. It does not give sublinear running time in the numerical horizon.

## 1. The first question and the three cases

Fix $s,r$ depending only on $x$ such that
$$
 s\ge13,\qquad r\ge s+7,\qquad r\ge40,\qquad
          7/8\le A/x\le 99/100,\qquad A=3^s/2^r .
$$
These have size $O(h)$ as integers. Start with $s=2h+50$ and set $r=\ell(\lfloor3^s/x\rfloor)$. Then $A/x\in[1/2,1)$ and the size conditions follow from $(3/2)^{2h+50}>128x$. Advancing $s$ by five multiplies the normalized ratio by $243/256$, doubling again if it would fall below $1/2$. From above the desired interval one step suffices. From below it, the first wrap gives at least $243/256$, and one more step suffices if needed. There is a wrap within 14 steps since $(243/256)^{14}<1/2$.

Use the prefix cover with no extra suffix to get a positive integer $X_j$ of length $r+j$ with no coefficient loss through $r$ and
$$
                  T^rX_j\equiv x\pmod{2^j}.
$$
The first $r$ steps contain $s$ odds. Put $C_j=G(X_j)$ and $C_0=0$. The multiplier from launch at each copied date $i\le j$ is
$$
 P_i=A\,3^{Q_i(x)}2^{-i}
     =\frac A x\,\frac{T^i x}{\rho_i},
 \qquad \rho_i=\frac{2^iT^i x}{3^{Q_i(x)}x},
$$
where $Q_i$ counts odd departures. This multiplier is **independent of the horizon $j$**. The launch can change with $j$.

We use two elementary comparisons. A drop requires multiplier below 1. If a multiplier is at most $0.99$ by a date no later than the bit length $n\ge40$, a drop must have occurred by that date. Indeed, before a first drop, each input is at least $X_j$, so the ratio of the true height to launch is at most the multiplier times $(1+1/(3X_j))^n<100/99$.

* If $x$ reaches 1, then through every earlier date the inputs have been distinct and the endpoint is at least 2. By Balance, $P_i\ge(7/8)2/1.692>1$. At the actual hit $P_i\le0.99$ since $\rho_i\ge1$. Thus the first drop is exactly $r+\tau(x)$ if within the deadline, and absent otherwise.
* If $x$ escapes to infinity, the first estimate holds at every date. Every answer is no.
* If $x$ reaches a cycle avoiding 1, the product of branch multipliers on a lap is strictly below 1. There must be at least one odd step, so the affine additive term on that lap is positive. Iterating laps makes $P_i$ tend to zero. All sufficiently long queries answer yes.

A positive integer trajectory with a repeated state is eventually periodic, and one with no repeats escapes every finite set. These cases exhaust the possibilities. In particular the statement $C_j=[\tau(x)\le j]$ for **all** $x,j$ is equivalent to absence of a nontrivial positive cycle. The separate assertion that $C_j$ eventually accepts at **each** $x$ is equivalent to absence of escape, even allowing nontrivial cycles.

## 2. Identifying a date without assuming monotonicity

If $C_t=0$, report a miss. Otherwise bisect the interval $[0,t]$ by querying its midpoint and retaining endpoints with answers 0 on the left and 1 on the right. This requires at most $\lceil\log_2 t\rceil$ further questions. No monotonicity is required. At the end we have
$$
                         C_{i-1}=0,\qquad C_i=1.
$$
At date $i-1$, $P_{i-1}>0.99$ by the shorter query, with $P_0=A>1$ if $i=1$. Hence $P_i>0.495$. The longer launch might have descended at an earlier copied date since additive corrections can differ between lifts. We need **no upper bound** on $P_i$.

Set
$$
       q_i=\max\{0\le q\le i:3^{s+q}<2^{r+i}\}.
$$
If this set is empty, a hit at $i$ is impossible. On a no-to-yes edge the set is nonempty since a drop at any copied date $a\le i$ implies $A<2^a$. Write $q=q_i$. Whenever $C_{i-1}=0$ we have
$$
                         Q_i(x)\ge q .
$$
Indeed a smaller count would give $P_i<1/3$. At a genuine first hit we also have $P_i\le0.99$ and thus equality of the counts. This one-sided guarantee suffices.

## 3. One confirmation question

Take $k$ equal to $8(i+h+16)$ or one larger. Put
$$
 n=\ell(3^{k+q}),\qquad
 B=3^{k+q}/2^n,\qquad r'=k+7,\qquad L=n-r'-i.
$$
Choose the first $k$ with $B\le0.95$. If the first ratio exceeds $0.95$ it is multiplied by $3/4$ on the next step. We have $1/2<B\le0.95$ and $L>i+h$ by $3^2>2^3$. Use the prefix cover with $k$ odd steps in $r'$ positions, $i$ copied steps and $L$ reserved digits. Its hypotheses hold since $3^k>2^{k+7}$. Ask $D_i=G(Z)$ with $\ell(Z)=n$ and
$$
                   T^{r'}Z=x+2^i J,\qquad 3^q J\equiv-1\pmod{2^L}.
$$
Writing $Q=Q_i(x)$, $Y=T^i x$, the state after the copy is $Y+3^QJ$. There is no descent during the prefix or copy since the prefix has no coefficient loss and $3^k/2^{k+7+i}>1$.

* For $Q>q$, even all remaining steps halving would leave the multiplier at least $3B>1$.
* For $Q=q$, at every date in the suffix before the last, the multiplier is at least $2B>1$. At the last date a drop occurs exactly if all $L$ steps halve, by the upper and lower bounds on $B$. This means $Y-1\equiv0\bmod 2^L$, equivalent to $Y=1$ since $1\le Y\le 2^i x<2^L$.

Define $D_i=0$ for an empty candidate set. We have proved, even on arbitrary positive cycles,
$$
              \boxed{\quad[\tau(x)=i]=(\neg C_{i-1})\land D_i.\quad}        \tag{2}
$$
If a hit occurred earlier, the shorter clock already accepted. If no hit has occurred, either it accepted and the test fails, or the one-sided bound makes confirmation sound. Conversely at a true first hit both requirements hold.

An unsuccessful confirmation at a no-to-yes edge actually proves that the source lies in the basin of a **nontrivial cycle**, by §1. On a convergent source the clock array has just one change. On an escape there is none. This proves correctness of bisection and gives finite certificates for nontrivial cycles if any exist.

All integers in both encoders have length $O(t+h)$ apart from optional arithmetic intermediates of polynomial length. The uniform circuit claims follow from the explicit prefix cover, parallel trials of bounded indices and iterated multiplication and division as in [Records §1](../oracle/RECORDS.md). We count question strings. A uniform encoder may pad the field and report the actual bit length, so the oracle always reads the represented integer without leading padding. A circuit model with different gates for every possible input length may need more physical gates. The nonadaptive scheme just asks all the questions in (2). Bisection uses adaptivity. The source count $Q$ is never computed to choose the queries.

## 4. A single question with a narrow uncertainty interval

A modification avoids even false positives from cycles in the one-question test. Take $M$ from Balance or any integer $M\ge2$ for which convergence has been checked through $M$. Set
$$
 U=\max\left(1,\frac2M(1+1/(3M))^t\right).
$$
Choose the first prefix with target $xU$ in place of $x$ in the ratio test of §1, still copying **$x$**. Use the bit length of $\lceil xU\rceil$ to start the schedule. This uses rational comparisons of polynomial size for fixed $M$. Denote the answer by $C'_t$.

For any source never reaching one, every state exceeds $M$ and $\rho_i\le(1+1/(3M))^t$ for $i\le t$. Thus $P_i\ge(7/8)\cdot2>1$. For a convergent source, no premature drop is possible by the original bound since $U\ge1$. At the hit the multiplier is at most $0.99U$, and each further two steps following 1 multiply it by $3/4$. Therefore with $b=\min\{a\ge0:(4/3)^a\ge U\}$,
$$
                 [\tau(x)\le t-2b]\ \Longrightarrow\ C'_t=1
                    \ \Longrightarrow\ [\tau(x)\le t].
$$
In particular $U=1$ gives **one exact question** and the original shifted date. The small replay alone suffices for every $t\le 90\,000\,000$, since $t/(3M)<13$ and $e^{13}<M/2$. At all larger dates $2b\le2+2t/(3M\log(4/3))$, less than $2+10^{-6}t$ for that same $M$. No external delay input is used here. The numerical bound on $e^{13}$ follows already from $e<11/4$ and $(11/4)^{13}<M/2$.

## 5. Finite checks and limits

[check_clock.py](check_clock.py) uses the [finite prefix list](../oracle/check_deadline.py). It checks 3,005 shifted clocks, including launch lengths 162, 170, 452 and 777 at the exact first hits for sources 27, 993, 837799 and $2^{64}-1$. There are 1,506 direct bisection tests, 1,650 two-question tests for (2) and a separate confirmation test with both true and false endpoints. The replay does not exhibit an escaping source or a nontrivial cycle. The proof for those cases uses the uniform estimates above. The separate [Lean proof](../lean/Signal.lean) treats a wider gap with no reciprocal sum calculation. It does not certify this note.

## 6. A separate one-question tradeoff

Assume the **second** row of Balance, which needs the external delay bound through $D$. At a first hit on date $i$ one must have
$$
           1\le2^i/(x3^q)<1.294,\qquad q=Q_i(x).
$$
There is at most one candidate among $0\le q\le i$. Reject if absent. Otherwise ask just the initial $y=1$ query of [Records §2](../oracle/RECORDS.md). By its implication (2) and the true-pair construction it detects the pair $(q,1)$ exactly. At a later visit to 1 the product is at least $4/3$ because one lap from 1 already contributes that much. Thus acceptance implies a **first** hit. This is one specified-date query of quadratic length under the cited input. It is separate from the unconditional two linear-length questions above.
