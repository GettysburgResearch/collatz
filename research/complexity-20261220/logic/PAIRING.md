# Matching a hard computation to an ordinary trajectory

**PROPOSED.** Use the fixed map $W$ of [Machine](MACHINE.md) and the ordinary shortcut $T$. The results separate an exact distributional comparison from the cost of constructing the corresponding input. No analytic or conjectural input on ordinary Collatz dynamics is used.

For $n$-bit positive integers put
$$
                    H=\lfloor 3n/4\rfloor,\qquad h=\lfloor n/5\rfloor.
$$
Define $P_n(X)$ as the unique $n$-bit launch with the same high $n-H$ digits as $X$ whose first $H$ **ordinary** departure parities agree with those of $W$ from $X$. This is a permutation within each aligned block of $2^H$ inputs by exact parity coding. Let $\delta_S(x)$ be the first date of strict descent under $S$ within $\ell(x)$ steps, with the extra value $\infty$ when there is none.

1. On **every** such block, for uniform $X$ and $Y=P_n(X)$,
   $$
                 \Pr[\delta_W(X)\ne\delta_T(Y)]\le 2^{-\Omega(n)}.       \tag{1}
   $$
   In particular the distributions of the first dates, including the no-drop atom, are exponentially close in total variation on the same block.
2. On the NAND encodings in Machine §6 the dates agree deterministically. The ordinary partner gives the requested Boolean answer by its own bit-length deadline.
3. Computing that partner is already P-hard under logspace metric reductions. The decoder uses **only its low $2K$ bits**, where $K$ is the decisive date in Machine §6. It never evaluates an ordinary trajectory. Even a different procedure returning any start with the correct first $2K$ parities has the same lower bound.

The uniform statement (1) does not explain how to find an individual partner. The lower bound in part 3 locates a difficulty in using the parity bijection as a shortcut to P-hardness for $T$.

## 1. Comparison on each high-digit block

For $s\le h$, the residue of $W^s X$ modulo $2^{H-s}$ is uniform on each block. In fact the first $s$ parities and that residue form a bijective coordinate system on the block. The remaining $H-s$ parities are equivalent to the residue by the coding property.

In the notation of [Guard §1](GUARD.md), an active step with $D>\lfloor n/2\rfloor$ requires its input to have no adjacent zeros in the first $\lfloor n/2\rfloor-4$ low digits. Those digits are uniform for $s\le h$ when $n$ is large. Testing disjoint pairs and taking a union bound shows that any such step before $h$ has probability at most
$$
            h(3/4)^{\lfloor(\lfloor n/2\rfloor-4)/2\rfloor}
                           =2^{-\Omega(n)} .
$$
Outside this event, all states at dates $s\le h$ have size at least $2^{n-1-s}$. To see the induction, the high argument at any active step is at least $2^{n-1-s-\lfloor n/2\rfloor}$ by the input lower bound. Guard (2) makes the relative correction $O(2^{-3n/10})$, so an odd step increases the state and an even step halves. The ordinary trajectory has the same size lower bound trivially.

For both trajectories the ratios to their respective launches up to date $h$ are consequently
$$
          3^{q_s}2^{-s}\big(1+O(n2^{-3n/10})\big)
$$
with $q_s$ the shared odd count. This follows by multiplying the step ratios, including the ordinary odd additive term. For $s\ge1$ the linear multiplier differs from 1 by at least $2^{-s}$. Multipliers in $[1/2,2]$ therefore decide the comparison with 1 correctly for large $n$ and the others do so immediately. Thus the trajectories agree about the first drop up to $h$.

The only remaining possibility for different dates is that the linear multiplier has not dropped by $h$. This implies $q_h\ge h/\log_2 3$. The count is exactly fair binomial by the parity bijection, so this tail costs $2^{-\Omega(n)}$. This proves (1). The argument uses the syntax fact from Guard, independently of its high-digit selection result.

## 2. The ordinary partner on programmed inputs

Use the notation of Machine §6. There $n=2K+L+3$, $L=A+2(2A+8)(A+K+3)+2$, so
$$
                        K<n/48,\qquad 2K\le H<K+L.
$$
The matched ordinary path has the same parities through the decisive date $K$ and then at least $H-K$ consecutive odd departures. Its linear multiplier up to $K$ is above 1 at all earlier positive dates, by the block multipliers and the fact that each block rises and then falls. At $K$ it is $\rho\in[.7,.95]$ on YES and $3\rho$ on NO.

For a length-$K$ word with count $q$ an ordinary endpoint satisfies
$$
                   2^K T^K(Y)=3^q Y+C,\qquad 0\le C<3^K,
$$
where appending an even step leaves $C$ unchanged and appending an odd step at zero-based position $i$ changes $C$ to $3C+2^i$. The upper bound follows by comparison with the all-odd word. The additive error relative to $Y$ is at most $(3/2)^K/2^{n-1}$, much less than $1/20$ at the stated sizes. YES therefore drops for the first time at $K$. On NO the trajectory grows by at least $(3/2)^{H-K}$ over the subsequent odd run. This is more than $2^{n-H}$, since $\log_2(3/2)>1/2$, $H\ge3n/4-1$ and $K<n/48$. Even repeated halvings cannot cause a drop through $n$.

## 3. Decoding the output from one ordinary residue

We impose the harmless extra choice
$$
                             6\nmid B+1.                               \tag{2}
$$
Here $B$ is the final halving length on YES. The five candidate values of $g$ in Machine §6 always admit this. Indeed put $\alpha=\log_2(3/2)$, so $1/2<\alpha<3/5$. On the circle of logarithms the five offsets in sorted order are
$$
                       0,\quad 2\alpha-1,\quad4\alpha-2,\quad
                       \alpha,\quad3\alpha-1 .
$$
The largest sum of two neighboring cyclic gaps is $1-\alpha$. The allowed arc has length $\log_2(19/14)>1-\alpha$, so contains at least two points. Two good dates yield different $B$ values. For a gap of at least two this follows because $B$ grows by the integer crossings of a rotation lifted at rate $\alpha>1/2$. For adjacent dates it follows because a good ratio is above $2/3$ and the next ratio is multiplied by $3/4$, increasing $K$ by two while $a$ increases by one. Across all five dates $B$ changes by at most three. Hence at least one good date satisfies (2).

Write $z=0$ on YES and $z=1$ on NO. Let $Y$ be **any positive integer** with the required first $2K$ ordinary parities, with no high-digit constraint. Its count at $K$ is $Q+z$. Its last two odd departures before $K$ are consecutive, at positions $K-B-2+z,\ K-B-1+z$. Its next $K$ departures are odd. Since $T^K(Y)+1$ is divisible by $2^K$, the actual intercept is recovered by the true candidate in
$$
           C_i=[-2^K-3^{Q+i}Y]_{2^{2K}},\qquad i=0,1 ,
$$
where brackets denote least nonnegative residue. Indeed the true intercept is below $3^K<2^{2K}$. Test both candidates by
$$
        C_i<3^K,\qquad C_i\equiv5\cdot 2^{K-B-2+i}\pmod9 .              \tag{3}
$$
The true one passes, since all but the last two odd contributions vanish modulo 9. If both passed, the identity $C_1\equiv3C_0+2^{K+1}\bmod 2^{2K}$ would be an exact equality by the size bounds, using $K\ge 8$. But (3) would then force
$$
               2^{K+1}=C_1-3C_0\equiv 2^{K-B}\pmod9,
$$
contrary to (2), since 2 has order 6 modulo 9. This recovers the NAND output with only uniform arithmetic on $Y\bmod 2^{2K}$ and the known circuit size parameters.

Thus an arbitrary P computation reduces to one evaluation of the matching function with deterministic logspace preprocessing and postprocessing. Conversely $P_n$ is polynomial-time computable. Iterate $W$ for $H$ steps, accumulate the ordinary intercept on its parity word and solve $3^qY+C\equiv0\bmod 2^H$. The unique solution gives the required low bits by the ordinary parity bijection. This proves the function lower bound. It imposes no lower bound on obtaining a **different** ordinary encoding that only has to match the Boolean decision.

Run **python3 -B check_pairing.py** for complete block matches at lengths 8 through 13 and both answer branches at $K=1942$. The large tests replay the first $K$ ordinary steps and use the exact all-odd formula for the matched continuation. The checker also includes the two answer branches of §4 and the 28 pairs of different three-bit left inputs in §5, scanning the low fields and computing the pair intercepts directly in that last test.

## 4. Even if the total count is supplied for free

Here is a variant of the matching lower bound in which the matched count is independent of **all** wire values, including the output. It does not require (2). This variant concerns matching alone.

Use the program in Machine §4, this time giving the final payload a complete ordinary pair $D_z,D_{1-z}$, starting at $z=0$. Follow the pair with $D(A,6)$ as the first symbol of a fresh opcode, so this extended ending never flips. Use $g=g_0$. Let $N'$ count all ordinary symbols including the completed output pair. Put
$$
   S=a+4+N'p,\qquad K=S+A+6,\qquad
   Q=a+(2A+1)N'/2+A .
$$
After the ending put the reserve from Machine §6 with $L=4K$ and $h_0=1$. Then $H\ge2K$. Each complete pair makes its fixed contribution, independent of order. Thus the first $K$ steps have **known count $Q$** and the next $K$ steps are all odd. The entire count at each pair boundary is known in advance.

For any ordinary launch $Y$ matching those first $2K$ parities, compute
$$
       C=[-2^K-3^QY]_{2^{2K}},\qquad
       C'=\frac{C-2^S(3^A-2^A)}{3^A}.
$$
As before, $C$ is the actual length-$K$ intercept. The last block is $A$ consecutive odds followed by six halvings, so $C'$ is the length-$S$ intercept. The last ordinary symbol $D_{1-z}$ ends with $2+z$ halvings. Its last odd position is $S-3-z$, whence
$$
                  C'\equiv 2^{S-3-z}\pmod3.
$$
This distinguishes $z=0,1$ by logspace arithmetic. In this variant even knowing the common count at every pair boundary leaves the hard bit in the ordering of the runs.

## 5. An unconditional memory lower bound for matching

Consider a deterministic machine reading the $n$ launch digits once from low to high. It may append output digits in that order at any time, without reading its output back. It must produce the low $2K$ digits of any ordinary match for the first $2K$ parities on the programmed inputs of §4. Even with arbitrary time between digits and length-dependent transition tables, its working memory must be
$$
                            \Omega_A(n/\log n)
$$
bits on an infinite sequence of lengths. Memory counts all internal state. This rules out a fixed finite-state transduction for the parity match. The conclusion concerns constructing the match, with no such assertion for ordinary prediction.

Take two strings $x,y$ of length $m$. The first $m$ gates are $z_i=\operatorname{NAND}(x_i,y_i)$, and the next $m$ are $\operatorname{NAND}(z_i,z_i)$ in order. Use the last gate as output. Order the date-zero records with all $x$ wires before all $y$ wires. The input prefix through the last $x$ record depends on $x$ alone. The rest of the input depends on $y$ alone. All counters and the total length are fixed. There are $O(m)$ wires with $\Theta(\log m)$ bits per record, hence $n=\Theta_A(m\log m)$.

Suppose distinct $x,x'$ give the same state at this cut and the same number of digits already emitted, capped at $2K$. Let $Y(x,y)$ denote the integer represented by the low $2K$ output digits. For every $y$ the mixed difference
$$
   \Delta Y=Y(x,y)-Y(x',y)-Y(x,0)+Y(x',0)
$$
vanishes. Indeed the prefix contribution cancels between the two suffix choices, and for each suffix the later output is identical. Since the count $Q$ is fixed, §4 then implies $\Delta C\equiv0\bmod 2^{2K}$ for the intercepts of the first $K$ parities.

Choose $i$ with $x_i\ne x'_i$ and take $y$ supported just at $i$. To evaluate $\Delta C$, partition the parity word into the fixed initial and final blocks and the ordinary symbol pairs in between. A pair starting at date $s$ contributes $2^s3^r C_{\rm pair}$ to $C$, where the number $r$ of odd departures **after** the pair is independent of all data. The two possible pair intercepts differ by a number of valuation exactly $A$. In fact both words have the same count, their first different departure is at index $A$, and their launch residues for $T$ are the negatives of their intercepts divided by the same odd power of three modulo $2^{2p}$. Use exact parity coding for $T$.

Thus each pair contributes a fixed term plus its logical bit times a coefficient of valuation $s+A$. The only data-dependent bits in the scanned symbols are input values and written gate values. Input values have zero mixed difference. The two wire copies of $z_i$ each have mixed difference $x'_i-x_i=\pm1$, and other first-layer gates have zero mixed difference. Any dependent final payload comes later. The earliest nonzero contribution therefore has valuation $s+A<K$, and all later contributions have larger valuation. This contradicts the congruence for $\Delta C$.

There must be at least $2^m/(2K+1)$ different states at the cut, proving the claim. Unlike a counting argument based on the number of possible parity words, the proof uses a specific interaction of the two parts of the tape. It needs neither a separation of complexity classes nor a bound on computation time.
