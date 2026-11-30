# How many critical words can meet a specified ordinary orbit?

**PROPOSED written results.** Use the shortcut map on positive integers, with even branch $x/2$ and odd branch $(3x+1)/2$. Fix a length $s$, grade $0<k<s$, and the uniform distribution on the $\binom{s}{k}$ pointed binary parity words of that grade. Each word has a unique ordinary pilot $1\le u<2^s$ by the parity bijection. A positive lift is any positive integer having this word. The next estimates concern actual meetings, at their stated dates. The comparison is with the [full growing determinant distribution](../explorer_d/WHOLE_DETERMINANT_GCD_LAW.md).

## An arbitrary list of target states

Let $Y$ be a finite set of positive integers. The number of words having **some** positive lift that reaches $Y$ by date $s$, including date zero, is at most
\[
 |Y|(s+1)\binom{k+\lfloor(s-k)/2\rfloor}{k}.                         \tag{1}
\]
The same estimate applies to the first $R+1$ points of any specified ordinary forward orbit, with $|Y|\le R+1$. Its starting value and all the target heights may depend arbitrarily on $s,k$.

To prove (1), fix the meeting point $y$ and date $t\le s$. The actual suffix of length $s-t$ is uniquely determined by $y$. Thus the numbers $b,e$ of odd and even prefix departures are fixed, with $b\le k$ and $e\le s-k$. In an inverse prefix, an even inverse move doubles the current state. An odd inverse move leads from $v$ to $(2v-1)/3$ and is possible exactly at $v\equiv2\pmod3$. Before the next inverse odd move, the current state must be a ternary unit, and the run of inverse even moves has length $2m_i+r_i$. Here $r_i\in\{0,1\}$ is forced by the current residue, since $2^{r_i}v\equiv2\pmod3$. Given the successive nonnegative integers $m_1,\ldots,m_b$, reconstruct each gap and odd move in order. The trailing even moves are then fixed by $e$. The $m_i$ have sum at most $\lfloor e/2\rfloor$, so stars and bars bounds the number of valid prefixes by $\binom{b+\lfloor e/2\rfloor}{b}$. This count is nondecreasing in both arguments $b,e$, including $b=0$. Sum over $y,t$. The prefix and suffix determine the whole word, even if a lift larger than the pilot witnesses the meeting.

Write $\alpha=\log 2/\log3$, $h(p)=-p\log_2p-(1-p)\log_2(1-p)$, and
\[
 \eta=h(\alpha)-\frac{1+\alpha}{2}h\!\left(\frac{2\alpha}{1+\alpha}\right)
       =0.32082809\ldots .
\]
On any fixed $B$-critical row $0<s\log2-k\log3\le B\log(s+1)$, Stirling's bounds in (1) give the uniform probability bound
\[
 \Pr[\text{some lift meets }Y\text{ by }s]\le |Y|\,2^{-\eta s+O_B(\log(s+1))}. \tag{2}
\]
Strict positivity of the exponent also follows without decimals, since deleting $\lceil(s-k)/2\rceil$ positions in the binomial upper argument reduces the binomial count by at least the factor $(s/(s-k))^{\lceil(s-k)/2\rceil}$. In particular the bound remains exponentially small for the first $2^{\gamma s}$ points of a specified escaping orbit, for *any* $\gamma<\eta$. It covers the entire finite orbit of any one fixed cycle.

The deadline can be extended by arbitrary mixed steps. Write $\phi=(1+\sqrt5)/2$ and $F_0=0,F_1=1$. At any positive endpoint the number of inverse paths of exact length $L$ is at most $F_{L+2}$. To prove the Fibonacci bound, use induction on $L$, starting with the bounds $1,2$. At a branching residue $y\equiv2\bmod3$, the even child $2y$ has residue one and can only have an even child. The two subtrees therefore contribute at most the bounds for depths $L-2$ and $L-1$. At a nonbranching residue the depth $L-1$ bound suffices. Thus the union of the inverse trees through depth $L$ of $Y$ has $O(|Y|\phi^L)$ vertices. If a lift reaches $Y$ by $s+L$, it reaches that union by $s$. From (2) the new probability bound is
\[
   |Y|\,2^{-\eta s+L\log_2\phi+O_B(\log(s+1))}.
\]
It is exponentially small for fixed $|Y|$ and $L\le\lambda s$ whenever $\lambda<\eta/\log_2\phi=0.462\ldots$. This estimate allows any parities in the extra steps.

For a low interval $[1,M]$, there is also a direct bound $M2^{s-k}$ on this count. Before the meeting, running a true odd edge backward decreases the positive state. Each backward even edge doubles it. Thus any meeting lift is at most $2^{s-k}M$, and each lift determines at most one word. If the target is a fixed cycle with maximum $M$ and the lift has reached it by $s$, its terminal state $y=T^s(u)$ also satisfies $y\le M$. The full affine formula gives $u\le 2^s3^{-k}y$, so on a critical row only $\lfloor M(s+1)^B\rfloor$ such words can occur.

## Which of these meetings have large numerator gcd?

Put $D=2^s-3^k>0$, let $\beta$ be the positive affine numerator, $G=(\beta,D)$, $q=D/G$, and $x=\beta/D>0$. The reduced denominator of the rational cycle of the word is $q$. If $u$ is any positive lift and $y=T^s(u)$, then
\[
 G=(u-y,D),\qquad
 j=(u-y)/G\in\mathbb Z,\qquad
 u=y+jD/q,\qquad x=y-j3^k/q.                                         \tag{3}
\]
Indeed $\beta=2^s y-3^k u$, and $2^s\equiv3^k\bmod D$ is a unit. If $j=0$, the lift already returns to itself and $x=u=y,\ q=1$. If $j>0$, positivity of $x$ forces $qy>3^k$. If $j<0$, positivity of $u$ forces $qy>D$. In particular
\[
   qy>\min(D,3^k) \qquad\text{unless the lift returns at date }s.        \tag{4}
\]
Thus, for a lift already absorbed into a fixed cycle of maximum $M$, the additional condition $qM\le\min(D,3^k)$ forces a literal period-$s$ return (the least period can divide $s$). Entering the cycle earlier from another state contributes no second such witness.

For completeness, let $m=\min_{0\le i\le s}T^i(u)$. At each even departure $T(v)+1\le v+1$, and at each odd departure $T(v)+1=3(v+1)/2$. Thus $y+1\le(3/2)^k(m+1)$. For every nonreturning lift, (4) gives
\[
  q(m+1)>2^k\min\{1,\exp(s\log2-k\log3)-1\}.                          \tag{5}
\]
The common denominator survives rotation, since it is coprime to six and either branch preserves it. In particular (5) applies to every lift of every rotation when $q>1$. The exact inequality costs no Diophantine lower bound on the positive logarithmic gap.

## Every word has a positive lift with any prescribed eventual fate

Conversely, fix a positive target $a$ prime to three. Every positive-grade word has arbitrarily large positive lifts reaching $a$. This is the dyadic progression case of classical back tracing. Monks, Monks, Monks and Monks prove a more general progression theorem, where their back-tracing length counts odd moves. [Theorem 4.1 and the preceding feasible-vector discussion](https://www.mathematicalgemstones.com/maria/papers/mmmm.pdf)

For the explicit dyadic construction, use the word's pilot $u$ and $y=T^s(u)$. Its last odd step leaves a ternary unit, and subsequent halvings preserve that property. The endpoints of the positive lifts $u+2^s n$ are exactly $y+3^k n$ for integers $n\ge0$. Since two generates the units modulo $3^k$, choose arbitrarily large $h$ with $2^h a\equiv y\pmod{3^k}$. Then
\[
   u+2^s(2^h a-y)/3^k \ \longmapsto\ 2^h a \ \longmapsto\ a
\]
uses the original word and then $h$ halving steps. Every ordinary component contains a ternary unit, since any first odd departure leaves one. Thus each component realizes **every** word by eventually merging positive lifts. Choosing one lift per word supplies exactly the full uniform word law, including its entire denominator distribution, inside the basin of any prescribed ternary-unit target. These are deliberately selected lifts at generally very different heights.

There is a quantitative distinction even within this elementary construction. Among critical words, the proportion admitting such a completion with $h\le 2^{\gamma s}$ is at most $2^{-(\eta-\gamma)s+O_B(\log(s+1))}$ for any fixed $0<\gamma<\eta$. Indeed, take the meeting date $t=s$ and $Y=\{2^j a:0\le j\le 2^{\gamma s}\}$ in (1). Conversely the displayed congruence always has a solution within one period $2\cdot3^{k-1}$ above $\max(0,\lceil\log_2(y/a)\rceil)$. The lower estimate concerns this all-even tail construction and does not exclude a shorter mixed-parity route to the same target.

## What a positive predecessor density would still have to provide

The full determinant law has an absolute error on the scale $\exp(-c_Bs^{1/3})$. For each fixed cycle or escape path, (2) places the relative size of the *entire* class of witnessed meetings described there exponentially below that error. The restriction is independent of the gcd, the heights of the targets, and whether the fixed component is standard. It applies even if the pilot may be replaced by any positive lift. A theorem giving unbounded-time positive predecessor density at a fixed target has a different time and sampling law. To deduce an exceptional gcd mass from a merely eventual merger would require an arithmetic implication for the earlier critical word despite its unbounded remaining time to the merger. No such implication is proved here. A single actual primitive integer cycle is still compatible with the population estimate, and an escape has no finite return word of its own.

Four roots for the inverse branches, parity of a doubling gap, Fibonacci bound on the inverse path recurrence, and signed endpoint inequality were compiled locally with Lean 4.36.0. Their [source](PositivePredecessors.lean) imports Std and their [axiom report](../../../reports/astra-closure-20261130/explorer_b/critical_predecessor_checks.txt) records the dependencies. The [finite replay](check_critical_predecessors.py) exhausts short parity rows, selected positive endpoints, and multiple positive lifts. It exercises the inverse gap encoding and checks the arithmetic identities independently. Equations (1)–(5) are written proofs.
