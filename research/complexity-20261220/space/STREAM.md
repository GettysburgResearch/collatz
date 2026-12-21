# Communication and memory for one bit of the Collatz trajectory

**The stronger inner-product reduction in [IP](IP.md) gives linear bounded-error communication and quadratic sequential time-space products.** The entropy argument below is an independent route to weaker bounds using only unprogrammed trajectories. It also proves a square-root lower bound for the entropy of the ordinary cyclic parity spectrum.

**Proposed proofs, 20 December 2026.** Let $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ otherwise. The input $X$ has exactly $n$ bits, leading bit one. Compute
$$
               F_n(X)=T^n(X)\bmod 2 .
$$
The following are worst-case bounds for this bit. The communication split is into the low $k$ and high $h=n-k$ bits. Parties may interact and do arbitrary local computation. They need only agree on one answer bit. Randomized protocols may have shared randomness and error at most $1/3$ **on every input**.

| Model | Deterministic lower bound | Bounded-error randomized lower bound |
|---|---:|---:|
| Communication across a suitable contiguous cut | $\Omega(n)$ bits | $\Omega(\sqrt n)$ bits |
| $p$ full sequential passes in either digit order, $S$ bits of state | $p(S+1)=\Omega(n)$ | $p(S+1)=\Omega(\sqrt n)$ |
| One two-way read-only input head moving by at most one position per step, $S$ work bits and worst-case time $T_{\rm run}$ | $T_{\rm run}(S+1)=\Omega(n^2)$ | $T_{\rm run}(S+1)=\Omega(n^{3/2})$ |

The communication bound $\Omega(\sqrt n)$ also holds for bounded-error quantum communication, even with prior entanglement, by §3a. The deterministic streaming lower bound is of optimal order for one pass by storing the input and iterating. The last line concerns a standard fixed finite-control Turing machine, **without free random access or free readable clocks**. It counts work head positions, finite control, counters and any other information transferable between the two parts of the input in $O(S+1)$ bits. Randomness in this line means fresh independent coins. The bounds allow repeated reads in small space at the cost of time. They do not imply that a particular serial simulation is optimal on a random-access machine.

## 1. A full translate matrix inside inputs with their leading bit fixed

Take integers $h\ge1$, $\ell\ge0$, $s\ge1$, $k=n-h$ satisfying
$$
              3^s\ge 2^{h+\ell+2},\qquad k\ge4s .
              \tag{1}
$$
This includes $h=\lfloor n/6\rfloor$, $\ell=\lfloor n/8\rfloor$ for all sufficiently large $n$, by taking the least admissible $s$. For no spacer ($\ell=0$), one can take $h=n/(1+4/\log_2 3)-O(1)$ with integer rounding.

Write $M=2^h$ and let $f_h(z)=(-1)^{T^h(z)}$ on residues modulo $2M$. Adding $2^h$ to $z$ preserves the first $h$ branch choices and adds an odd power of three to the endpoint. Thus $f_h$ has period $2M$ and
$$
                  f_h(z+M)=-f_h(z).
                  \tag{2}
$$

For **each** target residue $r\bmod 2M$ we can choose a positive $v<4M$ coprime to three with $v\equiv r\bmod 2M$. Use the representative in $[0,2M)$ or add $2M$. This $v$ has a $k$-step preimage $a$ with exactly $s$ odd departures. In reverse from any current unit $u$, choose $e\in\{0,1,2,3\}$ with $2^e u\equiv2\pmod3$ and $2^{e+1}u\not\equiv1\pmod9$. Exactly two $e$ meet the first condition. They differ by two, so cannot both fail the second. Apply $e$ doublings and one odd inverse, reaching $(2^{e+1}u-1)/3$, a positive odd unit. Repeat $s$ times, then pad with doublings to length $k$. Nonnegativity of the forward additive term gives
$$
                 0<a\le 2^k v/3^s<2^{k-\ell}.
$$
These small preimages are the reason an entire $\ell$-bit spacer can be fixed to zeros.

For any valid high word $M/2\le q<M$,
$$
         (-1)^{F_n(a+2^k q)}
               = f_h(r+3^s q).                                      \tag{3}
$$
In fact a protocol for $F_n$ computes the whole cyclic sum matrix
$$
                K_{r,z}= f_h(r+z),\qquad r,z\bmod 2M,               \tag{4}
$$
at a cost of **two extra bits**. Bob chooses $q=M/2+(3^{-s}z\bmod M/2)$. He sends $m\in\{0,1,2,3\}$ with $3^s q-z\equiv m M/2\pmod{2M}$. Alice uses the preimage for $r-mM/2$. This works with either party speaking first in the original protocol. Reporting the final bit if necessary costs one extra bit.

## 2. Deterministic rank

The singular values of $K$ are $2M|\widehat f_h(j)|$ in the normalized discrete Fourier convention. This follows by applying the Fourier basis, with a reflection of the column index. Even frequencies vanish by (2). At an odd frequency the sum is twice the evaluation of
$$
                 P(Z)=\sum_{z=0}^{M-1} f_h(z)Z^z
$$
at a primitive $2M$-th root of unity. Its minimal polynomial is $Z^M+1$, irreducible by Eisenstein at 2 after substituting $Z+1$. Thus $P$ cannot vanish there. The rank is exactly $M$.

A deterministic $b$-bit binary protocol with a fixed output per leaf partitions the matrix into at most $2^b$ monochromatic rectangles, each contributing rank one. Consequently (4) costs at least $h$ bits, and $F_n$ costs at least $h-3$.

## 3. Entropy from communication

For a sign matrix of the form (4) let $p_j=|\widehat f_h(j)|^2$. The singular values squared, normalized by their sum, are the probabilities $p_j$. If (4) has a public-coin $b$-bit protocol of error $1/3$ on every input, then
$$
                       \mathsf H(p)\le C(b+1)                      \tag{5}
$$
with an absolute constant and entropy in bits.

Indeed repeat independently an odd $m$ times and take a majority. Error is at most $e^{-m/18}$ by Hoeffding. Fix coins giving at most this fraction of wrong entries under the uniform matrix distribution. The resulting sign matrix has rank at most $2^{m(b+1)}$ by the rectangle argument, and normalized squared Frobenius error at most $4e^{-m/18}$. The best rank-$r$ approximation discards precisely the squared singular values beyond $r$ in descending order. Thus for $J$ the rank index of a sample from $p$, indexed from one after sorting probabilities,
$$
              \Pr(\log_2 J>m(b+1))\le4e^{-m/18}.
$$
Summing the tails over odd $m$ gives $\mathbb E\log_2 J=O(b+1)$. The prefix code for an integer $j$ with binary length $d$ using $d-1$ zeros followed by its $d$ bits proves (5). This multiscale amplification avoids a logarithmic loss from reducing the error once.

### 3a. Quantum variant

The entropy argument also applies to qubits with arbitrary finite prior entanglement. For comparison, [Paraashar and Saurabh, *Fourier Entropy Bounds via Approximations*](https://arxiv.org/abs/2611.06451) develop approximation bounds and an application to quantum communication of XOR functions. Our matrix uses cyclic addition with carries. We include the argument for this setting.

In a fixed-schedule $b$-qubit protocol, purify any local measurements and take the initial shared state $|\psi\rangle$ pure, allowing arbitrary local ancillas. After the communication the state can be written as
$$
    \sum_{i=1}^{2^b}(A_{ri}\otimes B_{zi})|\psi\rangle
$$
with local contractions. Indeed a local operation composes a contraction with an isometry. Transferring a qubit expands each summand into two, by projecting the sender's qubit on each basis vector and appending the corresponding vector to the receiver's side. If Bob outputs a sign observable $M_z$ of norm at most one, the expected sign matrix is a sum of at most $4^b$ matrices with entries
$$
    \langle\psi|A_{ri}^*A_{rj}\otimes B_{zi}^*M_z B_{zj}|\psi\rangle .
$$
Each is an inner-product matrix of two lists of vectors of norms at most one. Its trace norm is at most $2M$ by the product bound for Frobenius norms. The same holds with the roles exchanged. Thus after $m$ independent copies and local majority, the expected sign matrix $B$ has trace norm at most $2M 4^{mb}$. Its pointwise error from $K$ is at most $2e^{-m/18}$.

Truncating $B$ to rank $r$ discards squared singular values of sum at most $\|B\|_*^2/r$ because each discarded value is at most $\|B\|_*/r$. Choose $r=2^{m(4b+1)}$, capping at full rank if necessary. The triangle inequality then gives exponentially small normalized squared Frobenius error for $K$, which proves (5) with a different absolute constant by the same tail summation. Two classical bits for the reduction (4) use at most two more qubits. This argument concerns the communication model, with no assumption of a quantum simulation by the sequential-head machine.

## 4. Why the entropy grows at least as $\sqrt h$

[PR 237, ENTROPY §4](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md#4-a-matching-entropy-increment) proposes this lower bound and more. We give a shorter route for the unweighted parity bit using summed disagreement probabilities. It uses the tie argument of [David Leen](https://doi.org/10.5281/zenodo.23268751) and [PR 242, PAIR](https://github.com/GettysburgResearch/collatz/blob/research/critical-20261213/research/critical-20261213/mergers/PAIR.md). Details are included to avoid a need for precise local asymptotics, an explicit displacement capacity or an independent divergence theorem.

### 4a. A comparison of two fixed shifts

For independent fair low bits of $x$, put
$$
  V_j(c)=\Pr\{f_j(x)\ne f_j(x+c)\},\quad
  D_j=q_j(x+c)-q_j(x),
$$
where $q_j$ counts the first $j$ odd departures. Statements through any finite time use only a finite uniform binary word. Before the next bit is revealed the two parities are either always equal or always opposite, since the remaining input has odd coefficient in both current values. Therefore $D_j$ is a martingale with increments in $\{0,1,-1\}$, and
$$
          B_t(c):=\sum_{j<t}V_j(c)=\mathbb E D_t^2 .                \tag{6}
$$

We need one constant $C$ such that $B_t(1)\le C\sqrt t$, and a fixed power $3^m$ with $B_t(3^m)\ge 4C\sqrt t$ for all sufficiently large $t$.

**Movement before a tie.** At nonzero gap $g=|D_j|$, call the lower-count value $X$ and the other $Y$. They satisfy $Y=3^g X+B$ for an integer $B$ determined by the past, since the unread-bit terms cancel. Successive nonzero gap moves form a fair nearest-neighbor walk until the first tie. The mean number of physical steps until a move is at most
$$
   v(g)+2,\qquad v(g)=v_2(3^g-1)\le 2+v_2(g).
$$
Indeed a hold for $l$ steps requires equal parity words, equivalent to $X\equiv Y\pmod{2^l}$ by the bijection from low bits to parities. The conditional probability is at most $2^{-\max(0,l-v(g))}$. The valuation bound follows by factoring successive differences of squares. The sign on a move is fair even given the history just before that move.

Starting with gap $d>0$, the expected number of visits of this walk to $g$ before zero is at most $2\min(g,d)$. The chance of reaching $g$ is at most $\min(1,d/g)$ and, on each visit, the chance of hitting zero before another visit is at least $1/(2g)$. In particular for $d<H$, time to the first visit to zero or $H$ has conditional expectation at most
$$
   2d\sum_{1\le g<H}(v(g)+2)\le C_0 d H
$$
for an absolute $C_0$, while the chance of reaching $H$ first is $d/H$. Taking $H\asymp\sqrt t$ shows that the probability of waiting beyond $t$ for a tie is $O(d/\sqrt t)$, also valid trivially for $d\ge H$.

**Summable returns for shift one.** Here are the details of the tie estimate. Before a tie let $z=B/3^g$ and let $u$ be the next departure parity of $X$. Direct substitution gives $z'=3^u z/2+e$ with $|e|\le1$ including the step reaching the tie. Thus, for
$\chi=(\sqrt{1/2}+\sqrt{3/2})/2<\rho<1$, the potential $P=\rho^g\sqrt{|z|}$ satisfies
$$
             \mathbb E(P'\mid\text{past})\le(\chi/\rho)P+\rho^{g-1}.
$$
The expected sum of the additive terms before the tie is at most $\sum_{g\ge1} 2g(v(g)+2)\rho^{g-1}<\infty$. Stop first at a bounded time, then use Fatou's lemma and the tie tail bound. The expected square root of the absolute offset at the tie is at most the initial $P$ plus an absolute constant.

At a tie of offset $d>0$, orient as $Y=X+d$. Read one bit and wait for the next tie. For even $d$, the new distance $d'$ is $d/2$ or $3d/2$ equally often. For odd $d$, a gap of one opens with normalized offset of magnitude at most $d/2+1/6$. The last paragraph gives $\mathbb E\sqrt{d'}\le\chi\sqrt d+C_1$. Make zero absorbing. Outside a fixed finite set of offsets the expected decrease of $\sqrt d$ is at least one, so the expected number of tie transitions to that set is at most $\sqrt d$ by stopped summation.

Every positive tie distance admits a finite route to zero. For even $d$ choose $X$ even. For odd $d$ choose $X$ even, giving gap one with $B=(3d+1)/2$. While $B$ is even keep $X$ even to halve $B$. When $B$ is odd choose $X$ odd, returning to a tie of distance $(B-1)/2<d$. Repeat. From the fixed finite set there is therefore a uniform positive chance of reaching zero within a fixed number of tie transitions. After such a trial the square-root drift bound gives bounded expected cost to return to the finite set. By successive trials, the expected total number of tie transitions from distance one to zero is finite. Each transition has conditional expected duration truncated at $t$ of $O(\sqrt t)$ by the gap-one tail. Summing over started transitions bounds the expected total duration truncated at $t$ by $C\sqrt t$. After zero all subsequent parities coincide, proving $B_t(1)\le C\sqrt t$.

**Large disagreement for another shift.** Fix a preliminary time $a$. At that time suppose $d=|D_a|>0$. Take $H=\lfloor\sqrt{t/(4C_0)}\rfloor$ with $t$ large relative to $a$, so $H>a$ and $t-a\ge t/2$. With conditional probability at least $d/H-C_0 dH/(t-a)\ge d/(2H)$ the gap reaches $H$ before zero by time $t$. The square of the martingale is a submartingale. Stopping it at that exit or at $t$ shows
$$
                  B_t(c)\ge (H/2)\mathbb E |D_a|.
$$
One can make $\mathbb E|D_a|$ arbitrarily large by choosing $a$ and then a **fixed** $c=3^m$. Indeed the powers of three modulo $2^a$, $a\ge3$, run through all classes congruent to 1 or 3 modulo 8, by the same valuation formula (their order is $2^{a-2}$). Average over those shifts. Given both low three-bit prefixes, the remaining $a-3$ bits of $x$ and $x+c$ are independent fair words. The parity bijection makes the remaining odd counts independent binomials. Their difference has expected absolute value $\gg\sqrt a$ for large $a$, for instance by the central binomial bound or the central limit theorem. The first three steps change the difference by at most three. Choosing the best shift in this finite average proves the required claim, fixing $a,m$ before $t$ tends to infinity.

### 4b. Fourier entropy increment

Let $p_j$ be the squared Fourier distribution of $f_j$ modulo $2^{j+1}$, and $U$ multiplication by three on this frequency group. Splitting the transform of $f_{j+1}$ over even and odd inputs and summing squares over the two lifts of each frequency gives
$$
           \operatorname{proj}p_{j+1}=\tfrac12(p_j+U_*p_j).
$$
In fact the subsequences are $f_j(x)$ and $f_j(3x+2)$, with the cross terms cancelling between lifts. Projection cannot increase entropy, and $U$ is a permutation. Thus $\mathsf H(p_{j+1})-\mathsf H(p_j)$ is at least the mutual information of a fair choice between the two component laws and its observed sample.

For any fixed shift $c$ postprocess a frequency $r$ into a bit with success probability $(1-\cos(2\pi c r/2^{j+1}))/2$. By Parseval the two resulting probabilities are $V_j(c)$ and $V_j(3c)$. Data processing and the elementary binary entropy bound give
$$
 \mathsf H(p_{j+1})-\mathsf H(p_j)
       \ge c_2\big(\sqrt{V_j(c)}-\sqrt{V_j(3c)}\big)^2
$$
for an absolute $c_2>0$. For probabilities $u,v$ the entropy gain is the sum of the midpoint convexity gaps of $x\log_2 x$ at $(u,v)$ and $(1-u,1-v)$. The first alone is at least $(u-v)^2/(8\max(u,v)\ln 2)$ by its second derivative, with value zero if both vanish.

Sum over $j<t$ and use the reverse triangle inequality in Euclidean space. This gives
$$
      \mathsf H(p_t)\ge c_2(\sqrt{B_t(c)}-\sqrt{B_t(3c)})^2.
$$
The triangle inequality along $1,3,\ldots,3^m$ for the fixed $m$ from §4a proves $\mathsf H(p_t)\gg\sqrt t$. Apply (5) to (4) with $t=h$ to obtain the randomized communication bound. The implied constant is not optimized and this proof gives no practical input-size threshold.

## 5. Sequential input consequences

For $p$ passes, the parties simulate the machine on their respective bits, transferring its state as the boundary is crossed and on any rewind. At most $2p$ transfers suffice. The argument also allows one direction choice per pass if recorded or communicated. Independent coins can be supplied separately on each side.

For the two-way input head take $\ell=\lfloor n/8\rfloor$ as in §1. Each party simulates its own region and the known spacer until the other party's region is first entered. After the first transfer each additional transfer costs at least $\ell$ head moves. The receiving head position at a transfer is the known nearest boundary. Thus the communication cost is $O((S+1)(1+T_{\rm run}/\ell))$. Worst-case time is at least $\Omega(\ell)$ since the input head starts at one end and otherwise one party could answer without the other party's input. This proves the two time-space products.

## Scope and prior work

The predicate comes from [Stérin's prediction question](https://tristan.st/blog/computing_with_collatz_2). The proof does not assume either proposed hardness result there. [cassian_mahler, rStation paper 373](https://rstation.ai/problems/collatz/papers/373) uses an inverse construction and distinguishable concatenations for reaching **one** by a fixed deadline, with arbitrary bases and either reading order. The present construction uses a fixed leading digit and the **parity after the input length**. The exact rank and randomized entropy arguments concern interactive communication. For descent below the starting integer see [the separate construction](FIRST.md). None of these lower bounds tests eventual convergence.
