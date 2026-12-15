# Rearranging two types of blocks on a periodic orbit

**Proposed elementary restriction on the least cycle at a given clock.** Fix a shortcut length $t$ and number $k$ of odd departures. Suppose a nontrivial positive cycle exists with those totals, allowing a repetition of a shorter period. Among all such cycles choose one with least minimum.

Take **any cyclic decomposition** of its odd valuation list into two fixed gap words $U,V$, each occurring at least once, in arbitrary order. Here a gap $a$ is represented by the shortcut parity word consisting of a one and $a-1$ zeroes, so both blocks begin at odd states. Put
$$
  D=2^t-3^k,\qquad
  T^I x=\frac{P_I x+C_I}{Q_I},\qquad
  P_I=3^{k_I},\quad Q_I=2^{t_I},\quad d_I=Q_I-P_I
$$
for $I=U,V$, where $T^I$ denotes the prescribed affine composition, $t_I$ is its shortcut length and $k_I$ its odd count. Define
$$
                   \Delta=C_U d_V-C_V d_U.
$$
The same commutator, up to sign, was used for the special order $U^a V^b$ in [L-9604](https://github.com/GettysburgResearch/collatz/blob/c716eae33b7627da361b87052c204b2d1cb2f81f/research/integer-first-offense/claims/L-9604-two-block-commutator-sieve.md). Here the word order is unrestricted. The main step replaces **every occurrence of a type simultaneously** and optimizes the height at a specified point inside one block.

**Results.**

1. If each block contains a gap greater than one, then
   $$
                            \gcd(D,\Delta)>1.                         \tag{1}
   $$
   In particular a nonzero commutator supported on the primes two and three excludes such a decomposition.
2. Even with a block consisting entirely of ones, $\gcd(D,\Delta)=1$ requires that the other block have exactly one gap greater than one. If additionally $|\Delta|$ has no prime factors outside two and three, the pure block has just one letter and the other block's exceptional gap is 2 or 3.
3. There is a stronger modular test below when the gcd is larger, including a lower bound by the number of internal starts of increasing runs.

The restriction concerns a representative minimizing over cycles with the given clock. If a different cycle at that clock has a forbidden presentation, the construction supplies a genuine cycle with a **smaller** minimum. The conclusions leave general clocks and general parity words open.

## Why all arrangements can sometimes be realized

Cut at one block boundary and write the types in order $I_0,\ldots,I_{n-1}$. Define
$$
 W_j=\prod_{h<j}Q_{I_h}\prod_{h>j}P_{I_h},
 \quad A=\sum_{I_j=U}W_j,\qquad B=\sum_{I_j=V}W_j .
$$
Then
$$
             D=A d_U+B d_V,\qquad D x=A C_U+B C_V                   \tag{2}
$$
at the boundary value $x$. The first identity telescopes and the second is affine composition. In particular $D>0$. Also $t<2k$ since $2^t$ is the product of $3+1/y$ over the odd states $y>1$.

Let $g=\gcd(A,B)$, $a=A/g,\ b=B/g,\ d=D/g$. Thus $a,b$ are positive and coprime and $d$ is a positive divisor of $D$. We have
$$
              d(d_V x-C_V)=a\Delta,\qquad
              d(C_U-d_U x)=b\Delta.
$$
Hence $d\mid\gcd(D,\Delta)$, including when $\Delta=0$.

Replace $U,V$ by **any** shortcut words $U',V'$ of the same respective lengths and odd counts. The new words may start even. Place the chosen replacement at every occurrence. The result is an actual positive integer cycle exactly when
$$
                    a C_{U'}+b C_{V'}\equiv0\bmod d,              \tag{3}
$$
and its boundary state is then $(a C_{U'}+b C_{V'})/d$. Indeed the positive rational period solution is forced by (2). An integral solution follows all prescribed parities. In the cleared equation for a shortcut path, reduction modulo two forces the first parity since each numerator multiplier is odd. Peel off the first step and repeat to the endpoint. All intermediate states are positive. The cycle cannot be the standard one because $t<2k$. In particular when $d=1$ the **entire product of the two choices** is allowed.

## Minimum attainable inside one occurrence

Assume $d=1$. Take the boundary cut immediately before a block containing the selected global minimum, allowing the minimum at its start. Rename the current type $I$ and the other type $J$. Write $A_*,B_*$ for their positive coefficients in the expression for $x$ from (2). Put
$$
           E_I=t_I-k_I,\quad c_I=3^{k_I}-2^{k_I}
$$
and likewise for $J$. The least offset for a type is $c_I$, attained only by putting all ones first. Indeed an adjacent $01$ changed to $10$ decreases the local offset from 2 to 1, and in a longer word this decrease is multiplied by the prefix denominator and suffix numerator multiplier.

Over all rearrangements and all phases of the selected occurrence, the smallest achievable state is
$$
                   A_*c_I+B_*\,2^{-E_I}c_J .                         \tag{4}
$$
For $E_J>0$ it requires $I$ to have all its zeroes first, with the selected state just after those zeroes, and $J$ all its ones first. For $E_J=0$, the zeroes in $I$ must still occur together, with the selected state immediately after them.

Here is a verification. Suppose the prefix before the selected state contains $q$ ones and $e$ zeroes. Its denominator is $2^{q+e}$ and multiplier $3^q$. For fixed counts the state is strictly increasing in the offsets of the prefix, suffix and other word because the boundary value is a positive linear combination of the offsets of $I,J$. Hence their minimizing arrangements put ones before zeroes separately in all three strings. In this case
$$
 C_I=3^{k_I}+(2^e-1)2^q3^{k_I-q}-2^{k_I+e}.
$$
Putting $r=(3/2)^q$, the state after the prefix is
$$
 A_*(3^{k_I}-2^{k_I}r)
    +2^{-e}\big[A_*3^{k_I}(r-1)+B_* c_J r+r-1\big].
$$
The bracket is positive, so $e=E_I$ is necessary. Substituting it and using $A_*d_I+B_*d_J=1$ gives
$$
          A_*c_I+B_*2^{-E_I}
             \big[c_J+(r-1)(2^{t_J}-2^{k_J})\big].
$$
This proves (4) and its equality conditions.

In the chosen least cycle the actual minimum must realize (4), since all comparisons are with genuine cycles at the same clock. If both types have zeroes, this forces $I$ to begin with a zero, whereas a gap word begins with a one. This proves (1). If one type is pure, the equality conditions require the zeroes of the other type to occur together whether that type is $I$ or $J$. There must be zeroes somewhere since $D>0$.

For a pure block with $K$ ones and the other block $1^q0^E1^{L-q}$ in shortcut notation, direct composition gives
$$
              |\Delta|=(3^K-2^K)(2^E-1)\,2^q3^{L-q}.
$$
The first factor is prime to six, so it must be one for the stated prime support, giving $K=1$. For $E\ge3$ the second factor is seven modulo eight, impossible for a power of three. This proves the second result.

## Residue test without the coprimality hypothesis

Use the same cut immediately before the occurrence containing the minimum, but allow arbitrary $d$. List every internal occurrence of $01$ in the two **types** in shortcut notation, counting a position once per type. Remove the one straddling the selected state if there is such a position in its type. For each remaining position in a type $I$ record modulo $d$ the number
$$
    a_I\,2^{\text{prefix length}}3^{\text{suffix odd count}},
               \qquad a_U=a,\quad a_V=b,
$$
where prefix and suffix exclude the two letters. **No nonempty subcollection can sum to zero modulo $d$.** The positions are disjoint, and switching any chosen ones from $01$ to $10$ decreases the weighted offset by the sum of those numbers. The decreases add since each switch preserves both counts. A zero sum would satisfy (3). The boundary state would strictly decrease and the prefix to the selected state would retain its multiplier and denominator with weakly smaller offset. This contradicts minimality.

Consequently the number of retained positions is strictly below $d$, by taking successive partial sums including zero. Within a single type $I$ the number is strictly below $d/\gcd(d,a_I)$ by removing its weight. A string of $h$ zeroes followed by a one, not cut internally by the selected state, allows moving that one across any $j\le h$ zeroes. This changes the weighted offset by a product of $a_I$, powers of two and three, and $2^j-1$. Thus $h$ must be smaller than the order of two modulo $d/\gcd(d,a_I)$ when this modulus exceeds one. For modulus one every such nonempty move is excluded.

In gap coordinates the internal $01$ positions count exactly the nonfinal gaps greater than one. The modular argument by itself also works with any finite set of types, putting the gcd of all the weights in place of $g$. For more than two types the two-column commutator bound on $d$ was not used and does not follow from that argument.

## Examples

* The two gap words $(2,1)$ and $(2,2,1)$ have $(C_I,d_I)=(7,-1),(37,5)$ and $|\Delta|=72$. No least representative of a clock can be assembled from just these two words. These are the two local comparisons in [PEAKTEST](PEAKTEST.md).
* For a fixed $E\in\{1,2\}$ and fixed $r\ge1$, consider the two parity blocks $1^r0^E$ and $1^{r+1}0^E$. Both begin with a one. Their commutator has absolute value $(2^E-1)6^r$ by direct expansion. Thus in a least representative with all zero runs of length $E$, the successive lengths of one runs cannot all belong to $\{r,r+1\}$ with both lengths present.
## Replay

[rearrange.py](rearrange.py) tests the phase minimum and all equality conditions on 66,006 rational arrangements at 409,993 phases. The phase calculation remains valid with coefficients $A/D,B/D$ without requiring all the arrangements to be integral. For the 132 integral cases in this check, it verifies the actual elementary steps and the commutator divisibility. It also checks 281 simultaneous switches. No nontrivial positive cycle is presumed by the replay.
