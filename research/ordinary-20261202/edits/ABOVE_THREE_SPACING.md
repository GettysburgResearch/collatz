# A growing physical gap above three times the least odd state

Under the source-qualified inputs of the [strict threefold spread theorem](../creative/STRICT_PHYSICAL_THREE.md) and the [unrestricted 3.01 triple-sum theorem](../coordinator/MANY_SMALLER_PRECURSORS.md), the least and greatest odd states \(s,M\) of any nontrivial positive ordinary cycle satisfy
\[
                     M>3s+6s^{7951/10000}.
\]
In the narrow upper-height case the maximum lies at least three ranks above \(3s+1\), and \(M>3s+6s/p\) there, where \(p\) is the primitive odd period. The two finite rank exclusions and the power of \(s\) have separate proofs.

The sources include the published direct verification through starts below \(2^{71}\), the checked finite-height and continued-fraction results, the external two-logarithm estimate, and the effective sparse recurrence with its Voutier and Mann inputs. The result restricts a hypothetical cycle.

## Physical charts on the upper side of three

The [finite fourfold proof](../creative/LONG_EXACT_FOUR.md) handles \(s\le 2^{77,000,000}\). On the remaining range put \(z=\log_2s,\ l=\log_2p,\ \gamma=\log_23,\ A=\sum v_2(3x+1),\ q=A-p\). If \(M\le3.01s\), the [effective unrestricted triple count](../creative/ANCHORED_SIXTH_DIFFERENCE.md) gives \(p<s^{.211}\). The external clock gives \(s<2p^{5.055}\); the [continued-fraction floor](../coordinator/EXTREME_RANK_MASKS.md) still gives \(l>33,554,432\), since the product identity \(0<A/p-\gamma<1/(2s)\) is independent of the upper strip. In particular \(p^2/s<1/100\).

In the octave \([2s,4s)\) the distinct genuine odd rays have fundamental labels \(Z=cx,\ c\in\{1,2\}\). Their increasing lifted successor satisfies \(Z_{i+A}=3Z_i+c_i,\ Z_{i+p}=2Z_i\). The ordering follows from the unit-or-two tags, and summing the winding changes gives the shift \(A\). The least label is \(2s\). Its lifted image \(6s+2\) is twice the fundamental label \(3s+1\), so that label has rank \(q\). Every odd cycle state is a ternary unit. In particular \(M\ne3s\). The strict threefold result and oddness then give \(M>3s+1\). Write \(q+d\) for its fundamental rank, with integer \(d\ge1\).

The [anchored rank-angle estimate](../creative/ANCHORED_SIXTH_DIFFERENCE.md) depends only on the oscillation of the chronological log corrections and applies to this two-grade octave. It gives
\[
 \left|\log_2\frac{M}{3s+1}-\frac d p\right|\le\frac p{2s}.
\]
Thus \(M-3s>3(\ln 2)(d-.005)s/p>2d\,s/p\). In particular a lower bound on the rank displacement gives a physical lower bound even when \(s/p\) is very large.

## Excluding the first and second ranks above \(3s+1\)

Suppose \(d=1\) or \(2\). Use the ten fifth-order products from the [five-edge proof](../creative/STRICT_PHYSICAL_THREE.md) and the sixth-order product with strides \(1,1,2,3,4,5\). For each product of width \(W\le20\), begin the octave \(W\) ranks below \(2s\). Its first \(W\) labels lie below \(2s\), hence are odd; the wrapped tags doubled into the upper end are two. The upper cutoff continues to exceed \(M\). Indeed the anchored shift in log angle from \(2s\) is at most \(W/p+p/(2s)\), and \(M\le3.01s\). The rank of the actual maximum is now \(q+W+d\). Every winding-one arrival whose source rank exceeds \(W+d\) is still forced two. The exceptional source ranks are among \(0,\ldots,W+d\); equivalently the cuts \(D=W-r\) range from \(-d\) through \(W\).

The [weak-sign coding argument for the qualifying products](JOINT_FIFTH_MASKS.md) applies on this side unchanged in its physical inputs. In detail, first and last forced rows on the high arc exceed the new maximum rank by a fixed fraction of \(p\). All possible exceptional source ranks are within \(22/p\) of zero in normalized angle. The auxiliary octave \([2^{7/8}s,2^{15/8}s)\) is also two-grade because \(M<2^{15/8}s\); over its first \(2^{19}\) ranks the labels are below \(2s\). Its common reverse-edge two-child rule uses only ternary-unit labels and unwrapped tags one or two. The polynomial argument on any required stride therefore remains valid. Moving the coding cutoff \(N+11a_{\max}+W+20\) ranks below \(2s\) increases the variable-row endpoint from \(q+\Theta-k\) to \(q+\Theta+d\). With \(d\le2\) the added arc is still shorter than \(.000059p\). The calendar entropy bound, anchored diameter and 78,000-bit margin in the cited proof all continue to hold.

Consequently each product requires both signs of a full five-edge exit. For clarity, retaining the forced winding-one checkpoints over ordinary stretches gives \(8h=9g+v\) or \(32h=27g+3u+4v\) with \(|u|,|v|\le6\); both preserve \(g\le1\) and by sign reversal \(g\ge-1\). Omitting an exceptional arrival creates exactly the five-edge block of windings \(2,2,1,2,1\), since its source rank is within \(W+d\) of zero. Distinct omitted arrivals are separated by more than five dates. If these blocks also preserved \(g\le1\), the circular checkpoint sequence would either stay below that threshold or stay above it. The two-step formula on the high arc would give one weak sign for the corrected stencil, contradicting the coding argument. The opposite threshold works in the same way.

Measure offsets \(y=j-D\) across a stencil relative to the physical \(2s\) source. Write \(E,S,A,B\) for the preceding, source, arrival and following rows in the five-edge block, and write their tag bits as zero for one, one for two. The \(S\) bits are zero below offset zero. The \(A\) bits are one above \(d\). The genuine source \(2s\) is even, and the genuine maximum at arrival index \(d\) is odd. At the common winding-one step every column satisfies \(S_y\le A_y\), since its native odd valuation is \(1+\log_2(c_A/c_S)\ge1\). Thus \((S_0,A_0)=(1,1)\) and \((S_d,A_d)=(0,0)\). This leaves at most one intermediate implication for \(d\le2\). The rows for all products refer to the same physical labels, as their interior labels on the four rows agree when the cutoff changes.

For a product \(Q\), let \(e,s_0,a_0,b\) be the signed sums of these four bit rows on the chosen cut. Their magnitudes are at most six. Direct iteration from forced value \(4g\) to forced value \(4h\) gives
\[
                  256h-243g=27e+36s_0+24a_0+32b .
\]
A positive exit \(g\le1,\ h\ge2\) has \((g,h)=(1,2),(0,2)\), or \((1,3)\), since the absolute correction is at most 714. The right side must therefore be 269, 512 or 525. For a negative exit take the opposite sign. The [endpoint generator](check_above_three_seam.py) enumerates all the allowed sums, and for each product and sign requires at least one cut with one of these values. It uses independent Boolean variables wherever no physical restriction was asserted. The resulting two unsatisfiable formulae rule out \(d=1,2\).

The included refutations are checked by the prior standard-library Python/C++17 unit-propagation replay. From this directory run \(\texttt{python -B check_above_three_seam.py --gap 1}\), then the same command with \(\texttt{--gap 2}\). The generator also supports \(\texttt{--write-cnf}\) for independent verification.

## Counting active rows on a nearly threefold cycle

Suppose that \(w=M-3s\le6s^{.7951}\). At every height in the previously verified finite range \(M>4s\) already contradicts this assertion whenever a nontrivial cycle is possible, since \(s\ge2^{71}\). On the upper range it implies \(M<3.01s\). There \(d\ge3\) by the preceding exclusion.

Use the [3.01 integer triple-sum property](../coordinator/MANY_SMALLER_PRECURSORS.md) on offsets \(0,\ldots,W_0=\lfloor p/l^6\rfloor\). Its octave has \(L=2^{7/8}s\), so each of \(2s,3s+1,M\) has the same physical label as in \([2s,4s)\) and the intervening rank differences stay \(q,d\). A base row can be variable only if its window meets or crosses the interval from \(2s\) through \(M\). The lower labels are odd, upper labels even, and doubled wrapped labels are even with tag two. Hence the number of possibly varying base ranks is at most \(q+d+W_0+1\).

For \(n=\lceil(z+4)/\gamma\rceil+1\), the map from an initial base rank to its base rank at any specified date is a permutation. Averaging over these initial ranks gives a single common calendar with at most
\[
              k\le n(q+d+W_0+1)/p < (\gamma-1)n+2
\]
variable dates. To check the last inequality, \(d/p\le w/(2s)+p/(2s)\) by the angle estimate and \(3\ln2>2\). Also \(n<z,\ l>(z-1)/5.055>z/6\). The sum of all extra terms is at most \(z[1/(2s)+3s^{-.2049}+s^{-.789}/2+(6/z)^6+1/p]<2\) on the upper range. For instance both negative powers and \(1/p\le2^{-z/6}\) are below \(z^{-2}\) there, as follows from \(z/6>2\log_2z\).

At this base the \(W_0+1\) columns of native tag bits on the \(k\) retained dates form a genuine binary \(B_3\) code. Equal triple sums of those bits determine the same aggregate tags throughout the \(n\) dates. The common dyadic winding makes the initial difference of triple sums divisible by \(2^{\lfloor nA/p\rfloor}>8s\). Its actual range and the every-base integer triple-sum property are precisely those checked in the 3.01 theorem, including partially wrapped windows.

The [finite binary three-sum path bound](BINARY_THREE_SUM_PATH_BOUND.md) gives, after padding to the next 400 bits,
\[
  l < 18\log_2z+3+.55512(k+400)
    < .2049z .
\]
Indeed \(W_0+1>p/l^6\), and the polynomial factor in that bound is at most \(8z^{12}\). For the last comparison use \(1.58496<\gamma<1.58497\), \(n<(z+4)/1.58496+2\), and \(\log_2z\le 27+(z-77,000,000)/50,000,000\). The latter bound follows at the left endpoint and by differentiation. The [exact rational check](check_above_three_spacing.py) verifies the endpoint and slopes. We have obtained \(p<s^{.2049}\), so the physical spacing \(w>2d\,s/p\) with \(d\ge3\) contradicts the starting size of \(w\). This proves the claim.
