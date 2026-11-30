# The two ordinary statistics determining every subexponential-scale additive return count

Let \(w\) be **any positive ordinary integer**, \(N\) a positive raw shortcut date, \(g=Q_N(w)\), \(z=T^N(w)\), and \(E=z-3^g2^{-N}w\) its nonnegative forward intercept. Write \(d=g-N/2\). For the PR226 conditional split probability, put \(P=-\log p_w(N)\), allowing infinity.

**Written theorem, uniform in the ordinary source.** For every large \(N\), if \(E>0\) and \(|d|+|\log E|\le cN\) with a sufficiently small absolute \(c>0\), then
\[
        P\le C\left(\log(2+N)+d^2/N+|\log E|\right).                 \tag{1}
\]
Conversely, whenever \(E>0\),
\[
        P\ge c'\left(d^2/N+|\log E|+\log(2+N)\right)-C'.             \tag{2}
\]
In particular, on **every** sequence of positive ordinary sources, fixed or moving, with \(N\to\infty\), \(p_w(N)\ge e^{-o(N)}\) if and only if \(d=o(N)\) and \(|\log E|=o(N)\), with \(E>0\) eventually. More generally for \(\log(2+N)\le s=o(N)\), a floor \(e^{-O(s)}\) is equivalent to \(|d|=O(\sqrt{Ns})\) and \(|\log E|=O(s)\). This includes polynomial pressure by taking \(s=\log(2+N)\). No terminal binary pattern or knowledge of a prior genuine return is required.

The exact integer representation of the fixed-total probability and its good/bad exponential-rate test come from [PR226](../../astra-unbounded-20261130/explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md). Its [two-sided steering theorem](../../astra-unbounded-20261130/explorer_c/TWO_SIDED_ORDINARY_SUM_STEERING.md) already solves the reverse integer-sum congruence for the 22/14 block. The single-arm ordinary inverse analogue has a [sharp moderate-deviation theorem](https://github.com/GettysburgResearch/collatz/blob/d444e332d111115daa650c58a917dd46dacd4c1e/research/astra-nine-hour-20261128/machinery/phase4/SHARP_MODERATE_DEVIATIONS.md). For (1), the sum of the two arm intercepts must attain the specified real value exactly at the specified integral endpoint. The smaller high-block ceiling, the five intermediate congruence covers and the contiguous 15/7 sum interval below supply that step.

## A fixed arithmetic gluing interval

At an earlier equal-grade frontier the two free arms have an integer sum \(M\). A prescribed \(r\)-step suffix with both grades \(k\) and carry sum \(D\) produces sum \(z\) exactly when
\[
               2^r z=3^k M+D .                                        \tag{3}
\]
The two prescribed input residues are compatible with the actual split since their sum is \(-3^{-k}D=M\bmod2^r\). At this frontier the first arm can take any residue on fresh bits. Each constituent is an actual parity word, and (3) is an equality in ordinary integers.

Use an abstract terminal datum \((n,g,z,E)\) with \(z\) a positive ordinary integer and \(E=z-3^g2^{-n}w>0\). Its \(g,z\) may be prescribed independently of the native third trajectory. A reverse pair of \(r,k\) words can be attached if \(D=2^rz\bmod3^k\) as a congruence. It replaces the datum by
\[
    n'=n-r,\quad g'=g-k,\quad z'=(2^rz-D)/3^k,\quad
    E'=(E-D/2^r)/(3^k/2^r).                                           \tag{4}
\]
We always choose \(E'>0\), making the integral \(z'\) positive by its homogeneous term. The choices below depend only on the current \(z,E\), before the free-arm prefix is sampled.

First consider \(5/4\le E\le3\). For \(r=15,k=7\), every integer in
\[
           [19\cdot 2^{15}/32,\ 3\cdot2^{15}]
              =[19456,98304]
\]
is an ordinary sum of two such carries. At the start of these 15 ticks require both arm grades to be \(g-7\) and their intercept sum \(e_1+e_2\le9\). Then \(D\) defined by (3) is an integer, and
\[
          D/2^{15}=E-(3^7/2^{15})(e_1+e_2)
                          \in[19/32,3].
\]
Select its exact word pair. To arrange the sum bound after obtaining bounded arm intercepts from the [entropy bridge](ENTROPY_COST_OF_A_TWO_ARM_GRADE_BRIDGE.md), insert a fixed number of eleven-step, both-grade-four blocks immediately before the 15 ticks. Each arm obeys \(e'\le(81/2048)e+((3/2)^4-1)\), whose fixed point is less than \(9/2\). The number is absolute. Reserve these clocks and grades before invoking the bridge. The last 15-bit words depend on the achieved \(M\); their existence is uniform. For \(0<E<5/4\), first reverse sufficiently many common even ticks. They replace \(z,E\) by \(2^t z,2^t E\) with no grade cost; the first crossing lies in \([5/4,5/2)\). This costs \(O(1+|\log E|)\) ticks.

## Covering every larger real intercept at every integral endpoint

Suppose all intercepts in \((0,h]\) can be repaired. To reach \(h<E\le h'\) at an arbitrary integer \(z\), it suffices to find a pair word with \(q=2^r,p=3^k\), \(D\equiv qz\pmod p\), and
\[
                    h'-(p/q)h\le D/q\le h-1/64.                     \tag{5}
\]
Then (4) gives \(0<E'\le h\) and \(E'\ge q/(64p)\). The following exact finite computation covers **each** residue of the terminal \(z\bmod3^{10}\) at each stage. Within a listed stage at least one of the indicated length/grade pairs works, with a carry sum allowed to depend on the residue.

| \(h\) | \(h'\) | Possible \((r,k)\) |
|---:|---:|---|
| 3 | 15/4 | (14,8), (9,5), (15,9) |
| 15/4 | 5 | (12,7), (15,9), (17,10), (5,3) |
| 5 | 27/4 | (17,10), (16,10) |
| 27/4 | 33/4 | (17,10), (16,10) |
| 33/4 | 9 | (17,10), (16,10) |

For the final unbounded range the two 22-step, 14-odd carries meet **every** residue modulo \(3^{14}\) in \([0,(44/5)2^{22}]\). The previously established high-block backward steering used the wider range \([6\cdot2^{22},16\cdot2^{22})\); the smaller ceiling here is needed. [PR226 two-sided steering](../../astra-unbounded-20261130/explorer_c/TWO_SIDED_ORDINARY_SUM_STEERING.md). When \(E>9\), choose that residue of \(2^{22}z\). Writing \(\lambda=3^{14}/2^{22}>1\), the new intercept satisfies \(1/(5\lambda)<E'\le E/\lambda\). After \(O(1+\log(1+E))\) blocks it has reached \((0,9]\). The finite stages take at most five more blocks. Their strict lower overlap keeps all newly created small intercepts bounded away from zero by absolute constants.

The [integer checker](check_terminal_intercepts.py) constructs the ordinary pair-carry bitset by the same recurrence as the cited PR226 high-block verifier. An inserted \(i\)-th odd at date \(a\) contributes \(2^a3^{k-i}\) to its arm's final carry. Its four choices per date produce every pair. All summands are nonnegative, making upper truncation exact. A second word enumeration checks every grade through seven ticks. The five medium stages test (5) by integer arithmetic, and the high stage folds the finite bitset modulo \(3^{14}\). These are existence proofs of the declared finite cover under exact integer computation. They are not Lean verification of these finite tables or the analytic theorem.

## Probability and grade accounting

The total reserved raw length \(R\) is at most \(C_0(1+|\log E|)\), including the fixed bridge-to-base contraction. The reserved common grade \(k_*\) lies in \([0,R]\) and is known before programming the free prefix, since the base pair always has grade seven. In the initial \(n=N-R\) ticks the two target grades are \(g-k_*\). For small enough \(c\) in (1), \(n\ge N/2\) and
\[
       |g-k_*-n/2|\le |d|+R\le c_{\rm bridge} n .
\]
The entropy bridge gives bounded intercepts and the two exact grades on a proportion at least \(n^{-C}\exp[-C(|d|+R)^2/n]\). From every accepted prefix, the initial contracting blocks and the base solve (3), then the reversed suffix choices lift in chronological order through (4). This follows by inducting on the suffix charts, using the unrestricted fresh split and the actual integral sum at each transition. It costs at most \(R\log2\) more in negative log probability. Since \(R^2/N\le R\), this proves (1).

For (2), a single Haar arm has binomial grade, so the required equality costs at least \(2d^2/N\) in negative log probability by Hoeffding and at least \(\frac12\log(2+N)-O(1)\) by the largest binomial atom. At a full match, \(E=e_N(U)+e_N(w-U)\) exactly. The uniform small-power marginal moment gives \(p_w(N)\le CE^{-p}\) when \(E\ge1\). When \(0<E<1/2\), the first arm must have no odd amongst its last \(\lfloor\log_2(1/E)\rfloor-1\) ticks: such a departure contributes at least \(2^{-t}\) after a suffix of length \(t\). The specified final bits of a Haar word are fair, giving \(p_w(N)\le4E\). A positive native intercept is at least \(2^{-N}\), so this inspection stays inside the word. Combining the bounds gives (2). When \(E=0\) the native grade is zero, and the terminal-grade event already costs \(N\log2\). These estimates prove both sequence equivalences.

Thus the arithmetic obstruction for central finite pressure has exactly two real coordinates, the third's grade and its intercept at that date. The ordinary postminimum problem survives in them. In particular a positive-density bad component has a postcritical grade shift, irrespective of this repair. Lower bounds losing the Gaussian grade price cannot prove that that shift vanishes.
