# Closing the compiler in polynomial time and encoding a least period

**PROPOSED.** This strengthens the finite-state recurrence in [STREAMS](STREAMS.md). The first recurrent state from a pigeonhole argument could take exponentially many gates. We construct a **polynomial-length closed template** instead, with a Las Vegas algorithm for its constants. It gives L-hardness of deciding between least periods $K$ and $2K$ in a positive rational Collatz orbit. Equivalently use positive integers with odd step $(3x+d_K)/2$, where $d_K=2^K-3^{K/2}$. There is no assertion of hardness of period at $d=1$.

Inputs are [PHYSICAL](PHYSICAL.md), its [deterministic synthesis](DERANDOMIZATION.md), [STREAMS §1–2](STREAMS.md), and the [pair bound (P)](../logspace_audit/PAIR.md). [CYCLIC](CYCLIC.md) separately gives many examples having reduced denominator exactly $d_K$. We use no prime divisor search or prime distribution results here. The displayed pair $(N,d_K)$ need not be reduced.

## 1. A small-diameter transition in probability

Fix $m\ge2$ slots, $w\ge 2m$ sufficiently large, and a nonempty list of $g$ neighboring switches. As in STREAMS use positions $p_i$ in a ball of radius $U$ about $(iD)_i$, integer differences $e_i=p_i-p_0$, and offsets $c_i$ such that
$$
 X_i=3^{e_i}Z+c_i,\qquad c_i=B_i-3^{e_i}B_0,\qquad 0\le B_i\le P,
 \quad P=2^{2L}+2F^2.
$$
Here $D=U^{11}, F=U^{14}$ and $U$ is a large fixed power of $w$. Impose integral positions throughout at gate boundaries. This can be done by keeping each gate length even. In the restoration part of PHYSICAL, tracking starts at zero error from its moving targets. The same estimate with radius $U/2$ in place of $U$ holds since $wL^2=o(U)$. If needed append one common step using a zero bit to obtain even length. This increases the Euclidean position error by at most $\sqrt w/2$ and preserves the offset requirement. Indeed the pre-restoration bound is $1+F^2$, and each tracking block has multiplier at most $1/2$ and additive term at most $(3/2)^L$, preserving $B_i\le P/2+1$. One more step gives $B_i'\le P$.

The set $\mathcal S$ of possible boundary states has cardinality at most $2^b$ for a polynomial $b$, for instance $b=100mwD$ for sufficiently large $w$. This follows by counting the integral positions and using $|c_i|\le(1+3^{e_i})P$. In the finite description we keep $(p_i,c_i)$, recovering a feasible choice of $B_i$ deterministically when needed. Run the $g$ gates from any such state using the same deterministic rule whenever a state recurs. The resulting state is independent of the swap settings.

### An extra round-end block

At the end of the list add a block with no switches, parametrized by a random word $R$ of $F$ bits. Put
$$
       Z=3^{p_0+U}H,\qquad X_i=3^{p_i+U}H+c_i,\qquad H=R+2^F H'.
$$
Use $F$ ordinary shortcut steps. The successor positions are $p_i^*=p_i+u_i-F/2$, where $u_i$ counts the odd steps. The corresponding records have exponents $p_i^*+U+F/2$. Require $|u_i-F/2|\le U^{15/2}$ and new additive contributions, starting at zero for this block, at most $F^2$ for each slot. By Hoeffding, the expectation $F/4$ of the additive contribution and a union bound, these conditions hold with probability $1-o(1)$ uniformly. If they fail, define the extra block to be the identity of duration zero instead. This makes the rule total even on states we never visit in an actual compilation.

On success the incoming $B_i$ are multiplied by at most $(3^{0.6}/2)^F$, so their propagated values are at most $1+F^2$. Convert to a slot-zero variable as in STREAMS and interpolate **from the actual positions** $p_i^*$ back to the fixed grid by the tracking procedure. All spacings remain $\gg D$ and the additional cost is $O(wU^{15/2}L)=O(U^{12})$. Ensure even length as above. Make a deterministic choice using only the normalized records and the positions after the $F$ steps. In particular, any required witnesses $B_i$ are recomputed from the post-block data with upper bound $1+F^2$, never taken from the unknown past. The interval formula of [STREAMS §1](STREAMS.md) works at this intermediate date too, since the differences $p_i^*-p_0^*$ remain ordered and nonnegative even if $p_0^*<-U$. The input/output relation for this entire extra block still has the form
$$
             Z=\alpha+2^k3^{-a}Z',\qquad a=k/2+p_0'-p_0,\qquad
             \alpha\in\mathbb Z[1/3] .                               \tag{1}
$$
For the first $F$ steps this follows by solving $Z'=b_0'+3^{p_0+U+u_0}H'$ for $H'$ and substituting into $Z=3^{p_0+U}(R+2^F H')$. All constants are fixed independently of the previous gate settings. The bit length of the advice remains polynomial.

### Why two arbitrary states usually agree afterward

Use the **same** $R$ for the two states, with the alignment by $3^{p_0+U}$ made separately in each. For any fixed slot $i$, the two incoming records as functions of $H$ have exponents differing by $s\le2U$. Order them as $X,Y=3^sX+d$. Then $d$ is an integer with $\log(2+|d|)=O(wD+\log P)=O(wD)$. By (P) of PAIR the probability of no meeting in both state and exponent by step $F$ is at most
$$
               O((1+U+\sqrt{wD})/\sqrt F).
$$
Summed over slots this is $o(1)$. Here $X$ is uniform in the fresh stream, since its slope is odd. Equality of state with equality of adjusted count means equality of affine records as functions of $H'$. On the event that all these matches and both success checks hold, both intermediate ordered lists, with their actual centered positions, coincide. Normalization and restoration then give the same state. Thus the random transition $f_R$ consisting of the whole list and the extra block satisfies
$$
     \Pr\big(f_R(S)\ne f_R(S')\big)\le 1/2
        \quad\text{for all }S,S'\in\mathcal S                         \tag{2}
$$
for sufficiently large $w$. The bound is deliberately loose. The histories being coupled need not have consumed the same earlier durations. The alignment of the next fresh variable is what gives common exponents after an equal-count meeting.

## 2. A polynomial-length loop

Compose $3b+4$ independent such transitions to get a random **function** $f$ on $\mathcal S$. For each initial pair, once their states agree they use the same transitions thereafter. Conditioning one round at a time in (2) bounds the chance the two images differ by $2^{-3b-4}$. The union bound over $2^{2b}$ pairs shows that $f$ is constant with probability at least $15/16$. A constant function sends its output to itself.

To synthesize the template, apply $f$ to the standard initial state. Call the resulting state $S_*$. Replay the same random words starting from $S_*$. If $f(S_*)\ne S_*$ resample. Otherwise keep this **second execution**, including its actual block lengths and choices, as the template. This Las Vegas algorithm never needs to list the state space. Both runs cost polynomial time in $w,g$, and a constant expected number of trials suffices. Different states can trigger different fallback or restoration lengths. The verified closed execution fixes them all.

Let $h$ be the total duration. It is even and polynomial. Free switch controls are still available at every copy of the prescribed list, and the boundary state at the end is exactly the initial state regardless of how they are set. Equation (1) over the whole execution becomes
$$
                    Z=\alpha(\omega)+r Z',\qquad
                    r=2^h3^{-h/2}.                                  \tag{3}
$$
The constant is affine in the bit settings, with a nonzero signed power-of-two times a power-of-three coefficient at each switch. We have therefore obtained the recurrent templates used in [CYCLIC](CYCLIC.md) with polynomial $h$ by using these extra blocks. The number of repetitions in that separate prime argument can still be large.

## 3. Encoding an answer

Take the reversible program of [REDUCTION §1](REDUCTION.md), with its two marked register values in slots 0 and 1. Its output operation toggles the flag independently of the initial flag value, and every walk and counter operation is undone. Thus on $\{0,1\}$ its permutation is either the identity upon acceptance or a transposition upon rejection. Reserve two extra neighboring slots outside the program, adding a switch between them in the list. Build the closed template above for this list.

Use $l\ge h$ copies of the template, where $l$ is polynomial and will be specified below. Put $K=lh$ and $d_K=2^K-3^{K/2}$. Run the actual input program just once, in the last list of the last template. Otherwise set the ordinary switches to identity. There will also be a single exchange of the two spare slots in one of the early templates. This has no effect on the designated permutation. As in (2) of CYCLIC, close the control stream by taking
$$
     N=-3^{K/2}\sum_{j=0}^{l-1}r^j\alpha(\omega_j),\qquad Z=N/d_K.        \tag{4}
$$
The ordered records at time $K$ are the original values, permuted. All are positive rationals, as is seen by following each slot around its permutation cycle. Its odd count on that lap is exactly half the physical length by (2) of STREAMS, so its rational value is a positive integer divided by $2^{\text{length}}-3^{\text{length}/2}$. In particular the denominator is coprime to three. But $N\in\mathbb Z[1/3]$ by (4), so $N$ is an ordinary positive integer.

We must know that the marked rationals are distinct. The relation $X_1=3^{e_1}Z+c_1$ with $X_0=Z$ and $e_1>0$ alone would allow one exceptional collision value of $Z$. To ensure distinction, prepend two forced exchanges of slots 0 and 1 to the actual program in its last list. They restore both occupants but require unequal residues at their first seven-step switch. Earlier copies leave the marked slots unchanged. A collision at the beginning would persist until that switch, impossible. Include the two extra switch positions when initially defining the list.

## 4. Forcing the least period without requiring a reduced fraction

For each candidate $a=0,\ldots,\lfloor l/8\rfloor-1$, use the spare exchange in a specified common position of template $a$ only. Denote the corresponding numerator by $N_a$. The difference from the baseline with all spare switches off is a fixed nonzero signed product of powers of two and three times $r^a$, by (3)–(4). Thus for $a<a'$ the difference $N_{a'}-N_a$ modulo any divisor of $d_K$ is a unit times
$$
                         2^{h(a'-a)}-3^{h(a'-a)/2}.                     \tag{5}
$$
This is positive and smaller than $2^{K/8}$.

Let $p$ be the least period of $Z$ for one of the candidates. A lap of length $K$ or $2K$ returning to $Z$ has odd count exactly half its duration, so $p$ is even and its minimal lap has this same frequency. The reduced denominator of $Z$ divides both $d_p$ and $d_K$. Their gcd is $d_{\gcd(p,K)}$ by the Euclidean algorithm on $4^u-3^u$ with $u=p/2,K/2$. In detail, when $a\ge b$, reducing $4^a-3^a$ modulo $4^b-3^b$ gives $3^b(4^{a-b}-3^{a-b})$, and $3$ is invertible.

For every even proper divisor $j$ of $K$ exclude candidates for which
$$
                      (d_K/d_j)\mid N_a.                            \tag{6}
$$
If $\gcd(p,K)<K$ one of these tests excludes the candidate. Each test removes at most one candidate by (5), since $d_K/d_j\ge 2^{K/2-1}$ for large $K$. It is enough to run the tests with $j=K/q$ even for primes $q\mid K$. Indeed each proper divisor divides some such maximal one, and $d_j\mid d_{K/q}$ when $j\mid K/q$. There are at most $\log_2 K$ maximal tests. In particular we may just run **all** the tests, since their union removes at most $\log_2 K$ candidates. For $l\ge h$ sufficiently large, $\lfloor l/8\rfloor>\log_2 K$. Choose the first surviving candidate.

Its least period is divisible by $K$. The slot readout now gives the exact alternatives
$$
          p=K\quad\text{on acceptance},\qquad
          p=2K\quad\text{on rejection}.
$$
The same result holds for the positive integer numerator with map $T_{d_K}$. A nontrivial denominator is essential to the argument.

## 5. Complexity and decoding

All choices of lists, templates and constants before (4) may be hardwired at each input length. From (3) the value in (4) is affine in the control bits with rational coefficients of polynomial bit size and denominators powers of three. The denominator can be cleared by a single common multiplier. Thus all candidates, tests (6), and selection of the first survivor are computable in nonuniform TC⁰ by parallel integer arithmetic and comparisons. See [Hesse, Allender and Barrington](https://people.cs.rutgers.edu/~allender/papers/division.pdf). The output consists of $d_K$ and $N$ in padded binary. For example $2K+2$ bits suffice for $N$, since over at most $2K$ steps the multiplier of a full marked lap is at most $1/2$ for large $K$ and its additive term is at most $(3/2)^K$. This gives L-hardness under nonuniform TC⁰ many-one reductions. Generating the fixed circuit constants admits the Las Vegas algorithm above for polynomial-time generated lists.

On the particular encoded family there is a matching L/poly upper bound. Expand all the reverse substitutions at the first $K$ steps, with additive constant $C$ for the setting where the exceptional digits are all zero. One gets
$$
    Z\equiv C+\sum_j 2^{t_j}3^{-a_j}\epsilon_j \pmod {2^K}.
$$
Indeed the terminal contribution is $2^K3^{-K/2}Z$. The times $t_j$ precede the seven-step switches. If the position there is $p_j^*$, tracking the initial exponent of the slot-zero variable gives $a_j=t_j/2+p_j^*-p_0$, by telescoping (1) and using the exponent of the selected pair within its gate. Here $|p_j^*|=O(wD)$. Consecutive times differ by at least $F$, since between any two switches lies the entire $F$-bit absorption within the first switch gate. Extra blocks have no programmable digits. Thus $a_{j+1}-a_j>0$ and $2^{t_{j+1}-t_j}\ge16\cdot3^{a_{j+1}-a_j}$. The decoder of [REDUCTION §6](REDUCTION.md) applies immediately, with $Z$ obtained by reducing $N/d_K$ modulo $2^K$. All controls are read in parallel. A logarithmic-space machine with advice can follow the occupant of slot zero.

For a single family use a fixed L-complete source as in REDUCTION. Separate its successive input lengths $s$ by choosing $l=\lceil(s+s_0)^{2C_0+3}/h\rceil$ where $h\le(s+s_0)^{C_0}$ and $s_0$ is sufficiently large. Then $K$ is strictly increasing, with $l\ge h$ polynomial. On this promise the classification is L/poly-complete under nonuniform TC⁰ reductions. This result neither recognizes the promise nor asserts an upper bound of L/poly for arbitrary rational orbits.
