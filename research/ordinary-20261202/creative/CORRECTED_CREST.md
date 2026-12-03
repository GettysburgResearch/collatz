# A true ancestor of smooth core below five fourteenths of the least disagreement

In the bounded-cycle alternative of PR205, let \(3q\) be the least bad multiple of three and \(s=(3q-1)/2\) the least odd site of the selected cycle. Some actual positive ancestor of that cycle has smooth core strictly below \(5q/14\). The smooth core is the positive integer after all factors of two and three are removed. This strengthens the [three-eighths descent](../cycles/CREST_CORE_DESCENT.md). The remaining interval \(14/5<q/u\le3\), for a least bad smooth core \(u\) with \(9u\) bad, is still possible by this argument.

On the branch where all ancestor cores are already known to be at least \(q/3\), the conclusion localizes to a genuine three-odd run. There is an odd \(a\) prime to three, \(q/3\le a<5q/14\), for which \(8a-1,12a-1,18a-1\) are successive actual odd cycle sites and \(27a\) feeds the cycle. Indeed the \(q/3\) floor alone forces all runs to have length at most three and supplies the full word count below. If every three-odd run had \(a\ge5q/14\), the identical physical carry argument and count would give the same contradiction. Consequently the small core comes from one of these actual runs under this weaker floor.


The new physical step is a corrected integer sequence on a short interval of ordered rays. On every phase cell our finite carry graph retains a nonzero difference of two pair sums. On a particular interval the surviving difference is exactly the sum of four individually specified integer corrections, with the signs of the original relation. Subtracting those corrections gives a true zero interval for a geometric rank sequence.

## Physical arm data

Assume that every positive ancestor has smooth core at least \(5q/14\). A maximal odd run starting at \(2^m a-1\) has \(a\) odd and prime to three. The neighboring singleton exits put \(3^ma\) in the same component. The final odd state satisfies \(2\cdot3^{m-1}a-1\le8q-1\), whence \(3^{m-1}\le56/5\) and \(m\le3\). Two successive native valuations equal to one therefore occur in a three-odd run, whose landing is \(18a-1\ge(30/7)s+8/7\). Every odd site lies in \([s,(16s+7)/3]\). [Native run geometry](../cycles/CORE_FOUR_SOURCE.md)

Use the integer labels and notation from the [isolated-ones proof](../cycles/ISOLATED_ONES_EXCLUSION.md). In the octave with lower cutoff \(15s/4\) the rank labels are \(Z=cx\), with \(c=1,2,4\). The sequence \(Y=(Z-c)/4\) is integer. A valuation one at tag one would land above the physical ceiling. With native valuation \(e\in\{1,2\}\) and common winding \(b\), put \(d=c/2\) for \(e=1\) and zero otherwise. Then
\[
      2^bY'=3Y+d,\qquad 2^bc'=2^ec.
\]
If \(e=1\), \(Y=d\pmod c\), and if \(e=2\), \(Y=0\pmod{2c}\). For a two-letter history with preceding valuations \(e_0,e_1\), define \(w=(e_0-1)+2(e_1-1)\) and encode the current state by \(t=4c+w\). Its true \(x\bmod9\) is obtained by applying the two native affine edges to zero modulo nine. Hence \(Y=c(x-1)/4\bmod9\) is known from the state. Known lower and upper bounds on the physical log-height of a two-letter history also follow from the bounds for both its one-letter subwords, the native log increments, and the new two-one landing floor above. At the heights under consideration each log increment differs from \(\log_23-e\) by less than \(10^{-9}\).

## The corrected sequence

Let \(p\) be the least odd period, \(l=\log_2p\), \(W=\lfloor p/l^6\rfloor\). Take any two distinct unordered pairs of offsets in \([0,W]\), allowing repeated offsets. Their difference polynomial \(P\) has at most four terms. If their integer \(Y\)-sums coincide at any fundamental start then \(H=P(E)Y\) is zero there. At each subsequent base rank on the true circuit,
\[
               2^bH'=3H+d_1+d_2-d_3-d_4 .
\]
The [integer verifier](check_corrected_crest.py) starts from every modularly permissible four-arm state at \(H=0\). For each genuine choice of the four valuations it checks the signed sum of the binary congruences, the divisibility of the next carry, and the next signed ternary residue modulo nine. It sorts the two same-sign arms and may exchange signs with \(H\mapsto-H\).

Spatial fractions use 8192 equal cells. For the true fractional step \(A/p-1\), a given cell maps inside the union of its two indicated consecutive rotations. The floor of 8192 times that step follows from the rational bounds for \(\log_23\) and \(0<A/p-\log_23<1/(2s)\). The true unwrapped column log-angle differs from the base fraction by less than \(10^{-6}\) throughout the short window, by the cited anchored geometry and period bounds. All physical height masks are enlarged by two whole cells. These enclosures also cover a partially wrapped window since its initial wrapped tags double and the underlying odd integers and their native histories agree. All tested cuts, floors and logarithm brackets are rational or integer.

The forward closure has 601 carry states and the largest absolute carry is nine. A forward pass deletes state-cell pairs with no surviving successor, then a backward pass deletes those with no surviving predecessor. Iterating preserves every cyclic walk and leaves 257 states. To each fundamental rank assign the bounded integer \(g(t)\) using the following table, with zero at every remaining state.

| \(t\) | 4 | 5 | 9 | 10 | 11 | 18 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(g(t)\) | 4 | 7 | 5 | 6 | 9 | 3 | 0 |

On every surviving state-cell pair in \([2614,2624)/8192\), the checker verifies \(H=g(t_1)+g(t_2)-g(t_3)-g(t_4)\). Thus the ordinary integer sequence \(Y_r-g(t_r)\) satisfies \(P(E)(Y-g)=0\) throughout the interior of this spatial arc. That arc lies away from both fundamental endpoints. Its length exceeds \(p/1000\), leaving more than \(p/2000\) after allowance for endpoints and the entire offset window. The corrected sequence is within the required relative error \(2^{-5100}\) of \((Z_0/4)2^{r/p}\). Indeed the relative anchored error of \(Z\) is at most \(p/s\), and the correction to \(Z/4\) has magnitude at most ten. The finite height and clock bounds give \(|Y-g|<p^6\). The [effective sparse recurrence](../coordinator/EFFECTIVE_RANK_RECURRENCE.md) now rules out this zero interval. Consequently the \(W+1\) original labels \(Y\) at every base are a Sidon set.

## The effective contradiction

The stronger assumed core floor implies \(q/u\le3\). The [25-trit source certificate and finite join](../cycles/CREST_CORE_DESCENT.md) for that whole range give at most 359 bits per 768 dates. In particular the two same-prefix difference count for the Sidon columns gives \(l<1546+.19663\log_2s+6\log_2\log_2s\). Above the certified finite range \(\log_2s=108,237,616\), the [direct single-profile clock](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md) requires \(l>(\log_2s-400)/5.0564\). The inequalities are separated by more than 121,000 bits at that height and increasingly thereafter. Smaller minima are excluded by the finite calculation. This proves the claimed ancestor descent.

Run `python -O -B research/ordinary-20261202/creative/check_corrected_crest.py` from the repository root for the new finite step. Its positive control verifies that the surviving uncorrected \(H\) can be nonzero on each of the 8192 cells.
