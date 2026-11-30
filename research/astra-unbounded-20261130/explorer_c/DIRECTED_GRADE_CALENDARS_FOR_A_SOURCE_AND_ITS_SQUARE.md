# Directed expanding and standard-cycle grade calendars for a source and its square

In **every odd binary input cylinder**, choose either the linear arm \(x\) or the square arm \(x^2\) to be the high arm. There is a smaller cylinder and a compact subset of it of binary Hausdorff dimension at least \(\log(5)/(11\log2)\) with these properties:

- From a common finite frontier the low arm has exactly five and six odd departures in alternating eleven-step blocks, as on the positive cycle through one.
- From that frontier the high arm follows a fixed periodic grade calendar with 1,202 odd departures per 1,892 raw ticks. Its homogeneous multiplier per period is \(3^{1202}/2^{1892}>1\).
- **If a member were a positive ordinary integer**, its low arm would reach 1 and its high arm would escape at positive exponential lower speed. Both directions can be programmed in the specific progression \(67\bmod 2^{20}\) used by the [universal square criterion](https://github.com/GettysburgResearch/collatz/blob/2b5b4ef5f0e868bd48cead905c792fa9b3715ccf/research/astra-open-range-20261130/explorer_b/FULL_SQUARE_CRITERION.md).

These are genuine infinite binary trajectories. The theorem does not place a positive ordinary integer in any of the compact sets. It has the following separate ordinary consequence. In every fixed finite cylinder from the construction, the same apparently expanding arm can **actually reach 1** on arbitrarily large positive ordinary inputs. In fact any prescribed positive ternary-unit destination can be imposed on either one of the two arms in that cylinder by the source-qualified [polynomial-on-primes predecessor theorem](../explorer_b/POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md). If the cylinder is \(r\bmod 2^b\), use \(F(p)=r+2^b p\) or \(F(p)=(r+2^b p)^2\) at prime parameters. For a fixed target the theorem gives positive lower proportion among prime parameters in each sufficiently large octave with constants depending on the cylinder. It makes one chosen arm visit the target; the other retains its programmed finite words.

## Quadratic linearization on the next eleven bits

At raw date \(t\ge11\), write the original odd binary input as \(r+2^t u\), with \(0\le r<2^t\), and let \(g,h\) be the linear and square grades. The two true frontiers have the form
\[
 X=X_0+3^g u,\qquad Y=Y_0+3^h(2r u+2^t u^2).
\]
Modulo 2,048 the quadratic remainder vanishes and \(Y=cX+d\) for a fixed intercept on this prefix, where
\[
                          c=2r\,3^{h-g}\pmod{2048}.
\]
Every residue of \(X\) is freely attainable by the next eleven bits. The unit \(r\bmod1024\) stays fixed in all deeper cylinders. Write it uniquely as \(c_0 3^b\bmod1024\), with \(c_0\in\{1,5\}\) and \(b\bmod256\); three has order 256 modulo 1,024, with its powers forming the odd residues 1 and 3 modulo 8. Thus the moving slope is \(2c_0 3^\ell\), \(\ell=b+h-g\bmod256\). In a block with linear and square grades \(p,q\) this exponent changes by \(q-p\).

Static independent grade prescription can fail. On \(Y=2X\) the first square-arm bit is even and its remaining ten are the first ten linear-arm bits. Thus the two grades cannot differ by two; neither \((7,5)\) nor \((5,7)\) is possible there. The intercept cannot be discarded from a naive independent-block claim.

## Reaching the starting slope inside every cylinder

Refine the original cylinder to depth at least eleven. Choose its signed zero-reaching rational representative \(x_*<0\) by truncating the raw parity word after this prefix, then taking the all-even tail zero. The first bit is odd, so this representative is nonzero. Its square is a strictly positive rational with power-of-three denominator, clears in finite time, and has infinitely many odd departures. After \(x_*\) reaches zero its own grade is constant, so \(h-g\) visits every sufficiently large integer along this genuine rational pair. Refine the input cylinder through one such date to achieve the required starting slope exponent below. The rational representative only proves feasibility of a finite prefix. No negative real state is substituted for a positive ordinary witness.

## The all-intercept period

Block indices start at zero. The low arm takes grade \(5+(j\bmod2)\). The high arm takes grade seven except at the listed indices, where its grade is displayed. Each calendar repeats after 172 blocks.

| High arm | Unit coset \(c_0\) | Initial \(\ell\) | High-grade exceptions \((j,g)\) | Minimum number of choices |
| --- | ---: | ---: | --- | ---: |
| linear | 1 | 1 | \((0,8),(86,6),(170,6),(171,6)\) | 10 |
| linear | 5 | 0 | \((2,6),(8,6)\) | 39 |
| square | 1 | 1 | \((42,6),(128,6),(170,8),(171,6)\) | 5 |
| square | 5 | 0 | \((56,6),(164,6)\) | 31 |

The minima range over **every** intercept and every position in the indicated period. For a row of the table, form the actual grade set \(G_p\) in \(\mathbb Z/2048\) by eleven ordinary integer shortcut steps. At slope \(c\) the count for \(d\) is the coefficient of \(d\) in the cyclic sum of \(G_q\) and the multiset \(-cG_p\). The even multiplier can give multiplicities and the computation retains them. [Exact finite verifier](check_square_grade_calendars.py) · [Normal and optimized replay](../../../reports/astra-unbounded-20261130/explorer_c/SQUARE_GRADE_CALENDAR_REPLAY.md).

The high and low totals are 1,202 and 946. Their difference is 256, so the complete slope returns to its initial residue at the end of the period. The low alternating sequence also returns to its initial phase. Consequently every node admits at least five next choices forever, irrespective of its new intercept. Keeping five at each node gives the stated dimension by the binary cylinder mass estimate.

On a positive ordinary high arm each full period multiplies the value by at least the displayed expanding multiplier, since the affine intercept is nonnegative. Bounded loss within one fixed-length period gives escape in raw time. On a positive ordinary low arm, in any eleven-tick block the multiplier is at most \(3^6/2^{11}\). For a block with \(q\) odd bits, its intercept is at most \((3/2)^q-1\), by moving all these bits as late as possible in the positive intercept sum. Thus at every block endpoint the positive state obeys
\[
       Y_{j+1}\le (729/2048)Y_j+(3/2)^6-1 .
\]
The fixed point of this affine upper bound is less than 17. The orbit eventually has a positive block endpoint at most 18, and each of those eighteen ordinary sites reaches 1 by direct integer iteration. The low calendar intentionally permits the actual standard cycle. Forcing a different indefinitely repeated low calendar could rule out all positive ordinary sources for that reason alone.
