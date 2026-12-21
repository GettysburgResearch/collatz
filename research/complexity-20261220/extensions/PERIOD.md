# Short rational periods and a growing separation in the least return

**PROPOSED.** On rationals of odd denominator use the parity of the numerator and $T(z)=z/2$ or $(3z+1)/2$ according as that parity is even or odd. The period $P(z)$ is the **first positive return to $z$**, with $P(z)=\infty$ if there is no return. This includes a launch with a finite transient to a different cycle among the infinite-return-time cases. Represent a rational by a pair of binary integers with odd denominator, allowing cancellation. The decision depends only on the value.

For $0<z<1$ consider the predicate
$$
          \mathcal R(z)=\left[P(z)\le\tfrac32\log_2(1/z)\right].
$$
It has deterministic uniform $\mathrm{TC}^0$ reductions by OR of queries in **both** directions with the bit-length first-descent problem on ordinary positive integers. In one direction use a single query per [sum instance](SUMS.md). There is no separate input time or odd count. An elementary proof suffices for these statements.

A second construction has the following gap. Put $h\ge1$, $1\le q\le h$, $0<C<2^h$, $3\nmid C$ and
$$
       b=100(h+1)^2,\qquad z=\frac{C}{2^b-3^q}.
$$
Then
$$
 \begin{array}{ll}
 \mathcal A(q,C)=1 &\Longrightarrow P(z)=b,\\
 \mathcal A(q,C)=0 &\Longrightarrow P(z)/b\longrightarrow\infty
                        \text{ uniformly as } h\to\infty .
 \end{array}
$$
The second line means that for each fixed $K$ all sufficiently large no instances have $P(z)>Kb$. It uses an external theorem on $S$-units and has no effective threshold here. Nothing asserts that a no instance lacks a later return.

The [three-row program transfer](SUMS.md#3-a-many-one-hardness-transfer-with-no-list-of-candidates) makes this a many-one $\mathrm{NC}^1$ hardness gap under nonuniform $\mathrm{TC}^0$ arithmetic, extending to $\mathrm L$ conditional on that section's switch input. Compared with [Period machines](../programs/PERIOD_MACHINES.md) this allows a growing gap, while losing the guarantee of periodicity on both outputs. These are rational launches, equivalently integer maps with a **varying** odd additive constant. No nontrivial positive cycle of the usual integer map is given.

## 1. From returns to sums

Write $z=N/D$. At any return date $s$ with $a$ odd departures, we have $1\le a\le s$ and
$$
                  (2^s-3^a)z=C'>0
$$
where $C'$ is the integer constant of its parity word. Conversely if this equation gives a positive integer and $\mathcal A(a,C')$ holds, every representing position is less than $s$ because $C'<2^s$. Pad the word with zeros to length $s$. Its affine expression at $z$ is $z$ by construction, which enforces the stated parities on this odd-denominator rational. Thus the return is real. For $\mathcal R$ use all $s$ up to $2\ell(D)$ passing $2^{2s}N^3\le D^3$ and all $a$ through $s$. Each of these membership questions maps to a single positive descent test by [Sums §1](SUMS.md#1-turning-an-unbounded-representation-into-one-descent-question). All input checks and the final OR are parallel. The same argument handles any supplied polynomial deadline in place of this specific rule.

## 2. One small rational from any sum instance

Use the displayed $z$ with either $b=10(h+1)$ or $b=100(h+1)^2$. Reject $q>h$ or $3\mid C$ first. An invalid instance can map to $z=1/3$, for which $T(z)=1$ and $\mathcal R(z)=0$. Write $D=2^b-3^q$ and $D'=D/\gcd(C,D)$, used only in the proof. Since $3^q<2^{2h}$,
$$
       D'>2^{b-h-1},\qquad
       b-h-1<\log_2(1/z)<b .
$$
Thus the cutoff of $\mathcal R$ contains date $b$ and is less than $3b/2$. A representation at count $q$ gives a return at $b$ by §1.

In fact any return $s\le3b/2$ must have $s=b$ and $a=q$. First, $D'\mid 2^s-3^a$ gives $s>b-h-1$. By the minimum constant of a count-$a$ representation,
$$
    3^{a-1}\le C'=(2^s-3^a)z < 2^{s-b+h+1}.
$$
For $s<b$ the number $2^{b-s}3^a-3^q$ is divisible by $D'$, and both terms are below $2^{2h+4}<D'$. For $b\le s\le3b/2$ use $2^{s-b}3^q-3^a$ instead. Both terms are below $2^{b/2+2h+3}<D'$. In either case the difference is zero, forcing the asserted clocks by prime factorization. This proves the elementary reduction and the exact least period on positive instances.

## 3. False instances have many odd departures in the very first block

Take the longer length $b=100(h+1)^2$. On the 2-adic residue system,
$$
                    z\equiv W=-C/3^q\pmod {2^b}.
$$
The first $b$ departures therefore agree. If $\mathcal A(q,C)=0$, $W$ cannot reach zero by [Sums §1](SUMS.md#1-turning-an-unbounded-representation-into-one-descent-question). In particular a hit after more than $q$ odd operations is impossible because after $q$ such operations the value is integral and no nonzero integer maps to zero.

Before exhausting the $q$ odds, keep the state as $Z/3^{q-p}$ after $p$ odd departures. As in [Records §2](../oracle/RECORDS.md#2-a-long-suffix-with-very-few-odd-departures), the numerator updates to $Z/2$ or $(Z+3^{q-p-1})/2$. Thus $0<|Z|<2^{2h}$ throughout. No consecutive $2h$ even steps are possible. By time $j\le2hq$ the $q$th odd has occurred and there is a nonzero ordinary **signed** integer of magnitude less than $2^{2h}$.

Let $u$ be the remaining number of odd departures through time $b$. A nonzero signed integer stays nonzero, the odd step increases its magnitude by at most two and the even step halves it. Therefore
$$
     1\le |T^b W| < 2^{2h+2u-(b-j)},\qquad
                   Q_b(z)\ge u>b/3 .
$$
This is a linear count separation from the yes case with just $q\le h$ odds. The quadratic choice for $b$ absorbs the worst case of all the initial short runs.

## 4. Arbitrarily large fixed multiples

Suppose a return occurs at $s\le Kb$ for a fixed $K\ge1$. By §2 we need $s>b$ on a no instance. Put $a=Q_s(z)$, so $a>b/3$. The two positive rational numbers
$$
                 U=2^b/3^q,\qquad V=2^s/3^a
$$
are multiplicatively independent for all sufficiently large $h$. Dependence would give $a/s=q/b$, hence $a\le Kq\le Kh$.

Apply [Corvaja and Zannier, *A lower bound for the height of a rational function at S-unit points*, Corollary 1, equation (1.3)](https://arxiv.org/pdf/math/0311030#page=2) to these pairs in the fixed finitely generated group of pairs of rational units with prime support in $\{2,3\}$. Given any fixed $\epsilon>0$, outside finitely many independent pairs,
$$
    \log \gcd(2^b-3^q,2^s-3^a)
                \le \epsilon\max(b,s)\log 2 .
$$
Indeed the logarithmic heights are $b\log2,s\log2$ since both ratios exceed one. At primes other than two and three the negative valuation terms in (1.3) sum to the negative logarithm of this gcd. The prime factors two and three do not divide either difference. The remaining terms can only be nonpositive. The exceptions are eventually avoided since $b$ grows. Taking $\epsilon=1/(3K)$ contradicts the common divisor $D'>2^{b-h-1}$. This proves the uniform gap.

## 5. Complexity boundary

Use $h=t+1$ in [Sums §3](SUMS.md#3-a-many-one-hardness-transfer-with-no-list-of-candidates), irrespective of the actual bit length of $C$. Replace a nonpositive or three-divisible constant by any fixed no pair in that range, e.g. $(q,C)=(1,5)$, for $h\ge3$. This keeps $b$ fixed at each length. The program size can be padded so $h$ grows. For each fixed $K$ the finitely many exceptional input lengths can be handled by constants in the nonuniform reduction. The conclusion separates return by $b$ from no return through $Kb$, without distinguishing a long period from an infinite return time. An equivalent integer version keeps $D$ fixed for the whole orbit, applying $(3N+D)/2$ on odd $N$.

[check_sums.py](check_sums.py) checks the shorter clock on small sums by direct integer dynamics and compares both cases on a sample at the longer clock. It tests finite instances of the count separation. The $S$-unit argument has no numerical cutoff supplied by these tests.
