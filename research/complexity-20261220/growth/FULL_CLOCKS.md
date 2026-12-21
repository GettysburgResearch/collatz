# Full simultaneous test through the binary horizon

**Proposed theorem.** Use the shortcut map and put $p=\log_3 2$, $h=h_2(p)$. For all sufficiently large n, let $G(n)$ count the positive integers $x<2^n$ with
$$
 \begin{split}
        &T^i(x)>x\qquad (1\le i\le n),\\
        &T^i(x)\ne T^j(m)\qquad
        (1\le m<x,\quad 0\le i,j\le n).
 \end{split}                                                       \tag{1}
$$
There is an absolute constant C such that
$$
                2^{hn}n^{-C}\le G(n)\le O(2^{hn}).                 \tag{2}
$$

One can additionally require $2^n/n^C\le x<2^n$, increasing C if needed. In particular these starts pass the entire test up to their own bit lengths and sometimes beyond. The quantifier here is cumulative below $2^n$. For the exact n-bit interval with a logarithmic reserve see [Critical records](CRITICAL_RECORDS.md).

The main step is a polynomial-loss reduction from comparisons in which the smaller integer arrives first to arbitrary pairs of clocks. It uses the elementary structure of the deterministic graph and a lower bound for linear forms in logarithms. The required earlier-arrival count is derived in §2. No distributional claim about parity bits after the binary horizon is used.

## 1. Definitions and the arithmetic separation

Call $x$ **early-safe** at n if no positive $m<x$ has $T^j(m)=T^i(x)$ with $0\le j\le i\le n$. In particular $T^i(x)\ge x$ through n, by using $j=0$. Write $B_n$ for the set of these x below $2^n$. At each fixed time $i\le n$, $T^i$ is injective on $B_n$: of two distinct starts at the same endpoint, the larger would fail this test.

For $Q_i(x)$ odd departures by time i write the affine multiplier as $A_i(x)=3^{Q_i(x)}2^{-i}$. We use the following fixed-number consequence of [Matveev, Izv. Math. 64 (2000), 1217–1269](https://doi.org/10.1070/IM2000v064n06ABEH000314):
$$
 |a\log 3-b\log2|\ge c n^{-K}\quad
 (|a|,|b|\le n,\ (a,b)\ne(0,0)) .                              \tag{3}
$$
Only the existence of absolute $c,K>0$ is needed. The form is nonzero by unique factorization. Logs in (3) and the chain estimates are natural. See also [the nearby-partner argument](../logspace_audit/CRITICAL.md#2-ordinary-clocks-and-compatible-words).

## 2. Many early-safe launches

Here is a reduction using just [Critical records §1](CRITICAL_RECORDS.md). It suffices even without a sharper ballot estimate. Recall from [Records](RECORDS.md) that the ternary cylinder of a word w of length l and q ones specifies $y\equiv D(w)2^{-l}\bmod 3^q$. Write it as $C(w)$ here. At any eligible endpoint, histories are ordered first by score $S(w)=q\log_2 3-l$ and then by larger $D(w)$.

By the critical estimate, with probability at least $n^{-21}$, a length-n Bernoulli-p word w wins over every history at the sampled ternary endpoint and has $0\le S(w)\le 540\log_2 n$. Its word probability is at most $2^{-hn}n^{270}$ as in Critical records §2. In particular there are at least $2^{hn}n^{-291}$ such words winning at **some** endpoint. Keep a single common count q at a loss of at most a factor $n+1$. The remaining words have distinct cylinders: at a common count and length two words with the same cylinder would compete everywhere, with only the larger intercept winning.

**Remove the need for any prescribed ternary digits.** For each such w choose a length-n word v with cylinder contained in $C(w)$, maximizing its count b and then its intercept. There is at least the option w. Distinct w give distinct v. We claim that at **every** endpoint in $C(v)$ this v wins among all histories of length at most n.

In fact suppose a better history u of length $n-d$ and count a exists there.

* If $a<q$, its cylinder contains $C(w)$ since they meet. It would beat w at the endpoint where w won, as v is at least as good as w.
* If $a\ge q$, its cylinder is contained in $C(w)$. For $d=0$ this contradicts the choice of v. For $d>0$, higher score implies $a>b-pd$, so $a+d>b$. Prepending d ones to u gives a length-n word of this larger count. Its cylinder is contained in that of u by the concatenation formula, again impossible.

Therefore every prefix of v wins against all histories arriving no later at every endpoint of that prefix. To see this, append the remaining word to an alleged improvement. Every eligible prefix endpoint maps into the full cylinder, and the strict preference persists. The empty word forces strictly positive score on every nonempty prefix.

Take the unique launch $0\le x<2^n$ realizing v. Discard $x<2^{4n/5}$ at negligible cost. The prefix score implies strict growth. For a smaller positive m arriving at the same endpoint by an earlier or equal date, its multiplier must be strictly smaller by the preference and the tie rule. But at any length up to n the additive term is bounded above by $(3/2)^n$, by direct iteration of the affine recurrence. Relative to the common endpoint, which is at least x, this is exponentially small. By (3) the two unequal multipliers differ by at least a polynomial fraction of the larger. Thus the smaller start and smaller multiplier cannot reach that endpoint for large n. This proves $|B_n|\ge2^{hn}n^{-O(1)}$.

## 3. Delayed arrivals form decreasing chains of early-safe launches

For $x\in B_n$ having any smaller partner within the square of times in (1), take the **least** such partner m. Select any witnessing times
$$
                 T^i(x)=T^j(m),\qquad d=j-i>0 .
$$
Then $m\in B_n$. Indeed if a smaller positive u had $T^b(u)=T^a(m)$ with $0\le b\le a\le n$, consider the two possible orders.

* For $a\le j$ advance u by $j-a$ more steps. It meets $T^i(x)$ at time $b+j-a\le j$.
* For $a>j$ the meeting is already with $T^{i+a-j}(x)$ at time b. Here $0\le i+a-j<a\le n$.

Both contradict minimality of m. This proof keeps the original bounds on both clocks. It does not assume transitivity of a fixed-horizon meeting relation.

There is also an exact endpoint identity
$$
                    T^n(x)=T^{n+d}(m).                             \tag{4}
$$
It follows by applying $n-i$ further steps to both sides. Equation (4) is used only to count the chain, never to certify a meeting within the prescribed horizon.

## 4. A polynomial bound on the entire chain

At any $x\in B_n$ and $i\le n$,
$$
       T^i(x)=A_i(x)x\exp(\epsilon_i(x)),\qquad
                0\le\epsilon_i(x)\le n/(3x).
$$
Indeed the extra factor at an odd departure from y is $1+1/(3y)$ and every intermediate value is at least x. Fix $U=n^{K+3}$, with K from (3). If both x and m in a link are at least U, then
$$
 \log(x/m)=(Q_j(m)-Q_i(x))\log3-d\log2+O(n/U).
$$
Since $d>0$ and $m<x$, (3) gives $\log(x/m)\ge c n^{-K}/2$ for sufficiently large n. Consequently there are $O(n^{K+1})$ links with both ends large. Below U there are at most U more links by strict integer decrease. In all, the number of links is polynomial.

Stop at a terminal launch z with no smaller partner in the square. Iterating (4) gives
$$
                      T^n(x)=T^{n+D}(z)
$$
where D is the sum of the delays, hence polynomial in n. For fixed $(z,D)$ there is at most one original x in $B_n$ by injectivity at n. This proves that polynomially many starting points at most can lead to the same terminal z. In particular the number of terminals is at least $2^{hn}n^{-O(1)}$. Only polynomially many terminals are below U. For a larger terminal, equality $T^i(z)=z$ at a positive $i\le n$ would contradict (3) and the same logarithmic error bound. Thus the remaining terminals satisfy (1).

## 5. Upper bound and size localization

In the octave $[2^{l-1},2^l)$ for $l\le n$, the test implies $T^l(x)>x$, hence $Q_l(x)>pl-1$ by [Synchronous §5](SYNCHRONOUS.md). At most $O(2^{hl})$ words meet this count bound, since each has Bernoulli-p weight at least a constant times $2^{-hl}$. The geometric sum proves the upper bound in (2). It also bounds the number of survivors below $2^n/n^L$ by $O(2^{hn}n^{-hL})$. Choose L sufficiently large to absorb this loss in the lower bound.

**Boundary.** This provides many ordinary survivors for each finite horizon, while allowing x to vary with n. It does not imply one infinite survivor. Conversely any certification relying only on one meeting with a smaller original start by the bit length on both clocks misses exponentially many inputs cumulatively.

**Finite replay and sharper continuation.** Run `python3 -B check_full.py` with assertions enabled. It tests all positive launches below $2^n$ through $n=14$ and cross-checks by brute force through $n=8$. At $n=14$ there are 437 early-safe starts, 225 terminals and 224 terminals with strict growth. Of the latter, 113 have exactly 14 bits. The distinct-pair check uses the least-partner rule as in §§3–4. The [injective refinement](../logspace_audit/INJECTION.md) changes that rule and gives a sharper asymptotic.
