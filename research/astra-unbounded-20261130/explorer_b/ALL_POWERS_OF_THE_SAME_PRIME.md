# A dilation-stationary law supported by the actual powers of a single prime

For a prime parameter in an octave, form the entire sequence
\[
                  (m(p),m(p^2),m(p^3),\ldots),
\]
where \(m\) denotes the positive shortcut global minimum. Take any sequence of prime octaves tending to infinity and a subsequence on which the frequencies of all exact finite-coordinate minimum cylinders converge. There is a probability law \(\sigma\) on \(\mathbb N^{\mathbb N_{>0}}\) with the following properties.

* Every coordinate has the ordinary global minimum law \(\pi\).
* For every positive integer \(k\), the law is invariant under \((x_d)_{d\ge1}\mapsto(x_{kd})_{d\ge1}\).
* Every exact finite-coordinate cylinder of positive \(\sigma\)-mass has **positive limiting prime frequency on this subsequence**. All the coordinates in a physical witness come from one and the same prime.

For a fixed odd ternary-unit target \(y\) and a fixed positive integer \(s\), there exist \(J,c>0\) depending only on \(y,s\) such that in each sufficiently large octave \((P,2P]\) some \(1\le j\le J\) has
\[
 \#\{p\text{ prime}: P<p\le2P,\quad p^{2^{ij}}\text{ first enters }[1,y]\text{ at }y
                 \text{ for every }0\le i\le s\}\ \ge c P/\log P.       \tag{1}
\]
Here \(i=0\) designates the prime itself. A fixed \(j\) works along an unbounded sequence of octaves. The threshold and constants are allowed to deteriorate with \(s\). The proof gives finite patterns of unbounded prescribed length, with no assertion of an infinite pattern on a single fixed prime. The degree-two case of the stationary statement, its conditional weak-descent criterion, and the two-arm calendar are in the [pair-flow theorem](EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md) and [two-curve proof](ONE_PRIME_AND_A_DIFFERENT_DEGREE_POWER.md). All analytic conclusions here are written and source-qualified.

## The simultaneous finite-dimensional comparison

Take a finite set of distinct positive degrees \(d_1=1<d_2<\cdots<d_t=D\), adding degree 1 with constant mark if absent. It suffices to consider \(t\ge2\). Let \(f_i\) be fixed binary marks invariant under the shortcut above a finite height. Put \(\phi_i(z)=2^{\{d_i\log_2 z\}}\) for \(1\le z<2\). On each of finitely many fixed subintervals, \(\phi_i(z)=c_i z^{d_i}\) for constants \(2^{-D}\le c_i\le1\), and \(\phi_1(z)=z\). The original circle measure is \(dz/(z\log 2)\). Let \(v_i=\lfloor X\phi_i(z)\rfloor\), \(M=2^b\), \(b=\lfloor\eta\log_2 X\rfloor\). Suppose residues \(r_i\bmod M\) have their native \(b\)-step grades within \(\delta\sqrt{\log X}\) of a common integer \(J\in[0,b]\). Set \(Z=3^JX/M\).

For any \(\epsilon>0\) one can choose fixed \(\gamma,\delta,\eta>0\), in that order up to choosing \(\gamma,\delta\) together, such that, uniformly in the indicated residues and \(J\), for large \(X\),
\[
 \left| M^t\int_{v_i\equiv r_i\ (M),\ \forall i}\prod_i f_i(v_i)\,du
      -\int_0^1\prod_i f_i(\lfloor Z2^{\{d_i u\}}\rfloor)\,du\right|<\epsilon .       \tag{2}
\]
The choices work simultaneously for every fixed finite list of marks. Here is the higher-dimensional proof.

**Simultaneously fixed residues and fresh digits on one arm.** Fix \(h_* =1/(20D)\) and \(h=\lfloor h_*\log_2 X\rfloor\). Replace any one of the \(M\)-moduli by \(A=M2^h\) and retain all others. Every tuple of residues has circle mass \(O_{D,t}(1/(AM^{t-1}))\), provided \(\eta\) is sufficiently small. Use the nonnegative Fejér majorants from the two-grid proof, of degree \(O(B)\), absolute coefficient sum \(O(1)\) and individual coefficients \(O(1/B)\) for an interval of length \(1/B\). A nonconstant Fourier term on a chart has phase \(X P(z)\) for \(P(z)=\sum n_i c_i z^{d_i}/B_i\), up to \(2\pi\). The distinct powers give a nonconstant coefficient of magnitude \(\ge 2^{-D}/A\). Uniformly,
\[
                 \left|\int e^{2\pi i X P(z)}\,du\right|\ll_D (A/X)^{1/D}.
\]
Indeed the first through \(D\)-th derivatives at each \(z\) recover every nonconstant coefficient by Taylor inversion with bounded constants on \([1,2]\). Some derivative therefore exceeds \(c_D/A\) in absolute value. The level boundaries of all these polynomials partition into \(O_D(1)\) intervals with a fixed such derivative on each. For first derivative also split at its monotonicity changes. The one-dimensional derivative tests, followed by partial summation for the smooth weight, give the estimate, including constant derivatives by direct choice of the interval. The absolute Fourier coefficient sum is bounded, and \(AM^{t-1}(A/X)^{1/D}=o(1)\). The zero term has the asserted size. Thus conditional on the normalized tuple, any additional \(h\) bits on any one arm have domination constant \(O_{D,t}(1)\). The exact native endpoint is an odd-affine bijection in that arm's unused binary digits.

**Smoothing.** Smooth each endpoint mark by shifts \(0\le l<H=\lfloor X^\gamma\rfloor\). The growing additive-fusion bound on each marginal costs \(O_{D,t}(\sqrt{\gamma/h_*})+o(1)\) for the normalized product, by a union estimate on its telescoping difference. All paths are above fixed defects during the comparison since \(X/M\gg 2^h\). The smoothed mark changes by at most \(2/H\) per unit change of integer input. On residue \(r_i\), replace its exact \(b\)-step endpoint by \(\lfloor (3^{J_i}X/M)\phi_i(z)\rfloor\), where \(J_i\) is its grade; the shift is \(O(3^b)\), as in the two-curve calculation. The resulting smoothed product varies by \(o(1)\) on each grid cell of length \(H_0/X\), \(H_0=X^{\gamma/2}\), when \(3^b H_0/H=o(1)\).

**Removing all residues on a microcell.** Take \(e=X^{-\gamma/8}, K=\lfloor X^\kappa\rfloor\), with \(0<\kappa<\gamma/(100Dt)\) and then \(0<\eta<\kappa/(100t)\). At a cell origin \(z_0\), write \(a=(\phi_2'(z_0),\ldots,\phi_t'(z_0))\). Discard cells on which the origin has \(\|h'\cdot a\|<e\) for some nonzero integral vector \(\|h'\|_\infty\le K\); the norm on the scalar is distance to the nearest integer. For each such vector, \(h'\cdot a(z)\) is a polynomial of degree at most \(D-1\) with a nonconstant coefficient of magnitude at least \(c_D>0\). It takes values in \([-C_D t K,C_D t K]\). For each nearby integer \(k\), its \(e\)-sublevel set about \(k\) has length \(O_D(e^{1/(D-1)})\) and consists of \(O_D(1)\) intervals. For the measure bound, from a set of length \(v>0\) choose \(D\) points in its closure separated by \(\gg_D v\), by successive removal of intervals; polynomial interpolation there bounds every coefficient of the difference polynomial by \(O_D(e v^{-(D-1)})\). The total discarded length after thickening by a cell width is consequently
\[
               O_{D,t}\left(K^t[e^{1/(D-1)}+H_0/X]\right).
\]
The first mask alone costs a factor \(O(1/M)\) on each complete cell. Thus the discarded cells have vanishing normalized mass even after the remaining factor \(M^{t-1}\). The finitely many clipped chart-edge cells cost \(O_{D,t}(M^tH_0/X)=o(1)\).

On a retained cell fix \(\lambda=\{Xz\}\) and write \(\lfloor Xz\rfloor=M k+r_1\). The consecutive integers \(k\) range over \(H_0/M+O(1)\) values. The vector of remaining real tests modulo their unit periods equals
\[
        k a+\theta_\lambda+O_{D,t}(H_0^2/(MX))
\]
coordinatewise, by Taylor expansion on this cell. For every nonzero mode with \(\|h'\|_\infty\le K\), the average character on this rotation is bounded by \(C M/(H_0e)\) by the geometric series. Consequently each axis-parallel box of side \(1/M\), including boxes expanded or contracted by the Taylor error, has empirical mass
\[
         M^{-(t-1)}
          +O_{D,t}\left(K^{-1/4}+
             \frac{M(\log(2K))^{t-1}}{H_0e}+\frac{H_0^2}{MX}\right)
                    =(1+o(1))M^{-(t-1)}.                               \tag{3}
\]
For a direct approximation, enlarge or shrink the box by \(K^{-1/4}\) per side, convolve its indicator with the product Fejér kernel of order \(K\), and add or subtract the kernel tail outside this width, \(O_t(K^{-3/4})\). The zero-mode error is \(O_t(K^{-1/4})\). The sum of absolute coefficients is \(O_t((\log(2K))^{t-1})\), from the products of ordinary interval Fourier coefficients. This gives (3) uniformly over translations of the box. Integrate in \(\lambda\), with smoothly varying source weight, to remove every mask on every retained cell against arbitrary bounded cell-constant weights.

To finish (2), remove endpoint smoothing again under the unmasked integral by its one-dimensional marginal fusions. Replace each grade's physical scale by \(Z\) separately, using the resonant affine count-fusion bound for a multiplier \(3^{|J_i-J|}\) and an integer offset less than this multiplier. After fixing the fractional part of the smaller physical argument, its integer part has bounded density over its source octave, uniformly since each chart has bounded inverse derivative. The cost is \(O_{D,t}(\delta/\sqrt{h_*})+o(1)\). Choose \(\gamma,\delta\) small at the outset to meet the required tolerance, then \(\kappa,\eta\) as indicated. This proves (2), with exactly the unconditional source-qualified fusion inputs of the two-arm note.

## Transferring a common circle process to prime cylinders

For a fixed finite list of degrees and tests, take the coherent prime calendars of the two-arm proof with \(\beta<1/(30D)\), and grade/intercept tolerances large enough to retain all \(t\) arms on a proportion at least \(3/4\) of the primes in every joined physical fibre. Use a single all-arm positive binary mask, then choose a common narrow grade band with positive density, as there. Its reference height \(Z=3^J X/M\) tends to infinity. For any finite selection of prime-cylinder tests, enlarge the degree list and insert constant marks into the omitted coordinates. Summing (2) over all tuples of passing residues gives the following simultaneous implication, for every sufficiently large \(P\):
\[
  \int\prod_{i=1}^t f_i(\lfloor Z2^{\{d_i u\}}\rfloor)\,du>\epsilon
       \quad\Longrightarrow\quad
   \Pr_{p\sim P}[ f_i(p^{d_i})=1\ \text{for all }i]\ge c_\epsilon>0.    \tag{4}
\]
The normalized comparison error is chosen smaller than \(\epsilon/4\) before fixing the perhaps very rare mask. A common list partitions the parameter octave into \(O_{D,t}(X)\) intervals bounded in length by \(C_{D,t}P/X\) using the linear coordinate. Discard only slivers shorter than \(\epsilon'P/X\), choosing \(\epsilon'\) after the positive mask density. On each remaining interval, uniform short prime asymptotics and the separate polynomial-calendar scans at failure rate below \(1/(4t)\) give (4). All constants may depend on the degree list and the requested tolerance. No number of degrees growing with the physical scale is used in an invocation of (4).

For uniform \(u\), define the reference process \(x_d=m(\lfloor Z2^{\{du\}}\rfloor)\). Each of its finite-dimensional laws is exactly invariant upon simultaneously multiplying all indices by any fixed \(k\), since \(u\mapsto ku\pmod1\) preserves Haar. The common marginal tends to \(\pi\) by the [ordinary tightness argument](EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md). Enumerate the countable limiting-zero prime cylinders. For their first \(r\), use (4) at tolerance \(1/r\) on the chosen subsequence, with \(P_r\) so large that every listed prime frequency is below its common threshold and \(Z_r\to\infty\). With finite or empty zero set use that entire set. By a diagonal extraction the reference cylinder probabilities converge at all coordinates. Finite-dimensional tightness and countable additivity follow from the ordinary marginal tightness: for each desired \(\alpha>0\), choose finite coordinate sets with individual tail uniformly below \(2^{-d}\alpha\), and use a union bound. Equivalently each finite-dimensional limit is a probability with consistent restrictions and hence defines the process by countable product extension. Its dilation invariance passes to each cylinder, and every listed zero cylinder has mass zero. This proves the asserted law. Prime measures themselves need not be tight or stationary.

Finally let \(f\) be first entrance at \(y\), of ordinary mean \(\rho>0\). Take an integer \(L\), sufficiently large for finite Szemerédi at density \(\rho/4\) and progression length \(s+1\). For each large \(Z\), write \(E(u)=\{0\le l<L:f(\lfloor Z2^{\{2^l u\}}\rfloor)=1\}\). By the Haar invariance of doubling, \(\int |E(u)|\,du\ge \rho L/2\), so a proportion \(\ge\rho/4\) has \(|E(u)|\ge\rho L/4\). Some pair \((l,j)\), \(1\le j<L\), gives a progression \(l,l+j,\dots,l+sj\) all in \(E(u)\) on measure \(\ge\rho/(4L^2)\). Haar invariance removes \(l\). Choose all candidate degrees \(2^a\), \(0\le a\le sL\), before invoking (4). At its common reference \(Z(P)\) there is thus a qualifying \(j\), and (4) proves (1). In particular all powers in this finite geometric list can first enter the very same ordinary high root even when it lies in a putative nonstandard component. The argument does not settle the sign of \(m(p^2)-m(p)\) or force an exact return at \(j=1\). [Szemerédi, original finite-density theorem](https://doi.org/10.4064/aa-27-1-199-245)
