# Universal convergence and P-complete prediction on the same bounded perturbation

**PROPOSED.** On positive integers let $T$ be the ordinary shortcut, and let $m=\ell(x)$ be binary length. For any fixed positive integer $A_0$ there is a **single** map $W=T\circ\pi$ such that

- **every** launch reaches 1,
- $\pi$ is a product of disjoint transpositions of odd arguments, and $|W(x)-T(x)|<2^{48}$ everywhere,
- the number of changed arguments up to $X$ is $O_{A_0}(X/(\log X)^{A_0})$,
- both the step and the odd inverse are computable in uniform $\mathrm{TC}^0$,
- parity at date $m$ and strict drop below $x$ by date $m$ are P-complete under deterministic logspace many-one reductions.

A variant with polynomial-time step has $O(X^{31/32})$ support instead. Both versions retain halving, the odd image and every predecessor count. Initial odd-run lengths can change. No result here decides the corresponding problems for $T$. In particular the construction gives a concrete reason that proving convergence alone need not give a parallel prediction algorithm in the modified class.

The two ingredients are a way to make every unscheduled path descend, and a change to [ConstantCorrection](ConstantCorrection.md) that brings **both** computation outcomes to the same terminal power of two or five times a power of two. This note uses no external first-landing estimate.

## 1. Partners divisible by three

Call a number a unit when it is prime to 3. For **any** permutation of the odd inputs of $T$, an odd step sends the argument to a unit and halving preserves units. Thus after the first odd step all arguments are units forever. We can move a unit source's departure by swapping it with an odd multiple of three. Its partner can play no further role on any orbit after the first odd step.

Use the no-drop marks $S$ of [ThreeFormulas §1](ThreeFormulas.md), with horizon $L(m)=\min(m,C\ell(m))$, $C$ large enough for the requested $A_0$ and at least 5. In the other version use $L(m)=m$. The test is made on ordinary $T$ even when the rule being defined is $W$. The short test is uniform threshold depth by [DensitySwitch §2](DensitySwitch.md). Include only **unit** marks $x\ge17$ in the following table of background swaps. Work in aligned blocks of 96, swapping corresponding residues within the same block.

| Unit source residue | 7 | 31 | 47 | 59 | 71 | 79 | 91 | 95 |
|---|---|---|---|---|---|---|---|---|
| Partner residue | 9 | 21 | 33 | 45 | 57 | 69 | 81 | 93 |

These are all possible marked residues for the indicated units. For a prefix through $j\le5$ with $q$ odd steps the homogeneous multiplier must be at least one. Otherwise at $j=1$ there is an immediate halving, or at $j=2,3,4,5$ the largest possible offsets in the numerator for subunit gain are respectively $2,4,20,76$. In the last case $3^3=27<32$, and $76<5x$ at $x\ge17$. The other cases also drop, directly by $3^q x+p<2^j x$. Testing the 96 residues against the homogeneous conditions and excluding multiples of three gives the table. Every listed partner $p$ is $9\bmod12$ and $p\le x+2$. Hence $T(p)$ is even and $T(p)/2\le(3x+7)/4<x$.

Here and below we may **omit** a background pair if its unit source is on a protected path proved separately to reach 1. On a unit trajectory avoiding the protected paths, every marked launch above 16 drops in two steps. Every unmarked launch above 16 drops by its ordinary deadline unless it first meets a protected path. Indeed no argument before the ordinary first drop can itself be marked. Its size is at least the original launch and its time to a smaller value is at most the original nondecreasing horizon. This is the inheritance argument in ThreeFormulas. Repeated decreases of positive integers must terminate. The small units reach 1 by direct inspection, using in particular $7,11,17,26,13,20,10,5,8,4,2,1$. No odd term above 16 on these small paths is a mark. Programmed paths are at much larger sizes. All nonunits enter the units in finite time. This proves global convergence once the protection mechanism has been checked.

## 2. Words for the computation

A word is a sequence of ordinary departure parities, earliest first. The following fixed table has $T^k(u)=c$, with $k$ the word length and $q$ its weight. Here $u$ is a representative **modulo $3\cdot 2^k$**, chosen divisible by three.

| Type | Word | $k$ | $q$ | $u$ | $c$ |
|---|---|---:|---:|---:|---:|
| 0 | 110000101011111 | 15 | 9 | 81699 | 49085 |
| 1 | 111101010000111 | 15 | 9 | 81711 | 49085 |
| C | 1111101011100011111 | 19 | 14 | 121887 | 1111967 |

Put $g=3^9/2^{15}$ and $G=3^{14}/2^{19}$. Then $1/2<g<1$, $G>3$, and $2Gg^6<1$. Every nonempty prefix of C has gain strictly above one. These words are prefix-free, and no word starts inside a word followed by any one word or by 19 zeros. Even an available prefix at such an interior position disagrees before running out of symbols. These finite assertions and the table are checked by [check_convergent.py](check_convergent.py).

Use two sets of three grids, main and early. Their common spacing is $M=2^{22}3^{15}$. On the grid for a word the ordinary departure sequence begins with that word followed by 000 for main or 010 for early. All grids also have residue $1111967\bmod 3^{15}$. The simultaneous residue classes exist by the Chinese remainder theorem and the parity-cylinder bijection. Use the least possible nonnegative residue modulo $M$ when fewer than 22 bits are prescribed, then use that one progression of spacing $M$. These six grids are disjoint units. Use upward or downward grid rounding with error less than $M$.

For each programmed source $x$ of a given type, the desired destination $Y$ will be a grid value, or a terminal $Z$ with $Z\equiv49085\bmod3^{10}$ after a contraction. We ensure
$$
               |Y-g_i x|\le(1+g_i)M,
       \qquad g_0=g_1=g,\quad g_C=G.                          \tag{1}
$$
Swap $x$ with
$$
            p=u_i+2^{k_i}(Y-c_i)/3^{q_i}.                    \tag{2}
$$
This is an integer multiple of three since $1111967\equiv49085\bmod3^{10}$. It is $3\bmod12$ because each word begins 11. In particular it never conflicts with a background partner. Also $|p-x|\le(1+1/g_i)M+|u_i-c_i/g_i|<3M$. Hence $|T(p)-T(x)|<9M/2<2^{48}$. Each individual programmed step is applied by the **same** global permutation.

Require distinct destinations within each word type, counting both grids. Then partners are distinct by (2) and prefix-freeness. The ordinary word from $p$ ends at $Y$. Protect the source $x$ and every interior argument $T^j(p)$, $1\le j<k_i$, by omitting their possible background swaps. Interior arguments are units. By the word test they cannot be programmed sources, because the next destination starts a grid word or at least 19 zeros. Thus the whole programmed word executes correctly from $x$. Terminal halvings need no protection.

## 3. A common terminal and a choice of phase

Use sufficiently large powers of two $P$ for the circuit field of [ConstantCorrection §3](ConstantCorrection.md). Set
$$
 a=P^2+P,\quad L=a-P,\quad D=6a,\quad
 B=6P+((6-6P)\bmod19),\quad K=D+B.
$$
The simulation uses $a$ growth words and $K$ contraction words on **either** outcome, in different orders. We arrange
$$
            Z=v\,2^R,\qquad A=Zg^{-K}G^{-a},\qquad
            19a-19E<N\le19a,\quad N\equiv0\bmod19,             \tag{3}
$$
where $E=39366$, $v\in\{1,5\}$, $N=\lfloor\log_2 A\rfloor+1$ and $A\le(7/4)2^{N-1}$. To see this, the normalized significand of $g^{-K}G^{-a}$ either already lies in $[1,7/4]$ or multiplying by 5 takes it there after normalization. Choose 1 in the first case. To satisfy the terminal congruence take $R\equiv38961\bmod E$ for $v=1$ or $36508\bmod E$ for $v=5$, by modular powering. Increasing $R$ by $E$ increases $N$ by $E$, which is coprime to 19. Hence the interval in (3) contains exactly one admissible choice. All tests are integer comparisons after clearing denominators.

We have $17a<R<18a$ for large $P$, since
$$
              R/a\to19+6\log_2 g+\log_2 G=17.77\ldots .
$$
All the programmed states, including word interiors, have lengths between $16a$ and $24a$ for large $P$. Indeed the maximum center is $AG^a$, the main minimum is $Z$, and the early minimum is $A(G^P g^B)$, smaller than $A$ by only $O(P)$ bits. The rounding and transcript errors below are negligible in relative terms. Word interiors change length by a bounded amount. These ranges are disjoint for successive powers $P$.

## 4. Two routes

Write $\lceil\cdot\rceil_i$ and $\lfloor\cdot\rfloor_i$ for the indicated grid roundings, specifying early grids with a prime. The same schedule is used for all circuit fields $0\le f<2^P$ of valid syntax. Set
$$
                    x_0=\lceil A\rceil_C+M(1+f).
$$
The length is $N$ by the margin in (3). Use the first $P-1$ main C words to append the gate values $e_t$ in order via
$$
                x_{t+1}=\lfloor Gx_t\rfloor_C+M e_t .
$$
Append zeros on any subsequent ordinary main growth transitions. As in ConstantCorrection, all previous growth states can be recovered separately by rounding $G^{-(t-j)}x_t$ to the nearest main C grid point, since the error is at most $M/(G-1)<M/2$. This gives all the gate bits in parallel. The bound on the distance from the ideal center is
$$
                 0<x_t-AG^t\le M(2^P+2)G^t                    \tag{4}
$$
through the input to the last growth edge of the respective branch.

The two routes are as follows.

| Circuit output | Main growth | Early contraction | Early growth | Main contraction |
|---|---:|---:|---:|---:|
| NO | $a$ | 0 | 0 | $K$ |
| YES | $P$ | $B$ | $L$ | $D$ |

Here are all remaining edge prescriptions.

**Contraction arrays.** For either set of grids with bottom center $V$ and depth $J$, include all sources
$$
 X(i,j,u)=\lceil Vg^{-j}\rceil_i+Mu,\quad
 i=0,1,\quad 1\le j\le J,\quad 0\le u<g^{1-j},\quad u\in\mathbb Z.
$$
Use $(V,J)=(Z,K)$ on main grids, and $(V,J)=(Zg^{-D}G^{-L},B)$ on early grids. Put $V_e=Zg^{-D}G^{-L}=AG^P g^B$. For $j>1$ send the source to $X(u\bmod2,j-1,\lfloor gu\rfloor)$ on the same array. For $j=1$, only $u=0$ occurs. Send either main type to $Z$ and either early type to $\lceil V_e\rceil'_C$. The new index is in range, and for each fixed parity of $u$ the value $\lfloor gu\rfloor$ determines $u$ because $2g>1$. Inequality (1) follows by subtracting the rounding errors and $M\{gu\}$, as in ConstantCorrection §5.

**Last main growth edges.** On NO, send the main C state at $t=a-1$ to $\lceil Gx_t\rceil_0$. On YES, send the main C state at $t=P-1$ to $\lceil Gx_t\rceil'_0$. These are valid top entries of their respective contraction arrays. Indeed the ideal centers are $AG^a=Zg^{-K}$ and $AG^P=V_e g^{-B}$. The excess index from (4) is nonnegative and at most $(2^P+2)G^tG+1$. This is below $g^{1-K}$ and $g^{1-B}$ respectively for large $P$, by $2Gg^6<1$.

**Early growth.** On the early C grid use the single sequence of rounded centers $\lceil V_e G^j\rceil'_C$ for $0\le j<L$. Send each to the next such value except the last, whose destination is $X(0,D,0)$ on the main contraction array. The center identity is $V_e G^L=Zg^{-D}$. Thus (1) holds here as well.

Within each word type all destinations are distinct. For the growth type this follows from the main grid spacing with $G>3$, the disjoint main and early grids, and the different main contraction depths $D,K$ at the two possible entrances. For either contraction type it follows from the parity-index calculation and disjoint terminal kinds. Different depths of the same contraction array are disjoint because adjacent centers have a fixed ratio greater than one and relative widths $O(M/V)$. Main growth dates are disjoint by (4), and early growth dates by their centers. An incoming edge of type C and an incoming contraction edge may meet, which causes no conflict in (2).


## 5. The deadline, the continuation and the step cost

**NO.** Through date $N$ the path uses only growth words. Every nonempty prefix of such a word has gain above 1. Replacing its large initial argument by a partner at distance less than $3M$ does not change this strict inequality for large schedules. There is no strict drop by $N$, and the state is odd since $N$ is a multiple of 19 and all word sources are odd. This includes the possible boundary $N=19a$.

**YES.** At time $19P+15B$ the state is the early growth start, within $M$ of $A G^P g^B$. This is smaller than $x_0$ by $2Gg^6<1$. The deadline is strictly inside the early growth run since $19P+15B<N\le19a<19a+15B$. Its zero-based position in a growth word is
$$
               N-19P-15B\equiv-15\cdot6\equiv5\bmod19 .
$$
The sixth symbol is zero. The deadline state is therefore even. This proves simultaneous P-hardness, using the complementary source circuit for oddness.

**After the deadline.** Both cases hit $Z$ at the same time $19a+15K$. Its halvings end at 1 or at 5, whose unchanged path reaches 1. Every programmed source is on a finite path to this terminal, even an unused contraction entry with no incoming computation. Every protected interior position follows a suffix of such a path. Section 1 therefore applies to **all** launches. Partners themselves also have a first odd step into the units.

**Computability and support.** Detect main C states by testing all possible ages and the recovered transcript as in [ConstantCorrection §§3,6](ConstantCorrection.md). Check all earlier gate equations in parallel using the submitted bits, and forbid main continuation beyond $P-1$ on YES. Check the initial field for valid syntax. Detect early C states by the explicit centers. A contraction argument needs only a residue, a depth and a range test on its index. For each possible argument one tests only schedules with $a=O(\ell(x))$, with $P$ a power of two. The powers, divisions and integer comparisons use a fixed number of layers of uniform threshold arithmetic, including (3) by bounded parallel search. There are no arbitrary real constants in the tests.

A partner is detected by looking within the fixed radius $3M$ for a source and checking (2). A protected interior position is detected by enumerating the constantly many ordinary inverse paths of length strictly below 19 and checking their candidate partners, words and positions. These tests use only the explicit program prescription. They have no recursive dependence on the background rule. They give the full involution and therefore also the odd inverse at any $y\equiv2\bmod3$ by applying $\pi$ to $(2y-1)/3$. The construction has large fixed constants. Its cost assertion is asymptotic. The launch arithmetic and circuit encoding are logspace computable by the same reasoning as in ConstantCorrection. Every step gains only a bounded number of bits, proving both P upper bounds.

The number of programmed pairs at one schedule is
$$
             O(a2^P+K g^{-K}+B g^{-B}).
$$
Here $\log_2(g^{-K})<5a$ for all large schedules, whereas every such pair has both lengths at least $16a$. Hence all program changes together below $X$ are $O(X^{1/2})$. Background partners are at distance at most 14 from the corresponding marks, so the two asserted overall bounds follow from [DensitySwitch §2](DensitySwitch.md). All selector operations in the short version have uniform threshold depth. The long version uses a polynomial-time mark test.

## 6. Verification scope

Run [check_convergent.py](check_convergent.py) next to check_constant.py, check_three_formulas.py and check_density_switch.py. It checks the five-bit table, finite background swaps and paths through 65,536, ordinary word and congruence identities, disjoint markers, and two overlapping finite routes using actual positive integers and one computed set of 2,008 exchanges. In the small two-route test, $P=12$, $N=2964$, $B=82$, $a=156$. The first drops occur at 969 and 13,086, with opposite deadline parities and a common landing at time 18,234. The check uses prescribed bit streams and a different terminal $83495\cdot2^{2696}$ satisfying the same congruence, with its small odd part checked directly. It uses a short schedule to exercise the timing without generating the enormous production instances. The background test and program test are separate. This is not an exhaustive test of the combined global selector.

**Review boundary.** The global proof needs the three-way separation between unit paths, partners at 3 modulo 12 and partners at 9 modulo 12, including the exemptions for all interior positions. The second hard point is the parallel recognition of only valid main computation paths. The selector can see high digits. The proof does not transfer hardness to the ordinary shortcut or show a separation between complexity classes.
