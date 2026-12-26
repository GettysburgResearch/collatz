# A halting switch for the density of convergent starts

**PROPOSED.** This note gives a different answer to the question of how much the ordinary stopping estimates can detect. All the proofs here are independent of external first-passage theorems. There is a separate application of [SparsePassage](SparsePassage.md) at the end.

## 1. Results

Let $T$ be the ordinary shortcut. For a program $e$ run on the empty input and a program $P$ taking an integer input, we construct a fixed map $F=F_{e,P}$ on positive ordinary integers. Every orbit reaches 1 or tends to infinity. The map has the following properties.

1. The even rule is exactly halving, and $1\mapsto2\mapsto1$. For every $x$,
   $$
    |F(x)-T(x)|=O(x^{1/16}),\qquad
    \#\{x\le X:F(x)\ne T(x)\}=O(X^{31/32}).
   $$
   The step is computable in polynomial time in binary length. A second construction has a uniform $\mathrm{TC}^0$ step, with the same error in value and $O_A(X/(\log X)^A)$ edited arguments for any chosen fixed positive integer $A$.
2. Write $D_F(X)=X^{-1}\#\{x\le X:\exists t,\ F^t(x)=1\}$. Then
   $$
         D_F(X)=\mathbf1_{\{e\ \mathrm{halts}\}}+O(X^{-1/32}).
   $$
   This holds for **both** constructions, even the one with the weaker support bound. The words of the programs do not affect the implicit constant. No time limit on reaching 1 is imposed.
3. Every positive launch reaches 1 **if and only if** $e$ halts and $P$ halts on every integer input. Thus the density-one question in this parameterized family is halting-complete. Universal convergence in the same family is $\Pi^0_2$-complete. These classifications concern the indices of the displayed family.
4. Fix $P$ universal. Even with $e$ fixed to halt immediately, hitting 1 and orbit finiteness are halting-complete on varying launches. The exceptional divergent set in this version has upper counting bound $O(X^{31/32})$. All four problems coexist, since the two binary-length questions, parity and first descent, are P-complete for **every** choice of the programs.
5. Instead take $e$ immediately halting and $P(i)$ the program that iterates **ordinary** Collatz from $i+1$ until 1. This gives one map with a provable density-one estimate, while its universal convergence is equivalent to the original conjecture. The equivalence uses a simulation on selected inputs. Its step contains only bounded computations and presupposes no answer to the conjecture.

There is no multiplicity or odd-image preservation requirement here. In particular, the construction deliberately enters odd multiples of three through an edited step. The stronger local invariants of [AllFour](AllFour.md) concern a different map. There is no finite-modulus selection claim.

## 2. A small set every trajectory must meet

For $m=\ell(x)$ choose a positive horizon $L(m)\le m$ for $m\ge2$. Among odd $x>1$ mark those satisfying either condition

- $T(x)$ is a power of two,
- $T^j(x)\ge x$ for all $1\le j\le L(m)$.

Starting from a nonpower, an ordinary orbit must meet a mark at a finite date. Entry into the powers of two requires an odd predecessor, which is marked. If entry never occurs, the set of values along the orbit has a least element. It is odd, exceeds 1, and satisfies the second condition. This argument works even for an escaping orbit.

For $L(m)=m$ the second test marks at most $O(2^{(1-h)m})$ points of length $m$, up to a polynomial factor, with $h=1-H_2(\log_3 2)>1/32$. Indeed, if the trajectory stays above $x$ and has $q$ odd departures, multiplication of the odd corrections gives
$$
               1\le T^L(x)/x\le 3^q2^{-L}\exp(L/(3x)).
$$
This forces $q\ge L\log_3 2-O(1)$. Every parity word of length $L$ is a single residue modulo $2^L$, and there are at most $2^{m-L}$ occurrences at length $m$. The binary entropy bound gives the claim. The power-predecessor test adds $O(m)$ possibilities. Summing over lengths proves the required bound for marks.

For the shallow version use $L(m)=\min(m,C\ell(m))$ with an integer $C$ such that $Ch>A+2$. The same count gives $O_A(X/(\log X)^A)$, absorbing the polynomial factor of degree at most one in $L$. The test now has polynomially many candidate parity words. For each candidate test all prefixes in parallel by the affine formula. For example with odd positions $r_1<\dots<r_q$ before step $j$ the candidate numerator is
$$
      3^q x+\sum_{i=1}^q 3^{q-i}2^{r_i},
$$
with denominator $2^j$. Check integrality and the claimed departures, then compare the resulting states to $x$. This uses uniform threshold arithmetic as in [Broadcast §5](Broadcast.md). This variant matters because the long mark test itself calls an ordinary bounded stopping computation.

## 3. Two kinds of sparse states

Let
$$
 a(m)=\lceil m/16\rceil,\quad b(m)=\lfloor a(m)/2\rfloor,\quad
 r(x)=\lfloor x/6\rfloor\bmod 2^{a(m)}.
$$
At length $m$ use

- ordinary program states $G$ given by $x\equiv5\bmod6,\ r(x)=0$,
- auxiliary states given by $x\equiv3\bmod6,\ 0\le r(x)<2^{b(m)}$.

Call $r(x)$ the field on the second set. Field zero denotes a descending state. A positive odd field $2i+1$ denotes the input $i$ for $P$. A positive even field denotes a finite circuit calculation described in §5. The fields are small enough that the number of auxiliary states per length is
$$
  O\big((2^{m-a(m)}+1)2^{b(m)}\big)=O(2^{31m/32}).
$$
The analogous bound for $G$ is smaller. It is essential that no ordinary odd step lands in a multiple of three. Halving also does not create divisibility by three.

For odd $x>1$ put $t=T(x)$ and $s=6\cdot2^{a(m+5)}$. There are two operations.

**Growth.** Move to the least integer at least $t$ congruent to $5$ modulo $s$ for $G$, or $6w+3$ modulo $s$ for a desired auxiliary field $0\le w<2^{b(m)}$. The result is odd, strictly larger than $x$, and differs from $t$ by less than $s$. Its length $m'$ lies between $m$ and $m+5$ since $t+s<2^{m+5}$ for $m\ge2$. The congruence sets the intended field even when the length changes, since $a(m')\le a(m+5)$ and $b(m')\ge b(m)$.

**Release.** For $x<4096$ send $x$ to 2. Otherwise take the least $d\ge t/2$ congruent to 3 modulo $s$ and send $x$ to $2d$. The next step is halving to $d$, a descending state with field zero. Indeed $s=6\cdot2^{\lceil(m+5)/16\rceil}\le x/8$ at $x\ge4096$, and hence $d<3x/4+1/4+x/8<x$. This proves strict decrease every two steps under repeated release and hence eventual arrival at 1. The change from $t$ is less than $2s$ for these large arguments.

## 4. The complete rule

Keep halving and $F(1)=2$. On other odd arguments apply the first applicable case.

1. On auxiliary states with field zero, release. On positive odd fields $2i+1$, release if $P(i)$ has halted within $\lfloor\log_2 m\rfloor$ steps, and otherwise grow with the same field. Use the finite protocol in §5 on positive even fields.
2. On $G$ or a marked argument, release if $e$ has halted within $\lfloor\log_2 m\rfloor$ steps, and otherwise grow into $G$.
3. Use $T$ elsewhere.

For a fixed machine, bounded halting in this test is computable in uniform $\mathrm{TC}^0$. Enumerate polynomially many possible transcripts of logarithmic length, check all states and transitions, compute head positions by prefix sums and check each read against its last earlier write or the input. Allow a stationary halted state. This only tests the stated finite budget, even when the program itself is an ordinary Collatz search. All other operations except the long mark test use uniform threshold arithmetic. The support and magnitude bounds now follow from §§2–3.

Repeated growth forces lengths to infinity. Consequently a simulated halting computation eventually triggers release, however late it halts. For every code $i$ we can effectively choose a launch with field $2i+1$ by taking a sufficiently large length and rounding up from its lower endpoint. This proves the individual halting simulation.

A nonpower launch outside the set
$$
              \mathcal B=\{2^j v:j\ge0,\ v\text{ auxiliary}\}
$$
cannot enter an auxiliary state before a release. After the initial halvings an ordinary odd step gives $2\bmod3$, and growth in $G$ also stays prime to three. Thus a mark or $G$ is reached by §2, and the fate depends exactly on $e$. The set $\mathcal B$ up to $X$ has size $O(X^{31/32})$ by summing over $j$. Powers of two contribute $O(\log X)$. This proves the stated density gap, uniformly in both programs. For example 5 belongs to $G$, so a nonhalting $e$ really does preclude universal convergence. The other possible obstructions are exactly the nonhalting fields of $P$, since the finite protocol always releases.

The index statements now follow from the halting and totality problems for deterministic machines. For the latter, membership can also be read directly from the formula “for all launches there exists a finite hitting time.” For fixed universal $P$, both hitting 1 and repetition are semidecidable and the displayed code launches reduce halting to both.


## 5. Finite circuit protocol and the two deadlines

Write a positive even field uniquely as $w=2(2^S+v)$ with $0\le v<2^S$. Interpret the $S$-bit string for $v$ with the following fixed widths, in order from the most significant end.

- A header $1^K0$ with $K\ge65$ odd, followed by $K$ records. Each record has a two-bit opcode (constant zero, constant one, NOT, AND in that order) and two pointers of width $\ell(K)$, numbered from one. Used pointers must point strictly backwards. Unused pointers are zero.
- A progress word $1^j0^{K-j}$ with $0\le j\le K$ and a vector of $K$ gate values.
- A nonnegative binary countdown with $K+10$ bits.

Malformed syntax triggers release, including any unmatched length. If $j<K$, compute just gate $j+1$ using the stored vector, overwrite that bit, advance the progress word and grow with the updated field. If $j=K$ and the last bit is one, release. If $j=K$ with last bit zero, grow with decremented countdown while positive, releasing when zero. Every stored field fits the available width after growth, and all such trajectories eventually release even if the initial vector is arbitrary. The one-step tests and update have constant threshold depth.

Reduce circuit value by padding to an odd $K\ge65$ with pairs or single copies implemented by AND. Use an all-zero progress word and vector, and the largest countdown. Then
$$
          S=K(6+2\ell(K))+11,\qquad n=128(S+10).
$$
Take the least integer $X\ge2^{n-1}$ congruent to $6w+3$ modulo $6\cdot2^{a(n)}$. It has length $n$ and $b(n)\ge S+2$. The countdown is greater than $n$ since $2^{K+10}-1>128(S+10)$ for $K\ge65$. All steps are implementable by a logspace transducer.

At time $K$ the evaluated answer is present. A zero answer gives strict growth through time $n$ and an odd endpoint. A one answer triggers release. During the first $K$ steps every argument is at most twice its predecessor. Each subsequent pair of steps multiplies the current odd state by a factor from $3/4$ to $9/10$ as long as the state is at least 4096. Even $(3/4)^n X$ exceeds 4096 for these large launches, so all pairs through the deadline stay on the large rule. After $8K$ pairs the state is below the launch because $2(9/10)^8<1$, and $17K<n$. The deadline is an odd number of steps beyond $K$, so the endpoint is even. Thus descent computes the circuit answer and oddness computes its complement. Complement the source circuit for the parity reduction. Bit lengths grow by at most a constant per step, so both problems belong to P.

## 6. Interpretations and checks

The two budget choices make a tradeoff. The long test gives a power saving in the edit count but can itself inspect an ordinary trajectory of length $m$. The short test can be performed by a shallow circuit. **The density error is identical in both**, because it counts possible auxiliary starts rather than marks. All edits can still be large in absolute value, and none of the simulations is an orbit of unmodified $T$.

For the power-saving version, [SparsePassage](SparsePassage.md) further gives, subject to its external input, equality of the full ordinary and modified paths up to the first entry at most $M$, outside a fraction $O(M^{-\beta})$ for any $\beta<1/63$. Indeed $\delta=1/32$ gives $b=1/63$. Thus the agreement can continue to any diverging lower scale even though the two choices of $e$ have opposite density limits. One cannot pass to a fixed threshold by this argument.

Run [check_density_switch.py](check_density_switch.py) with assertions on. It uses explicit finite machines with stipulated halting times or no halting, tests the actual arithmetic selector, validates the entrance claim on small inputs, and follows the full circuit trajectories. It does not simulate a universal machine or certify a complexity-class separation.
