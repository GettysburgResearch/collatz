# Almost all initial parities can be preserved at every launch

**Proposed refinement of [SparseMerger](SparseMerger.md), using its notation and lemmas.** One can set the agreement horizon quite close to the binary-length deadline. The additive error must grow correspondingly. The proof only changes the lookahead size, the payload bound, and the scheduling of the bounded test.

## 1. Statement and the elementary cost of agreement

Fix rational $0<\nu<\xi<1$. Write $n=\ell(x)$ and $h(n)=n-\lceil n^\xi\rceil$. There is one fixed $W$ with all the predecessor, initial odd-run, uniform $\mathrm{TC}^0$, P-completeness and halting-completeness conclusions of [SparseMerger](SparseMerger.md). Its first $h(n)$ departure parities on **every** $n$-bit launch agree with those of $T$ for all sufficiently large $n$. The support and additive error satisfy
$$
 \#\{x<2^n:W(x)\ne T(x)\}\le 2^{O(n^\nu)},\qquad
 |W(x)-T(x)|\le 2^{h(n)+O(n^\nu)} .                            \tag{1}
$$
The global relative bound can again be made arbitrarily small, and any prescribed number of low digits can be kept everywhere.

The exponent of the second estimate has a necessary leading term. For any nondecreasing horizon $h$ and any halving rule with $W(x)\ge x$ on large odds, assume that the first $h(n)$ departure parities agree at every sufficiently large launch of length $n$. For such an odd $x$, the departure sequence after its first step agrees with that of $T(x)$ for $h(n)-1$ positions. At $W(x)$ the guarantee also applies, since its length is at least $n$. Hence **ordinary** departure words from $T(x)$ and $W(x)$ agree for those positions. Their initial values must be congruent modulo $2^{h(n)-1}$. In particular each nonzero change has magnitude at least $2^{h(n)-1}$ when $h(n)\ge1$. With the usual odd image $2\bmod3$ that lower bound triples.

There is also a converse. If $h$ increases by at most one per unit, $W(x)\ge x/2$ and $W(x)-T(x)$ is divisible by $2^{h(n)-1}$ whenever $h(n)\ge1$, their first $h(n)$ parities agree by induction. After one step the two states agree to $h(n)-1$ digits, and the new state under $W$ has length at least $n-1$. Repeat, losing at most one digit per step.

## 2. What changes in the coding

Use the constants $k=29,k_C=145,g,G,\gamma,\lambda$ and the merger words of [SparseMerger §1](SparseMerger.md). Take the lookahead at a state of center length $S$ to be
$$
                         L=h(S)+1 .
$$
In (4) of [SparseMerger §2](SparseMerger.md), allocate a fixed sufficiently large multiple of $\lceil S^\nu\rceil$ bits for the description instead of a multiple of $L$. The modulus product is $2^{h(S)+O(S^\nu)}=o(2^S)$. Inward rounding again preserves the center's length, and the additive bound in (1) follows as before. Descriptions use only $O(S^\nu)$ bits, giving the support bound.

In the partner test the next center's length is at least $S-1$ since $g>1/2$ and (3) there has bounded error. Thus the next lookahead is at least $L-1$, which suffices for the match through offset $L+8$. At a terminal edge $R=S+O(1)$, and the power $2^R$ supplies enough zeros since $S-L\to\infty$. A possible start at the length of a partner has marker position within one of $L$. All marker and interior-start arguments go through. For the start and partner, their common $L$ digits give a correction divisible by $2^{L-1}$ at both. The length of either member differs by at most one from $S$. This implies the divisibility required by §1 and proves the agreement statement. Small arguments can be fixed throughout, including all sizes below the cutoffs.

We retain the gradual erasure of [SparseMerger §3](SparseMerger.md) using exponent $\nu$ in its storage function. The challenge is that a near-full prefix would disclose a switch too early if the original bounded schedule were used. The next section arranges a long known part of the word before the answer is revealed.

## 3. The bounded schedule

Let $E=2\cdot3^{17}$ and take the same $a_0$ as in [SparseMerger §4](SparseMerger.md). Choose a sufficiently large integer $p$ divisible by $F_0=2E k_C+1$. Define
$$
 J=\left\lfloor\frac{(p-1)\lambda}{\gamma}\right\rfloor,\qquad
 D=k_Cp+kJ,\qquad A=G^p g^J.
$$
Thus $G\le A<G/g$. The scheduled sequence before the answer consists of $p$ computation words and $J$ copies of the word $w_0$. Its length is $D$ and the value at the end is still larger than the launch by a factor close to $A$.

Use a terminal exponent $R=a_0+E(2v+1)$ and a drain of $p$ words. Set the unrounded launch center and its length to
$$
  Z=\frac{2^R g^{-p}}{A},\qquad
  N=R+kp+k_Cp+kJ-
        \left\lfloor (qp+q_Cp+qJ)\log_2 3 \right\rfloor .       \tag{2}
$$
The bit length formula follows from $Z$ being a power of two divided by a nontrivial power of three. Determine $R$ by the two conditions
$$
       D+200k\le N< D+200k+2Ek_C,\qquad N\equiv k-1\bmod k_C .
                                                                    \tag{3}
$$
For the fixed $p$ there is exactly one such $R$, since $\gcd(2E,k_C)=1$. It is large and positive. Conversely $R$ determines $p$. Indeed $N-R=\gamma p-\log_2 A+\theta$ for $0<\theta<1$, so when $p$ increases by at least $F_0$, the interval for $R$ increases by at least $(k_C-\gamma)F_0-\gamma-1>2Ek_C$. Also $R$ is disjoint from the unbounded exponents by the parity of $(R-a_0)/E$.

### Transition rules and centers

All centers below are rounded down before the inward coding. The fields for the pre-switch phases include $p$, the phase and index, the full tape and the reversible history.

1. In the computation phase, $0\le t<p$, take center $ZG^t$ and type $C$. Start with $n_0\le\lfloor p^\nu\rfloor$. Tick on the first $\lfloor p^\nu\rfloor$ word transitions. For the allowed syntactic states require $r\le\min(t,\lfloor p^\nu\rfloor)$ for the history count $r$. After the ticks keep the tape and history unchanged.
2. Next take $J$ preliminary words of type 0. When $j$ such words remain, $1\le j\le J$, take center $ZG^p g^{J-j}$. Retain the tape and history unchanged. Use the bound $r\le\lfloor p^\nu\rfloor$ here and in the rejecting continuation.
3. The last preliminary word branches on the frozen flag. On YES enter the ordinary drain of [SparseMerger §3](SparseMerger.md) at $j=p$, type 0, carrying the code of the tape and history. Its centers are $2^R g^{-j}$, ending at the terminal power. On NO begin a separate infinite continuation of type $C$ with centers $ZA G^t$ for $t=0,1,\ldots$ and frozen tape fields.

Each successive unrounded center is exactly the preceding one times its source slope, including at switches. The nonterminal lengths in the two preliminary phases and the drain are $\Theta(p)$, and in the rejecting continuation $\Theta(p+t)$. The descriptions therefore fit. The edge map is injective within each source type. In particular, the first drain destination $j=p$ is never reached from inside that drain, and the first rejecting destination $t=0$ is never reached from inside that continuation. The two modes have disjoint labels and terminal exponents. The usual gradual erasure bound works because the code has $O(p^\nu)$ bits.

### Why the required short stream can be formed

At any computation tick the current $t$ is at most $p^\nu$. The center length is $S=N+\lambda t+O(1)$ and the switch is $D-k_C t$ departures away. By (3), $N-D=O(1)$, so
$$
      (D-k_Ct)-L \ \ge\ S^\xi-O(p^\nu)-O(1)\ \longrightarrow\ +\infty .
$$
The parity prefix needed for encoding is completely predetermined up to that point. In every subsequent state the answer flag is already frozen. The future prefix then needs only the known word counts, that flag and the digits of the current tape code. In a drain with $j$ words remaining, $S=R+\gamma j+O(1)$, while the number of known ordinary departures through the terminal zeros is $kj+R$. This is enough even for a prefix of length $L+9$. No future simulation is needed.

### Deadline and complexity

A polynomial $p$ in the input length, rounded up to a multiple of $F_0$ with a large fixed lower bound, supplies enough ticks to finish the circuit-value test. At each computation word the state stays above its starting value after the first step, as in [SparseMerger §4](SparseMerger.md). Every preliminary type-0 word starts at least $(G-o(1))$ times the launch. Even a reduction by $2^{29}$ within one such word, including the vanishing relative error of its initial partner, cannot cause a drop below the launch.

By (3) the number of complete words of the contracting continuation observed after the switch on YES is at least 200 and bounded by an absolute constant less than $p$ for sufficiently large $p$. Since $(G/g)g^{200}<1$, a drop has occurred. On NO no drop ever occurs. At date $N$ the bit is zero on YES and one on NO by the congruence in (3), divisibility $k\mid k_C$ and the two words' bits at position $k-1$.

The integer $J$ can be selected by testing $G^{p-1}g^j\ge1$ over the linear range in parallel. Formula (2) uses the length of an integer power, and (3) uses a fixed congruence. To recover $p$ from $R$ test $p\le R$ in parallel. Reject oversized indices before constructing centers. Reverse transitions are local or invert the same erasure step as before. The uniform arithmetic and logspace encoding arguments of [SparseMerger §8](SparseMerger.md) therefore apply.


## 4. Unbounded schedule and scope

Keep [SparseMerger §§5–7](SparseMerger.md) with $\nu$ replacing $\eta$ in the tick and storage bounds, and retain the same frozen intervals. If $t<a_R/2$ then the distance to the switch in departures is at least $k_C a_R/2$. At these times the length is at most $B+\lambda a_R/2+O(1)$, which is strictly smaller for all sufficiently large parameters since $B=o(a_R)$ and $\lambda<k_C$. Thus the potential switch is visible only inside the frozen interval. A second switch cannot be in the same window because the possible dates grow by factors greater than four. The estimate on terminal zeros in §3 above applies in this mode too. This completes the adjustment of the proof.

The same argument works with $h(n)=\lfloor n^\eta\rfloor$ for fixed rational $\nu<\eta<1$, since the lookahead then fits before all active switches. In that case the modification has size at most $2^{n^\eta+O(n^\nu)}$ while the support below $2^n$ is only $2^{O(n^\nu)}$.

The gap from a full deadline matters. If $h(n)=n$ on every size beyond a threshold, §1 forces any genuine change at a sufficiently large odd input to have size at least $2^{n-1}$. This is incompatible with an everywhere sublinear correction except for finitely many arguments. The examples concern a modified map, with a sublinear number of unprotected final positions. They make no P-hardness claim for ordinary $T$.


## 5. Pilot

Run `python3 -B check_long_prefix.py` alongside `check_sparse_merger.py`. The finite example uses $\xi=9/10$, five opening computation words, 545 preliminary type-0 words and a test at date 16,530. Both 22,648-bit launches preserve the first 14,339 ordinary parities. All 1,444 swaps and both deadline results are checked by integer arithmetic. For practical sizes the fixture uses 300 potential drain words, a small directly checked terminal multiplier instead of the full pure-power congruence schedule, and two supplied answer flags. It checks the coding and timing, without instantiating a general circuit solver or verifying the asymptotic proof.
