# Positive occupation above four times the minimum on unrestricted cycles

**Finite replay status.** The lower 441 cells, 66 middle slabs and narrow upper slabs completed. The wide cover now joins 480 contiguous slabs from bit 8,192 through 68,745,201. The calculation reuses previously evaluated exact modular lattice lists at identical upper endpoints and fills intervening gaps with new exact lists. The lists depend only on the upper endpoint. The [stored receipts](occupation_lattice_receipts.txt) give both middle list bounds per slab. The [receipt checker](check_occupation_receipts.py) recomputes the occupation cost and strict inequality at every join; its optional `--lattices` mode regenerates every modular list.

Let \(s>1\) be the least odd member of any nontrivial cycle of positive integers, and let \(p\) be the number of distinct odd members. The following are bounds on actual site counts with **no assumed ceiling on the greatest state or any division exponent**.
\[
\begin{array}{ll}
s\le 2^{77,000,000}:&
  \#\{x\text{ odd in the cycle}:x>4.0001s\}>2^{-34}p,\\
2^{8192}\le s\le2^{68,500,000}:&
  \#\{x\text{ odd in the cycle}:x>4.1s\}>p/8192 .
\end{array}
\]
In particular, from \(2^{8192}\) through \(2^{67,108,864}\), more than \(2^{-25}\sqrt{s}\) different odd members exceed \(4.1s\). All results are finite height statements. Earlier papers bound occupation for other thresholds and use sparse excursions with four physical source segments. The present argument counts arbitrary excursions using actual dyadic grades, retains the sharp finite lattice lists, and reaches the displayed explicit thresholds. [Earlier sparse-excursion theorem, Weaver 181](https://rstation.ai/problems/collatz/papers/181/v1) · [Three-grade finite count and source dependencies](BEYOND_FOUR.md) · [Occupation replay](check_physical_outliers.py)

## Angular comparison without an assumed maximum

Call a site high if \(x>Rs\) at the threshold being proved and let its fraction be \(\delta\). At every site put \(Z_i=2^{g_i}x_i\in[4s,8s)\), where the integer \(g_i\le2\) can be arbitrarily negative. Write \(c_i=2^{g_i}\) and \(\theta_i=\log_2(Z_i/(4s))\). With \(\gamma=\log_2 3\), the physical increments give
\[
 \theta_j=\{\theta_0+j\gamma+E_j\},\qquad
 0\le E_j<j/(2s)\quad(j>0),\qquad
 B_j=\lfloor\theta_0+j\gamma+E_j\rfloor .
\]
The \(B_j\) are cumulative binary windings, and \(2^{B_{i+1}-B_i}Z_{i+1}=3Z_i+c_i\). This uses individual true odd edges even if the set of dyadic rays fails to preserve spatial order. The total native valuation still satisfies \(0<A/p-\gamma<1/(2s)\).

Take \(q=397573379,\ a=630138897\). On a block of \(q\) dates the actual phases differ from a rotated reduced \(q\)-grid by at most \(|q\gamma-a|+q/(2s)\) around the circle. The discrepancy in the fraction meeting any arc is at most
\[
 D=1/q+2|q\gamma-a|+q/s<2^{-28}\qquad(s\ge2^{71}).
\]
Expanding or shrinking the arc by the two endpoint errors proves this directly, including the cases in which the enlarged arc covers the entire circle. Averaging over all starting dates gives the same bound for the cycle, independently of \(p\). It follows by integrating the level sets that the average of \(2^{-\theta_i}\) differs from \(1/(2\ln2)\) by at most \(D\).

For \(R=4.0001\), a low site with \(c_i=1\) requires \(\theta_i\) in the narrow arc from the three-grade proof. At most one of any 15,601 dates lies there, by the same temporal spacing at scale \(s\), even with intervening arbitrary high sites. At every other low site \(c_i/2\ge1\); always \(c_i/2\le2\). The average of \((c_i/2)2^{-\theta_i}\) is consequently at least \(1/(2\ln2)-D-1/(2\cdot15601)-\delta>.72\) if \(\delta\le2^{-34}\). The corresponding upper bound is \(2(1/(2\ln2)+D)\). Since \(1/x_i=(c_i/2)2^{-\theta_i}/(2s)\), the elementary logarithm bounds yield
\[
                     1/(6s)<A/p-\gamma<7/(20s).
\]

For later use the possible winding calendars on an \(n\)-edge window still number at most \(n+1\). The thresholds \(\{-j\gamma\}\), \(0\le j\le n\), have mutual separation larger than \(n/(2s)\) on our windows. For \(512\le\log_2 s\le8192\) use \(n<15601\) and the verified \(0.00006\) spacing. On the upper slabs \(n<2^{27}\); the long continued-fraction bound gives \(\|d\gamma\|>1/(14465969d)\) for \(1\le d\le n\), which exceeds \(n/(2s)\). Its convergent bound extends to all such integer multiples by Legendre's criterion, or directly by best approximation. The interval \([\theta_0,\theta_0+n/(2s)]\) therefore encounters at most one threshold modulo one. Every actual floor \(B_j\) is the floor at one common shifted initial angle: if a threshold is encountered, choose a point on the side selected at that date. The threshold at time zero, if encountered just after the original initial angle in the lifted interval, leaves all positive-date floors constant and one can retain \(\theta_0\). The calendar is thus an ordinary rotation calendar for the slope \(\gamma\). In particular the bounds on moduli and counts of matched pairs in the four-segment calculation apply to the actual window.

## Counting physical windows at the lower heights

Suppose \(\delta\le2^{-34}\). In the 441 lower cells of the three-grade certificate let \([a,b]\) denote its final trimmed angular cell and \(w=b-a\). Count true launches with physical phase in \([a-2^{-25},b]\), deleting any whose next \(n+1\) sites contain a high member. The surviving count is at least
\[
 p(w+2^{-25}-D-(n+1)\delta)>pw ,
\]
since \(n+1\le429\). The enlarged physical cell still lies to the right of the original left endpoint by \(0.0000365-2^{-25}>\log_2(4.0001/4)\). The unperturbed left calendar and the upper clock buffer at the right edge enclose all \(B_i\) as in the finite replay. Thus at every date the physical phase is above the third-tag arc. The good window therefore has \(c_i\in\{2,4\}\) through its terminal date. The actual starting diameter after division by two is at most \(2s2^b\ln(2)(w+2^{-25})\), smaller than the original replay bound which allowed \(w+2^{-23}\) and an additional upper angular error. The integer launches on the good windows are distinct since distinct odd integers lie on distinct dyadic rays. The same 441 finite certificates now contradict this actual population, using the two-sided clock enclosure proved above. Below the first certified octave use the published verification.

On the next 66 slabs, covering binary log heights 512 through 8192, delete every starting window meeting a high site or the third-tag angle. The deleted fraction is at most \((n+1)(\delta+1/15601)<1/2\) on the recomputed slabs. All surviving \(Z_i/2\) are integers, including the terminals. Counting these windows by the local winding calendars and the two-grade lattice gives the same contradiction as the clean-majority count in the three-grade proof.

## Bounding the cost of unrestricted high excursions

Now take \(R=4.1\) and suppose \(\delta\le1/8192\). On the wide upper slabs put \(\tau=1/1024\) and average over the \(p\) initial dates. More than half the launches start and end low and have at most \(\tau n\) high sites in their \(n+1\) dates. Indeed the loss is at most \(2\delta+(n+1)\delta/(\tau n)<1/2\). The \(h\le\tau n\) marked positions lie among the \(n\) departure dates. Their sets have at most \(2^{H_2(\tau)n}\) choices, where \(H_2\) is binary entropy. This is the elementary binomial-tail count obtained by weighting subsets with \(\tau^h(1-\tau)^{n-h}\).

Within each consecutive run of \(L\) high sites, their grades are nonpositive. Put \(d_j=-g_j\ge0\) along the run. The preceding low site has \(g\ge0\), and the true native exponent is at least one while the winding is at most two. Hence \(d_1\le1\) and \(d_j\le d_{j-1}+1\). Set \(d_0=0\). The \(L\) nonnegative integers \(1+d_{j-1}-d_j\) sum to \(L-d_L\le L\), so the number of possible grade histories on this run is at most \(\binom{2L}{L}\le4^L\). Over all runs the cost is at most \(4^h\). This controls an arbitrary physical high crest and its full return, including a single large division exponent on the way down.

Condition on the true initial phase bin, winding calendar, set of high positions, and the grades at those positions. Expose the extra low third-tag positions only on the small angular arc as in the three-grade count. On the remaining dates the digits are twice admissible binary digits. A fixed exceptional site may break one matched edge at a multiplicative energy cost \(12/5\). High positions break at most \(h\) further pairs in all four segments, so their contribution after taking the fourth root is at most \((12/5)^{h/4}\).

Some fixed high digits are rational with very large dyadic denominators. To keep the exact source modulus, take any one realized reference path in the same conditioned class; an empty class costs nothing. Initial and terminal labels of all these paths are integers because those endpoints are low. Subtract the reference affine recurrence. All fixed rational contributions cancel. The remaining differences are twice the differences of integral binary digits, and the terminal term is divisible by \(2^{B_n}\). Hence the allowed integer initial residues are a single translate of twice the usual four variable segment residues modulo \(2^{B_n}\). As before their sum must meet one of two arcs, each of length \(2s/2^{B_n}\). A fixed full digit word identifies at most one integer starting label in the physical interval of length \(4s<2^{B_n}\). This argument never rounds a rational high state to an integer.

Compared with the preceding three-grade logarithmic period count, the total additional loss in bits is at most
\[
 1+n H_2(\tau)+2\tau n+\tfrac14\tau n\log_2(12/5)
                    < 1+15n/1024.
\]
The extra one pays for keeping at least half the actual launches. The replay checks the entropy inequality by integer powers, the exact lattice lists, and the resulting strict clock contradiction on contiguous slabs from 8,192 through 68,500,000 in binary log height. On the last narrow slabs through 77,000,000, taking \(\delta\le2^{-34}\) instead allows deletion of every window that meets a high site, since \(n<2^{27}\). The narrow three-grade count then requires only one additional bit for retaining at least half the launches. The lower clock \(p>2^{-12}\sqrt s\) throughout \(s\le2^{67,108,864}\) follows from the same directed continued-fraction audit whenever \(p<\sqrt s\). This proves the stated cardinality consequence.

## Unbounded heights and ordinary open paths

There is also a consequence beyond every computed height. For all sufficiently large integers \(K\), at most **39** dyadic octaves in \([2^K,2^{2K}]\) can contain the minimum of an ordinary cycle having at most \(p/8192\) odd members above \(4.1s\). In particular among the first \(J\) octave indices only \(O(\log J)\) can support such a minimum. The onset in this statement is ineffective.

The open-trajectory input is as follows. Let \(s\) be any sufficiently large positive floor. If \(N\) consecutive distinct ordinary odd states are all at least \(s\) and at most \(N/8192\) are above \(4.1s\), then \(N\ll s^{.486}\), uniformly in their maximum. The same \(p\ll s^{.486}\) estimate holds on a cycle with this sparse upper occupation. We give the large-height count to specify the external arithmetic input and its scope.

Fix \(\sigma>0\) small. Take four length-\(l\) source segments and two length-\(g\) guards as in the [fixed-place source separation theorem](https://github.com/GettysburgResearch/collatz/blob/5136b7fe70176172405a0de168a2de2ed26429b8/research/astra-global-rigidity-20261128/cycles/FOUR_COPY_WIDTH.md), with \(l=\lceil\log_3(4s)/3\rceil\), \(g=\lceil\sigma l\rceil\), and \(n=4l+2g\). On an open path discard the final \(n\) positions from the possible start dates. If \(N\le 10n\) the bound follows immediately. Otherwise the same averaging and endpoint deletion leave more than \(N/2\) distinct good starts. For a cycle the same count gives more than \(p/2\). For \(j\le n\) the elementary logarithm bound gives \(\|j\gamma\|\gg j^{-4.59}\). Since this is greater than \(n/(2s)\) for large \(s\), the preceding local winding argument again applies. In particular every cumulative winding on every tested subinterval of length \(t\) is \(t\gamma+O(1)\), uniformly over arbitrary high excursions.

In a fixed initial phase bin of width \(\eta>0\), irrational rotation equidistribution uniformly in the translate puts at most \((\omega+\eta+o(1))l\) candidate low third-grade positions in each segment, \(\omega=\log_2(4.1/4)\). One may prove this by bounding each fixed nonzero exponential sum by a geometric series, then approximating an upper interval indicator by trigonometric polynomials. The full positive correction is \(o(1)\). Condition on the high-site mask, fixed grades there, the low third-tag positions, all guard digits, and the local winding calendar. The binary guard words cost \(\exp(O(\sigma l))\); high grades including guards have already been counted. There are \(O_\eta(n+1)\) bins and calendars in all, and integer endpoints permit the same subtraction of a reference path through the complete window.

In the four variables of this source argument all remaining local numerators concern only integral binary digits. The hypotheses of the fixed-place separation used in the cited theorem follow now from the folded windings \(t\gamma+O(1)\), with the same choices of starting positions \(g,g+l,g+2l,g+3l\) and resolution \(\lfloor(1+\sigma/2)\gamma l\rfloor\). Specifically a local numerator has magnitude \(O(l\,2^T)\), with \(T\) its segment winding, by the suffix winding bounds. The available full source interval after dividing by two has length \(2s\), which is covered by the cited guard slack. A quantized pair-sum collision gives integral \(D=2^m u-3^v z\) with \(|D|=O(l2^{h-c_\sigma l})\), \(|z|=O(2^{m-h})\), \(m\ge h\) and \(3^v\ge2^h\), in exactly the notation of that separation proof. Its fixed-place Subspace Theorem argument therefore gives \(D=0\) for all sufficiently large \(l\). No uniformity in a denominator of an exceptional site is required: every such contribution disappeared in the reference subtraction. Fourier inversion and Hölder now use just the ordinary four-sum energies of the four variable segments.

On a full two-grade segment the logarithm in bits of that energy is at most
\[
 l\big(\log_2 6-(2-\gamma)\log_2(12/5)\big)+O(1),
\]
since at least \((2-\gamma)l-O(1)\) disjoint native pairs occur. As before the eligible third tags add at most \((4+\log_2(12/5))(\omega+\eta+o(1))l\) bits after taking the geometric mean and recording the subsets. The high-site mask and histories add at most \(15n/1024\) bits. Letting \(\sigma,\eta\) tend to zero proves that the limiting superior of the base-\(s\) logarithm of the number of distinct good starts is at most
\[
 \frac{\log_26-(2-\gamma)\log_2(12/5)
       +(4+\log_2(12/5))\omega+60/1024}{3\gamma}<.486 .
\]
The strict slack absorbs each small fixed bin and guard loss. It gives the claimed open residence and cyclic bounds.

Finally, on a cycle of sparse occupation the absolute discrepancy bound gives
\[
 \mathbb E[(c_i/2)2^{-\theta_i}]
 \ \ge\ 1/(2\ln2)-D-(\omega+D)/2-1/8192.
\]
This exceeds .702, still enough for \(1/(6s)<A/p-\gamma<7/(20s)\) at large \(s\). Each sufficiently large permissible minimum has \(p\le s^{.486}\) by the strict inequality in the open count. For two possible minima \(s\le t\) and different clock fractions, the determinant lower bound and positivity imply \(2s<p_s p_t\le(st)^{.486}\). Thus \(\log t>(257/243)\log s\). Since \((257/243)^{13}>2\), at most 13 different clock fractions can occur in the indicated height interval. All minima realizing one clock lie within a multiplicative ratio of \(21/10\), meeting at most three dyadic octaves. The same determinant counting argument had previously applied to the bounded binary PR205 branch. Here the number and maximum size of high excursions on the candidate cycle can both grow without bound. [Earlier clock count](SPARSE_HEIGHT_OCTAVES.md)
