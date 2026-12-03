# A uniform initial repetition bound from equal signed cycle frequencies

**PROPOSED.** Use the positive shortcut map and true hereditary neighboring intervals of opposite invariant marks. A positive integer parent can be arbitrarily close in the binary metric to the noninteger signed rational pilot that survives every native depth. The valuation of that distance can be converted to extra *physical time*. When the two pilot cycles have the same odd-step frequency this removes the dependence of the required *address length* on the parent. It applies even to the first digit of a cut, with no known preceding address.

**Explicit result.** No positive integer parent can support 85 successive copies of `10101011`. This is a complete word exclusion, including parents whose entire binary suffix agrees with the repeated word. For a parent n the extra physical lookahead is at most v₂(85n+57)+30 ticks beyond the selected address ages. The checker treats 127 valuation cases, together representing every finite valuation, and 18,422 disjoint binary cylinders across these cases. The 57/85 channels share signed cycle states. A different zero-slope example, 174763/262143, has completely disjoint signed pilot orbits on the two sides. Thus in that example no bounded physical lookahead simultaneously over all parents can give this conclusion by finitely many affine equalities: the noninteger root −174763/262143 survives them all.

[PR182 §4](https://github.com/GettysburgResearch/collatz/blob/4f226f3b278ffe4559110a6ca952ff4a7c56ceba/research/high-variance-closure-20261124/ordinary-arithmetic/PERIODIC_BOUNDARIES.md) bounds repetitions after a *different* preceding block. Its bound for repetitions beginning at the initial parent can depend on that parent's finite valuation. The [period-36 census](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md) excludes eventual repetition using two cycle channels in ten cases where it did not obtain a direct merger.

## Peeling the initial valuation

Let W have length P and repeating fraction r/d in lowest terms, with d odd. Start at n≥1 and put A=dn+r, v=v₂(A), B=A/2^v. For each address age h, put r_h=2^h r modulo d. The lower and upper source numerators are 2^h A+c for c equal to −r_h or d−r_h. Until h+v ticks have elapsed their parities agree with those of the corresponding signed seed under T_d(c)=c/2 on evens and (3c+d)/2 on odds. Therefore exactly at that extended clock the ordinary endpoint is

    (3^g B+u)/d,      u=T_d^(h+v)(c),

where g counts the odd steps up to h+v. This follows by induction since the high term stays even before every one of those decisions. The full address supplies the first h digits; the additional v ticks use the initial parent's valuation and require no further address digits.

Suppose a fixed lower phase and fixed upper phase enter cycles with odd frequencies ρ₁,ρ₂>0. There are constants C_W,D_W, depending only on these two pilots and W, such that a merger of opposite endpoints occurs at address ages at most

    (max(ρ₁,ρ₂)/min(ρ₁,ρ₂)−1) v + C_W,

with respective physical clocks at most age+v+D_W. Integer ages in this formula can be rounded upwards.

Indeed choose bounded starting ages h_i in the two desired phases, past both preperiods even for v=0. Along fixed positive strides l_i divisible by P and the corresponding cycle length, both terminal numerators stay constant. Choose the strides so each grade increases by the same even integer G>0. The initial grades are ρ_i v+O_W(1), since h_i is bounded. Advance only the smaller initial grade by the largest multiple of G that does not exceed the difference. The remaining grade gap e lies in [0,G). The resulting ages satisfy the displayed bound because l_i=G/ρ_i. In particular, when the frequencies agree, this initial calendar adjustment has bounded cost independent of v.

Continue both calendars by equal strides in grade. Interchanging the two arms if needed, their ordinary values now have the form X_j=(3^(a+Gj)B+u)/d and Y_j=3^e X_j+C. The intercept C=(z−3^e u)/d is an integer, as is seen from any actual pair, and ranges over a finite menu of cycle residues and bounded exponents. Set s₀=v₂(3^G−1). Since B is now odd, the X_j fill their entire residue ball modulo 2^s₀ at any finer modulus, in a number of terms bounded in terms of that finer modulus alone. Repeated squaring gives the exact order. PR182 §1 supplies a finite common-future subcylinder in every such ball for each affine pair. The finite menu gives a uniform finite maximum of both the scan length and the merger clock. This proves the bound.

Unlike a uniform estimate based on a preceding block, the zero-slope case supplies a finite word impossible from *every* positive parent. It also holds for signed integer parents whose valuation is finite, if an invariant mark is defined on their complete trajectories. The noninteger root with A=0 is exceptional to the peeling argument.

## Ten prior two-cycle cases

The paired base-four representatives from the cited census give the following coefficients of v, choosing the best available phase on each side. A zero means that sufficiently many copies alone form a forbidden finite word for ordinary parents.

| Base-four word | Fraction | Coefficient |
|---|---:|---:|
| 23 | 11/15 | 4/5 |
| 2223 | 57/85 | 0 |
| 2233 | 35/51 | 32/31 |
| 2333 | 191/255 | 0 |
| 222233 | 547/819 | 0 |
| 223333 | 563/819 | 0 |
| 233333 | 3071/4095 | 1/7 |
| 222222223 | 174763/262143 | 0 |
| 222322333 | 9253/13797 | 0 |
| 222333233 | 9269/13797 | 0 |

For the explicit word at denominator 85 every phase is on a cycle by tick 27, and 100 further steps always add 56 odd ticks. Thus all v≥27 reduce to one of v=27,…,126. In the forms at the extended clock, replacing v by v+100 leaves all offsets unchanged and adds 56 to every grade. Removing the common minimum grade and absorbing it into the free odd multiplier leaves precisely the same normalized forms. The replay splits that free odd multiplier into binary cylinders and checks equal slopes and offsets of two opposite arms. It validates each leaf on two actual positive lifts of the parent with its prescribed valuation, and checks the cylinder partition and the disjointness claim for the separate denominator-262143 example. Run `python -B check_initial_powers.py`.

No arbitrary aperiodic address is excluded by these estimates. The dyadic and denominator-three corner pilots have a zero-frequency side. The three positive coefficients are upper bounds for this construction; optimality for arbitrary ordinary merger times is open.
