# A random-access time lower bound for a sparse Collatz trace

**PROPOSED, contingent on [ROWS](../ROWS.md).** The flip method comes from [Anthropic note 164](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000164-branching-program-time-space/README.md), in particular its general [correlation proposition](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000164-branching-program-time-space/lean/BranchingTimeSpace/Statements.lean). We give the argument here for the parameters used. The new step is an ordinary-trajectory source of small fourth derivatives. It replaces the finite-field product in that note by four sampled digits at a time. The number-theoretic proof in ROWS uses the Subspace Theorem, so there is no effective onset in the conclusion.

Use the positive shortcut $T(2z)=z$, $T(2z+1)=3z+2$. A layered branching program makes one adaptive binary input query per layer. It has at most $2^S$ states per layer. Its transitions may depend on the layer and may use arbitrary precomputed information about the task. Constant advantage means success at least $1/2+c$ for fixed $c>0$. Randomization may be a distribution over programs with the stated bounds.

**Result.** For each fixed $0<\delta<1$, on uniformly random positive $n$-bit inputs, the explicit Boolean trajectory test below needs $\Omega_\delta(n\log n)$ queries at space $S\le n^{1-\delta}$ for constant advantage. There is also a fixed list of $O(n/\log n)$ samples, each consisting of four specified binary digits at one ordinary date, for which producing the entire list of four-bit answers with probability $2/3$ requires the same time. For the output result each sample is emitted as one four-bit unit labeled by its index. The units may arrive in any order, each exactly once. The fixed list can be selected nonuniformly. The result allows the list to be known before any input is read.

This concerns a sparse trajectory readout. It does **not** imply this time bound for $T^n(X)\bmod2$ or for first descent. The proof actually works when all the sampled dates lie on an initial all-odd ascent. That special case is computable by parallel arithmetic. This distinction is important when interpreting the result as evidence about P-completeness.

## 1. The test

First let $n=17N+1$ for $N$ a power of two. Count bit positions from zero. Write

$$
          X=A+2^{8N} Z+2^{12N} V+2^{16N}R+2^{17N},
$$

where the four free fields have $8N,4N,4N,N$ bits respectively. For $0\le t<8N$ set

$$
       Y_t(X)=\lfloor T^t X/2^{8N-t}\rfloor\bmod 2^{8N}.
$$

Read $R$ from the bottom in records, ignoring any unused end bits. Each record has five numbers of $\log_2(8N)$ bits each, a four-bit pattern, and one bit saying whether the record participates. The five numbers are the time $t$ and four indices into the digits of $Y_t$. On participating records test whether the four digits in order equal the pattern. XOR the results of all these tests. The output is one bit. In particular the computational problem has a polynomial-time algorithm.

For arbitrary large $n$, take $N$ the largest power of two with $17N+1\le n$, retain the low $17N$ bits in the same fields and put the leading one at its usual place, with intervening bits arbitrary. Those additional bits have no effect. Since $N=\Theta(n)$ the asymptotic conclusion is unchanged.

For the proof, give away every field except $Z$, allowing a **different program for every fixing**. There are four blocks of $N$ genuinely charged bits. In the uniform-input result the test and the advice can both depend on the same public selector $R$.

## 2. What four samples can separate

Fix $A$ and let $Q_t$ count its odd departures up to time $t$ (zero may be used as an auxiliary launch). The lift formula gives

$$
 Y_t(X)=\left(\left\lfloor\frac{T^t A}{2^{8N-t}}\right\rfloor+
                       3^{Q_t}(Z+2^{4N}V)\right)\bmod2^{8N}.
$$

In particular $R$ has no effect on the words being sampled. With probability $1-\exp(-\Omega(N))$ over $A$, $Q_{8N}\ge2N$. Indeed the parity word is uniform by the triangular lifting identity, so this is a binomial tail. Alternatively fix any $A$ with this count, including $A=2^{8N}-1$.

Take **any sixteen distinct** $Z$ values at the same public fields. For each of their 120 nonzero pair differences, write its magnitude as $2^a u$ with $u$ odd and $a<4N$. By ROWS at multiplier $3^N u$, for any fixed $\epsilon>0$, all but $o(N)$ exponents $q\in[N,2N)$ have at least $N^{1-\epsilon}$ binary transitions among the low $N$ bits of $3^q u$. The exception is uniform in the sixteen words. Intersect these 120 large sets. Each remaining exponent occurs at at least one time $t<8N$ with $Q_t=q$.

For each such time, each pair of words $Y_t$ has Hamming distance at least $N^{1-\epsilon}/2$. Indeed the scaled transitions occur strictly within the low $8N$ bits. At two consecutive positions where both words agree bitwise, subtraction gives either 00 or 11 according to the incoming borrow. Thus every transition in their difference is next to a disagreement, and each disagreement accounts for at most two transitions. Subtraction modulo the word size is sufficient even if the representatives wrap around.

A random $t$ succeeds with probability at least $1/16$ for large $N$. At a successful date consider the sixteen words and four independent uniform bit positions. While at least two candidates remain, pick any two remaining words. With conditional probability at least $N^{-\epsilon}/16$ the next position distinguishes them. Retain the smaller nonempty side of the resulting split. In four successes at most one word remains, and after reaching a singleton arbitrary further positions work. A uniform four-bit pattern selects exactly that one word with probability $1/16$. Thus a single record before its participation bit has probability $\gg N^{-4\epsilon}$ of an odd number of matches. This works without knowing where the distinguishing positions are.

## 3. Fourth derivatives

For a Boolean function $f$ on four blocks let $\Delta_m(f)$ be the expected product of the sixteen signs $(-1)^f$ on a random cube. Start at a uniform input. Independently in each block form a direction by XORing the unit vectors at $2m$ uniform random positions with replacement. Each corner uses some subset of the four directions. This quantity is nonnegative by the duplicated-list argument in §4.

A block direction is zero only if the $2m$ positions pair up. By counting pairings and summing over blocks the probability of a zero direction is at most $4(2m/N)^m$. Otherwise the sixteen corners are distinct. Let $f_R$ be the test with fixed public information. Condition on the directions, base input and record data except for participation bits. One record with an odd number of matches makes the product average to zero over its participation bit. Independence of the $\lfloor N/(5\log_2(8N)+5)\rfloor$ records and §2 give, uniformly over good $A$ and over $V$,

$$
        \mathbb E_R\Delta_m(f_R)
           \le 4(2m/N)^m+\exp\!\left(-\Omega(N^{1-4\epsilon}/\log N)\right).
                                                               \tag{1}
$$

No independence of the Collatz words at different dates is asserted. The independent objects here are the records in $R$.

## 4. Why adaptive reads do not defeat this bound

Here is the correlation argument of note 164 in the four-charged-block notation. Fix a deterministic program of time $T$ and width at most $2^S$. Split it into $r$ segments each of at most $\lceil T/r\rceil$ reads. Put $\kappa=(T+r)/N$ and $p=2^{-\kappa-1}$. For any test $f$ its absolute sign correlation with the prediction is at most

$$
  4\exp(-2rp^2/\kappa^2)
       +2^{rS}p^{-4m}\Delta_m(f)^{1/16}.                         \tag{2}
$$

Color each segment independently red or blue. Assign red the first two blocks and blue the last two. For each fixed input, the expected unread fraction of a block by its assigned color is at least $2^{-\kappa}$ by convexity applied to the number of segments reading each position. Recoloring a segment changes this fraction by at most $\kappa/r$. The bounded-differences inequality and union bound give a coloring with at most the first term of (2) as the input probability that any block has fewer than $pN$ such positions unread. Fix that coloring.

Fix a trace giving one exit state per segment. Simulate each color's segments from these prescribed entries, checking their exits. The first entry is the program start. In each block take the first $\lceil pN\rceil$ positions unread by its assigned color, or the empty set if there are too few or any of that color's exits fail the check. Call these sets $U_i$. The sets of one color are unchanged by any flips confined to its own two sets, since none of its simulations reads those positions. All four sets are full precisely on good inputs following this trace.

Represent a random input by a uniform public word plus four independent lists of $m$ flips, one in each block. The finished input is independent of the lists. The chance that all lists land in their respective sets, given that input, is $(\lceil pN\rceil/N)^{4m}$ on the good trace and zero otherwise. Each membership check can be made after undoing **both** lists of the checking color, as an equivalence for the conjunction of that color's checks: the invariance just proved works in both directions. The resulting four indicator factors each omit one list, the other list of the same color, with each list omitted by one of the factors.

For fixed public word, apply Cauchy–Schwarz four times, once in each list direction. At each step discard the bounded factor independent of that list and duplicate that list independently in all remaining factors. This bounds the sixteenth power of the weighted sign average by the expected product of sixteen signs on the choices of one of two lists per block. Average over the public word using convexity. The first choice in each block gives a uniform base independent of the lists, and switching to the second choice adds the sum of the two lists, exactly $2m$ independent flips. This gives $\Delta_m(f)$ on the right, also proving nonnegativity. Divide by the good-trace probability factor and sum over at most $2^{rS}$ traces. Each trace fixes the output, giving (2).

## 5. Parameters and the sparse output problem

Write $0<\delta<1$ and allow $S\le C N^{1-\delta}$ for a fixed constant $C$. Suppose $T\le(\delta/1000) N\log_2 N$. Choose

$$
   r=\lceil N^{\delta/4}\rceil,\qquad
   m=\lceil N^{1-\delta/2}\rceil,\qquad
   \epsilon=\delta/16 .
$$

Use (2) separately for every fixed public word and program, then average. Jensen's inequality for the sixteenth root lets (1) replace the derivative in (2). The first term tends to zero since $\kappa\le(\delta/500)\log_2N$ eventually. For the second term, $rS=O(N^{1-3\delta/4})$, $4m\log_2(1/p)\le(0.008\delta+o(1))m\log_2N$, and the base-two log of the sixteenth root of the right side of (1) is at most $-(\delta/32-o(1))m\log_2N$. Thus the correlation tends to zero. Bad $A$ cost exponentially little. Randomized programs satisfy the same conclusion by averaging over coins.

For a fixed-list version, average the optimal success over $R$. Since programs may already depend on $R$, some list has optimal success at most $1/2+o(1)$ over the remaining random input. It suffices to retain its participating records. If a program emitted all four-bit samples as indexed units, one could update a running bit by the comparison with the fixed pattern on each emitted unit. This costs one extra bit of space and no extra input reads in the layered model. A correct list gives the right decision, proving the claimed lower bound. The argument does not handle emitting the bits of different units in an arbitrary interleaving.

**Limit.** Under $A=2^{8N}-1$ one has $T^t X=2^{8N-t}3^t((X+1)/2^{8N})-1$ through the whole tested prefix. The lower bound in this instance reflects the distribution of digits under multiplication by powers of three. No iteration hardness for the ordinary binary-length decision bits is inferred. The simple external readout and the possibility of charging individual reads rather than arithmetic operations are essential distinctions.

Run **python3 -B sparse.py**. The script checks the carry implication on all pairs below 128, the lift formula on sampled cubes, the four-position selection on their words, and the readout on eight examples. It does not verify ROWS, the asymptotic error bounds or complexity-class separations.
