# Three fixed formulas, opposite global behavior

**PROPOSED.** A short consequence of the marking argument in [DensitySwitch §2](DensitySwitch.md) is independent of its simulator and of all first-passage estimates. It answers how little pointwise information can distinguish convergence from escape in one restricted class.

Use exactly the alternatives
$$
 x/2\quad(x\ \mathrm{even}),\qquad
 (3x+1)/2\ \text{ or }\ (3x+7)/2\quad(x\ \mathrm{odd}).
$$
The selector may read the entire input. In every assertion below the exceptional set has at most $O(X^{1-h}\log^2(2X))$ members up to $X$, $h=1-H_2(\log_3 2)>0.05$, and the step is computable in time polynomial in bit length. The two odd outputs are always 2 modulo 3. The even rule and $1,2$ cycle are unchanged.

- One such rule takes **every** positive integer to 1.
- Another makes **every integer other than the powers of two** tend to infinity.
- There is a computable family using just these formulas in which all orbits are finite if a specified machine halts. Otherwise every nonpower escapes. The density of finite orbits is therefore a halting bit. In this family the finite orbits need not reach 1.
- In a second family every launch reaches 1 if and only if a specified machine **does not** halt. If it halts there are infinitely many escaping launches.

The additive change is either zero or **positive three**. The two static rules can each be compared with ordinary Collatz using [SparsePassage](SparsePassage.md). That comparison uses an external landing estimate, whereas their opposite behaviors below are elementary. These examples preserve the congruence of odd images, **not** the image as a set, the counts of predecessors, or the lengths of odd runs. Three is the smallest nonzero change consistent with the congruence. With just two affine formulas and agreement off a density-zero set, the formulas must themselves be $x/2$ and $(3x+1)/2$ by infinite agreement on both parities. Integrality then fixes the selector. In this sense the third formula is necessary.

## 1. Marks and the choice to descend

Let $M$ be the odd marks above 1 in DensitySwitch §2 with $L(m)=m$. Explicitly, $x$ is marked if $T(x)$ is a power of two or its first $m=\ell(x)$ ordinary steps never fall below $x$. The counting proof there yields $|M\cap[1,X]|=O(X^{1-h}\log(2X))$. Every ordinary orbit from a nonpower meets $M$ before it can reach a power of two, by the least-element argument. This property has no time bound.

Let $S\subseteq M$ consist of just the no-drop marks. For convergence use the rule $D$ changing only $x\in S$ with $x>7$ and $T(x)$ odd. Use $T(x)+3$ there. This output is even and the next state is $(3x+7)/4<x$. At an $x\in S$ above 7 with $T(x)$ even, immediate halving also gives a smaller state.

**Inheritance before a drop.** If $x$ is not in $S$ and $x>1$, let $j\le\ell(x)$ be its first ordinary drop. For every earlier $y=T^i(x)$ we have $y\ge x$. From $y$ the ordinary path reaches something below $y$ within $j-i\le\ell(x)\le\ell(y)$ steps. Hence none of these $y$ is in $S$. The modified path agrees exactly through this drop. This is why the descending rule never edits a mark based solely on its power-of-two successor.

All $x>7$ therefore drop within $\ell(x)$ under $D$. The paths from 3 and 5 reach 1 via 5 and 8. From 7 one reaches 11, which belongs to $S$ because its first four ordinary successors are 17, 26, 13, 20. Its modified successor is 20, followed by 10, 5. This proves convergence by strong induction. In fact the proof works with any nondecreasing integer horizon at least two beyond 7 if one treats 11 as above, or checks the small boundary separately.

## 2. The choice to escape

On odd $x>1$ let $R(x)$ be the odd one of $T(x)$ and $T(x)+3$. This is always $5\bmod6$ and greater than $3x/2$. Put
$$
                     B=\bigcup_{t\ge0}R^t(M).
$$
Use $R$ on $B$ and $T$ everywhere else. Every nonpower either reaches $B$ on its ordinary path, or else would miss $M$ forever, which is impossible. Once in $B$ the trajectory is strictly increasing and unbounded. Powers of two are unaffected.

The bound for $M$ applies to $B$ by summing at $X(2/3)^t$. Membership in $B$ does not require searching exponentially many inverse histories. From $y\equiv5\bmod6$ the only two candidate parents are
$$
                (2y-1)/3,\qquad (2y-7)/3.
$$
Check for marks among both valid parents. At most one is $5\bmod6$, since they differ by two. Only that one can have an earlier parent. Follow that candidate and repeat, also testing for a mark at date zero. All possible chains have length $O(\log y)$ by growth. A mark test uses polynomial time on integers of $O(\ell(y))$ bits. This proves the promised cost. In particular the sparse selector has no external memory. A fixed finite residue test could not describe its nonempty, zero-density edit set.

## 3. Halting and two quantifier orders

At argument $x$, ask whether the given machine has halted within $\ell(x)$ transitions. Until detected use the escaping rule, and once detected use $D$. This test is local to the argument on every call. For a nonhalting machine every nonpower escapes. For a halting machine there is a finite cutoff above which the map is $D$. An infinite distinct orbit would tend to infinity and eventually follow $D$ forever, contrary to §1. Thus every orbit is finite. The density of finite orbits is exactly zero or one. A return below the cutoff can reactivate the first rule, so this proof does not claim universal convergence for the finite case.

Reversing the assignment, use $D$ until detection and the escaping rule when detected. Nonhalting now gives universal convergence. If the machine halts, choose any sufficiently large mark above the cutoff. It grows forever. There are infinitely many such marks, for instance $(2^{2j}-1)/3$ with $j\ge2$. These two constructions distinguish questions about finiteness and about actually hitting 1.

## 4. Consequence for the ordinary first-drop question

Write $\tau_D(x)$ for the first strict drop under $D$ and $\tau_T(x)$ for the ordinary one, allowing infinity. For $x>7$ the inheritance argument gives the exact dichotomy
$$
 \tau_D(x)=
 \begin{cases}
 \tau_T(x),& \tau_T(x)\le\ell(x),\\
 2,&\tau_T(x)>\ell(x).
 \end{cases}
$$
In the second case $x$ and $T(x)$ must be odd, since an initial halving or an odd step followed by a halving already drops. Thus the support of $D-T$ on $x>7$ is **exactly the NO set** of the ordinary first-descent problem. Each modified trajectory until its first drop is identical to the original one on YES inputs, and the modification acts immediately on NO inputs. There is no new fast test here. Recognizing the exceptional set is precisely the original bounded decision. In particular this construction would be circular as a shallow reduction to the ordinary deadline.

**Replay.** Run [check_three_formulas.py](check_three_formulas.py) alongside check_density_switch.py. It checks the inverse selector against forward generation, both static modes, the ordinary first-drop dichotomy and finite tests of the two cutoff assignments. These examples on ordinary integers are finite checks.

## 5. Universal finiteness is already $\Pi^0_2$-complete here

A stronger index result uses just the same two static rules, with a different length schedule. Let $P$ be an arbitrary program on the nonnegative integers. At stage $r\ge1$ compute the largest $0\le q_r\le r$ for which all inputs $0,\ldots,q_r-1$ have halted within $r$ steps. Set $q_0=0$. This sequence is unbounded exactly when $P$ is total.

Use the descending rule throughout each interval of lengths
$$
                  4^r\le \ell(x)\le 2\cdot 4^r
                  \quad\text{where }q_r>q_{r-1}.
$$
Use the escaping rule elsewhere. The predicate is polynomial-time since $r=O(\log\ell(x))$. The support is a subset of the union already bounded.

If $P$ fails to be total, there are only finitely many descending intervals. All sufficiently large marks escape forever. If $P$ is total, fix a descending interval starting at $m=4^r$ above the initial length and with $m>4$. No step from below it can jump over length $m$, since both rules gain at most one bit on large arguments, and the finitely many small arguments pose no problem. Each time a trajectory reaches length $m$ from below, it must fall below its entry value within $m$ steps under $D$. Throughout those steps the length is at most $2m$. If it reaches a length below $m$ earlier, restart the reasoning on the next entrance. Otherwise the drop has been implemented by $D$ and leaves a strictly smaller integer still of length $m$. Iterate until exiting below, which must happen by strict descent of these successive integers. Thus the trajectory never exits at the upper end. Every launch is bounded and therefore eventually periodic. This argument permits cycles.

This is a computable reduction from totality. Conversely, universal finiteness has the form “for every launch there exist two distinct dates with equal states,” giving the matching upper classification for the index family. No ordinary trajectory is used to decide the totality predicate in a single step.
