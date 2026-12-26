# Computation on a sparse perturbation of the ordinary shortcut

**Proposed theorem and proof, 26 December 2026.** We combine the idea of storing a tape in one integer with two equal-cost paths that merge under the shortcut $T(2z)=z,\ T(2z+1)=3z+2$. The construction is independent of the claimed 2,048-deletion constant in deckard’s post. The conclusions below concern a modified rule. They do not settle ordinary Collatz convergence or P-hardness for ordinary Collatz.

## What survives the modification

Fix any rational $0<\eta<1$, any $\varepsilon>0$ and any positive integer $K$. Write $\ell(x)$ for the binary length, with $\ell(0)=0$. There exists a single total $W=T\circ\pi$ on the positive integers with the following properties.

* **Predecessors.** The permutation $\pi$ exchanges disjoint pairs of odd numbers and fixes everything else. Even inputs are halved exactly. Every target has its usual even predecessor and exactly one odd predecessor if it is $2\bmod3$, zero odd predecessors otherwise. Initial runs of odd departures have exactly their ordinary lengths.
* **Size and support.** For every positive $x$,
  $$
       |W(x)-T(x)|\le\min\{\varepsilon x,\ 2^{O(\ell(x)^\eta)}\},\qquad
       \#\{x<2^n:W(x)\ne T(x)\}\le 2^{O(n^\eta)} .
  $$
  In particular both bounds in terms of magnitude can be smaller than every positive power, simultaneously.
* **Low digits.** $W(x)\equiv T(x)\pmod{3\cdot 2^K}$ everywhere. On **every** $n$-bit launch for sufficiently large $n$ the first $\lfloor n^\eta\rfloor$ departure parities agree with $T$.
* **One-step cost.** Both $W$ and its odd inverse branch on its domain have uniform $\mathrm{TC}^0$ circuits on binary inputs. The selector examines an unbounded number of digits.
* **Bounded questions.** Both of the following languages, with $n=\ell(X)$ determined by the input, are P-complete under deterministic logspace many-one reductions.
  $$
       W^n(X)\ \text{is odd},\qquad
       (\exists j,\ 1\le j\le n)\ W^j(X)<X.
  $$
* **Unbounded questions.** Reaching $1$ and having a finite forward orbit are both halting-complete under computable many-one reductions. On the encoded inputs the alternative to halting is divergence to infinity.

**A second version** retains the two unbounded conclusions with only $\operatorname{poly}(n)$ exceptional inputs below $2^n$ and $\operatorname{poly}(n)$ additive error at $n$ bits. It has a shorter guaranteed parity horizon and makes no bounded P-hardness claim. See §10.

The comparison is with [PR 248, Machine](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logic/MACHINE.md). That proposal demands all-depth parity coding and uses an isometry. We trade that condition for sparse changes, uniformly small errors, and undecidability. [PR 248, Rigidity](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logic/RIGIDITY.md) explains why both conditions cannot coexist in a nontrivial example. We give the short argument again in §10.

## 1. A pair of ordinary mergers

A departure word $w$ of length $k$ with $q$ ones determines one residue $u$ modulo $2^k$. With $0\le u<2^k$,
$$
          T^k(u+2^k z)=c+3^q z,\qquad c=T^k(u).               \tag{1}
$$
Each newly exposed launch digit flips the next parity, since the multiplier on that digit is odd. For all our words the first bit is one. These two ten-step examples, in time order, have six ones each.

| $u$ | Word | $c$ |
|---:|---|---:|
| 595 | 1100111100 | 425 |
| 593 | 1010011101 | 425 |

Append $0\,1^{12}0^6$ to each to get words $w_0,w_1$. The high lift needed for either suffix is identical by (1). The resulting representatives are $88\,569\,427$ and $88\,569\,425$ with common endpoint $c=63\,914\,084$. These two **drain words** contract with equal slopes.

For a **computation word** use $w_C=1^{115}00\,w_0[1:]$, omitting the first letter of $w_0$ after the two zeros. Here are our fixed constants.

| Words | Length | Odd count | Slope |
|---|---:|---:|---:|
| $w_0,w_1$ | $k=29$ | $q=18$ | $g=3^{18}/2^{29}\approx0.721627$ |
| $w_C$ | $k_C=145$ | $q_C=132$ | $G=3^{132}/2^{145}>2^{64}$ |

Write $\gamma=-\log_2 g>0,\ \lambda=\log_2 G>0$, and $\Delta=q_C k-q k_C=1218$. For $i=0,1,C$ use $k_i,q_i,g_i,u_i,c_i$ for the corresponding word parameters. We have
$$
                         c_C\equiv c\pmod{3^q}.               \tag{2}
$$
Indeed the first odd step in $w_0$ gives $2$ modulo $3$. So do the first 115 odd steps followed by two halvings in $w_C$. The remaining common word has $q-1$ odd steps and multiplies the difference by $3^{q-1}/2^{k-1}$.

Two finite facts will matter for uninterrupted iteration.

1. In any concatenation of these words, possibly ending in an infinite string of zeros, no word starts at an interior position of another. An opening run of 115 ones followed by a zero is possible only at a computation start. A drain needs an exact run of 12 ones starting at position 11 counted from zero. Such runs occur only in the common tails. In the computation word a proposed drain start at the corresponding offset would be at position 116, a zero.
2. The string $F=110100$ occurs nowhere in such a concatenation. This is a check of the length-six windows of the three words followed by each possible next word or six zeros. No proper nonempty prefix of $F$ is a suffix of $F$.

These facts can be checked by direct enumeration. The two contracting words allow an injective update within each source type. A bit erased from storage selects the next word, so the destination still determines the old stored value when the source type is known. Distinct source types may share a destination because of (2).

## 2. How to realize an abstract list of transitions

We first give a coding lemma, with the abstract states and transition rules supplied in §§3–7. Every state $\sigma$ has type $0,1$ or $C$ and a positive integer center $A_\sigma$ of length $S=\ell(A_\sigma)$. Its successor is either another state or a terminal power of two, allowed only after a drain word. For a terminal center use the power itself. Assume the following.

1. The successor function is injective within each source type. Different types may merge. Every terminal power $2^R$ is $c\bmod3^q$.
2. Along each edge to a center $A'$,
   $$
                        A'=g_i A_\sigma+O(1).                \tag{3}
   $$
   In particular successive lengths differ by at most a fixed constant.
3. A unique binary description of $\sigma$ fits in $O(S^\eta)$ bits. Starting sizes may be restricted so every center has sufficiently large length. The upcoming departure stream is formed by concatenating the types' words, with zeros after a terminal. We will only use a short prefix around each state. We ensure that when a terminal is in this prefix, the designated zeros fit before the actual power reaches 1.

### Encoding a state

Set $L=2\lfloor S^\eta\rfloor$. Use the first $L$ bits of the upcoming departure stream followed by the forbidden string $F$ as a prescribed ordinary parity word. Let $a$ be its unique launch residue modulo $2^{L+6}$. Put the binary description of $\sigma$, with self-delimiting syntax and zero padding to a fixed $hL$ bits, directly above that residue. Thus for encoded start $x$ and description integer $b_\sigma$ require
$$
\begin{split}
   x&\equiv a+2^{L+6}b_\sigma\pmod{2^{L+6+hL}},\\
   x&\equiv c_C\pmod{3^{q_C}} .
\end{split}                                                  \tag{4}
$$
Choose $h$ sufficiently large once for the whole machine. Take the first such representative at or above $A_\sigma$ if the center is in the lower half of its binary length interval, and the last at or below it otherwise. The modulus product is $2^{O(S^\eta)}=o(2^S)$, so $x$ has length exactly $S$ and differs from its center by $2^{O(S^\eta)}$ at most. The bit length determines the field locations. The description determines the state, so the encoding is injective.

### Swapping the ordinary preimages

Let $Y$ be the successor's encoding or the terminal power itself. For the start $x$ of type $i$ put
$$
                 x^*=u_i+2^{k_i}(Y-c_i)/3^{q_i}.              \tag{5}
$$
This is integral by (2) and (4). By (3), $x^*=A_\sigma+O(2^{O(S^\eta)})$. In particular $x^*$ is positive and of length within one of $S$ when all starting lengths are sufficiently large. The $x^*$ are distinct within each type by injectivity of the successor, and across types by the different initial parity words.

**Partners never coincide with starts.** The ordinary parity stream of $x^*$ begins with its own complete word and the true initial stream segment of $Y$. Its match to the designated stream lasts for at least $L+9$ bits. Indeed $L$ changes by at most two across an edge at sufficiently large $S$, and each word has at least 29 letters. At a terminal, the leading zeros in the parity stream of $2^R$ suffice since $R=S+O(1)$ there. A start of the length of $x^*$ would require $F$ at an offset differing from $L$ by at most two. That occurrence would lie wholly within the true stream, which excludes $F$. This proves disjointness. The ordinary launch residues of $x$ and $x^*$ agree modulo $2^L$ by their common first $L$ departures.

Exchange each $x,x^*$ and fix all remaining numbers. This defines $\pi$. At a start the first step of $W=T\circ\pi$ is $T(x^*)$. The subsequent steps within this word are ordinary. Otherwise an interior state would be a start or partner, whose ordinary stream begins with one of the three special words. This contradicts the no-interior-start check, using $L>2k_C$ on all states. We have proved the actual orbit identity
$$
                             W^{k_i}(x)=Y.                    \tag{6}
$$

### Consequences for arbitrary launches

The encoded states of bit length at most $n+1$ number at most $2^{O(n^\eta)}$ by the description bound. This covers their partners below $2^n$ too. The displacement at both members of each pair is $2^{O(S^\eta)}$. By increasing the minimum sizes it is less than $\min(1/8,\varepsilon/4)$ times either member. Thus the stated relative and additive errors follow from $|W-T|=(3/2)|\pi(x)-x|$ on the odd branch. All swapped inputs are odd. Their initial runs end within their prescribed words and have matching lengths. Because $v_2(T(x)+1)=v_2(x+1)-1$ on odds, the initial odd-run claim follows for $W$. The predecessor assertion follows from the involution.

The common low $L$ digits give $W(x)\equiv T(x)\bmod 3\cdot2^{L-1}$ at each pair, with $L$ taken from the start. Increasing minimum sizes gives the desired fixed precision everywhere. Also $W$ halves at worst, so for the first $m=\lfloor n^\eta\rfloor$ steps from any $n$-bit launch every state has length at least $n-m$. Consequently each correction through those steps vanishes modulo $2^m$ for large $n$, since $2\lfloor(n-m-1)^\eta\rfloor-1\ge m$. Two congruent inputs to $T$ lose at most one digit of agreement per step. Induction gives equality of the first $m$ departure parities.

## 3. The abstract tape and its gradual erasure

Fix a universal deterministic single-tape Turing machine, with a second input mode for a fixed polynomial-time circuit-value test. In the second mode arrange that YES leads to the halting state and NO loops forever. Extend the halting state by a stationary transition for purposes of bookkeeping.

A computation state has a mode and schedule parameter, a nonnegative word index $t$, an initial tape size $n_0\ge1$, a tape with head and control, and a history. After $r$ simulated transitions the tape has length $n_0+2r$, with blank cells outside. The history has $r$ records. On a **tick** add a blank at each end, perform one ordinary machine transition, and append the old control and scanned symbol to the history. Even the stationary halting transition records this information. This operation is injective and locally reversible on its image. From the recorded transition one knows the head movement, the old control and the replaced symbol. Check by forward replay when in doubt. A nontick merely preserves these fields. The clock determines which operation is performed, independently of the data. The time index always advances by one on a continuation.

Use only $0\le r\le \lfloor t^\eta\rfloor$. A tick is allowed only if $\lfloor(t+1)^\eta\rfloor>\lfloor t^\eta\rfloor$. The bound remains true after any continuation. Syntactically valid tapes and histories are sufficient. There is no requirement to verify that an earlier input led to this tape.

At a scheduled time $t+1=a$ the transition from time $t$ goes to the drain if the current control is halting. Otherwise it continues. There are no ticks for $a/2\le t<a$ before any such switch date. Thus a switch word takes the frozen tape into the drain with no new tick. The first drain state records the whole tape, history and their length data in an injective positive integer $u$, in a fixed self-delimiting code. The schedule and switch time will be recoverable separately.

### Drain states

A drain is indexed by a terminal exponent $R$ and has a prescribed number $s_R$ of words. Its state is $(R,j,u,i)$, with $1\le j\le s_R$ words left, type $i\in\{0,1\}$, and
$$
              \ell(u)\le f(j)=\lfloor\min(j-1,H j^\eta)\rfloor .
$$
Here $H$ is a large fixed integer. The switch enters at $j=s_R,i=0$. If $j>1$, the successor is
$$
                (R,j-1,\lfloor u/2\rfloor,u\bmod2).
$$
This map is injective within each source type. The function $f$ increases by at most one per unit. On the part where $H x^\eta\le x-1$ its derivative is at most $\eta$, and the other part has derivative one. The storage bound is therefore preserved. When $j=1$ only $u=0$ is allowed. Go to the power $2^R$. The use of two ordinary merger words permits exactly this one-bit deletion.

### Recovering codes and the short parity prediction

Both schedules below have a tape-size bound $n_0=O(a^\eta)$ at a switch and $s_R\asymp a$. Thus $H$ can be chosen to accommodate every allowed input tape and history at entry, since $r=O(a^\eta)$. Different switches have different $R$ and these exponents determine the source schedule. Within type $C$, switches are injective by the stored code. Continuing steps are injective by the reversible tape rule. A continuing destination has type $C$, unlike a switch destination.

The scheduled times of any one computation are either a singleton or increase by factors greater than four. We will have $S=O(a)$ whenever a switch at time $a$ lies within $L+10$ future departures of a computation state. Hence $L+10=o(a)$ there. Such a state is already inside the frozen interval. The short stream used in (4) is consequently easy to form. Until a possible switch it consists of repetitions of $w_C$. If that switch is in range, the current halting flag and the current stored tape determine whether it fires and, if so, all subsequent drain types in range. In a drain these types are just digits of $u$ after the current type. If a terminal is reached, append zeros. If the end is in range, the number of remaining drain words is $O(L)$ and the lengths below give $S=R+O(L+1)$, so there are more than enough actual zeros. No long computation is performed to predict this stream.

## 4. A schedule for bounded questions

We start with the simpler mode, which by itself gives the two P-completeness claims. Since $c$ is coprime to 3, choose $1\le a_0\le E=2\cdot3^{17}$ with $2^{a_0}\equiv c\bmod 3^{18}$. Such a choice exists since $v_3(4^{3^m}-1)=m+1$ by induction on cubing, so 2 has full order $E$.

Let $P$ be a sufficiently large integer and $0\le z<k_C$. Use the single possible switch date $a=P$ and put
$$
         R=a_0+E(2 k_C P+2z+1),\qquad s_R=bP ,
$$
where $b$ is a large fixed positive integer chosen below. The exponent recovers $P,z$. Require $n_0\le\lfloor P^\eta\rfloor$. At times $t<P/2$ tick whenever the floor increases as in §3. At and after $P/2$ perform no more ticks, including after a missed switch. Allow all nonnegative $t$ in this mode.

For computation and drain respectively take centers equal to the integer parts of
$$
      2^R g^{-bP}G^{t-P},\qquad 2^R g^{-j}.                   \tag{7}
$$
Thus (3) holds with bounded rounding error even at the switch or terminal. Put $D_0=2 k_C E$, $D_1=D_0+b\gamma-\lambda$. Choose $b$ so that $b\gamma>\lambda$ and
$$
      k_C+k(\lambda/\gamma+2)<D_1<k_C+kb .                    \tag{8}
$$
This is possible since $0<\gamma<k$. The computation center length satisfies $S=D_1P+\lambda t+O(1)$, and in a drain $S=R+\gamma j+O(1)$. In particular $t,P$ or $j,R$ are $O(S)$ and the entire description length is $O(S^\eta)$. This also gives the frozen-window size required by §3. Set the lower bound on $P$ high enough for §2.

### Placing the deadline

For an input to circuit value, initialize at $t=0,r=0$ with the circuit-mode tape. Take $P$ a sufficiently large fixed polynomial in the input length so the ticks before $P/2$ cover the solver's polynomial time bound and the tape-size condition holds. The binary length $N$ of this launch is exactly
$$
       R+(kb+k_C)P-\lfloor(qb+q_C)P\log_2 3\rfloor,             \tag{9}
$$
since the center in (7) is a power of two divided by a power of three and the coding preserves the center's length. The floor in (9) is the bit length of an integer power of three minus one. Vary $z$ to get $N\equiv k-1\bmod k_C$. This always works because $\gcd(2E,145)=1$. The integer arithmetic and the launch code have logspace implementations as discussed in §8. Constants can be very large. For instance $E=258{,}280{,}326$ before choosing $b$ or the minimum $P$.

On NO there are only computation words. At time $N$ the observed parity is one, since $k-1=28$ is within the initial run of 115 ones. Every step in a computation word after its start remains above the starting value. During the initial run use $x^*\ge(7/8)x$ and $(3/2)(7/8)>1$. In the remaining 30 steps the value can fall by a factor of at most $2^{30}$, much smaller than the gain from 115 odd steps. There is no descent.

On YES a drain begins at date $k_C P$. Put $v=\lfloor(N-k_C P)/k\rfloor$. Since $N=D_1P+O(1)$, (8) gives
$$
                     (\lambda/\gamma+1)P < v < bP .
$$
The ratio of the center at this drain boundary after $v$ words to the launch center is $(1+o(1))G^P g^v\le(1+o(1))2^{-\gamma P}$. The encoding changes each center by a vanishing relative error. Therefore a strict descent has occurred. As $k\mid k_C$, (9) observes the last bit of a drain word, which is zero.

This proves deterministic logspace many-one hardness for descent from circuit value and for parity from its complement, also P-complete. Both questions are in P by the one-step algorithm below and bounded bit growth per step.

## 5. Why unbounded time calls for another schedule

To drain after an unknown halting time we would like infinitely many chances to start a contraction ending at a power of two. In the second mode our computation center will be approximately $2^B G^t$. We need switch times $a$ and drain lengths $s$ for which
$$
                 2^B G^a g^s=2^R+O(1).                       \tag{10}
$$
The output bit length just before the terminal step is only about $R$. Consequently the numbers defining this schedule must be available there with short descriptions, even though the word counts can be exponential in $R$. Here is an elementary way to obtain the necessary powers, using the prime number theorem to bound a common denominator.

### An explicit pair of nearly equal powers

For each sufficiently large positive $R$ we produce positive multiples $Q_R,H_R$ of $\Delta$ such that
$$
  2^{64R}\le Q_R,H_R\le 2^{1280R},\qquad
  |Q_R\log 3-H_R\log 2|\le 2^{-5R},                           \tag{11}
$$
where $\log$ is natural in this subsection. Only arithmetic on integers with polynomially many bits in $R$ is needed.

Put $n=128R,\ m=3n/2$ and $D=3^{n/2}\operatorname{lcm}(1,\ldots,m)$. Write
$$
            ((x-2)(x-3)(x-4))^n=\sum_{j=0}^{3n} a_j x^j .
$$
On each interval $[u,v]=[2,3],[3,4]$ we have
$$
  D\int_u^v\frac{((x-2)(x-3)(x-4))^n}{x^{m+1}}\,dx
                 = A\log(v/u)-B_{uv},
  \quad A=D a_m,\quad B_{uv}\in\mathbb Z .                    \tag{12}
$$
Indeed for $j\ne m$ the antiderivative uses $x^{j-m}/(j-m)$. The least common multiple clears the latter denominator. For $j<m$ each term of $a_j$ includes powers of two with valuation at least $3n-2j=2(m-j)$ from the factors at 2 and 4. At 3 the valuation is at least $n-j$ when $j\le n$, and multiplication by $3^{n/2}$ suffices at every $j<m$. This clears all endpoint powers. Since $m$ is even the coefficient $a_m$ is positive with no sign cancellation.

For $2\le x\le4$,
$$
              \frac{|(x-2)(x-3)(x-4)|}{x^{3/2}}\le 3/25 .
$$
On $[2,9/4]$ the numerator increases to $21/64$ and the denominator is at least $2^{3/2}$. On $[9/4,4]$ the numerator is at most $2/(3\sqrt3)$ and the denominator at least $(9/4)^{3/2}$. By the [prime number theorem in its Chebyshev-function form](https://math.berkeley.edu/~ltomczak/notes/Mich2022/AnaNT_Notes.pdf#page=28), $\log\operatorname{lcm}(1,\ldots,m)=m+o(m)$. Thus each left side of (12) has absolute value at most
$$
         \left((3/25)\sqrt3\,e^{3/2}+o(1)\right)^n ,
$$
whose constant base is less than $0.932$. Define
$$
          Q_R=\Delta(B_{23}+B_{34}),\qquad
          H_R=\Delta(2B_{23}+B_{34}).
$$
These approximate $\Delta A\log2$ and $\Delta A\log3$ with exponentially small absolute errors. The main terms cancel in (11), giving the stated accuracy for large $R$. Since $3^{n/2}\le A\le D\,60^n$, the size bounds follow too.

## 6. The unbounded schedule

Write $\Lambda=E\Delta$. For a sufficiently large integer parameter $l$ use
$$
 B=a_0+\Lambda l,\qquad
 R=a_0+\Lambda\,64^v,\quad v=2^l(2z+1),\quad z=0,1,\ldots .
$$
Each $R$ determines $l$ and $z$. No $R$ collides with §4 since $(R-a_0)/E$ is even here and odd there. In both modes $2^R\equiv c\bmod 3^q$.

For each of these choices solve
$$
  q_C a_R+q s_R=Q_R,\qquad
  k_C a_R+k s_R=H_R+B-R .                                   \tag{13}
$$
The determinant is $\Delta$ and both right sides are multiples of $\Delta$, so this gives integers. From (11) they satisfy
$$
           a_R\sim\frac{\gamma}{\Delta}Q_R,\qquad
           s_R\sim\frac{\lambda}{\Delta}Q_R .
$$
Both are positive for sufficiently large parameters. Consecutive values of $R$ increase by a factor greater than 32. By (11) the successive $a_R$ increase by factors greater than four. Equation (13) gives
$$
              2^B G^{a_R}g^{s_R}=2^R e^{\phi_R},\qquad
              \phi_R=Q_R\log 3-H_R\log 2 .                   \tag{14}
$$
In particular (10) holds.

Let $n_0\le \lfloor B^\eta\rfloor$. Use all $a_R$ as possible switch times. At $t$ tick whenever the floor in §3 increases, except when $a_R/2\le t<a_R$ for some scheduled time. There are infinitely many ticks on any computation never switched away, since the gaps from $a_R$ to $a_{R'}/2$ contain unboundedly many increases for the next $R'$. Thus an arbitrary halting time will be simulated and the halting flag will subsequently meet a switch.

Use the integer part of $2^B G^t$ for computation centers. For drain centers use a fixed integer approximation with error at most two to
$$
                         2^R g^{-j} e^{\phi_R}.               \tag{15}
$$
A specific rounding algorithm appears in §7. Formula (14) makes (3) true on the switch, and (11) makes it true on the last drain step into $2^R$. All other steps satisfy it by the displayed centers. Computation lengths are $B+\lambda t+O(1)$ and drain lengths $R+\gamma j+O(1)$. In particular all fields fit the bounds of §§2–3, including the size needed to freeze a computation when the next switch is visible.

From a general machine input choose $l$ large enough for the initial tape and start with $t=r=0$. This is an effective encoding independent of whether the machine halts. If it halts, the orbit enters a drain and reaches $2^R$, hence 1. If it runs forever the computation centers tend to infinity and all states within each computation word exceed that word's start by §4. Thus the orbit tends to infinity. Take the minimum center sizes large enough that 1 and 2 are fixed under $\pi$. Hitting 1 implies finiteness, and a repeated value semidecides finiteness. The two unbounded problems are therefore halting-complete.

## 7. Computing the schedule without enormous intermediate integers

All the arithmetic below uses [Hesse, Allender and Barrington on uniform threshold circuits for division and iterated multiplication](https://www.cs.rutgers.edu/~allender/papers/division.pdf). We use polynomially many bits in the length $S$ of the state supplied to the rule. The number of successive layers of arithmetic is bounded by a constant.

In computation mode $t=O(S)$. To find the next potential switch within the short horizon or decide whether ticking is frozen, only dates $a_R\le O(S)$ need be considered. As $a_R>R$ for large parameters, test $R\le O(S)$ in parallel. It is easy to test the form of $R$ in §6 without constructing any unbounded power. Extract the base-64 exponent $v$ after dividing the offset by $\Lambda$, then count the low zeros of $v$. In drain mode $R,j=O(S)$ are explicit. The values $Q_R,H_R,a_R,s_R$ can be exponentially large as numbers, but each has only $O(R)$ bits.

To evaluate (12) use the three binomial expansions and sums over triples of indices. The least common multiple is a product of the maximal prime powers up to $m$. For these small indices, test divisibility over the full range in parallel. All divisions and sums in the rational antiderivative can be done after multiplication by a common denominator. Products of polynomially many polynomial-bit denominators still have polynomial bit length.

For (15) one must avoid forming $3^{Q_R}$ outright. Approximate the two logarithms by
$$
          \log z=\sum_{d\ge1}(1-1/z)^d/d,\qquad z=2,3 ,
$$
truncating at $M=C(R+j+1)$, with a sufficiently large fixed $C$. The tail is at most $3(2/3)^M$. By (11) we can arrange $|\widehat\phi_R-\phi_R|\le 2^{-3(R+j+1)}$. Use the first $M+1$ Taylor terms of the exponential at $\widehat\phi_R$ and take the integer part after multiplying by $2^R g^{-j}$. Since the exponents have absolute value at most one, the Taylor remainder is at most $3/(M+1)!$ and the effect of perturbing the argument is at most $3|\widehat\phi_R-\phi_R|$. The prefactor is less than $2^{R+j}$. A fixed $C$, for example $10000$ for sufficiently large parameters, makes the error before the final truncation less than one. This defines a particular integer center with the required error. The two series can be evaluated by parallel rational powers, products and sums with polynomially many bits.

## 8. Computing the permutation and the one-step map

At a potential programmed start read the code field using $S=\ell(x)$ and $L=2\lfloor S^\eta\rfloor$, validate the label and recompute its prescribed representative. Fixed-width state and tape cells and ordinary length-prefixed fields suffice, for example each variable binary string preceded by its length in unary and a zero separator. Reject malformed fields or out-of-range values before using them as indices. Schedules and centers are computed as above. For rational $\eta$ all powers used in size tests have polynomially bounded arguments and answers, so one can check all candidate floors in parallel by integer powering. Tape movement, history recording, their inverses and validity checks have direct parallel implementations. For the short future stream use §3. Every output position is determined by division by a fixed word length, the current tape and history bits, and at most one possible switch in the window.

To prescribe a parity word $b_0,\ldots,b_{m-1}$ in (4), use the formula
$$
        a\equiv-\sum_{j=0}^{m-1} b_j2^j 3^{-\sum_{r=0}^j b_r}
                       \pmod{2^m}.
$$
It follows by expanding (1). The inverse of 3 is the truncated series $\sum_{r=0}^{m-1}(-2)^r$ modulo $2^m$. This handles all necessary powers in parallel. The additional modulus in (4) is fixed. There are uniform constant-depth arithmetic circuits for the encoding, with no iteration of $T$ for a growing number of steps.

**Finding a partner.** Given a candidate $y=x^*$, test each of the three fixed possible types and compute $Y=T^{k_i}(y)$ by a fixed number of ordinary steps. If $Y$ is a programmed start or a permitted power $2^R$, find possible predecessor descriptions.

* For a computation destination, subtract one from $t$. Undo the tick if the preceding date required one, otherwise keep the tape. Check the entire edge.
* For a drain destination at $j=s_R$, recover the switch date from $R$, subtract one and unpack the stored tape. A potential computation predecessor has index $O(\ell(y))$, so reject an oversized index before using it. For an internal drain destination at $j<s_R$, go to $j+1$ and reconstruct the old integer as $2u+i$ from the destination index and type. Test each possible source type.
* For a terminal power use the two possibilities $j=1,u=0$.

Validate each source by reconstructing its encoding, the forward edge and (5). For a genuine pair the length of the source differs by at most one from $\ell(y)$, and all new parameters can be restricted accordingly. There are only constantly many possible types and inverse tests. This is a bounded composition of the preceding parallel circuits, not a recursion on earlier times. Use (5) at a start, its reverse at a partner, and the identity elsewhere. The odd inverse of $W$ on its domain is $y\mapsto\pi((2y-1)/3)$.

This proves the one-step claim. The initial bounded-mode encoding in §4 uses the same arithmetic at polynomial output length. A deterministic logarithmic-space constructor can evaluate the constant-depth uniform threshold circuits by enumerating the inputs to each gate with counters. All circuits here use fixed constants independent of the input. They can be far too large for a practical simulation.

## 9. What ordinary first-entry results would still detect

Here is a general stability observation, independent of the schedules. Fix a launch set contained in $[1,X]$ and level $Y>X$. Record each **distinct value** of the first entry into $[Y,\infty)$, together with the minimum time among launches attaining that entry. Ignore launches with no entry. If two deterministic maps differ on $E$ inputs below $Y$, then at most $2E$ entry values have a record on one side only or a different minimum time.

Indeed, among paths that visit no changed point before entry, both records coincide. For a path using a changed point, the first changed point determines the remaining path under the chosen map and hence at most one entry value. There are at most $E$ such entry values for each map. More precisely, start with the common records obtained from unchanged paths. Adding changed paths for either map may insert or improve a record only for those at most $E$ values. For a value improved or inserted on just one side the symmetric difference may contain **two** pairs when a previous minimum is displaced. Thus the direct argument gives the following precise bounds.

* For sets of entry **values**, the symmetric difference is at most $2E$. The difference of their cardinalities is at most $E$, since each side adds between zero and $E$ values to the common set. The same sharper count bound holds with a fixed arrival deadline, since adding paths can only add values satisfying it.
* For the number of values at which the record is missing on one side or the shortest time differs, the bound is also $2E$.
* For graphs of the pairs as sets, the safe bound is $4E$. For a fixed test of a value and its minimum time, including a time cutoff, the two counts differ by at most $2E$.

The distinction for sets of pairs is sharp. Take launches 1, 2 and 3, with unchanged paths $1\to4\to6$ and $2\to5\to7$ and a change at 3 from $3\to6$ to $3\to7$. At level 6 the two minima exchange, affecting two values and four pairs.

In our construction $E=2^{O(\ell(Y)^\eta)}$. Hence any ordinary asymptotic law for **distinct** first entries and their minimum times on a scale dominating this error survives, including a law on any fixed positive power scale in $Y$. This concerns distinct entries, not the number of launches generating them. It illustrates why such laws could coexist with an undecidable exceptional set.

## 10. Variants and limits

**Polylogarithmic support and error for undecidability alone.** Omit §4's bounded mode but retain $a_0,E$. Use $\lfloor\log_2(t+1)\rfloor$ in place of $\lfloor t^\eta\rfloor$ for the tick count and history bound. Let $n_0\le\lfloor\log_2(B+1)\rfloor$. Replace $f(j)$ by $\lfloor\min(j-1,H\log_2(j+1))\rfloor$. At points where the second term is smaller, its derivative is at most $(j-1)/((j+1)\log(j+1))<1$. Thus erasure still fits. The large gaps between frozen intervals contain infinitely many powers of two, and every halting computation still reaches a drain. A description now uses $O(\log S)$ bits. In §2 set $L=2\lfloor\log_2(S+1)\rfloor$. All length changes across an edge are bounded as before. The modulus of (4) is polynomial in $S$, giving the two polynomial bounds in bit length. The first $\lfloor\log_2 n\rfloor$ departure parities agree on all sufficiently large $n$-bit launches by the same argument. The one-step circuit statement also survives. For instance $\lfloor H\log_2(j+1)\rfloor=\ell((j+1)^H)-1$. Initial launch length for a universal input can grow exponentially here, which is harmless for the computable reductions in question.

**What has changed.** The selector is arithmetic on an unbounded number of digits. It is neither a fixed residue test nor a single highest-bit operation. The permutation is of the odd arguments before applying $T$. The whole map $W$ is not a permutation. Ordinary Collatz cannot freely choose (5), even though the two merger words and all the intervening ordinary steps are genuine.

Exact residue coding at all depths is impossible for this example. If every depth were coded bijectively by launch residues, then for odd $x,y$ the valuation of $W(x)-W(y)$ would be $v_2(x-y)-1$, by deleting the first parity. Subtracting the ordinary difference would give
$$
          v_2((W-T)(x)-(W-T)(y))\ge v_2(x-y).
$$
A single nonzero correction would then force an entire residue class to have nonzero correction, contradicting sparse support. Thus uniform control of a growing prefix for each input size is strictly weaker here than exact coding at all depths for every residue. The construction is a test for proposed arguments relying on near-ordinary size, sparse defects, immediate predecessor counts, short words or aggregate first-entry laws. It supplies no hardness or convergence theorem for the unchanged shortcut.

## 11. Finite checks and scope

Run `python3 -B check_sparse_merger.py` with Python 3.10 or newer. The checks use only integer operations and the standard library.

* The ordinary words, affine lifts, all 12 possible boundaries, exclusion of the marker, and the nonoverlap conditions pass.
* Exact rational-antiderivative checks at $R=1,2,3,5$ verify (12) and the linear equations (13) on sample offsets. Integer enclosures of both logarithms certify $|Q_R\log 3-H_R\log 2|$ below $2^{-38},2^{-48},2^{-53},2^{-62}$ respectively. These small exponents test the formulas independently of the much larger selected schedules.
* Three finite examples use $\eta=3/5$, 286, 531 and 1,024 swaps, and six launches at each of 5,538, 9,888 and 19,023 bits. Each swap edge was checked by literal iteration. All 18 launches pass the parity-agreement, parity-at-length and descent-by-length tests. The examples use predetermined tape values to exercise merging and erasure. For manageable sizes the terminal is a power of two times a small odd integer checked separately to reach 1. The continuing branch is encoded only past the tested deadline. The examples exercise the mechanism of §2, not an end-to-end universal machine or the exact large parameter choices of §§4 and 6.
* A one-edit example checks the distinction between changed minimum times and the symmetric difference of sets of pairs.

This is a proposed written proof for independent review. The finite checks do not certify the general asymptotic, circuit or undecidability arguments. There is no Lean proof here.
