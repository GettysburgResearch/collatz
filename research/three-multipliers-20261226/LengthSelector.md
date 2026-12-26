# One fixed length-dependent addend with two P-complete deadlines and two undecidable orbit questions

**PROPOSED.** Fix rational $0<\epsilon<1$. There is a single total map on positive ordinary integers
$$
 F(x)=
 \begin{cases}
 x/2 & x\equiv0\bmod2,\\
 (3x+1)/2 & x\equiv1\bmod4,\\
 (3x+B(\ell(x)))/2 & x\equiv3\bmod4 ,
 \end{cases}
$$
where $\ell$ is binary length. All $B(m)$ are positive odd integers. They depend only on the length, and are computable in uniform $\mathrm{TC}^0$ from the unary length. They satisfy
$$
 B(m)\equiv 1\pmod{3\cdot2^{\lceil m^{1-\epsilon}\rceil}},\qquad
 \ell(B(m))\le m+O(\sqrt m+1).
$$

1. **The two questions** “is $F^n(X)$ odd?” and “does any $F^j(X)<X$ for $1\le j\le n$?”, with $n=\ell(X)$, are P-complete under deterministic logspace many-one reductions. On the reduction inputs **the two answers coincide**. The same reduction also works for a binary parameter $B$ held fixed through the entire orbit, with no length test.
2. **Both reaching 1 and orbit finiteness are halting-complete** under computable many-one reductions for this one map. On the unbounded reduction the alternative to halting is escape to infinity.
3. At *every* launch of length $n$, at least the first $\lceil n^{1-\epsilon}\rceil$ departure parities agree with the ordinary shortcut. All odd outputs are $2\bmod3$. We do not claim preservation of the odd predecessor counts.

The length test is essential to this construction. The map is outside the class of finitely many affine formulas chosen by one fixed modulus. Its high digits can change substantially. The arbitrarily long agreement assertion is pointwise across all input words at each length.

**Source and dependence.** Use the placement in [Broadcast §2](Broadcast.md), adapted from [Mo Li, §§2–4](https://hexagonmath.org/pdf/2612.06924v1). The work here changes the slots, attains an addend congruent to 1 through many digits, makes the actual binary length serve both deadlines and constructs a single length-dependent rule. The proof needs no hardness claim for ordinary Collatz. All arithmetic circuits below use [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9).

## 1. A local identity at the ordinary addend

First fix the parameter $B$ for a whole calculation and write this map as $G_B$. Assume $B\equiv1\bmod4$. Its initial parity cylinders through any $k$ steps correspond bijectively to residues modulo $2^k$. Indeed, on matching parities the odd inputs also use the same rule whenever the states agree modulo four. Two inputs differing by $2^j$ have difference $2\cdot3^q$ at date $j-1$ for $j\ge1$, and after one more step have odd difference even if the addend changes, since $(B-1)/2$ is even. Thus the next digit selects the next parity. We can also check the following words directly by low-digit substitution.

Use $Z=27x$, $q=512/27$ and slots of nine steps with three odd departures. In the absence of a change the offset for odd positions $(r,s,t)$ is $9\cdot2^r+3\cdot2^s+2^t$. We use

| Name | Odd positions | Offset at $B=1$ | Uses of the $B$ branch |
|---|---|---|---|
| $p_0$ | 1, 2, 4 | 46 | One, at 1 |
| $p_1$ | 0, 3, 6 | 97 | None |
| $p_2$ | 2, 4, 6 | 148 | None |

The offsets form an arithmetic progression with difference 51. On odd inputs the next state is odd exactly for $3\bmod4$. The words and their permitted shifts end with an even departure. Thus the table of uses follows from adjacent odd letters. In the first row the actual offset increases by $18(B-1)$, from the factor $2^1$ and the remaining two odd steps. Each resulting $p$ acts by $Z\mapsto (Z+p)/q$. For a word to occur its input is uniquely determined modulo 512 by $Z+p\equiv0\bmod512$.

Use $H\equiv63\bmod64$, locations $t_i$ all odd, delays $D$ all even and at least four, and last gate unary at $H$ as in Broadcast. Put
$$
 n=9H+8,\qquad S=\sum_{d\in D}q^d .
$$
Choose $B$ in $[2^{n+14},2^{n+14}+3\cdot2^n)$ by
$$
            B\equiv 1-\tfrac{17}{6}S\bmod 2^n,\qquad
            B\equiv1\bmod3.                                  \tag{1}
$$
The division by two is exact before taking the residue. Consequently $18(B-1)\equiv-51S\bmod 2^n$ and $v_2(B-1)=9\min D-1$. The latter holds since the minimal delay is unique and $\min D\le H$. The pulse weights are in the scaled coordinate $Z$.

## 2. Keeping the orbit high during the computation

For a vertex use digit $-46-51z$ with $z$ the number of received true pulses, adding one fictitious pulse for a false input source. If $z=0$ the first row fires and broadcasts one pulse at every delay. If $z=1,2$ the other two rows cancel the digit exactly. Ordinary unused odd slots use $-97-51z$ for $z=0,1$. Paired unused odd slots use $-194-51z$ for $z=0,2$. They use the last two rows with positions increased by one, so their last odd departure is at most 7.

Use every even slot before $H-1$ as a forced firing, and use $H-1$ as an ordinary nonfiring slot with zero net input. Because the delays are even, these auxiliary pulses never reach a circuit location. In the initial digit for even $j$, add $51\#\{d\in D:d\le j\}$ to $-46$ or to $-97$ respectively. This cancels all earlier auxiliary transmissions, independently of the answer. The final two slots $H-2,H-1$ do not fire. In fact $H-2$ is not a vertex because the spacing is at least four.

Let $C_j$ be these initial digits, including only known adjustments, and $L=\sum_{j=0}^{H-1} q^j C_j$. Define the reference launch modulo $2^{n+1}$ by
$$
                R=\frac{4L-27(3B+2)}{243} \pmod {2^{n+1}}.
$$
The first digit is $-46$ so $L/27$ is even. The launch $X=R+2^{9H+2}k$ is $3\bmod4$ and has an initial exceptional odd followed by an ordinary odd, giving
$$
             Y_0=G_B^2(X)=(9X+3B+2)/4 .
$$
Indeed $3X+B\equiv2\bmod8$ by the evenness just noted. The next input is therefore $1\bmod4$. Now $27Y_0$ has the required initial digits with the extra high lift.

Write $Y_j=G_B^{2+9j}(X)$ and let $z\in\{0,1\}$ be the final gate's incoming pulse count. Then
$$
             Y_H\equiv 3^{3H+2} k-\frac{17}{9}z\pmod {128}.   \tag{2}
$$
To verify this invariant, work at boundary $j$ modulo $2^{9(H-j)+7}$. The digit sum has been shifted by $j$ powers of $q$, with $-51$ entered for every earlier transmission to a remaining slot, including $H$. Each firing adds $-51S$ before division by $q$, so the pulse at delay $d$ has exactly coefficient $-51$ at its intended location. The other rows cancel their digit. All contributions strictly past $H$ vanish at the stated precision since nine bits exceed seven. The launch increment is multiplied by $9/4$ and then by $(27/512)^H$. This proves (2). No unknown pulse count is required by the constructor.

## 3. Both tests at one deadline

Write $s=3^{3H+2}k\bmod128$. For $H\equiv63\bmod64$, $3^{3H+2}=1/3\bmod128$. The residues of $k\bmod128$ for which $s$ is a multiple of four, $T^6(s)$ odd and $T^6(s-17/9)$ even, are
$$
               8,12,32,60,64,80,92,100,104,108,116.
$$
Here and throughout a rational argument in a residue test denotes its representative modulo the indicated power of two. These 128 tests are reproduced in the code. The largest cyclic gap is 28. Choose
$$
       X=(R\bmod 2^{9H+2})+c\,2^{9H+2},\qquad 32\le c<64 .
$$
These choices have exactly $n$ bits and give 32 consecutive possibilities for $k$. We can satisfy all three tests without knowing $z$. At the tail, $B\equiv1\bmod128$ makes six-step parity ordinary. Hence $G_B^n(X)$ is odd exactly when $z=0$, the true unary output.

To check descent, the scale is important. We have $16384<B/X<32774$ and $0.75 B<Y_0<0.751B$. Put $\rho=27/512$, $U=18/512$. Every slot maps
$$
               Y_{j+1}=\rho Y_j + p/512+ f U (B-1)
$$
with $0<p\le296$ and $f=0$ or 1. A firing leaves at least $UB$, since $p=46$ when firing. Every even auxiliary slot except the last fires. At its entrance after the first such slot we therefore have at least $\rho UB$, and it takes a single halving before the refresh. The exceptional step then gives at least $B/2$. The remaining seven steps leave at least $B/256$ at every intermediate date. For an odd-indexed slot, even division by $2^9$ from $UB$ stays above $X$ since $16384 U/512>1$. The initial two odd steps are both above $X$ as well.

For the last slot $H-1$, the word is $p_1$. Its smallest prefix multiplier, including the endpoint, is $\rho$. Thus every state in this slot is at least $\rho^2 UB>X$. For the upper bound, iteration of $Y_{j+1}/B\le\rho Y_j/B+U+1/B$ gives $Y_j/B<0.04$ for $j\ge3$. The last two slots do not fire, so
$$
          X<Y_H<0.04\,\rho^2 B+2<4X .
$$
If $z=0$, two halvings now force a strict drop. If $z=1$, the residue is $3\bmod4$ since $17/9\equiv1\bmod4$. One exceptional step gives at least $B/2$, and even five more halvings stay above $X$. Thus the two deadline answers coincide. Every state through the deadline has bit length in $[n-10,n+21]$. For the upper side one may use a factor $3/2$ and an addition of $B/2$ per step inside a slot of length at most nine, starting below $B$. For the lower side only the final six departures could take a state below $X$.

## 4. A fixed length schedule for all circuit instances

Choose a fixed polynomial-time single-tape decider for a P-complete language. At each source size $l$, unroll it as in Broadcast §6, with a frozen final answer at a fixed site and an extra pair of NOT gates. The normalized circuit and its number of gates depend only on $l$. Its wiring can be generated in uniform threshold depth. In more detail, use a rectangular time-by-tape array with a fixed finite gate pattern at each location. Each edge uses fixed offsets and index arithmetic. Feed initial symbols from external Boolean sources, using distinct sources even for repeated constants, and use the same local pattern on boundary cells with fixed exterior inputs. The fan-out normalization is local counting, ranking and prefix sums over the original incidences. Output indices are computed by adding the sizes of earlier split lists. All slot labels, adjacencies, equalities and counts of the possible paired locations are polynomially bounded and can be generated by parallel arithmetic and comparisons. No circuit value is used to generate them.

For definiteness, let the maximal unscaled label be at most $(l+2)^r$ for fixed integer $r$ and all large $l$. Set
$$
 b=4(l+2)^e,\qquad H=64(l+2)^c-1,\qquad n_l=9H+8 .
$$
Choose integers $c,e$ with $c>e+r$ and $e>c(1-\epsilon)$. These inequalities can be met by taking $c$ large. Place the last label at $H$ and work backwards at spacing $b$, leaving empty slots initially as needed. In the length interval $[n_l-10,n_l+21]$ use exactly (1) for every $B(m)$. These intervals are disjoint above a fixed cutoff. Since $\min D\ge b$, they satisfy the claimed congruences throughout each interval for all large $l$. Finitely many source sizes can be padded before reduction.

For a unary length $m$ try all candidate sizes $l\le m$ in parallel. Formula (1) uses polynomial-size arithmetic, including inverse odd denominators computed as in Broadcast §5. This is uniform $\mathrm{TC}^0$. The launch and the finite tail selection have logspace implementations by the same argument. All simulated steps remain within their own interval by §3. For the parameter version we simply supply the one fixed $B$ on that interval as part of the input.


## 5. Adding halting without a second argument

So far the construction uses only lengths near $n_l\equiv63\bmod64$. Reserve lengths
$$
                    m=192j+27,\qquad j\ge1
$$
for the unbounded question. They miss every circuit interval, since the offsets from 63 modulo 64 to 27 are 28 and $-36$. For such a length set $k=v_2(j)$ and $\Delta=384\cdot2^k$. The next reserved length on the same track is $m+\Delta$. Indeed $j$ increases by $2^{k+1}$, preserving its valuation. Use a track only from its first length satisfying $m\ge\Delta^2$ and a common fixed lower bound large enough that $m-3\ge\lceil m^{1-\epsilon}\rceil$ thereafter. Each natural $k$ occurs at arbitrarily large eligible lengths. At all unused lengths put $B(m)=1$.

Fix a universal machine on integer inputs. At $m$ on track $k$ ask if the machine on $k$ has halted within $\lfloor\log_2 m\rfloor$ steps. Call a positive answer a release. Let $s$ count how many track transitions remain up to the first release at or after $m$, with $s=0$ on release and $s=\infty$ if none exists. This notation does not require a halting oracle in the construction below.

The representative $U_m$ is an $m$-bit integer. On release choose
$$
                  U_m=(2^{m+1}-1)/3 .
$$
Here $m\equiv3\bmod6$. Thus $U_m\equiv2\bmod3$ and $U_m\equiv1\bmod4$, and its next value is $2^m$. At a nonrelease choose the least $m$-bit integer satisfying
$$
 U_m\equiv2\bmod3,\qquad
 U_m\equiv(2/3)^{s+1}-1\pmod{2^{m-3}} .                     \tag{3}
$$
Use residue $-1$ for infinity. The interval has four whole residue periods of length $2^{m-3}$, so a simultaneous solution exists. It is $3\bmod4$ as $s\ge1$. The release formula also satisfies (3) at $s=0$, since $2/3-1=-1/3$.

At a nonrelease use
$$
                      B(m)=2U_{m+\Delta}-3U_m.                \tag{4}
$$
At a release use $B(m)=1$. Formula (4) is positive because $\Delta\ge384$, and $B(m)<2^{m+\Delta+1}$. Both representatives are $2\bmod3$, so $B(m)\equiv1\bmod3$. Modulo $2^{m-3}$ the countdown at the next length is one less, or still infinite. Consequently
$$
       2\big((2/3)^s-1\big)-3\big((2/3)^{s+1}-1\big)=1 .
$$
For infinity the two powers vanish and the conclusion is the same. This is why the transition can preserve almost all low digits even at a switch to the release path.

To compute (3) only the next $m$ track dates need be inspected. Still more distant releases have exactly the same required residue as no release. The next representative in (4) can be computed the same way. Every tested length is polynomial in $m$ and each required simulation has only $O(\log m)$ steps. For a fixed machine enumerate its polynomially many possible transition-label strings in parallel. Require legal control changes. Compute each tape-head position by summing the earlier moves, and compare each read with the last earlier write there or the initial tape. The input $k$ is known. Existence of an accepting halted transcript and the earliest eligible release date are parallel Boolean tests with threshold arithmetic. These circuits, (3) and (4) are uniform $\mathrm{TC}^0$. At very small lengths the finitely specified rule is used instead. No unbounded future information is read.

Reduce halting by choosing the first eligible $m$ for code $k$ and launching $U_m$. This is an effective reduction with no polynomial-size assertion. On a nonrelease the next state is exactly $U_{m+\Delta}$. On a release the ordinary branch reaches a power of two and then 1. The cycle $1,2$ is unchanged. Thus nonhalting means strict growth of bit lengths forever, and halting gives both properties. Both languages are computably enumerable by simulation.

## 6. Global checks

From any positive argument of length $m$, the next length is at most $m+C\sqrt{m}+C$ for a fixed $C$, by the interval and track definitions. A square-root bound or direct induction gives $O(n^2)$ bits through $n$ steps from $n$ bits. Thus both bounded problems are in P on all inputs. The rule always satisfies $F(x)\ge x/2$. For the parity assertion let $h(m)=\lceil m^{1-\epsilon}\rceil$. One step agrees with $T(x)$ modulo $2^{h(m)-1}$ and the next length is at least $m-1$. As $h$ increases by at most one per digit, induction on the number of requested parities gives agreement through $h(m)$ departures, using the ordinary parity-cylinder property.

At the circuit lengths $B$ is much larger than typical inputs and changes a positive fraction of the states at those lengths. The sparse and small-correction results in [ThreeUnitReturn](ThreeUnitReturn.md) are separate. The two mechanisms here are deliberately separated by length. In particular, no single constant $B$ is proved to have an undecidable reachability problem.

## 7. Finite checks

Run `python3 -B check_length.py` beside [check_broadcast.py](check_broadcast.py). The pilot uses shorter triple-sum labels verified on the example circuits. It checks every high-lift residue, both deadline answers on 16 full trajectories with launches through 20,735 bits, and 66 local track identities. It also follows five adjacent transitions starting above the growth cutoff to a 149,595-bit release representative and checks the next power of two. This last test stipulates the countdown to exercise the arithmetic. It does not implement a universal machine or verify the uniform circuit layouts. All asymptotic assertions are written proofs for review.
