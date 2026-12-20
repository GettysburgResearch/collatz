# One-bit disagreement for an ordinary first visit

**PROPOSED derivation and audit.** This addresses the single-toggle case of [Flips (2)](../landing/FLIPS.md), frozen at [PR 248, 4968953493a9005fb31779d90ebee0fc37fb428e][248]. It does not assume a multibit limit, a Walsh degree law or a circuit construction. It uses a new [comparison with a long tape](REFERENCE.md) and a [first-return argument on that tape](HAAR.md). The inputs listed below now have local written arguments. They remain research claims unless separately verified. [Window](WINDOW.md) gives a two-launch test and the transition around the nominal arrival date. [Probes](PROBES.md) treats one fixed output table and four-corner differences.

For $T(2x)=x,\ T(2x+1)=3x+2$, let $X$ be uniform in the ordinary octave $[2^n,2^{n+1})$ of integers. There are $n$ **free** bits, numbered from zero. Write $X^i$ for toggling bit $i$ and put $\gamma=\log_2 3,\ \mu=1-\gamma/2$. For a fixed target $b$ let $F_n(x)$ indicate its first visit by shortcut date $5n$, including both endpoints of this time interval. Write $p$ for the limiting density of eventual visits and $V=p(1-p)$. The rate for the complementary deadline test is identical.

Take $i$ independently uniform on the integer positions in $[an,b'n)$ with $0\le a<b'\le1$. Our proposed answer under the inputs of §1 is
$$
 \begin{aligned}
  D_n(a,b')&=\Pr(F_n(X)\ne F_n(X^i)),\\
  D_n(a,b')&\longrightarrow
             \frac{2V}{b'-a}\int_a^{b'} U(z)\,dz,\\
  U(z)&=1-\frac2\pi\arcsin\sqrt{\frac{1-z}{1-\mu z}} .
 \end{aligned}                                                     \tag{1}
$$
In particular,
$$
 \boxed{\begin{aligned}
   D_n(1/3,2/3)&\longrightarrow 0.9275116040809\ldots\,V,\\
   D_n(0,1)&\longrightarrow 0.9419188351754\ldots\,V .
 \end{aligned}}                                                    \tag{2}
$$
These are actual toggles. Resampling that one bit independently instead halves both answers. Dividing by all $n$ free digits when summing only the middle-third disagreement probabilities would add a factor $1/3$.

This calculation matters for the target 1 because positive density of a counterexample basin would make $V>0$ provided successes also have positive density. Under that positivity implication, proving **even a subsequential** disagreement limit of zero for one fixed nonempty band would suffice for Collatz. Nothing in this computation supplies such a bound. A target such as 5 need not have $V=0$ even if every positive integer reaches 1.

## 1. Hypotheses separated by use

The same derivation applies to any Boolean $f$ with ordinary natural mean $p$ satisfying $f(Tx)=f(x)$ above a fixed cutoff and tables $F_n$ differing from $f$ by $o(1)$ probability on the octave. For visits, $f$ is the indicator of ever reaching $b$, which has the required invariance even if the orbit after $b$ is unknown.

* For the scaled count path, use [Haar (2)](HAAR.md), the averaged activity estimate for the **pure** powers of three from [PR 232, TOWERS (6)][T]. The other inputs to the path proof are the scalar [Pair](../logspace_audit/PAIR.md) and the rational Subspace Theorem in [Reference](REFERENCE.md). The [geometric audit](GEOMETRY.md) addresses this exponent estimate, including a correction to the boundary convention of one of its supporting arguments. This avoids the additional tile-normalization argument for a general signed sparse displacement in Flips §5.
* For color mixing at the landing, besides ordinary density, we need only the qualitative angular estimate below. It follows from [PR 230, marks/SPECTRUM (1)][A]. The [angular audit](ANGULAR.md) reconstructs the fine-band proof with the local pair and translated-interval estimates. Its §5 treats the negative half-line. Natural mean alone does not imply the estimate for a sequence of changing circle functions.
* For the deadline table one needs $\Pr(5n<\tau_b(X)<\infty)=o(1)$. This is only an **unconditional** exceptional fraction, allowing a zero-density basin. One source is [PR 230, COALESCENCE §3 (7)][C] with its first-floor and simple-segment inputs. The independent route in [Renewal](RENEWAL.md) uses a descending scale calculation. No rate of convergence of the ordinary density is required. Renewal §§5–6 give a separate derivation of this density for all the stated marks.
* Positivity of $V$ in any application is a further question. For the sources for ordinary density, positive basin mass and their scope see [Binary §5](../landing/BINARY.md). A visit to 5 and a visit to 85 exclude one another since their subsequent trajectories are fixed and each avoids the other. The existence of positive lower logarithmic basin densities for both together with ordinary density for 5 implies $0<p_5<1$. For target 1, any counterexample would supply a failing target coprime to three after an odd departure, while visits to 5 supply successes. The relevant lower-density result for targets at least 3 coprime to three is [PR 237, TAO (2)][P]. An ordinary density, when it exists, equals the logarithmic density by partial summation. [Renewal §7](RENEWAL.md) reconstructs the lower bound directly from its local progression comparison.

To specify the angular premise exactly, write
$$
          f_B(v)= f(\lfloor2^{B+v}\rfloor),\quad 0\le v<1,\qquad
          Rv=\{v+\gamma\}.
$$
It suffices that for every fixed $\epsilon>0$, for $B=\lfloor\kappa n\rfloor-1$,
$$
 \lim_{\kappa\downarrow0}\limsup_{n\to\infty}
 \sup_{\substack{J\text{ an integer interval}\\|J|\ge \epsilon\sqrt n}}
       \left\|\frac1{|J|}\sum_{q\in J} f_B(R^q\cdot)-p\right\|_{L^2([0,1])}
                       =0.                                        \tag{3}
$$
Here $|J|$ is cardinality. The zero mode tends to $p$ by ordinary density and partial summation on a dyadic interval. On nonzero modes with $\|\ell\gamma\|\le1/(A\sqrt B)$ the asserted spectral energy bound of SPECTRUM is $O(1/A)$ in limsup. Outside that window the averaging multiplier is $O(A\sqrt\kappa/\epsilon)$ by geometric summation. This proves (3) in the stated order, sending $A$ to infinity last. This use does not require a pointwise bound on any moving Fourier coefficient.

## 2. Stopping before the critical date

Take positions outside the exceptional sets of [Haar §1](HAAR.md) along any sequence with $i/n\to z\in(0,1)$. Work on bit $i$ equal to zero, with the two launches $x$ and $x+2^i$. This conditioning costs a factor two. For the disagreement probability the other bit gives the same answer exactly by exchange. Write $x_a=x+a2^i$ for $a=0,1$.

Fix $0<\kappa<\min(1/4,1-z)$, $N=\lfloor\kappa n\rfloor$, $S=(1-\kappa)/\mu$. On each arm use the first $t$ such that
$$
                         3^{Q_t(x_a)}2^{-t}x<2^N .
$$
The common baseline here really is $x$. The count paths converge by [Haar §5](HAAR.md) up to a slightly larger fixed horizon below $1/\mu$. Uniform tightness shows that both crossing dates divided by $n$ tend to $S$, and both arms are above the cutoff through crossing with probability tending to one. Indeed the true states are at least their respective linear parts, and the common linear part at the downward crossing is at least $2^{N-1}$ since only a halving decreases it.

Let $q_a$ be the selected odd count and $v=\log_2 x-n$. The crossing clock and common linear prediction are exactly
$$
           t(q,v)=\lfloor n+v+\gamma q-N\rfloor+1,\qquad
           Y(q,v)=2^{N-1+\{v+\gamma q\}} .                          \tag{4}
$$
Use the same grade at the preceding date because the crossing step is even. This gives the floor in (4) even if the preceding height equals the threshold. At the crossing the displacement paid by the extra $2^i$ in the second arm is at most $2^{N+i-n}=o(1)$. By [Reference (4)](REFERENCE.md) both true states are within a fixed polynomial in $n$ of the corresponding $Y(q_a,v)$, at arbitrarily small limiting error cost. Thus the marks of the original launches can be read at these **actual** states.

Put $q_*=(n-N)/(2\mu)$. Substitution of $t=n-N+\gamma q+O(1)$ and tightness give
$$
           \frac{q_a-q_*}{\sqrt n}
                         =\frac{G_n(S,x_a)}{\mu}+o_{\Pr}(1).        \tag{5}
$$
Denote the limiting pair by $(W_0,W_1)$. Its marginal laws are continuous. Partition the octave into integer cells of length $\lfloor2^{n-N-\sqrt n}\rfloor$, ignoring a negligible last remainder. Because $z<1-\kappa$, the conditional probabilities of the joint scaled grades lying in any fixed pair of bins converge **in mean over cells** to the probabilities for $(W_0,W_1)$, by [Reference §6](REFERENCE.md). The substitution error in (5), truncated at one, has vanishing unconditional expectation, which suffices for this mean statement.

## 3. Rounding an adaptive pair of landing grades

Here is a detailed check of the step from (5) to ordinary integer labels. It follows [PR 230, COALESCENCE (6)][C] with a common maximal clock over the whole octave. Weak convergence of two grades alone would not permit correlating their rounded values with an arbitrary function of the launch.

Take a large bounded interval for both scaled grades and the same partition into finitely many bins of width at most $\xi$ for the two coordinates. For one bin, include all possible grades in it and one extra integer at each end. Let $g$ be the smallest such grade, and take $t_0$ the largest value in (4) over the bin and the **entire** octave. For each integer sample $x$ in a cell use the anchor
$$
                 Z(x)=\lfloor 3^g 2^{-t_0}x\rfloor .
$$
For any $x'$ in that cell with phase $v'$ and integer $q$ in the bin, every integer within $n^D$ of $Y(q,v')$ is among
$$
                2^e3^{q-g} Z(x)+c,\quad e=t_0-t(q,v')\ge0,\quad
                e,\ q-g=O(\xi\sqrt n+1),\quad
                \log(2+|c|)=O_D(\xi\sqrt n+\log n).               \tag{6}
$$
Indeed $\log_2(3^g2^{-t_0}2^n)=N-O(\xi\sqrt n+1)$ and is at most $N+O(1)$. The anchor's unrounded real variation over a cell is therefore $O(2^{-\sqrt n})$. Multiplying the anchor error by $2^e3^{q-g}$ gives (6).

After the first $e$ steps, any such candidate becomes
$$
             3^{q-g+Q_e(c)}Z(x)+T^e c .
$$
Use the parity rule for negative auxiliary $c$ as well. The grade spread of this larger family is $O(\xi\sqrt n+1)$ and the log size of the residuals and log cardinality are $O_D(\xi\sqrt n+\log n)$. These estimates use $|T^e c|\le2^e(1+|c|)$. For $h=\lfloor N/3\rfloor$, all these affine arms on a uniform $h$-bit anchor join in count and state by $h$ except at cost
$$
                         O_D(\xi/\sqrt\kappa)+o(1).                \tag{7}
$$
For precision, repeat the label argument of [Reference §3](REFERENCE.md) with center zero. If the initial weight is $V_0$ and the initial grade range $K_0$, burn $j_0=\lceil C\log(2+V_0)\rceil$ dates. The expected residual weight thereafter is $O(1+K_0+j_0)$ by contraction and the bound $B_j\le K_0+2j$. Sum the scalar Pair (2) costs of neighbors after that burn. The probability of more than one surviving label is at most $O((1+K_0+j_0)/\sqrt h)$ since here $j_0=o(h)$. Uniformity covers all the candidates simultaneously. This use is on the unrestricted anchor, before any grade-bin conditioning.

The actual anchor modulo $2^h$ is within $o(1)$ of uniform before prescribing the bit. In fact its real range has length $L=2^{N-O(\xi\sqrt n+1)}$ with bounded changes in the exponent. Coupling a discrete $x$ to a uniform real point in its unit interval changes the anchor except with probability $O((L+1)/2^n)$. The real-point anchor reduced modulo $2^h$ differs from uniform by $O(2^h/L)$ in total variation. An upper bound on the failure probability survives the bit prescription at cost a factor two. Every candidate in (6) coming from the comparison is at least $2^{N-1}-n^D$, hence remains above the invariant cutoff throughout $e+h$ steps. Thus a failure of a single common mark for the **entire cell and bin** forces failure of the joining test for every sampled $x$ in that cell. This proves (7) for bad cells for each fixed bin.

By §2 one now charges (7) with the limiting probabilities of the selected bins. Their sum is at most one on each arm. There is no inverse-bin-width loss. On good cells and bins replace each mark by a fixed cell-and-bin representative and use mean conditional convergence of the joint bins. This permits drawing $(W_0,W_1)$ independently of $x$. Apply (7) again and read both marks at
$$
            f_{N-1}(R^{g(w)}v),\qquad
                         g(w)=\lfloor q_*+w\sqrt n\rfloor,\quad
                         w=W_0,W_1.                               \tag{8}
$$
The extra endpoint grades in the bins cover rounding. Truncate the marginal tails first and use any fixed sufficiently large residual exponent. For fixed $\kappa$ the limiting errors can be made arbitrarily small by reducing $\xi$ and removing the chosen tail costs. In (8) equal limiting positions imply the **same integer mark**, irrespective of exact grade equality in the original sample.

## 4. Coloring two distinct positions

The diagonal in (8) contributes zero to disagreement. Its probability is $C_\kappa(z)$ of [Haar (7)](HAAR.md). Off the diagonal we can check the density and its continuity directly. Set $t_0=z/\mu$ in this paragraph. Before return the unscaled center $m=\mu(W_0+W_1)/2$ and difference $d=\mu(W_1-W_0)$ come from independent Gaussian processes after time $z$. Write $\phi_r$ for the normal density with variance $r$. The surviving subprobability density in $dm\,dd$, for $d\ne0$, is
$$
 \phi_{z/4+(S-z)/8}(m)
 \int_0^\infty\phi_{(t_0-z)/2}(y)
      \big[\phi_{(S-t_0)/2}(|d|-y)-\phi_{(S-t_0)/2}(|d|+y)\big]\,dy . \tag{9}
$$
At $t_0$ the difference has both signs, and from then until $S$ use the killed Gaussian kernel on its respective half-line. This proves (9) by reflection, with no additional factor two for a specified sign of $d$. Under the fixed linear coordinate change back to $(W_0,W_1)$ the densities converge in $L^1$ as $\kappa\downarrow0$, by continuity of Gaussian densities at positive variances and the $L^1$ contraction of the killed transition. Approximate the limiting density in $L^1$ by a finite linear combination of bounded box indicators with positive side lengths.

For one such box the two tests in (8) average independently over the two position intervals, conditional on $v$. Each grade average differs from a uniform average over an interval of length comparable to $\sqrt n$ by $O(n^{-1/2})$ from the two partial ends. By (3) it tends in circle $L^2$ to $p$ in the successive limits $n\to\infty,\ \kappa\downarrow0$. This remains true in mean square at the actual discrete phases with the prescribed bit. Indeed the continuous phase distribution for uniform real $x$ has bounded density $(\log 2)2^v$. For any interval its discrepancy from the bit-conditioned integer phase is $O(2^{i-n})$ by counting complete periods of that bit in the inverse interval. The total variation as a function of $v$ of the squared errors of the averages is $O(2^N)$, since each translated step function has that bound. The discrepancy cost is $O(2^{N+i-n})=o(1)$ at the chosen $\kappa$. This also justifies mean $p$ for a single assigned mark.

The mean disagreement on each normalized box therefore tends to $2p(1-p)$ by boundedness. Summing the boxes and letting the approximation error go to zero gives the per-position limit $2V(1-C_0(z))$ on every retained sequence. This reasoning does not replace a joint density by independent coordinates on the whole surviving event. It only factors box integrals, before the bounded error estimate.

## 5. Averaging and the constants

The last limit holds in mean absolute error over the positions with comparison values $2V U(i/n)$. Indeed on any fixed interior proportional band the exceptional set has size $o(n)$ and any sequence of the remaining indices admits a subsequence of scaled positions converging in that band. Then trim arbitrarily small neighborhoods of the two outer endpoints. The agreement of $F_n$ with $f$ in probability transfers the conclusion uniformly in $i$ since the toggle preserves the input law. This proves (1) by Riemann sums. To recover the original covariance formulation, even after prescribing the toggled digit, use
$$
       2(f(x)-p)(f(x^i)-p)
         =(f(x)-p)^2+(f(x^i)-p)^2-1_{\{f(x)\ne f(x^i)\}} .
$$
The two squares together have conditional mean twice the unconditioned mean square since the toggle exchanges the two half-cubes. This tends to $2V$. Thus the conditional mean product differs from $V C_0(i/n)$ by $o(1)$ in average absolute error over the positions, precisely the single-bit assertion of Flips (2).

Put $r=\sqrt{1-\mu}$. The elementary antiderivative vanishing at zero is
$$
 \begin{aligned}
          U(z)&=\frac{2}{\pi}\arctan\left(r\sqrt{\frac z{1-z}}\right),\\
          J(z)&=(z-1/\mu)U(z)+\frac{2r}{\pi\mu}\arcsin\sqrt z .
 \end{aligned}
$$
Differentiate using $U'(z)=r/(\pi\sqrt{z(1-z)}(1-\mu z))$. The constants in (2) are $6(J(2/3)-J(1/3))$ and $2J(1)=2r/(1+r)$, respectively. [check_single.py](check_single.py) encloses them by rational bounds and checks finite toggle identities. The disagreement limits are not strongly suggested by small depths. The computation alone certifies neither the limiting path comparison nor the mark hypotheses.

[248]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/landing/FLIPS.md
[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
