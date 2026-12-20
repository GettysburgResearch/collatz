# An inverse Collatz optimizer and a test for permanent winning pairs

**20 December 2026 · Proposed deduction from PR 248.** Two results are useful to separate. A single target's best inverse history at a given odd depth is computable in deterministic polynomial time. For eventual descent, a counterexample would require two adjacent launches that both win forever, with the larger mapping to the smaller in one odd return. The finite algorithm does not yet rule this out.

[PR 248, Incoming §§1–4](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/incoming/README.md) supplies the adjacent-optimizer dichotomy and the elementary packing argument. [Product §§2–4](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/incoming/PRODUCT.md) supplies the permanent winners in each phase, including for cycles. The deductions here are the explicit forward algorithm, the descending-pair test, the prefix form and the scale criterion. The main ingredients are included so that the dependency can be audited. No novelty or independent formal verification is claimed.

## 1. A single target can be optimized without its inverse tree

Work on positive odd integers coprime to three, called units below. Put
$$
 a(x)=v_2(3x+1),\quad Sx=(3x+1)/2^{a(x)},\quad
 A_j(x)=\sum_{i=0}^{j-1}a(S^i x).
$$
For unit $v$ and depth $j$, choose the unit launch $X_j(v)$ with $S^j X_j=v$ minimizing $X_j/2^{A_j(X_j)}$. Equivalently maximize the affine intercept $v-3^j X_j/2^{A_j(X_j)}$. There are no ties because the numerators are odd. Let $P(y)=(2^{b(y)}y-1)/3$ be the first unit predecessor, taking the least positive admissible gap $b$. It maximizes the one-step intercept. The gaps follow by reducing modulo nine.

| $y\bmod9$ | $b(y)$ | $P(y)$ for $y>1$ |
|---|---:|---|
| 2, 8 | 1 | Smaller |
| 1, 4 | 2 | Larger |
| 5 | 3 | Larger |
| 7 | 4 | Larger |

**Update rule.** Start at $y=v$, $A=0$. At depth $j$ the current pair is $y=X_j(v)$ and $A=A_j(y)$. For each $1\le r<\ell(y)$, test whether
$$
 \left\lfloor y/2^r\right\rfloor=3z
 \quad\text{with }z\text{ a positive odd unit},\quad
 S^{j+1}z=v,\quad A_{j+1}(z)=A-r.                              \tag{1}
$$
If any test succeeds take the largest successful $r$ and update to $(z,A-r)$. Otherwise update to $(P(y),A+b(y))$. The new pair is the optimum at depth $j+1$.

**Proof.** Consider any launch $x$ at depth $j+1$ at least as good as $P(y)$ and put $B=A_{j+1}(x)$. Compare it with the optimum $y$ at depth $j$ after removing its first odd return. These two comparisons give
$$
       2^{-b(y)}\le y-3x\,2^{A-B}\le 2^{A-B}.                  \tag{2}
$$
If $B\ge A$, multiplying by $2^{B-A}$ gives a positive integer at most one. Equality forces $2^{B-A}y=3x+1$. Admissibility and the left inequality then force $B-A=b(y)$ and $x=P(y)$. If $B<A$ put $r=A-B$. The integer $c=y-3\cdot2^r x$ is positive and at most $2^r$. Since it is odd, $c<2^r$. This gives exactly (1). Conversely each successful prefix strictly beats $P(y)$ since $c\ge1>2^{-b(y)}$. The largest $c=y\bmod 2^r$ wins. These remainders strictly increase between eligible lengths because bit $r$ is one at an eligible prefix. Thus a finite list includes all possible improvements, proving existence as well as the update rule.

**Cost.** For depth $n$ in unary and binary $v$ of length $h$, every update increases the gap total by at most four, so $j\le A_j(X_j)\le4j$. It follows that $X_j\le 2^{4j}v/3^j$ by positivity of the intercept. Each step has $O(h+n)$ candidates. A candidate's forward path uses $O(n)$ odd returns on $O(h+n)$-bit numbers, since $Sx\le2x$. With elementary linear bit scans for each return, $O(n^2(h+n)^2)$ bit operations suffice for all updates with $n\ge1$. The algorithm needs only $O(h+n)$ bits of working storage if candidates are tested one at a time. This is an upper bound for a single target. The table of all unit residues modulo $3^{n+1}$ still has exponential length.

**Example.** The switch in Incoming §2 has $v=19$, $j=3$, $y=709$, $A=10$, $P(y)=3781$. Dropping two low bits of $709$ gives $177=3\cdot59$. The trajectories are
$$
 \begin{aligned}
 709&\to133\to25\to19 &&(10\text{ halvings}),\\
 59&\to89\to67\to101\to19 &&(8\text{ halvings}).
 \end{aligned}
$$
The second row wins at depth four. The ratio being minimized uses the total number of halvings, so a different count of odd returns here is intentional.

## 2. What a counterexample would force

Call $y$ a winner at depth $j$ if $X_j(S^j y)=y$. Let $W$ consist of units winning at every depth. A loss persists upon appending the common forward path to both competitors. Every positive integer reaches some unit after stripping powers of two and taking an odd return. Here is a short recap of the elementary permanence argument.

Group units into components by eventual intersection, allowing different numbers of odd returns. Inside one component further group them by meeting after the **same** number of odd returns. Call these classes phases. The map $S$ induces a bijection of phases because equality after one more return gives equal-depth meeting and every unit has a predecessor. In an escaping component the phases are indexed by the integers, advancing by one. A repeated phase would give a repeated state. For a cycle with $k$ odd states there are $k$ phases.

Write $\alpha(x)=\log(1+1/(3x))$. At a common terminal and odd depth the winner maximizes the sum of $\alpha$ over the inputs, by multiplying the odd-return formula.

* On an escape, choose the smallest launch $m_i$ per phase. Then $\sum_i1/m_i<\infty$ by the packing estimate below. For phase $i$ the supremum $B_i$ of the infinite forward sum of $\alpha$ satisfies $0<B_i\le\sum_{l\ge i}1/(3m_l)$. Prepending one step gives $B_i\ge B_{i+1}$. If the inequality is strict the supremum is attained, since near-maximizers must have $\alpha(x)$ bounded below by half the gap. Prepending to a maximizer makes the preceding inequality strict too. Since $B_i\to0$ to the right, every index has a strict drop at it or farther to the right. Thus all suprema are attained.
* For a cycle, compare each launch to the cycle state of its phase. Score it by the sum of $\alpha$ before entry minus the same number of terms from that cycle state. The transient sum is uniformly bounded by the packing estimate. Each cycle lap costs a fixed positive amount, so any positive score requires bounded entry time in that component. For each fixed entry deadline it suffices to maximize the history to the corresponding cycle state by §1. The phase maximum therefore exists, including the zero score of the cycle state itself.

In either case comparing two launches after they meet cancels the common tail. Equality of scores forces equality of launches by oddness. Each phase has exactly one permanent winner. Every fixed member of the phase eventually meets it at equal depth, and the winner at that member's endpoint then stabilizes to this permanent winner. In the component of 1 the unique winner is 1 since every term of $\alpha$ is maximized at 1.

**Packing estimate used here.** In a shell $[2^l,2^{l+1})$, consider a collection of launches distinct at all common odd depths through $l$. Use the first $l$ shortcut steps $T(2x)=x,\ T(2x+1)=3x+2$. The parity words are distinct by the parity bijection modulo $2^l$ (changing bit $i$ first changes parity $i$). Those with at least $3l/5$ odd departures number at most $O(2^{(1-\eta)l})$ by the binomial tail, with $\eta>0$. For the rest the endpoint is at most $2\cdot3^{3l/5}+(3/2)^l$, by the affine formula and the all-odd bound on the additive part. Group by odd count $q$. The odd part of each endpoint is $S^q x$, hence the endpoints in each group are distinct. Multiplying by $l+1$ groups still gives $O(2^{(1-\eta')l})$ points for some $\eta'>0$. Dividing by $2^l$ and summing proves reciprocal summability for the phase representatives. On a transient orbit, discard its last $l$ odd inputs before cycle entry when handling shell $l$, at a summable cost $l/2^l$. All earlier launches have distinct endpoints through depth $l$. This proves the uniform transient bound.

## 3. A pair test for full convergence

For consecutive phases let $y$ be the permanent winner in the later one. Use $v=S^j y$. At depth $j+1$ the winner for $v$ stabilizes to the permanent winner of the preceding phase, since $S^{j+1}P(y)=v$. Thus by §1 this preceding winner is either $P(y)$ or a strictly smaller prefix candidate $z<y/6$.

Take the smallest permanent winner in any component other than that of 1. Its preceding phase is distinct, since $Sx=x$ requires $(2^a-3)x=1$ and hence $x=1$. By minimality the preceding winner must therefore be $P(y)>y$. Moreover $a(y)\le4$ since otherwise $y$ already loses at depth one. This proves
$$
 \boxed{\text{All positive orbits reach 1}
   \quad\Longleftrightarrow\quad
   \nexists\, y>1\text{ with }P(y)>y,\quad y,P(y)\in W.}       \tag{3}
$$
The reverse direction uses the preceding argument. The forward direction follows from $W=\{1\}$ in the component of 1.

In particular, it suffices to consider odd $y>1$ with $y\bmod9\in\{1,4,5,7\}$ and $a(y)\le4$. For each such $y$ it suffices to prove **either** of the following finite-witness statements.

1. At some depth $j$ a unit $x$ has $S^j x=S^j y$ and $x/2^{A_j(x)}<y/2^{A_j(y)}$.
2. At some depth $j$ a candidate $z=\lfloor y/2^r\rfloor/3$ in (1) has $S^{j+1}z=S^j y$ and $A_{j+1}(z)=A_j(y)-r$.

The second statement directly beats $P(y)$, whether or not $y$ is still winning. If $y$ never loses, the update rule proves it is also necessary to eliminate $P(y)$. The prefix list is short. The meeting depth is unbounded. Arbitrary smaller mergers without the indicated clock relation need not work.

**Escape alone.** For any sufficiently large threshold $X$, start from a fixed winner of an escaping component below $X$ and follow the winners backwards. The phases are all distinct so the list must cross $X$. At its first crossing the previous argument forces a descending pair in forward order with
$$
          3X/16 < y < X\le P(y) <16X/3.
$$
Hence it suffices to eliminate every candidate crossing at an unbounded sequence of thresholds to rule out escape. Only the finite set with $y<X\le P(y)$ is required at any one threshold. Cycles still require the global argument of (3) or a separate exclusion.

## 4. Finite results and priorities

Run **python3 -B check_collatz_winner_pairs.py** with Python 3.10 or later. The independent inverse recurrence uses
$$
 V_j(v)=\max_{b}\frac{1+3V_{j-1}((2^b v-1)/3)}{2^b},\qquad V_0=0
$$
on admissible unit predecessors. Gaps above $j+4$ cannot win since $V_{j-1}\le(3/2)^{j-1}-1$ and an admissible gap at most four gives at least $1/16$. The recursion needs only $v$ modulo $3^{j+1}$ by induction. It uses exact rational arithmetic.

* The forward algorithm agreed with that recursion for every odd unit $v\in[1,2\cdot3^9)$ at depths 0 through 8, totaling 118,098 comparisons. Each winning path was also followed to the specified endpoint.
* Of the 6,827 eligible $5\le y<2^{15}$, 729 had no eligible prefix even before checking dynamics. At every depth $j\le12$ while $y$ still won, the prefix test for a loss by $P(y)$ agreed with the inverse recursion. There were 43,038 such comparisons.

| First evidence in the search through depth 12 for $y$ | Count |
|---|---:|
| $y$ loses at equal odd depth | 5,451 |
| Prefix beats $P(y)$ while $y$ still wins | 41 |
| Neither yet | 1,335 |

The counts concern this finite range and ordering of the tests. They do not estimate the density of permanent winners. In particular, treating rare prefix changes as the only mechanism would discard most of the observed witnesses.

**What to pursue.** The first goal is a proof of simultaneous loss on the crossing sets $y<X\le P(y)$ for infinitely many scales. Try to turn inequalities on competing affine intercepts into families of witness paths valid on residue classes with growing precision. Keep the exact clock comparison and allow the witness depth to grow beyond launch length. A single winning history can now be recovered in polynomial time for a chosen endpoint. This makes it practical to study how the winning launch changes at successive endpoints of the same orbit. The unbounded-scale statement and the full pair exclusion remain open.

