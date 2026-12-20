# A doubly logarithmic strip

**PROPOSED.** This strengthens the logarithmic strip in [LOG](LOG.md) and [SHARED](SHARED.md). It keeps their dependencies, in particular the ineffective arithmetic separation in LOG §4. The new step is to compare two finite histories only up to their **first** affine meeting. This permits a local construction of preferred histories and a shorter list of trit obstructions for short delays.

## 1. Result

Use $T(2a)=a$, $T(2a+1)=3a+2$, $Q_j$ the number of odd departures through $j$ steps, $S_j=\lambda Q_j-j$ with $\lambda=\log_2 3$, and $\tau$ first strict descent below the launch. Put $a=\lceil\log_2 n\rceil$, $h=\lceil\log_2 a\rceil$ for large $n$ and $r=\lfloor(1-\delta)n\rfloor$, where $0<\delta<1/4$ is fixed.

On positive $n$-bit inputs $X$, deciding $\tau(X)\le n$ has the following proposed lower bounds **with all these promises simultaneously**.
$$
 \begin{aligned}
 |S_j-S_i|&\le C_\delta h &&(0\le i\le j\le n),\\
 T^i(X)&\ne T^j(Z) &&(0<Z<X,\quad 0\le i\le r,\quad j\ge0).
 \end{aligned}                                                       \tag{1}
$$
Exactly one alternative holds:

* The only date in $[1,n]$ at or below $X$ is a single $t\in(r,r+\delta n/100)$ with $T^t X\in(.96X,.99X)$.
* Every date in $[1,n]$ is strictly above $X$, with $n+h<\tau(X)\le n+\delta n/4$.

Both cases visit below $X/2$ by $n+\delta n/4$. Thus every height through $n$ is between $X/2$ and $(\log n)^{O_\delta(1)}X$. The two bounds are $\Omega_\delta(n)$ classical or quantum bit queries for fixed bounded error and $\mathrm{NC}^1$ hardness by nonuniform $\mathrm{TC}^0$ many-one reductions. As before, each construction can keep $t$ fixed for the whole length and the query proof gives the linear degree bound with a global boundedness requirement. A deterministic logspace algorithm computes the decision on this promise by [the window simulator](../space/RECORDS.md).

The word notation $F_w,R(w),D(w),p=1/\lambda,H=h_2(p)$, eligibility and preference are those of [STRIP](STRIP.md). Define
$$
               G=a^2,\qquad M=a^6,\qquad P=M^3 .
$$
All constants below may depend on the fixed entropy tolerance $\xi>0$. The term “positive word” means strict positivity of all nonempty prefix scores. Natural logarithms are used in exponential probability estimates.

## 2. First affine meeting

Take two binary words $u,v$ of the same length $l$. Write $U,V$ for binary launches in the corresponding residues and suppose they are linked by
$$
                   U=3^g V+c .
$$
Here $g$ is an integer and $c$ a rational with power-of-three denominator. The equation may be imposed over the binary integers using the required low bits. Given $u$, $g$ and $c$ the word $v$ is determined. At date $i$ the two states satisfy
$$
 U_i=3^{m_i}V_i+C_i,\qquad m_i=g+Q_i(u)-Q_i(v),
 \quad C_i=2^{S_i(u)}\big(c+R(u_{:i})-3^g R(v_{:i})\big).        \tag{2}
$$
The constants have odd denominators, since $C_i$ is binary integral. An affine meeting means $m_i=0=C_i$, hence equality for all subsequent dates. At the first such date $l$ we have $g=q(v)-q(u)$ and $c=3^gR(v)-R(u)$. Conversely those two identities at any date give an affine meeting. Every comparison produced by aligning two eligible histories at their common right endpoint yields these identities. If the first affine meeting was earlier, their common final suffix can be dropped without changing $g,c$.

Suppose $u$ is sampled from left to right, with conditional probabilities of a one between $p_*>1/2$ and $p^*<1$, except for a possible initial string of deterministic ones of length $O(h)$. As proved in [STRIP (6)–(7)](STRIP.md), if $N_l$ counts mismatches, $\Delta_l=q(v)-q(u)$, then for constants $\theta,\gamma>0$
$$
                \mathbb E\exp(\theta\Delta_l+\gamma N_l)\le1.     \tag{3}
$$
The lower bound on one probabilities suffices here. A mismatch is determined before the next fresh bit is read.

Here is a useful second estimate. Take $l\le2n$, $|g|\le 2n$, and $D_0\ge a^2$ an integer. Consider trajectories on which there is no affine meeting before $l$, and at every tie $m_i=0$ before $l$, $C_i$ is an integer satisfying $|C_i|<2^{D_0}$. Integrality holds automatically at a tie when the denominator of $c$ divides $3^{\max(0,-g)}$ and both words come from aligned histories with a common eligible endpoint. More generally it suffices that $C_i$ has this bound on its **odd-denominator numerator**. For $l\ge8D_0$, the probability of these conditions together with $N_l<l/(8D_0)$ is
$$
                               \le e^{-c_0 l}                     \tag{4}
$$
for some $c_0>0$ and all sufficiently large $n$.

Indeed split into full blocks of length $D_0$, ignoring the first and the final incomplete block. At least half the full blocks have no mismatch under these conditions. At a tie at the beginning of such a block, identical next $D_0$ parities require $U_i\equiv V_i\pmod{2^{D_0}}$, impossible by the nonzero numerator bound. With $m_i\ne0$, agreement requires
$$
                       (1-3^{-m_i})U_i+3^{-m_i} C_i\equiv0
                                      \pmod{2^{D_0}} .
$$
By repeated squaring, $v_2(3^{|m_i|}-1)\le 2+\log_2(4n)$, since $|m_i|\le4n$. Thus a fixed initial string of at least $D_0-2-\lceil\log_2(4n)\rceil$ parities is prescribed. Conditional on the past this has probability at most $(p^*)^{D_0-2-\lceil\log_2(4n)\rceil}$. We ignored the first block to skip any deterministic ones. Sum over at most $2^{l/D_0}$ subsets of blocks, multiplying these conditional bounds on the selected blocks. This proves (4). The argument also works up to the first **tie**, since in that case no condition at ties is needed.

Together, (3) and (4) bound the probability of a first affine meeting at $l\ge8D_0$ subject to the indicated tie bounds by
$$
                  e^{-c_0 l}+\exp(-\theta g-\gamma l/(8D_0)).      \tag{5}
$$
The same bound holds at a first tie, with no restrictions on offsets. For $l<8D_0$ the first-tie event always has probability at most $e^{-\theta g}$ by (3).

## 3. A path measure with local exclusions

Fix $\eta>0$ small enough that $p_*=p-\eta>1/2$, $p^*=p+\eta<1$, and changing a Bernoulli-$p$ probability to either changes each atom by a factor at most $2^{\xi/4}$. Start as in LOG §2a with $k=\lceil B h\rceil$ ones and $r$ further letters, $L_0=k+r$, and independent Haar trit launch $x$. Use the feedback law of that section on the further letters: probability $p_*$ of a one when their score is nonnegative, $p^*$ otherwise. Call this the reference law. Break the $r$ letters into chunks of lengths from $M$ to $2M$, chosen in advance.

We construct a second law as follows. At each chunk $j$, consider a bad event $B_j$ determined through at most the next chunk.

1. If the score of the letters after the initial ones at entry has absolute value at most $A_0h/2$, declare bad an exit outside this interval or an intermediate score of absolute value greater than $A_0h$.
2. For each date $d\ge k$ whose next bit belongs to this chunk, put $z=w_{:d}$. Declare bad the following possibility for any $1\le l\le M$ fitting after $d$. There is an integer $g$ in $[.4k/\lambda,G]$ and an integer $c$ with
$$
         |c|\le2l3^g,\qquad c\equiv F_z(x)\pmod{3^g}
$$
for which the $l$-letter word $u$ after $d$ and the corresponding word $v$ under $U=3^g V+c$ have $q(v)-q(u)=g$.

Under the reference law given the trit launch and any history through the previous chunk, $\Pr(B_j)\le M^{-6}$ for sufficiently large fixed $A_0,B$. For the first part use the exponential drift from LOG §2a. The exponential moment at time $i$ from entry is at most $\theta_0^i e^{s A_0 h/2}+C$ with $\theta_0<1$ and fixed $s>0$. Sum the outer-bound probabilities for at most $2M$ times and apply the inner bound after at least $M$ steps. For the second part condition at each $d$, so the candidate offsets for fixed $l,g$ number at most $4l+1$. Apply (3) and a union over polynomially many choices in $M$, using $k=\lceil B h\rceil$. Increase $B$ also to ensure that $S_i(w)\ge .4k$ for $i\ge k$ whenever the score bounds hold. The whole word then has scores $O(h)$.

At each chunk sample according to the reference law conditional on avoiding the preceding $B_{j-1}$ and on the reference conditional probability of $B_j$ after the new chunk being at most $M^{-3}$. Omit $B_{j-1}$ at the first step. At the last step $B_j$ is fully decided. The chance of rejection before conditioning is at most $2M^{-3}$ by induction and Markov's inequality. Thus this sampling rule is well-defined and avoids all $B_j$. Three facts will be useful.

* Given $x$ and the past up to the preceding chunk boundary, a reference probability bound for an event spanning $l$ further positions can increase by at most
$$
                       \exp(O(M^{-3}(1+l/M))).                   \tag{6}
$$
Include a partly used chunk at either end. This is the product of the reciprocal acceptance probabilities. A reference estimate uniform in the past at an internal start date can first be averaged from the preceding boundary, then multiplied by (6).
* Given the generated word, trits beyond the first $G$ are independent Haar trits. This holds because every trit test uses only $x\bmod3^G$.
* For projecting good fractions below we may compare to a law under which the **whole word and trit launch are independent**. On all histories retained by the construction, every test starting in chunk 2 or later is independent of $x$ given the word. Indeed $q(z)\ge p d>G$ there by positivity, so $F_z(x)\bmod 3^g$ is independent of the launch. For each fixed retained prefix of two chunks, all later conditional transition probabilities are independent of $x$: in chunk $j\ge3$ only $B_{j-1}$ and $B_j$ are tested, and already the prefix count through chunk 1 exceeds $G$. Take a reference comparison law using the unfiltered feedback process on chunks 1 and 2, followed by those same transition probabilities on prefixes reachable under the filtered law, and unfiltered feedback on unreachable prefixes. Reachability here is for some $x$. This defines a word law independent of $x$ and dominates the filtered joint law up to the factor $(1-2M^{-3})^{-2}$. On retained words its word probabilities are at most
$$
                2^{-Hr+\xi r/4+O(h)+O(n/M^4)}
$$
by comparison to Bernoulli-$p$ and the final score bound.

## 4. Winners join the chosen word early

Let $v$ be the winner at $F_w(x)$. It exists almost surely by absolute continuity at fixed $n$. We show that except with probability $o(1)$, its length lies between $r$ and $L_0+O(h)$, all its scores are $O(h)$, and, after aligning the right ends, it agrees **identically** with $w$ beyond the first $M$ aligned letters. The constants in the bounds below are independent of $n$.

**First restrict very long winners.** If $|v|=L_0+d$ with $d>100G$, use [LOG (2)–(3)](LOG.md), including the spacing by $2^d$ of possible $c$ given the prefix of $v$. Given $w$ the cost of each trit class can be at most $3^G$ times its Haar cost by §3. Hence the loss is bounded by
$$
          O\left(3^G\sum_{d>100G}(L_0+d)^2 2^{-(1-H)d}\right)=o(1),
$$
using $100(1-H)>\log_2 3$. Thus consider only the following two alignments.

* If $|v|=L_0-d$ with $d\ge0$, write $w=zu$ with $|z|=d$. Align $u$ with $v$. Put $g=q(v)-q(u)\ge S(z)/\lambda$ and $c=3^gR(v)-R(u)$. Conditional on $x,z$ there are $O(n)$ possible $c$ for fixed $g$, by [STRIP (5)](STRIP.md). The count is at most $4l+1$ if the first affine meeting occurs by aligned time $l$, since the truncated intercepts satisfy $|c|\le2l3^g$ using positivity and $2^{S(z)}\le3^g$.
* If $|v|=L_0+d$ with $1\le d\le100G$, write $v=zv'$ with $|z|=d$ and put $e=q(v)-q(w)\ge pd$. Conditional on $x$ there are $O(n)$ possible $c_0=3^e R(v)-2^d R(w)$ for fixed $e,d$ by [LOG (2)](LOG.md). This determines $z$ by the binary residue there. Align $w$ with $v'$ using
$$
        g=e-q(z)\ge-d,\qquad c=(c_0-3^{e-q(z)}D(z))/2^d .
$$
Here $U=3^g V'+c$ is exactly the relation of LOG §2b. At a first affine meeting by aligned time $l$, the bound on $|c_0|$ becomes $2(l+d)3^e$ by truncation in (2) of LOG. The congruences in that note continue to hold. In particular $c$ has denominator dividing $3^{\max(0,-g)}$.

**Large positive $g$.** Discard $g>G$ in either alignment. This is legitimate even though $g$ can greatly exceed the strip width of $w$. Before the first tie there is no need to bound offsets. Apply the first-tie estimates after (5) with $D_0=G$, including (6). For $l\ge8G$ the exponential loss $\exp(O(M^{-3}(1+l/M)))$ is absorbed by half the negative exponent in $l/G$. At $l<8G$ use (3) directly. Thus for each specified first-tie date and candidate the loss is $O(\exp(-c_1 G))$ since $l\ge g$ at any tie. There are only polynomially many dates and candidates given the relevant past and $x$. Initial deterministic ones have length $k<G$ for large $n$. The total loss tends to zero.

**Late first affine meeting.** Now $-100G\le g\le G$. At a tie $m_i=0$, formula (2) gives $|C_i|\le 2^{O(G)}$. Indeed the score on the aligned prefix of $w$ is $O(h)$, its normalized intercept is at most $n2^{O(h)}$, and the aligned prefix of $v$ has intercept at most $2n2^{100G}$ by positivity before deleting any initial segment. The same bounds at the end of the words control $c$. At a tie the odd denominators cancel: $C_i$ is a power-of-two denominator fraction by (2) since $Q_i(u)+g=Q_i(v)$ for the aligned words, and is binary integral. Choose $D_0=C_2 G$ for sufficiently large fixed $C_2$. The loss from a first affine meeting at any $l>M$ is at most
$$
            O\big(\exp(O(G)-c_2 l/G)\big)
$$
per candidate by (5)–(6). Here $M/G=a^4$ dominates $G$ and $\log n$. Summing over polynomially many candidates and dates is harmless.

**Early meeting.** For the shorter alignment with $d\ge k$, the first meeting by $M$ would violate the local exclusion in §3, since $g\ge .4k/\lambda$. Thus $|v|>r$ in that alignment. With $d<k$ use (3), the truncated candidate count and the distortion (6) to bound the number of mismatches through the first meeting by $O(h)$ with probability tending to one. In this union the initial dates, $l\le M$, $g\le G$ and candidate counts are all polynomial in $a$.

For the longer alignment, first discard $d>C_3 h$ up to $100G$ and meeting by $M$. Such a meeting forces the spacing and trit conditions of LOG (2)–(3) **at the truncated date**. Take a union over $l\le M$, $d,e$, and the positive prefixes $z$. The probability is at most
$$
                  a^{O(1)}\sum_{d>C_3 h}2^{-(1-H)d}=o(1)
$$
for sufficiently large $C_3$. Indeed $e\le l+d$ at the first meeting by equal remaining tails, and the necessary conditions use only the trit launch and first $l$ letters of $w$. On this initial segment the filtered joint law is bounded by twice the independent reference law by (6). For the remaining $d\le C_3 h$, $g\ge-C_3 h$, (3) bounds the probability of more than $C_4 h$ mismatches through the first meeting by $\exp(\theta C_3 h-\gamma C_4 h)$ per candidate before the bounded distortion. The number of candidate parameters and truncated offsets is polynomial in $a$. Choose $C_4$ large enough.

In both alignments, deleting $O(h)$ letters at the beginning and changing $O(h)$ letters in the alignment can alter partial scores by only $O(h)$. After the first affine meeting no further changes occur. This proves the assertion of §4.

## 5. Excluding late alignments for nearby ordinary partners

We need a second event on $w$ before passing to the winning word. With probability tending to one, the following holds simultaneously for every segment $u$ of $w$ of length $l\ge P$. There is no comparison $U=3^g V+c$ ending in a **first** affine meeting at $l$ with
$$
       |g|\le10M,\qquad |c|\le 2^{100M},\qquad
       3^{\max(0,-g)}c\in\mathbb Z,\qquad
       R(v_{:i})\le 2^{20 M}\quad(0\le i\le l).                  \tag{7}
$$
Here $v$ is the aligned partner word. To see this, at ties (2) gives $|C_i|<2^{200M}$ because the interval scores on $w$ are $O(h)$. The offsets at ties are integral for the same reason as in §4. Use $D_0=200M$ in (5), then (6). The loss is bounded by $\exp(O(M)-c_3 l/M)$ per choice. There are $2^{O(M)}$ choices including all segments and offsets, and $P/M=M^2$ suffices.

**Projection.** Jointly retain §§4–5. The independent comparison law at the end of §3 gives these events, along with the chunk score bounds and reachability of the word, probability bounded below by a positive constant. Here reachability means a word of positive probability under the filtered law for some trit launch. Thus for at least $2^{(H-\xi/2)r}$ initial words $w$ the desired events hold on a positive constant fraction of Haar trit launches. This follows by averaging and the word probability bound of §3.

For each such $w$ there are only $a^{O(1)}$ possible winners in this event. To check this stronger multiplicity bound, use the first affine meeting by $M$, delete the common remaining suffix in each alignment and use $|g|=O(h)$ and $d=O(h)$. In the shorter case $c$ is integral of magnitude $O(M3^{|g|})$. In the longer case $e=g+q(z)=O(h)$ and $c_0$ is integral of magnitude $O((M+d)3^e)$. In either case the offset and alignment determine the other binary word. All these choices together are polynomial in $a$.

One winner $v$ therefore occurs on a fraction $a^{-O(1)}$ or more of the conditional endpoints given $w$. The cylinder measures differ by at most $3^{O(h)}$ since the total counts differ by $O(h)$. Passing to the conditional endpoints of $v$, and then to its Haar trit launches, loses only a power of $a$. Project $v$ to its first $r$ letters $w_*$. A winner remains a winner at all earlier endpoints by common extension. The reverse multiplicity for this projection need only be polynomial in $n$. There are $2^{O(h)}$ suffixes to restore $v$, and at each fixed count and length the overlapping cylinders for $w$ space the $R(w)$ by $3^{-O(h)}$ in $[0,n]$, exactly as in LOG §2c. Fix a common count by pigeonhole.

We have obtained **at least $2^{(H-\xi)r}$ words $w_*$ of one count**, each positive with all scores $O(h)$ and a Haar fraction $a^{-O(1)}$ of launches making it a winner. Moreover every such $w_*$ agrees after its first $3M$ positions with a segment of a word $w$ satisfying the exclusion (7). Its remaining suffix after deleting those $3M$ letters inherits that exclusion on every segment fitting there.

**Ordinary consequence of (7).** Consider any ordinary $n$-bit realization $X$ of $w_*$. A last-entrance partner $W$ as in LOG §3 satisfies $X/2\le W<X$, stays above or equal to $X$ after time zero until reaching $T^r(X)$, and has delay $u$ on arrival. For $0<u\le a^2$ let $l$ be the **first** target date with $T^{l+u}W=T^l X$. Then
$$
                               l< P+3M .                           \tag{8}
$$
Otherwise delete $3M$ letters of $w_*$ and $3M+u$ letters of the partner history. On the remaining aligned segment of length $l-3M\ge P$, let $g$ be the partner count minus the target count. The original count difference is $pu+O(1)$ by (4) of LOG, since all earlier states up to the meeting are above half their own launch. Thus $|g|\le10M$. All normalized intercepts on prefixes of the full partner history are $O(n)$ by the same height condition, so after the deletion the aligned partner prefixes have intercepts at most $O(n)2^{3M+u}\le 2^{20M}$. The aligned target has scores $O(h)$. Exact terminal equality gives $U=3^g V+c$ with $c=3^gR(v)-R(u')$ where $u'$ is the aligned target word and $V$ the aligned partner start. Hence $|c|\le 2^{100M}$ and $3^{\max(0,-g)}c$ is integral since $U,V$ are ordinary integers. An earlier affine meeting would be an earlier actual meeting. This contradicts (7), proving (8).

## 6. Lift to the promise and use the compiler

Take $\xi=10^{-6}\delta$ as in LOG, $b=\lceil A h\rceil$ and $K=\lfloor b/(2\lambda)\rfloor$. Use the projected words from §5. Retain every trit residue modulo $3^K$ satisfying the restricted preference test of STRIP, so the good fraction for each word is at least $a^{-C}$ for some fixed $C$. Use the same body, tail and tuple construction as in LOG §§3–5 with this value of $b$. The fixed initial tail ascent, the constant chunk size and the body scheduling are unchanged. All scores are $O_\delta(h)$ including those at the final $b$ arbitrary steps. On the late branch even $h$ more halvings cannot descend for large enough $A$. The total tuple count is still at least $2^{Hn-4\xi n}$. Given a fixed initial word and tail, at least $2^b a^{-O(1)}$ lifts remain. The short delays $u\le b/3$ are excluded exactly as before by the trit test and the integral gap.

Here are the changes to the upper estimates for the longer delays. For $b/3<u\le a^2$ use (8), and for the other delays use the count from LOG unchanged.

* The residue list in LOG (5) for $b/3<u\le a^2$ has size at most $a^{O(1)}2^{Hu}$. Indeed in the proof of LOG (5), align at the first meeting $l$. Then $|c|=O((l+u)2^u)=a^{O(1)}2^u$ for the integer $c=2^u X-3^e W$, using (8) and the prefix height bounds. The possible first $u$ partner letters have count at least $pu-2$ and hence at most $O(u)2^{Hu}$ choices. The list may be taken uniformly over all instances and all these initial words.
* Dividing by the conditional lift count in LOG §4 costs at most a fixed power of $a$. For $b/3<u\le300 b$ the resulting total loss per delay is $a^{O(1)}2^{-.01b}$. For $300b<u\le\lfloor\delta n/200\rfloor$ the sliding and two-block estimates of LOG §4 apply verbatim: $u\to\infty$ suffices for the determinant gap with fixed chunk size, and the Subspace Theorem saving is proportional to $n$ independently of $u$. The two-block estimate contains no polynomial-in-$n$ loss. Its exponents use the cardinalities of the two fixed chunk products and injectivity, with only a bounded number of wraps. Thus after summing the list, the cost per delay is at most $a^{O(1)}2^{-.009u}$ for $u\le a^2$ and $n^{O(1)}2^{-.009u}$ for $u>a^2$.
* The constants in these polynomial factors are independent of $A$. Taking $A$ sufficiently large, the total loss tends to zero. In particular $2^{-.009 a^2}$ dominates every polynomial factor in $n$. For delays beyond $\lfloor\delta n/200\rfloor$ and the first visit below $X/2$, use precisely LOG §5, still losing an exponentially small fraction in $n$.

The query conclusion follows by averaging as in DIP §5. For the single-query circuit reduction, take $J=N^2+1$ for source length $N$, and use [SHARED](SHARED.md). Two details change. For a bucket count $B'=n^{C+4}$ and good fraction $a^{-C}$, the loss at the endpoints of the reference interval is now at most
$$
                            a^C(2n/B'+2/3^K)=o(1)
$$
by increasing $A$ so $3^K\ge a^{C+4}$. For the short residue lists through delay $a^2$, replace the bound $20n2^u$ there on $|c|$ by $100(P+3M+a^2)2^u$ using (8). All other lists remain the same. The shared residue argument therefore excludes the short-delay lists **for every source input**. As $J>a^2$ for large source length, the same exponentially small union bound over source inputs applies beyond $J$. This proves both claims.

## 7. Scope

The argument bounds a failure probability for the first affine coincidence of *two* eligible words. It uses a separately chosen finite word at each length and transfers its trit preference to a new one before the binary lift. It gives no infinite positive integer with this behavior. Fixed-width excursions and an all-time ancestor test on the target remain outside the proof. As in LOG the nonuniform advice is existential. The upper bound computes the promised decision and does not certify the unrestricted ancestry condition.

**Finite arithmetic replay.** Run `python3 -B critical/check_alignment.py` from the packet root. It enumerates all ordered pairs of positive words through length 12 with intersecting eligibility cylinders and a strict improvement by score or intercept. Of 3,143 improvements, 340 have shorter competitors and 2,709 have longer ones. The first affine join is strictly before the end of the aligned words in 2,406 pairs. A separate replay computes the exact tilted expectation in (3) on all eight-bit inputs under Bernoulli $5/8$ for 85 transformations, using parameters with equality. These checks cover the affine arithmetic, not the asymptotic filtering or transfer.
