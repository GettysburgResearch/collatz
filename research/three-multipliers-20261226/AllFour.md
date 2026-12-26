# Both deadline tests and both halting tests on the same bounded perturbation

**Proposed theorem, 26 December 2026.** Fix rational $\eta>0$ and an integer $K\ge0$. There is **one** map $W=T\circ\pi$ with the following properties for the ordinary shortcut $T$.

* $\pi$ swaps disjoint pairs of odds and fixes all evens. The predecessor counts, even branch and each launch's initial odd-run length agree with the original rule.
* $W(x)\equiv T(x)\pmod{3\cdot2^K}$ for every $x$, and $|W(x)-T(x)|\le C_K$ for a constant independent of the input length. For $K\le9$ one may use $C_K=2^{28}$. The support below $2^n$ has size $2^{O(n^\eta)}$ and can avoid any given finite initial segment.
* One step and the odd inverse branch are computable in uniform $\mathrm{TC}^0$.
* Deciding whether $W^N(x)$ is odd and deciding whether some $W^j(x)<x$ for $1\le j\le N$, where $N=\ell(x)$ is binary length, are both P-complete under deterministic logspace many-one reductions.
* Deciding whether a launch reaches 1 and deciding whether its orbit is finite are both halting-complete under computable many-one reductions. The complementary case on each reduction input is escape to infinity.

For just the two deadline problems, *ThreeUnits* and *ThreeUnitReturn* achieve the smallest nonzero correction preserving the odd image. Here the additional requirements are arbitrary fixed precision, preservation of odd runs and both unbounded questions. The selector is global and none of these results imply hardness for the ordinary rule.

This proof uses [ConstantCorrection.md](ConstantCorrection.md) for the parallel transcript computation, and the explicit logarithm approximation in *SparseMerger* §§5 and 7 for steering to a power of two. The two simulations share ordinary words. A few low parity bits outside each word separate their control points.

## 1. Fixed words with arbitrary precision

Write $D_0,D_1,C$ for the three words in *ConstantCorrection* §2, and $g_0=729/1024$, $G_0=6561/2048$ for their gains. For $K\le9$ use these same words. For larger $K$ we now construct three longer words.

Choose a large positive integer $n$ and the least positive $m$ with $g_0^m G_0^n<1$. In particular $m\ge2$, and $g_0\le g_0^m G_0^n<1$. Choose $v\ge5$ so
$$
                  11(n+v)+10(m-1)\equiv1\bmod6.
$$
This is possible since 11 is coprime to 6. Use the words
$$
        w_i=D_i C^n D_0^{m-1}\quad(i=0,1),\qquad
        w_C=C^{n+v}D_0^{m-1}.
$$
In either the short or long construction write $k,q$ for length and odd count of either contraction word, $k_C,q_C$ for the growth word, and
$$
     g=3^q/2^k,\quad G=3^{q_C}/2^{k_C},\quad
     \Delta=q_Ck-qk_C,\quad E=2\cdot3^{q-1}.
$$
We have $\min(k,k_C)>K$ for sufficiently large $n$, $g_0\le g<1$, $G>3$, and $\gcd(k_C,E)=1$. The determinant $\Delta$ is 14 in the short construction and $14(mv+n)$ in the long one. The growth word has all nonempty prefix gains greater than one. Indeed the initial C words have this property. In the tail of $D_0$ words each full word contracts and every prefix of one $D_0$ has gain at least $1/8$. The final gain $G=G_0^v g/g_0$ is greater than eight.

For each of our three words let $u_i,c_i$ be the least nonnegative launch residue and its endpoint as in *ConstantCorrection*. The two contraction words have common endpoint $c$ because their initial $D_i$ merge at the same ordinary endpoint with equal slopes. The growth endpoint $c_C$ is congruent to $c\bmod3^q$. For the long words, the initial $C^v$ has endpoint congruent to 1565 mod $3^8$ by its last C, hence to 107 mod $3^6$. The remaining common suffix multiplies any difference by an additional $3^{q-6}$ times a power of $1/2$. This proves the congruence by subtraction of the exact affine formulas. Both endpoints are units at 3.

The base-word checks of *ConstantCorrection* exclude starts at nonsymbol positions. At interior symbol boundaries the required run of $n+v$ consecutive C symbols can start only at a growth-word boundary. A D followed by exactly $n$ copies of C and then a D can start only at a contraction-word boundary. In particular a final D before the next growth word sees too many C symbols and one before a contraction sees none. These mismatches occur within the current and next words, including if the next word is replaced by zeros. This proves the needed interior exclusion and prefix-freeness.

## 2. Two sets of grids

Put $M=2^{\max(k+3,k_C+2)}3^{q_C}$. For each word use one grid per schedule, called P and H. Representatives have the residue $c_C\bmod3^{q_C}$, and their ordinary departure strings begin with the word followed by the indicated marker.

| Type | P | H |
|---|---|---|
| Contraction | 010 | 011 |
| Growth | 01 | 00 |

Take the least possible nonnegative representative modulo $M$ in each case. The six grids are disjoint by prefix-freeness and the markers. Grid rounding below always uses the appropriate schedule.

For a designated source $x$ of type $i$ and its desired successor $Y$, use
$$
                 x^*=u_i+2^{k_i}(Y-c_i)/3^{q_i}.             \tag{1}
$$
The destinations will be on the corresponding schedule's grids or a terminal power $2^R\equiv c\bmod3^q$, with a terminal allowed only after a contraction. Then (1) is integral and $T^{k_i}(x^*)=Y$. A partner never lies on a source grid. The departure immediately after its word is odd at a grid destination, while a terminal gives 00. These disagree with the available markers for that word. To ensure distinct partners we will have injectivity of successors within each word type across both schedules.

All edges will satisfy
$$
                  |Y-g_i x|\le (1+g_i)M                       \tag{2}
$$
where $g_i$ denotes the corresponding gain. The formula for a word with odd departures at zero-based positions $h_1<\cdots<h_{q_i}$ gives
$$
                0\le c_i/g_i-u_i=\sum_j 2^{h_j}/3^j<2^{k_i-2}.
$$
Consequently $|x^*-x|<3M$ since $g_i\ge g_0$. Exchange these odd pairs and fix all other integers. The interior exclusion proves uninterrupted execution ending at $Y$. The corresponding correction on either element has magnitude below $9M/2$, which is below $2^{28}$ for the short words. The common parity cylinder makes $x^*-x$ divisible by $2^{k_i}$ and hence the correction divisible by $3\cdot2^K$. Since each programmed word contains zero, the members of each pair have the same $v_2(x+1)$, proving exact initial odd-run preservation by the ordinary odd recurrence.

Choose $1\le a_0\le E$ with $2^{a_0}\equiv c\bmod3^q$. Existence follows from $v_3(4^{3^s}-1)=1+s$ by induction, which gives order $E$ for 2.

## 3. The two deadlines

Follow *ConstantCorrection* §§3–6 on the P grids with the present $g,G,k,q,k_C,q_C$. For precision, the changes of constants and every required inequality are listed here. Choose $b\ge1$ so $2Gg^b<1$. For large powers of two $P$ and $d\ge2$ with $d\eta\ge1$, choose
$$
 R=a_0+E(2P^d+2z+1),\qquad 0\le z<k_C,
$$
so that
$$
 N= R+(kb+k_C)P-\lfloor(qb+q_C)P\log_2 3\rfloor
                \equiv 0 \bmod k_C .
$$
This is possible since $k_C$ is coprime to $2E$. The launch center is $A=2^R g^{-bP}G^{-P}$ with binary length $N$ in the sense $2^{N-1}<A<2^N$. In fact $N>R+P$. The distance to the upper boundary is at least $2^R/3^{(qb+q_C)P}$, so the code $x_0=\lceil A\rceil_C+M(1+\text{field})$ has length exactly $N$.

Append the first $P-1$ gate values by $x_{t+1}=\lfloor Gx_t\rfloor_C+M e_t$. On NO continue with zeros to $N/k_C$ words. Recovery by independent rounding uses $M/(G-1)<M/2$. Every growth date is recognized in parallel just as in *ConstantCorrection*. Computation bands lie between lengths $R-O(1)$ and $(1+\log_2(G)/k_C+o(1))R<2R$. Bands are separated across different $P$ and across dates. All growth prefixes increase the large starting value and the NO endpoint is odd.

On YES choose the last growth destination $\lceil Gx_{P-1}\rceil_0$. Use $bP$ contraction words with sources
$$
             \lceil2^R g^{-j}\rceil_i+M u,\qquad
               0\le u<g^{1-j},\quad i=0,1,\quad 1\le j\le bP.
$$
This entry has $j=bP$, $i=0$ and an admissible $u$ since $(2^P+2)G^P+1<g^{1-bP}$ for large $P$. The next pair of type and index is $(u\bmod2,\lfloor gu\rfloor)$ with $j$ reduced by one. At $j=1$ use the terminal power. All edge bounds (2) and injectivity within type follow from the same grid rounding, $g>1/2$ and $G>3$. The YES trajectory hits $2^R<x_0$ after $(k_C+kb)P<N$ steps. At the deadline it is $2^{\lfloor(qb+q_C)P\log_2 3\rfloor}$, even. The support and complexity bounds from that note are unchanged.


## 4. The unbounded questions

We give the H construction in detail to check the simultaneous use of this grid. Work with natural logarithms except where base 2 is written. We use the following input from *SparseMerger* §§5 and 7. For each sufficiently large integer $R$ there are explicit positive multiples $Q_R,H_R$ of the present fixed $\Delta$ with
$$
   2^{64R}\le Q_R,H_R\le2^{1280R},\qquad
   |\phi_R|=|Q_R\log 3-H_R\log2|\le2^{-5R}.
$$
The two integers and an integer approximation of error at most two to $2^Rg^{-j}e^{\phi_R}$ are computable in uniform $\mathrm{TC}^0$ with size polynomial in $R+j$. This use changes only the fixed factor $\Delta$ in that note's integral formula. The exponential margin there absorbs any fixed factor. The approximation also applies to the present $g$ since $g^{-j}<2^j$.

Put $\Lambda=E\Delta$. For each sufficiently large positive integer input code $l$, take
$$
                B=a_0+\Lambda l,\qquad t\ge2^B .
$$
Use a padded syntactic encoding of a fixed universal machine's binary input as $l$. On the H growth grid use the points nearest to $2^B G^t$ for all such $t$, breaking ties downward. For the switch schedule, define
$$
    v_1=2,\qquad v_{m+1}=2^{D v_m},\qquad R_m=a_0+\Lambda v_m
$$
with $D=10000\Lambda$. Assign $R_m$ to code $l=v_2(m)$, the exponent of two in $m$ (distinct from the tower notation). Skip all small or invalid choices and require $R_m>2B$. Every code has infinitely many assigned $R$. No such exponent can coincide with a P terminal, by the parity of $(R-a_0)/E$.

At an assigned $R$ solve
$$
    q_C a_R+q s_R=Q_R,\qquad k_C a_R+k s_R=H_R+B-R.
$$
The right sides are multiples of $\Delta$, so both unknowns are integers. They are positive and asymptotic to $(-\log_2 g)Q_R/\Delta$ and $(\log_2 G)Q_R/\Delta$ respectively. In particular $a_R-1\ge2^B$ for large $R$ and
$$
                     2^B G^{a_R}=2^R g^{-s_R}e^{\phi_R}.
$$
On H grid 0 place the contraction states at $j=1,\ldots,s_R$ nearest the specified integer approximation to $2^Rg^{-j} e^{\phi_R}$. The approximation error and rounding together are at most $M/2+2$.

At $t=a_R-1$ test whether the machine on code $l$ has halted within $\lfloor\log_2 a_R\rfloor$ steps. On success send the current growth point to contraction state $j=s_R$. Otherwise, and at all unscheduled dates, go to the next growth point. From contraction states decrement $j$, exiting to $2^R$ at $j=1$. The center identity proves (2) at the switch. Consecutive points satisfy it as well, including the terminal since $|2^Re^{\phi_R}-2^R|<1$ for large $R$.

### Separation and access

Different growth centers in the same binary length range have $t,t'=O(n)$ and $B,B'=O(\log n)$, where $n$ is their approximate binary length. Hence $|t-t'|=O(\log n)$. Their ratio $2^{B-B'}G^{t-t'}$ has numerator and denominator at most polynomial in $n$, and equals one only for identical indices by unique factorization. Thus their absolute separation exceeds $2M$ at large sizes. For each $R$ the contractions have constant factor separation. Their bit lengths range from $R+O(1)$ to at most $R+O(2^{1280R})$, below $2^{1300R}$ for large $R$. The next assigned terminal has exponent above this bound by the choice of tower. Its centers are therefore disjoint. Growth and contraction have distinct grids.

It follows that H successors are injective within each source type. In particular only the designated switch can reach the top contraction state for its $R$. If no switch fires the unvisited contraction states still cause no ambiguity. Destinations of the P and H edges are disjoint, including their terminal powers. Grid points are odd and terminal powers are even. This completes the global disjointness proof for (1).

There are $O(\log(n+2))$ H sources of $n$ bits. For growth there are $O(\log(n+2))$ possible $B$ with constantly many $t$ each. For contraction only one interval of exponents can contribute for large $n$, with constantly many $j$. Testing all candidate labels in parallel only requires $B,t,R,j=O(n)$, including for a potential imminent switch since $R<a_R$. The tower condition is checked by guessing a chain up to the candidate endpoint of value at most $O(n)$ and testing all consecutive steps at once. The bit lengths decrease by at least a factor two reading backwards. Thus the chain can be encoded in $O(\log n)$ bits using unary lengths followed by binary fields. Enumerate all polynomially many strings of that size and test the field positions by prefix counts or by a second guessed boundary mask, verifying lengths and boundaries in parallel. The power-of-two recurrence and the code assignment are then direct checks.

At an actual switch candidate, only $O(\log n)$ machine steps are needed since $a_R=t+1=O(n)$. Enumerate all possible transition records of that length for a fixed machine with fixed alphabet and control. There are polynomially many. A sequence is valid precisely when consecutive controls agree, all instructions are legal, and each scanned symbol agrees with the latest write at that cell or its initial content. Head positions are prefix sums of moves. Test all these conditions simultaneously. A stationary halting state permits the full test length. Thus every calculation is in uniform $\mathrm{TC}^0$ by the arithmetic and comparison bounds in *ConstantCorrection* and the quoted approximation. The correction bound allows a constant search of neighbors in (1).

Finally launch a given code at its growth point $t=2^B$. A nonhalting input continues to grow without bound. A halting input eventually reaches a scheduled test with sufficient budget, takes the contraction path, and reaches 1 by exact halving. Leave 1 and 2 unchanged by choosing the minimum sizes large enough, so that orbit is finite. The launch computation is effective, with no efficient length claim. A hit or repetition can itself be semidecided by simulation. This gives halting-completeness for both problems on the same map as the P-complete deadlines.

## 5. Limits

The reduction establishing P-completeness uses logspace, and the one establishing halting-completeness can have enormous launch sizes. The selector of the finitely many output offsets must inspect arbitrarily high positions. It cannot be recast as one finite residue table because any nonempty periodic support has positive density. No convergence claim or complexity lower bound for ordinary $T$ is inferred.


## 6. Replay

Run **check_all_four.py** next to **check_constant.py**. It verifies six marker classes for each tested word family, up to length 1,213. A small H pilot overlays a second grid track on the same sequence of ideal centers. All 862 edges with their actual partner substitutions pass. To make the pilot finite it uses the prescribed switch after 96 growth words and 335 contractions to a small multiple of a power of two, $521\cdot2^{24}=8\,740\,929\,536$, which satisfies the terminal congruence and then reaches 1. The H launch reaches 1 after 4,509 steps in the overlaid example. The pilot tests the shared markers and routing. It uses neither a universal-machine test nor the asymptotic tower, which are covered by the written proof.
