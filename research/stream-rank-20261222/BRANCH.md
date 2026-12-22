# Letting a trajectory answer control a polynomial-width computation

**PROPOSED, nonuniform.** The target is ordinary shortcut Collatz, $T(2v)=v$, $T(2v+1)=3v+2$. Write $Q_k$ for the number of odd departures in the first $k$ steps. The two decision problems $F,G$ are as in [NESTED](NESTED.md). This argument uses [PHYSICAL][P] and [STEERING][S] from PR 248, especially their separated-position tracking and their estimates on the spectrum of a short parity observation. It uses the local [XOR compiler](historywork/XOR.md), specializing the adjacent-bit append of [FOLD][A] from PR 254. The two new steps are §§2 and 3. The exponent separations below are chosen for existence, not efficiency in practice.

## 1. Result and the issue with a direct substitution

Take polynomially many fixed polynomial-horizon trajectories, with the launch bits supplied as data. Allow a polynomial-size deterministic branching program to query their bits and the data bits, in any adaptive order. The trajectory list is fixed before the answers are obtained. Assuming the two-record result and cited compilation inputs, its output reduces to **one** $F$ instance and to **one** $G$ instance by nonuniform $\mathrm{TC}^0$ many-one reductions. This includes deterministic logspace postprocessing with polynomial advice on the list of trajectories. We allow arbitrary preprocessing of each requested launch by nonuniform $\mathrm{TC}^0$ if we only ask for this reduction class.

More generally, call a bit clean if it has a polynomial clock $k$, fixed count $q$, affine launch $P(x)$ over $\mathbb Z[1/3]$ with polynomial bit lengths, and fixed anchor $B$ with
$$
 T^k(P(x)+2^k V)=B-b(x)+3^q V,\qquad Q_k=q
$$
for every assignment and every $V\in\mathbb Z[1/3]$. The map on this ring uses parity modulo two and agrees with positive lifts at every finite precision. A finite common-count, two-candidate program normalized to adjacent endpoints has this property by the lift rule. [NESTED](NESTED.md) supplies such bits before wrapping, in particular for individual trajectory bits. A literal has a clock-zero implementation. The stronger result here is **closure of clean bits under polynomial-size branching programs**, with polynomial overhead. The closure permits a constant number of iterations. There is no estimate allowing polynomially many nested compilations at polynomial total cost.

To see the issue, a reversible simulation has a polynomial list of adjacent switches. In [PHYSICAL §4][P] only a single literal changes the setting. Each untouched slot has two possible copies and a common tail merges them. A clean computation in place of that literal can generate $2^n$ different values on an untouched slot, even though the selected pair sees only two outputs. Union bounding the pairwise synchronization estimate over those $2^n$ values would require an exponential clock. We instead direct just two selected records while the others have individually tiny drift. Then we use the separation of equal-count offsets to pay for the whole family at once.

## 2. A bias for two distinguished records with little effect on all distant records

Fix a large size parameter $w$, and a block length $L=w^{B_0}$ as in [STEERING §§1–2][S], increasing the fixed integer exponent if necessary. Use its $t=\lceil K\log_2 w\rceil$, $N=2^{t+1}$, and frequency set $\mathcal B$. Each record at block entry has the form $b_i+3^{a_i}H$ with shared unread bits $H$. The two selected exponents are separated from one another and from every other exponent by more than $L$, and all absolute exponents are bounded by a fixed power of $w$. Other records need no mutual separation. Denote centered count increments over the block by $\Delta_i$.

**Claim.** There is a probability distribution on the $L$ bits for which the upper selected record has expected increment at least $\eta$, the lower at most $-\eta$, each has absolute expected increment at most $5\eta$, and **every** other record has absolute expected increment $O(w^{-3}\eta)$, with $\eta=1/(16\sqrt N)$. The distribution requires only the two selected records.

Here are the details, including the correlation estimate for a single distant record. Under fair bits write $\xi_{i,r}=2e_{i,r}-1$ for the signed parity at date $r$ from block entry. For $r=s+t$ with $0\le s<L-t$, expose the first $s$ bits. On the next $t+1$ bits $z$ this sign is a translate and odd dilation of the negative of the function $f$ of [STEERING §1][S]. The exponent of the dilation is the current $p_i(s)=a_i+u_i(s)$ where $u_i$ counts odd departures so far. Let $Z_{i,r}$ be the orthogonal Fourier projection (with normalized counting measure) of this sign to $3^{p_i(s)}\mathcal B$ on $\mathbb Z/N$. The frequency set is symmetric and odd, so the projected function is real and unbiased conditional on **all bits before date $r$**, by flipping the last bit. Moreover
$$
     |Z_{i,r}|\le\sqrt N,\qquad
     \mathbb E[Z_{i,r}\xi_{i,r}]\in[0.99,1].
$$
The first bound is Cauchy–Schwarz and Parseval, the second is the spectral mass estimate (3) there. For each $j$ initially separated from $i$ as above,
$$
 \sum_{r=t}^{L-1} |\mathbb E[Z_{i,r}\xi_{j,r}]|
                =O(Lw^{-3}).                                           \tag{4}
$$
Indeed on a good ordered difference of exponents at date $s$, the conditional expectation has magnitude at most $w^{-3}$ by the bound on the squared mass of the other sign on this set. On bad differences it is at most one. The occupation estimate in [STEERING §2][S] for this **one ordered pair** bounds the expected fraction of bad dates by
$$
 2w^{-8}+O\!\left((4\sqrt{L\log w}\,w^{-10}+2^{t-1})\log w/\sqrt L\right).
$$
This is $o(w^{-3})$ for the stated choice of $B_0$. No union over distant records is used in (4). The implicit constants can depend on the fixed polynomial exponent bound. The choice $B_0>2K+20$ is compatible with any such fixed bound because it affects the holding-time estimate only by a constant factor.

Use density relative to the fair word law
$$
     1+\frac{\sum_{r=t}^{L-1}(Z_{+,r}-Z_{-,r})}{2L\sqrt N}.
$$
Here $+$ and $-$ are the two selected records in increasing target direction and decreasing target direction respectively. The density is nonnegative and integrates to one. Cross terms involving different dates vanish by the martingale-difference property of each sign and projection. Since $\Delta_i=\frac12\sum_r\xi_{i,r}$, the diagonal estimates prove the claim.

## 3. A simultaneous reset lemma for an exponentially large family

Here is the form needed for each unselected slot. Each data choice $z$ has, at a common starting date, value $X+\delta_z$ where $X$ is a fixed reference including the shared free continuation, the common exponent at that date is $a$, and the initial shifts $\delta_z\in\mathbb Z[1/3]$ have denominator dividing $3^J$ and magnitude at most $2^J$. There are at most $2^w$ data choices. Follow these records over a fixed preliminary segment of length $l_0$ (which may already include data-dependent low digits encoded by the shifts), then a common fresh fair segment of length $B$. At the initial date the unresolved part beyond the preliminary segment has coefficient $2^{l_0}3^a$, so at its end every record has an odd slope on fresh bits. Count $q_z$ from the common starting date. At any total elapsed time $l$ write
$$
       Y_z=3^{q_z}X/2^l+d_z,\qquad
       d_z=(3^{q_z}\delta_z+G_z)/2^l,\quad 0\le G_z\le3^l-2^l.
$$
The reference $X$ is taken with the same continuation as the records. After fixing the bits already used, each $d_z$ is fixed and the next parity is fair marginally. When $q_z\ge J$, $d_z$ is dyadic. For two such records with counts $q,q+g$, $g\ge0$, $d'-3^g d=Y'-3^gY$ is then an integer because it is also in $\mathbb Z[1/3]$. In particular, at the same count distinct offsets are at least one apart. Equal count and offset specify the entire same record in the remaining bits.

Assume $w+J+l_0=o(B)$ and that at the start of the fair segment all counts lie within $H$ of some center. During the segment kill a record if its count increment departs from half the elapsed fair time by more than $H$. At fair date $\lfloor B/3\rfloor$ and thereafter also kill those below $J$. In our application $H=o(B)$, so the second killing rule never affects a survivor. Up to rounding, all remaining counts lie in an interval of length $4H$. Write $M$ for the sum of $\sqrt{|d_z|}$ over distinct surviving records. At the first third of the segment its expectation is at most
$$
              2^w\left[O(1)+\chi^{\lfloor B/3\rfloor}2^{O(J+l_0)}\right],
 \qquad \chi=\frac{1+\sqrt3}{2\sqrt2}<1 .
$$
In fact $d'=(3^e d+e)/2$ gives the recurrence for each record separately, even for signed shifts. In the remaining segment, the number of distinct surviving records at any date is at most $\epsilon M+O_\epsilon(1+H)$ by unit spacing. For this bound count one per $|d|\ge\epsilon^{-2}$ against $\epsilon\sqrt{|d|}$ and at most $2\epsilon^{-2}+2$ others per count. Thus
$$
       \mathbb E(M_{\rm next}\mid\text{past})\le
               (\chi+\epsilon)M+O_\epsilon(1+H).
$$
Forgetting records and merging duplicate records can only reduce the bound. If duplicates have different histories, keep their common next record whenever any copy survives. Taking $\epsilon<(1-\chi)/2$ gives $\mathbb E M_{\rm end}=O(1+H)$.

Sort the distinct final survivors by count. Sum the pair estimate [PAIR][Q] over consecutive pairs on a further independent common segment of length $P$. The gaps sum to at most $4H+O(1)$ and
$$
    \sqrt{\log(1+|d'-3^g d|)}\ll 1+g+\sqrt{|d|}+\sqrt{|d'|}.
$$
The bound in [PROBES §3, (6)](historywork/PROBES.md) also suffices, since $|d'-3^g d|/3^g\le |d|+|d'|$. The expected cost of this union bound is $O((1+H)/\sqrt P)$. If all pairs coalesce, all survivors give the same exact record. The unconditional probability of any killing is at most $2^{w+1}\exp(-cH^2/B)$ by the maximal Hoeffding bound for each arm. This proves the reset estimate with no factor $2^w$ on the slow $1/\sqrt P$ term. All count estimates refer to trajectories sharing bits. No independence between arms is needed.

## 4. One switch whose setting is computed inside the trajectory

Use $w$ large enough to dominate the total number of switches, data bits, slots, and the polynomial description lengths and clocks of all local clean programs below, including both orientation choices. The local programs are constructed **before** picking this bound. Choose a large fixed power $U$ of $w$ so that $U\ge(w L N)^{20}$. Put
$$
 R=U^2,\quad A=U^8,\quad D=U^{11},\quad B=U^{12},
 \quad P=\lfloor A^2/w^2\rfloor,\quad H=\lceil A/w^{5/2}\rceil .
$$
Here $L,N$ are from §2. These scales satisfy $B=o(P)$, $H=o(B)$, $H^2/B\gg w^2$, and $wH/\sqrt P=o(1)$. The use of $P$ for a length in this section is separate from the local launch in §1.

**Preparation.** Start as in [PHYSICAL §§1–3][P] with slot $i$ represented by $3^{iD}H_0$. A common block always substitutes $H_{\rm old}=r+2^kH_{\rm new}$. The position of a record is its exponent on the unread continuation minus half the elapsed clock. At a gate boundary the slot list is identical across all past settings in order of position, and within Euclidean distance $U$ of the grid $iD$. One canonical history has additive contributions at most $2^{2L}+2(B+P)^2$ in the affine orbit formula. Fine details about why this suffices are below.

For the requested neighboring positions apply the approach and two-point normalization of [PHYSICAL §§2–3][P]. This costs $O(U^{12})$, maintains all other gaps $\gg D$, and leaves the selected pair at a common exponent $a$ with adjacent states $b,b-1$ plus $3^a$ times the same variable. The additive bound in the cited approach is used only through the fact that its logarithm is $O(L+\log U)$ and it is preserved by blocks with at most $0.6L$ odds. The same facts hold for the displayed bound. For reference, integrality of the pair displacement at exponent gap $g$ follows by writing both records from the same canonical history. The initial-variable terms cancel in $Y-3^gX$, leaving a dyadic rational in $\mathbb Z[1/3]$. At gap $O(R)$ its logarithmic size is $O(R)$. The two-point rules then cost $O(R^2)$.

**Computing the switch.** Use [the XOR construction](historywork/XOR.md) with the incoming bit given by the two adjacent offsets and the other child the clean control. Use the XOR or complemented XOR table to implement the desired order. More precisely it gives a fixed clock $k$, fixed count $q$, fixed terminal anchor $B_1$ and affine entry $C(z)$ such that the two starts $C(z)-i$ for $i=0,1$ have terminal values
$$
               B_1-(i\mathbin{\mathrm{xor}} b(z))
$$
up to the chosen fixed orientation. This uses the two-point displacement and four-label normalization in FOLD, and its finite table, **not** an assumption that a computed bit can be supplied as an external digit. Indeed the first wire replaces the two offsets by $0,4\cdot2^{k_{\rm child}}$. The clean child then leaves four known offsets among which the XOR table acts. Its prescribed launch appears affinely in the backward substitution. All clocks, denominators and logarithmic sizes for this local append are bounded by $w$. In the common variable substitute
$$
                  (C(z)-b)3^{-a}+2^k H'.
$$
The selected outputs have exactly the same two records for all data. For an unselected slot with exponent $a_i$ immediately before substitution, the different data words induce shifts at that instant of
$$
              \delta_z=3^{a_i-a}(C(z)-C(z_0))
$$
relative to an arbitrary fixed $z_0$. Thus one can take $J=O(wD+w)$ in §3. This uses $|a_i-a|=O(wD)$, not a bound on the much larger accumulated exponent. The baseline may have a very large denominator. It cancels from every displacement calculation.

Give the selected smaller output the lower index. As in [PHYSICAL §4][P], repeated two-step choices of lower parity zero increase the selected gap to $R$ with displacement one. In detail $(g,1)$ goes to $(g+1,2)$ and then $(g+1,1)$. All other slots have moved from their positions at the start of the computed switch by at most $O(w+R)$.

**Widening the selected gap.** Apply the probability distribution of §2 at successive fresh $L$-bit blocks, based solely on the two selected records. Stop at the first block boundary with selected gap at least $A$ or after $m=\lceil 2A/\eta\rceil$ blocks. Abort if the selected gap falls below $R/2$. All intergroup separations other than the selected gap remain $\gg D$ deterministically, since
$$
                 mL=O(A\sqrt N L)=o(D).
$$
Until stopping, the selected gap has conditional drift at least $2\eta$ per block. Each individual other record has absolute conditional drift $O(w^{-3}\eta)$ in centered position. The martingale parts have increments bounded by $2L$. Applying maximal Azuma to the stopped sums shows that, with probability $1-o(1)$, the selected gap reaches $[A,A+L]$ without aborting and **every** other record changes centered position by at most $H/2$ during this stage. For avoiding the lower boundary use threshold $R/2$ only on the early part as detailed below. For the upper deadline and the other records the bounds follow directly from
$$
   m\eta=O(A),\qquad
   H^2/(mL^2)\gg w^2,\qquad A/w^3=o(H),
$$
summing failure probabilities over at most $w2^w$ records.

For the lower boundary, at block $j$ an abort there requires a martingale deviation at least $R/2+2j\eta$ in absolute value. The exponent in Azuma is bounded below by a constant times
$$
           (R/2+2j\eta)^2/(jL^2)\gg R\eta/L^2\gg w^2 .
$$
Sum over $j\le m$. This time-dependent bound matters because $\sqrt m$ alone can exceed $R$. Fix one successful prefix. There is no data-dependent choice of its digits or of its length. For each other slot all its count increments from the programmable substitution now lie within $H$ of half the elapsed clock. The length $l_0$ since that substitution satisfies $l_0=o(B)$.

**Forgetting the unselected data.** Apply §3 to each unselected slot with one and the same fresh $B+P$ bits. All hypotheses hold. The sum of the slot failure probabilities is
$$
      O(w(1+H)/\sqrt P)+w2^{w+1}\exp(-cH^2/B)=o(1).
$$
Also every record moves by less than $A/8$ in centered position over this fair block with probability $1-o(1)$ by Hoeffding, since $A^2/(B+P)\asymp w^2$. This includes the two selected records. Their gap is still at least $A/2$. All other intergroup gaps remain $\gg D$. A prior irreversible collision between different groups would contradict these final gaps.

On a canonical history each carried additive contribution before the fair block has logarithmic size $O(B)$ from the deterministic length bounds. Its multiplier on the block is exponentially small in $B+P$ on the preceding event, since the block odd density is at most $0.6$. The additive contribution starting at zero has expectation $(B+P)/4$ by the one-step affine rule with a fair marginal. Markov and a union bound over at most $w$ canonical slots put each such contribution below $(B+P)^2$ with probability $1-o(1)$. Choose one word satisfying all requirements. The new slot records now agree exactly across the data in their respective positions.

**Restoration.** Track the ordered positions back to the grid as in [PHYSICAL §7][P]. The initial distance is $O(\sqrt w D)$ and separations are at least $A/2$. The approach works by interpolating the target vector in increments of norm at most $1/4$, taking a separated steering block each time to oppose the error vector. The error remains at most $U$ and the cost is $O(\sqrt w DL)=O(U^{12})$. The canonical additive bound is preserved. This recovers the induction hypotheses.

## 5. Readout and exact reduction class

For completeness, the reversible conversion in [REDUCTION §1][R] works unchanged with queried bits. Date the polynomially many configurations of a deterministic branching program, introduce accept and reject sinks, and connect each remaining vertex to its selected successor. These edges form two rooted trees because dates increase. Apply a transposition per selected edge in a fixed order. Each joins two previous components and splices their permutation cycles. The resulting permutation has one cycle in each tree. Walk it from the start for the number of vertices, counting visits to the accepting sink modulo one more than that number. The counter is nonzero exactly on acceptance. Write this answer into a bit by a fixed permutation and uncompute the walk and counter. The designated start now ends at one of two designated slots. Fixed permutations and transpositions conditional on a single answer expand into polynomially many adjacent switches with the same controls. Program size includes the number of stages, or one can unroll any halting polynomial-state deterministic program for its number of states.

Index the starting slot by zero, so the ordinary input variable is exactly $H_0$. On reaching the two designated slots their counts from this origin equal their current exponents. The two final records, one per possible answer, have integral relative displacement at their exponent gap by the canonical-history argument, even if one answer never occurs. Apply just the two-point alignment of [PHYSICAL §3][P] to these two, with no constraint on any other slots. The bound on the gap and logarithmic displacement is polynomial. Once aligned, the selected endpoint has a fixed count and adjacent offsets. If necessary a fixed adjacent-bit row reverses the orientation (or reverse the labels in the reversible output operation). A row which leaves the two possible endpoints in the desired order also follows by applying the seven-step exchange of [PHYSICAL §4][P] with a fixed setting.

All operations used substitutions of the form $H=r+2^k H'$. Only $r$ at a computed switch depends on the data, and then affinely. All later choices are constants, since even in the exponential family argument a common word was fixed **simultaneously** for every data value. The packed initial variable is affine with coefficients in $\mathbb Z[1/3]$ of polynomial bit lengths. For instance, each ordinary block update on fixed representatives multiplies magnitudes by at most $3^{O(k)}$ and divides only by powers of two which cancel on the parity branch. Each switch substitution adds at most a polynomial to the exponent of three in denominators and to logarithmic magnitude. There are polynomially many blocks. The free continuation acts on the two final adjacent offsets with slope $3^q$ where $q$ is the common count. This proves clean closure.

Use the positive-integer wrappers of [COMPILER §6](historywork/COMPILER.md) to obtain $F$ and $G$, as in [NESTED §4](NESTED.md). Fixing all constants permits evaluation of the packed affine expression modulo a power of two, and the final wrapper, in nonuniform $\mathrm{TC}^0$. No switch or normalization occurs outside ordinary shortcut iteration on the resulting integer.

## Boundary

This argument does not bound the time required to **find** its constants uniformly. In particular, checking every untouched data copy by enumeration is exponential. Nor does it supply a slot per possible tape contents for a polynomial-space computation. A logspace machine can decide which one of the prelisted trajectories to inspect based on earlier bits. Creating an arbitrary new polynomial-bit launch from an equally long sequence of answers is beyond this result. P-hardness and deterministic uniform hardness transfers remain open.

[P]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/PHYSICAL.md
[S]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/STEERING.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[R]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/REDUCTION.md
[A]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
