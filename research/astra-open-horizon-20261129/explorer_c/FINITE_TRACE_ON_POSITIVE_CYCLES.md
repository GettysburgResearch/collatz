# A linear lower bound for the canonical ternary trace on every positive cycle

**Independent arithmetic replay of a prior stronger finite bound, followed by a global corollary.** PR222 already proves $\rho_m(y)/y\ge (5\alpha/21)[1-(3V/(3V+1))^m]$ at every positive cyclic phase, where $V$ is the cycle maximum, and obtains the same stronger limiting constant. It also gives a single finite rational maximum detecting either escape or a nonstandard cycle. The inequalities (1)–(3) below give an independent derivation with a smaller constant and a locally checked denominator-cleared path telescope. The earlier writeup of this replay missed PR222’s explicit finite and limiting cyclic results. [PR222, finite atom floor, equations (1)–(2) and full failure-type maximum](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/FINITE_ATOM_FLOOR.md) · [PR222, cyclic phase comparison](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/STATIONARY_MASS_AND_MAXIMUM_GAIN.md)

Use the positive odd Syracuse map \(U(x)=(3x+1)/2^{v_2(3x+1)}\). For \(k\ge0\) set \(\rho_0=1\), and let \(\rho_k(a)\) be the geometric Syracuse density modulo \(3^k\), normalized against Haar on all of \(\mathbb Z_3\). At positive odd integer endpoints its path formula is
\[
 \rho_k(a)=\sum_{U^kx=a}3^k2^{-D_k(x)}.
\]
Here \(D_k\) is the total of the \(k\) valuations. Use the source-qualified all-residue atom floor \(\rho_k(y)\ge\alpha>0\) at every odd ternary unit, uniform in \(k\ge1\), and take \(\alpha\le1\). Write \(h(a)=\lim_K K^{-1}\sum_{k=0}^K\rho_k(a)\) for Valbuena's canonical positive-integer trace in this normalization. We use the known existence, harmonicity and vanishing of \(h(x)/x\) on the large ancestors of any fixed positive root; these are not new inputs. [Weaver 12/v1, Input D, equations (21), (24)–(26), with original references](https://rstation.ai/problems/collatz/papers/12/v1)

**Replayed cycle inequalities.** At every odd phase \(a\) of any positive ordinary cycle,
\[
                  \liminf_{k\to\infty}\rho_k(a)/a\ \ge\ 9\alpha/64,
                  \qquad h(a)/a\ \ge\ 9\alpha/64.                       \tag{1}
\]
The lower bound is independent of the cycle's period, multiplier, maximum and basin density. At its maximum odd phase \(M\), more explicitly,
\[
  \rho_{k+1}(M)\ge (9\alpha/64)M\,[1-(3M/(3M+1))^k]\qquad(k\ge1).    \tag{2}
\]
These are lower bounds on true finite conductors. A proof of a sufficiently strong opposing *positive ordinary* upper bound would materially change the cycle problem.

## Earlier path estimate and its ordinary cyclic consequence

The disjoint-sibling path estimate and its cyclic application are prior. At commit `e1ae70edda09c8dd08b91fe52c218f3461f0b010`, the record-pole argument replaces the chosen exponent by one of its +2 or +4 siblings and proves an all-path lower proportional to the sum of its prefix gains. Its stationary trace uses a different normalization. The proof below works directly with the all-ternary Haar normalization of Paper 12 and telescopes that sum on an actual positive cycle. [Prior record-pole inequality at its exact source](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/critical-orbit-mellin/RECORD_POLE_RIGIDITY.md)

## A disjoint contribution at each backward phase

Follow any length-\(k\) inverse unit path \(a=x_0,x_1,\ldots,x_k\), with \(U(x_i)=x_{i-1}\). Write \(A_j=3^j2^{-D_j}\) for its prefix gain, with exponent totals read on this particular path outward from \(a\). The normalized residual is
\[
 W_j=A_j x_j/a=\prod_{i=1}^j\frac{3x_i}{3x_i+1},\qquad W_0=1.
\]
At each unit \(x_j\), choose an odd unit parent different from the chosen next path parent if one is prescribed. One can always do this with exponent at most six. Indeed the three exponents \(e_0,e_0+2,e_0+4\), \(e_0\in\{1,2\}\) of the required parity, give positive odd parents \((2^e x_j-1)/3\) traversing all three residues modulo three. At least two are units. This uses the same unit siblings as Weaver 12/v1, §2.

For each \(1\le j\le k\), follow the indicated first \(j\) edges, choose this side parent and complete freely to depth \(k+1\). At \(j=k\) any unit parent works. The families of words are disjoint by their first departure from the path, even if the path winds around a periodic cycle. The remaining density at the side parent is at least \(\alpha\), including empty completion by \(\alpha\le1\). The new edge has gain at least \(3/64\). Therefore
\[
 \rho_{k+1}(a)\ge (3\alpha/64)\sum_{j=1}^k A_j
                =(9\alpha/64)a(1-W_k).                                \tag{3}
\]
For the equality note \(W_{j-1}-W_j=W_j/(3x_j)=A_j/(3a)\). This is a pathwise finite-conductor estimate, simultaneous for every legal unit path. For a fixed positive cycle, choosing its cyclic predecessors forever gives \(W_k\to0\), proving (1). If every \(x_j\le M\), each factor is at most \(3M/(3M+1)\), giving (2).

## What a global trace bound would establish

Valbuena already gives the sublinear-trace exclusion of escape on nonperiodic targets. The following equivalence concerns **finitely many** cycles, and does not distinguish the standard cycle from a fixed additional cycle:
\[
 \lim_{a\to\infty,\ a\text{ odd unit}}h(a)/a=0
 \quad\Longleftrightarrow\quad
 \text{all positive ordinary orbits enter a finite collection of cycles}. \tag{4}
\]
If the right side holds, all large unit roots belong to the ancestors of one of finitely many selected cycle phases. The fixed-root boundary theorem supplies the limit on that finite union. Conversely an escaping trajectory of odd units \(y_0,y_1,\ldots\) has
\[
   h(y_j)/y_j\ge (h(y_0)/y_0)\prod_{i<j}3y_i/(3y_i+1).
\]
This follows by retaining its one true inverse word in the harmonic expansion. The product stays positive by the externally established reciprocal packing bound on distinct positive orbit segments. A positive unbounded forward orbit is eventually injective and tends to infinity, hence it supplies an escaping odd-unit tail. Infinitely many cycles would in turn supply arbitrarily large phases violating the left side, by (1). [Reciprocal packing, Weaver 28/v3](https://rstation.ai/problems/collatz/papers/28/v3)

The [different Green-potential formula in PR217](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/arithmetic/ANCHOR_GREEN_TAIL_DEFECT.md) identifies the largest escaping component's summable source weight through a limsup restricted to **nonperiodic targets**. Formula (4) instead uses the critical canonical cylinder trace on **all** odd units. The prior PR222 cyclic floor supplies the uniform contribution of unrestricted periodic components in (4). Valbuena's fixed-root decay alone is insufficient on an unbounded collection of different cycle components.

## Scale obstruction for an attempted ordinary upper

The signed fixed point −1 gives an ordinary finite-conductor control. Let \(a_H=2\cdot3^H-1\) for \(H\ge2\). Taking gap one for \(j\le H-1\) backward steps gives the positive odd unit \(x_j=2^{j+1}3^{H-j}-1\). For every \(k\ge1\), the first \(j=\min(k,H-1)\) steps followed by the unit floor give
\[
              \rho_k(a_H)\ge \alpha (3/2)^{\min(k,H-1)}.               \tag{5}
\]
This persists at **all** later conductors. In particular \(h(a_H)\gg a_H^{\log_3(3/2)}\). A claimed pointwise power upper with exponent below \(\log_3(3/2)\) fails on physical positive units. These examples do not require their forward orbits to escape or cycle. At a cyclic maximum the ramp in (2) can extend to scales comparable to \(M\); (5) explains why persistence well past \(\log M\) on its own cannot exclude such a point. An opposing estimate below the linear bound on all relevant positive targets is open. The accompanying [Lean kernel](PositiveTraceKernel.lean) checks the denominator-cleared telescope on every specified inverse path, the standard cycle for five laps and a positive signed-shadow prefix. It compiled locally under Lean 4.36.0 with Std. The atom floor, harmonic trace, reciprocal packing, disjoint first-departure argument and limiting deductions are written mathematics. Independently, Faulconer bounds the total logarithmic gap of all positive cycles under Bařina’s verification floor. That global gap estimate is already substantially stronger numerically than a nonquantitative reciprocal sum over possible cycles. [Faulconer 217/v1](https://rstation.ai/problems/collatz/papers/217/v1)
