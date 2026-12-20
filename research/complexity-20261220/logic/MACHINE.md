# P-complete prediction with exact parity coding and the usual predecessor counts

**PROPOSED, 20 December 2026.** The maps in this note act on ordinary positive integers. P-hardness for the ordinary shortcut remains open. No analytic Collatz estimates, advice or unverified simulation lemmas enter this construction.

The question comes from [PR 251, Sparse][sparse], [One unit][one] and [Three][three], all pinned to 738ed839c92ed142c20a1fc18f43d1f605326298. Here we ask what survives if **every length of the parity process is exactly preserved in law**, the odd branch has the usual range with multiplicity one, and both forward and inverse branches must have finite memory.

The construction permutes odd arguments by an isometry. It writes each circuit wire in a pair of runs of equal total cost. A finite-state scan can change the order of those runs. Once the computation ends, the same dynamics consume each run on schedule, so that one final bit can be read at a specified date.

## 1. Statement

Write $T(2z)=z,\ T(2z+1)=3z+2$, and let $\ell$ denote binary length. For **each fixed integer** $A\ge8$ there is a single autonomous positive-integer map $W$ with the following properties.

* $W=T\circ\pi$ where $\pi$ fixes even numbers, permutes positive odd numbers and preserves $v_2(x-y)$ exactly. It also preserves $v_2(x+1)$ for every $x$.
* $W=T$ outside $x\equiv-1\bmod 2^A$. At every point $3\cdot2^A$ divides $W(x)-T(x)$. For all positive $x$,
  $$
       2^{-(2A+8)}x\ \le W(x)\le 1024 x.
  $$
* Each target $z$ has the even predecessor $2z$ and exactly one odd predecessor if $z\equiv2\bmod3$, otherwise none. The maps $\pi,\pi^{-1},W$ and the odd predecessor on its domain are finite-state transductions, reading binary digits from the low end with zero padding. A fixed delay of one digit is allowed for halving. The machine size can depend on $A$.
* For each $d$, the first $d$ departure parities are a bijection of the launch residues modulo $2^d$ onto all $d$-bit words. For each individual positive launch the number of initial consecutive odd departures agrees with $T$.
* On input just $X>0$ in binary, putting $n=\ell(X)$, **both** of the following languages are P-complete under deterministic logspace many-one reductions.
  $$
     \{X:W^n(X)\text{ is odd}\},\qquad
     \{X:\exists\,1\le j\le n,\ W^j(X)<X\}.
  $$

In the descent reduction there is a computable date $K=\Theta_A(n)$, independent of the values of the input bits. YES first drops at $K$. NO stays above launch through $n$. Every constructed launch also satisfies
$$
             |W(x)-T(x)|\le4\cdot 2^{-K}x,\qquad
             x=W^j(X),\quad 0\le j<K.                                \tag{1}
$$
Thus one gets P-completeness also for testing a drop by $K$ with $K$ supplied in unary, even restricted to these promises. The closeness estimate compares two **single steps at the same state**. The ordinary orbit from $X$ may already be different. We use a separate launch for the parity reduction. [The full deadline](GUARD.md) strengthens the descent construction to give exponentially small relative error on **every step through $n$**, even after a first drop.

See [Rigidity](RIGIDITY.md) for why a global sublinear correction here would force a finite residue table. The rule below can inspect arbitrarily many digits with finite memory.

## 2. A reversible tape scan

All fields are read least significant bit first. For odd $u>0$ and $b\ge1$ the scan returns a cut $R$ and a rewritten low part $t'$. Write
$$
                 u=t+Hh,\qquad H=2^R,\quad 0\le t<H.
$$
There are four cases.

| Condition | Action |
|---|---|
| $b=1$ | Copy the low one and stop. |
| $b\ge5$ | Copy the initial ones, the next zero and one further bit, then stop. |
| $b=2,3$ | Parse the symbols below, copying them. |
| $b=4$ | Parse the same symbols and perform the gate scan below. |

In the last two cases copy the low one of $u$ first. Starting at the next bit, look for $A-1$ ones. If they fail, copy through the first zero and stop. If they succeed, copy those ones and take the following four bits as a number $f$ with the first bit least significant. This gives the following instructions.

* For $f=6,5$ the symbol encodes the bit $0,1$ respectively. Continue with the next symbol.
* For $f=14,13$ end the symbol stream. Copy through the next zero. If this copied run had at least two ones before that zero, copy through one further zero and one additional bit. Then stop.
* At every other $f$ stop immediately after the four bits.

The default output is $f$. A requested flip instead writes $f\operatorname{xor}3$ at **all** three kinds of symbol, including at an invalid or terminal symbol. It is requested using only earlier digits. It exchanges 6 and 5, exchanges 14 and 13, and permutes the remaining values among themselves.

**Gate scan for $b=4$.** Group the ordinary symbols into pairs. The first symbol of a pair carries one logical bit. The second is ignored on input and receives the same flip. Group three logical bits as two little-endian opcode bits and one payload. At the start of the scan take two carry bits $w=r=0$ and an accumulator $c=1$. Leave opcode bits unchanged. For payload $z$ use this table, with all expressions evaluated on the old registers.

| Opcode | Flip both symbols of payload if | Register changes |
|---|---|---|
| 0, reset | never | $w=r=1$ |
| 1, write counter | $w=1$ | $w\gets w\land z$ |
| 2, read counter | $r=1$ | $r\gets r\land z$ |
| 3, value | $w=1$ and $c=0$ | if $r=1$, set $c\gets c\land z$ |

The first payload symbol suffices for the register changes. A flip at the end of the stream is performed even if a pair or opcode group will be incomplete. No events after stopping are needed. This defines the scan on **all** positive odd inputs.

**Why it reverses.** The stopping point and syntax are preserved. The inverse XORs the same four-bit mask to recover the old logical bit before updating the registers. The first differing digit is preserved through the cut because the next mask is known from earlier digits. A disagreement during a run of copied bits or the test for $A-1$ ones is itself copied. Also
$$
                    H/32\le t,t'<H.                                   \tag{2}
$$
Indeed the four-bit field is preceded by a one. On an extended ending $f=13,14$ its last digit is a one and the extension contains at most two zeros and one extra bit apart from ones. When a test for $A-1$ ones fails immediately after an ordinary symbol, its final two bits in read order were 1,0. A failure at the beginning follows the copied low one. The two short copy modes satisfy (2) directly.

## 3. The odd permutation

For odd $x$ write $x=2^a y-1$, with $y$ odd and $a\ge1$. When $a<A$ set $\pi(x)=x$. In the other cases write $y=2^b u-1$, with $u$ odd and $b\ge1$. Choose the mode by $a$.

| Mode | Condition | $m$ | $\eta$ |
|---|---|---|---|
| Regular | $a>A$ | $3$ | $-1$ |
| Terminal | $a=A$ | $3^A$ | $1$ |

Scan $u$ with parameter $b$ as above. Let $q$ be the unique integer in $[0,m)$ satisfying
$$
                 2^b(t'+Hq)+\eta\equiv0\pmod m.
$$
Define
$$
 F=t'+H(mh+q),\qquad y'=\frac{2^b F+\eta}{m},\qquad
 \pi(x)=2^a y'-1,\qquad W(x)=T(\pi(x)).                                \tag{3}
$$
Fix every even $x$ under $\pi$. Both $F$ and $y'$ are positive odd integers. All quantities in this rule belong to the current state. There is no launch clock.

**Bijectivity.** For fixed $a,b$, the map $u\mapsto F$ is a bijection onto the positive odd integers satisfying $2^bF+\eta\equiv0\bmod m$. Given such an $F$, parse the unchanged syntax to get $R,t'$ and reverse the low scan. The high quotient $\lfloor F/H\rfloor$ must be $q\bmod m$ and is nonnegative. Subtract $q$ and divide by $m$ to recover $h$. Now from any odd $y'>0$ take $b=v_2(my'-\eta)$ and $F=(my'-\eta)/2^b$. This is always possible since $my'-\eta>0$ is even. Hence (3) is invertible on each stratum $a$. The stated predecessor property follows by applying $\pi^{-1}$ to the ordinary predecessors.

**Isometry.** For fixed $b$ two $u$'s differing first before the cut still first differ there after the scan. If their low parts agree, the cut and $q$ agree, and the first differing digit in the high parts is preserved by odd multiplication. Thus $u\mapsto F$ preserves valuations of differences. Passing to $y'$ preserves those of $y$ when $b$ agrees. For distinct $b$ the valuation on either side is the smaller $b$, by subtraction in (3) with fixed $a$. For distinct $a$ the same argument applies directly to $\pi$. Even numbers cause no difficulty. Also $\pi(x)+1$ has the same valuation as $x+1$. On a changed stratum $y'-y$ is even, proving the stated divisibility of $W-T$.

For two distinct inputs of equal parity, one $W$ step reduces the valuation of their difference by exactly one. Different parities already distinguish their first digits. This proves the parity bijection. At odd $x$ we have $v_2(W(x)+1)=a-1$, so the first odd run has exactly its ordinary length. In particular any start seeing no run of $A$ odd departures under $T$ through date $s+A$ follows the same first $s$ steps under $W$.

**Size and memory.** From (2) we have $u/32\le F\le32m u$. Indeed $F/H$ lies between $1/32+mh$ and $m(h+1)$, and $u/H$ lies between $1/32+h$ and $1+h$. Use
$$
 2^{a+b-2}u\le x<2^{a+b}u,\qquad
 W(x)+1=3\cdot2^{a-1}(2^b F+\eta)/m
$$
and $W(x)\ge(W(x)+1)/2$ to obtain the bounds in §1. They hold on the unchanged branch too. In particular a linear number of iterations costs polynomial time.

For the finite-state assertion, initial runs of ones can be copied as they pass. Compare $a$ with the fixed $A$ by a saturating counter. On the $y$ stream one computes $2^bF$ by skipping the low zeros of $y+1$ and running the scan on the remaining digits. One can maintain $2^b,H,t'$ modulo $m$ and compute $q$ at the cut by a fixed finite table. Multiplication and addition need only finite carry. Division of a known multiple by a fixed odd $m$ also uses finite carry, choosing each next quotient digit by parity. For the inverse one starts with $my'-\eta$, then uses the inverse scan and high quotient above. Addition or subtraction of one and the shifts surrounding an initial run have the same streaming implementations. Equivalently, the input starts with $a$ ones followed by a zero, after which one recovers the rest of the odd $y$ by restoring its low one. The output of $\pi$ starts with exactly that same prefix. The zero extension convention allows the output to finish above the last nonzero input digit.

## 4. Programming one scan per gate

Use a topologically ordered NAND circuit with $g_0\ge1$ gates and output at the last gate. This version of circuit value is P-complete. For the hardness direction one can unroll a polynomial-time single-tape machine into a polynomial space-time array of cells. Encode the tape symbol and optional head and control at each site. A fixed Boolean function of the preceding three sites updates each site, and fixed NAND subcircuits implement the functions. Initialize with input literals and constants, freeze halting configurations and take the accepting state test at the end. Time, position, local gate and wire indices take logarithmic space, including enumeration of the final OR.

Allow $g_0\le g\le g_0+4$ regular scans with empty extra dates, then one terminal scan. Assign each circuit wire a record, also giving the final output a record with no read date. Order records by source date, using date 0 for input bits. The final output record goes last. A record consists of a reset, two $d$-bit little-endian counters using opcodes 1 and 2 respectively, and one value cell. Take $d=\ell(g_0+5)$. For a wire from date $i$ to date $j$ initialize its counters to $-i,-j\bmod 2^d$, using $j=0$ for the final output. The value cell starts with the input bit when $i=0$ and zero otherwise. Reset payloads may be zero.

Use the $b=4$ scan. The two symbols of every logical bit $z$ encode $z,1-z$ in that order, **except the last payload**, whose special encoding appears below. Each scan adds one modulo $2^d$ to both counters in every record, leaving their overflow bits in $w,r$. Because $g+1<2^d$, a positive date fires once, and date 0 never fires. On scan $j\le g_0$ the two incoming values are read before any outgoing value is written. Induction on $j$ gives their AND in $c$ and its complement written into each fresh output cell. Separate records allow fanout. On the final payload the flip is therefore requested exactly once if the answer is 1, and never if the answer is 0. Empty dates have no events.

## 5. Consuming symbols and reading parity exactly at the bit length

For $a\ge A,\ b\ge1$ a block starts at $x=2^a(2^b u-1)-1$, with $u$ odd. Every regular step reduces $a$ by one, preserves $b$, and replaces $u$ by $F$. At $a=A$ the terminal step and the remaining $A-1$ ordinary odd steps give $2^b F$ by (3). Exactly $b$ halvings follow. Thus a block executes $a-A+1$ scans and consumes $a+b$ steps, with parity word $1^a0^b$. The high argument of the scan changes by $h\mapsto mh+q$ each time.

Let $D(a,b)$ be the string of $a+b$ digits $1^{a-1}0\,1^{b-1}0$, in read order. The identity
$$
  1+2\left(D(a,b)+2^{a+b}v\right)
             =2^a(2^b(1+2v)-1)-1                                     \tag{4}
$$
treats the digit string as an integer. Put $p=A+3$. The ordinary symbols of §2 are exactly
$$
     D_0=D(A,3),\qquad D_1=D(A+1,2).
$$
Their four-bit fields are 6 and 5 respectively. Reading a block that starts with the low one followed by either symbol takes $p$ steps. Since $b=2,3$, all remaining symbols through the scanned ending are copied. Formula (4) provides the low one again. Every logical pair has the same step count $2p$ and odd count $2A+1$ in either order.

Let $N$ be the even number of ordinary symbols up to, but excluding, the last payload. For the parity launch take $g=g_0,\ a=A+g$. Form $u$ with one low one, the $N$ ordinary symbols, then $A-1$ ones. The following zero padding gives the last payload four-bit field $f=0$. Put
$$
                      X=2^a(2^4u-1)-1 .
$$
The first block computes the circuit. The final payload field becomes 3 on a 1 answer, and stays 0 on a 0 answer. Both fields stop the scan. The $N$ ordinary symbols are then consumed on schedule. The new low one and the $A-1$ ones give exactly $A$ initial odd departures if the field is 0 and at least $A+1$ if it is 3. After $A$ steps the parity is therefore the circuit answer. The launch length is exactly
$$
                   n=a+4+Np+A,
$$
since the uncomputed payload ended with $A-1$ ones. This proves P-hardness at date $n$ using a logspace encoder consisting of bit fields and counters.

## 6. A descent launch with small relative corrections

For descent, take the final NAND value to be the **complement** of the desired YES bit, by appending one gate if needed. Keep the same ordinary symbols. Choose $g$ in the allowed range, writing
$$
 \begin{aligned}
 a &= A+g,\qquad Q=a+(2A+1)N/2+A,\\
 K&=\ell(3^Q),\qquad \rho=3^Q/2^K,\qquad
 B=K-(a+4+Np+A),
 \end{aligned}
$$
so that $\rho\in[7/10,19/20]$. The width $d$, hence $N$, is independent of that choice. Increasing $g$ by one sends a ratio $r\in[1/2,1)$ to $3r/2$ for $r<2/3$, and $3r/4$ otherwise. The stated interval is reached within four increments. Since $\log_2 3>3/2$, we have
$$
                  B>(a+A)/2-4+(A/2-9/4)N>6 .
$$

The last payload now starts as $D(A,B)$ and can flip to $D(A+1,B-1)$. Their four-bit fields are 14 and 13. The remaining $B-4$ ones and the zero after them agree. This is precisely the extended ending of §2. Use
$$
 C=2A+8,\qquad L=A+2C(A+K+3)+2,\qquad h_0=2^K,\qquad
 u_*=(2^L-1)+2^{L+2}h_0 .
$$
Form $u$ with a low one, the $N$ ordinary symbols, $D(A,B)$, and then the digits of $\lfloor u_*/2\rfloor$. The extended scan thus copies the final run of $L-1$ ones, its zero and the next bit, also zero. Its high argument is $h_0$. Set $X=2^a(2^4u-1)-1$. Its length is
$$
                         n=K+L+K+3.                                   \tag{5}
$$
The reduction uses only counters, copying and the leading bits of powers of three of polynomial bit length. For the latter use [Hesse, Allender and Barrington, uniform threshold arithmetic][hab] for iterated multiplication. Evaluating constant-depth uniform circuits gate by gate with counters at each level takes logarithmic space. Thus the reduction is deterministic logspace. In both encoders the only data-dependent launch digits are at the input value cells.

**Tracking the high part.** The initial block computes the circuit, the next $N$ blocks consume the ordinary symbols, and the last block consumes the final payload. The last $b$ equals $B$ or $B-1$, so that block copies the $L$ ones, zero and header of its $u$ argument by the $b\ge5$ mode. At each transition to a new block, (4) strips its first symbol from the low description and leaves the same high argument for the next scan. More precisely, the cut above the currently scanned low digits always lies just after the fixed header. The implicit low one in (4) is restored each time. Exactly the consumed number of positions is removed below the high part. The field switch $14\leftrightarrow13$ preserves the combined width $A+B$.

Each scan replaces $h$ by $mh+q$ with $0\le q<m$. Within a block the product of the $m$'s is exactly 3 to the number of odd departures in that block. Consequently at any block boundary of date $s\le K$ and odd count $j$ the state has form
$$
             2^{K+L+2-s}h_s+r_s,\qquad
  3^j h_0\le h_s<3^j(h_0+1),\qquad 0\le r_s<2^{K+L+2-s}.              \tag{6}
$$
The $h$ at each intermediate active scan is at least $h_0$ too.

For such a scan, $(t'+Hq)/m$ and $t$ both lie in $[0,H)$. Thus $|y'-y|\le2^b H+2$ in (3), and
$$
       |W(x)-T(x)|=3\cdot2^{a-1}|y'-y|
             \le3\cdot2^{a+b} H,\qquad
       x\ge 2^{a+b}H(h-1).
$$
Here $a,b$ are the **current** block parameters. This proves (1) since $h\ge 2^K\ge4$. Every odd step through these blocks strictly increases the state. Each block therefore achieves its minimum at one of its endpoints.

**Decision.** The initial block has multiplier $3^a/2^{a+4}$, and each ordinary symbol block has multiplier at least $3^A/2^{A+3}$. Both exceed 2 for $A\ge8,\ a\ge9$. By (6) every completed block before the last ends above $X$. At date $K$ the odd count is $Q$ on YES and $Q+1$ on NO. For $Y=W^K(X)$, (6) gives
$$
 \begin{array}{ll}
 \rho\,h_0/(h_0+1)<Y/X<\rho\,(h_0+1)/h_0 &\text{on YES},\\
 Y/X>3\rho\,h_0/(h_0+1)&\text{on NO}.
 \end{array}
$$
This puts YES strictly between $1/2$ and 1 and NO strictly above 1, using $K\ge6$. The preceding state was $2Y$, which proves the first drop assertion for YES.

**The remaining deadline matters.** On NO the state $Y$ has the form $(2^L-1)+2^{L+2}h_K$, by the copied ending. In its decomposition as a new launch we have $a'=L,\ y'=1+4h_K,\ b'=1$. For $b'=1$ the regular rule has $F=3u+2$ and the new odd factor after one step is $3y'+6$. This preserves $b'=1$ and increases the full state by a factor greater than $3/2$. There are $L-A$ such steps. The remaining $A+K+3$ steps each retain at least the fraction $2^{-C}$ of the current state by §1. Our choice gives
$$
                     (3/2)^{L-A}>2^{C(A+K+3)}.
$$
No step through date $n$ can drop below $X$. This completes the reduction. The proof after $K$ uses growth bounds and makes no claim of exponential relative closeness there.

## 7. What the example tests

The odd permutation changes which predecessor attaches to which target. It preserves the number and branch types of predecessors at each target, with no claim about larger predecessor trees. Both reductions rely on **rewriting the unread low digits while keeping the same schedule for each pair**. A proof exploiting only parity coding, immediate branching or even finite-state implementability would have to account for these examples. For ordinary $T$, a fixed parity segment has a fixed affine action. Simulating the pair rewrite there remains open.

Run **python3 -B check_machine.py** from this directory. The bounded replay checks both inverse directions, sampled valuation identities, complete parity periods through length 12 at three thresholds, all 16 four-bit fields at a payload, and both kinds of circuit launch. Add **--full** for all 96 parity launches. The program iterates the parity runs directly, checks (1) through the decisive date on descent runs, and batches the long regular reserve on NO using the exact affine recurrence. The sample is finite evidence only.

[sparse]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/SPARSE.md
[one]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/ONE_UNIT.md
[three]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/THREE.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
