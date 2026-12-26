# When can an affine change of launch rewrite a whole row?

**PROPOSED.** Here is a finite constraint on using an ordinary parity tape to carry a new row of a cellular automaton. It allows the number of odd steps to vary with each symbol. It uses no result about asymptotic Collatz orbits.

## 1. Statement

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. Write $E(w)$ for the unique residue modulo $2^{|w|}$ with departure parities $w$, earliest first. Indeed a lift by $2^j z$ preserves the first $j$ parities and adds $3^{Q_j}z$ to the endpoint, where $Q_j$ counts the odd steps. The two lifts at the next digit have opposite parities. All residues here can be realized by positive integers.

Take $m\ge5$ cells of $k$ bits each. Independent input alphabets $A_i$ and output alphabets $D_i$ consist of binary words of length $k$ with
$$
                  2\le |A_i|=|D_i|<2^k .
$$
There is no condition on their weights. Suppose a rule $F$ carries every row in the input product into the output product and, for fixed $u$ odd and $v$,
$$
                 E(Fw)=uE(w)+v\pmod{2^{km}}.                  \tag{1}
$$
The coefficients can depend on the row length. Odd denominators are allowed. Neither locality nor an inverse rule is assumed.

**Claim.** Each of the first $m-4$ outputs is a permutation between the corresponding two alphabets, independent of all other symbols. On that cell the output weight minus the input weight is constant. If all alphabets on both sides are the same $A$, the permutations there are the **same involution**, allowing the identity. In particular a full row of independently varying, properly encoded cells cannot be updated by a genuinely interacting rule this way.

Why test (1)? At fixed weight $q$ put $B=2^k,M=3^q,z=B/M$. A cell with ones at $r_1<\cdots<r_q$ starting at zero has offset $p=\sum_i 2^{r_i}3^{q-i}$. An entire tape is packed by
$$
                  E(w)=-M^{-1}\sum_{i=0}^{m-1}p_i z^i
                           \pmod {B^m}.
$$
A proposed update by a linear combination of delayed taps plus background has (1) whenever the constant tap is odd. Even allowing arbitrary carries in the cells does not change this conclusion if the carries telescope. For example a change $p_i\mapsto p_i+B s_{i+1}-M s_i$ contributes only $s_0-z^m s_m$ to the packed value. The last term vanishes at this precision for integral carries, and a fixed entrance carry just shifts the constant.

This is a condition on a representation of a complete updated row. It differs from [PR 254, ROWS](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/ROWS.md), which tests affine **functions of individual data bits** at several cuts and uses a pair of Rule 110 identities. A launch packing via $E$ can have high degree in those bits.

## 2. A finite rigidity calculation

Let $S$ be the packed set for a suffix of $l$ cells with product alphabets as above. No complete residue class modulo $2^{k(l-1)}$ is contained in $S$ inside the ring modulo $2^{kl}$. All possible last symbols would occur in such a class.

For any affine permutation $g(x)=a x+b$ of $S$ with $a\equiv1\bmod 4$,
$$
                  g(x)=x\pmod {2^{k(l-1)+1}}\quad(x\in S).       \tag{2}
$$
If the displacement at $x$ has valuation $d<kl$, its orbit is the full class of $x$ modulo $2^d$. In fact the displacement after $j$ iterations is the first displacement times $1+a+\dots+a^{j-1}$, of valuation $d+v_2(j)$ before truncation. The sum for an odd number of terms is odd and each doubling adds exactly one factor of two. Thus $d>k(l-1)$. This also proves (2) for translations. For any odd affine permutation, its **square** satisfies (2).

Consequently, for $l\ge4$, if two odd affine maps send one such packed product onto another and their slopes have ratio $3^h$ with $|h|\le2k$, the slopes agree. Compose one with the inverse of the other and square. Two input residues differing within the first cell have difference of valuation at most $k-1$. If $h\ne0$, (2) would force
$$
 k(l-1)+1\le k-1+v_2(3^{2h}-1)
          = k+2+v_2(h) \le k+2+\lfloor\log_2(2k)\rfloor ,
$$
impossible for $k\ge2$. Here the valuation follows by factoring the geometric sum for base 9. With equal slopes, the two maps agree modulo $2^{k(l-1)+1}$ by the translation case on the output set.

## 3. Applying it inside the tape

Equation (1) is bijective on the two products by cardinality. Output prefixes are determined by input prefixes and conversely, by invertibility modulo each shorter power of two. At a cut after $j$ cells, fix an input prefix $P$ with its forced output prefix $P'$. The induced map on the packed suffix is affine of slope
$$
                          u\,3^{|P'|_1-|P|_1}.                 \tag{3}
$$
Indeed varying the incoming suffix by $d$ changes the launch by $2^{jk}3^{-|P|_1}d$. Propagating this through (1) and the output prefix gives (3). This map carries the entire input suffix product onto the output suffix product.

Induct on $j$ for $0\le j\le m-4$. At $j=0$ the weight difference of the prefixes is zero. If it was independent of the prefix at $j-1$, the exponents in (3) for any two prefixes at $j$ differ by at most $2k$. At least four cells remain. Section 2 makes the exponents equal, proving the induction. Moreover all these maps at a given cut have identical action on the next cell. This yields the claimed independence, and subtracting consecutive common exponents gives the weight assertion.

For a common alphabet the weight differences are zero by averaging over the cell permutation. The suffix maps then have the original slope. Compare each with the original map restricted to the corresponding **shorter precision**. Both permute the same suffix set. By (2) their relative translation vanishes on the first cell. Applying (2) also to the square of the original map shows that the common cell action squares to the identity.

For a delayed multiplier with $v_2(u)=a>0$ and common input and output alphabet, one consequence holds if the original affine map sends the product into itself. Iterate it $d=k/\gcd(k,a)$ times. The leading $b=ad/k$ output cells are constant. If $m-b\ge5$, remove them by applying $T^{kb}$ to the encoded residue. The resulting affine map on the first $m-b$ input cells has odd slope and sends that product into itself. The conclusion now holds for the first $m-b-4$ outputs after the delay of this **iterate**. It need not describe an individual step.

## 4. What escapes the calculation

Overlapping codes, history-dependent alphabets, spare output symbols, and a final readout bit are all outside (1). An ordinary shift of the parity tape also need not have odd slope on the original precision. The restriction to the full product of independent symbols is significant. It cannot be inferred from one set of reachable rows.

## 5. One spare output symbol suffices for a nonlinear local rule

Here is an expanding example using **translation alone**, so the launch adjustment is the same for every input of that width. Set $k=14,q=9,B=16384,M=19683$. Identify words by their sets of odd dates.

| Type | Odd dates | Offset |
|---|---|---:|
| input 0 | 0,1,2,6,7,8,9,11,12 | 61531 |
| input 1 | 1,3,4,5,6,8,9,10,13 | 78026 |
| output $-$ | 1,4,5,6,7,8,9,10,11 | 114002 |
| output $0$ | 0,5,6,7,8,9,10,11,13 | 212417 |
| output $+$ | 4,5,6,7,8,9,10,11,13 | 310832 |

These numbers follow from the formula in §1. For $b_i\in\{0,1\}$ put $b_{-1}=0$, and let the output symbol be the signed difference $b_i-b_{i-1}$. The offsets satisfy
$$
 p_i=61531+5(M-B)b_i,\qquad
 p'_i=212417+5M(b_i-b_{i-1})=p_i+150886+B(5b_i)-M(5b_{i-1}).
$$
Thus $E(w')=E(w)+v$, where
$$
               v=-150886\,M^{-1}\sum_{i=0}^{m-1}(B/M)^i\bmod B^m .
$$
Choose any positive lift of this translated input. In each output cell, its departure at date 0 is $[b_{i-1}=b_i]$, and the departure at date 1 is $b_{i-1}(1-b_i)$. Hence a single ordinary orbit reads all adjacent nonlinear gates, including overlapping gates. It grows in multiplier by $(19683/16384)^m$. No feedback is applied during the orbit. The full launch has a deterministic logspace description by uniform integer arithmetic or can be formed directly by the finite formula.

The three symbols are genuinely needed for this type of output. With two independently selectable input symbols per cell, a two-symbol output restriction in every cell would imply the first $m-4$ cells are independent by §1. A single fixed output symbol in some cell cannot rescue a two-symbol cap, since the odd affine map is injective and would have fewer output rows than input rows. This minimality applies to the complete-tape odd affine representation, for all sufficiently long rows.

The two nonzero symbols remember the direction of the transition. Replacing both by one code for inequality would require another operation. This example produces a tape of **observations** with residual information about the old row. It supplies no efficient iteration of the projected two-symbol rule.
