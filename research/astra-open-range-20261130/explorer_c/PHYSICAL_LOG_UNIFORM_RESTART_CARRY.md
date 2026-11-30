# A log-uniform absolute carry at a physical square restart

Fix \(0<\kappa<\kappa'<1\). Sample ordinary odd \(x\in(N,2N]\) on a fixed residue class where a specified finite odd inverse word is legal. Let \(n\) be the genuine predecessor it produces, so \(n=C(x-\beta)\) for fixed \(C>0,\ \beta\ge0\). The empty word with \(n=x\) is allowed. Additional events of probability bounded below by a positive constant on this source class may be imposed. For \(n=x\) the prime parameter population works as well. Write \(L=\log N\) and \(\nu=\log2-\tfrac12\log3\).

Read the actual square states \(m_s=T^s(n^2)\) for integer dates
\[
            (2-\kappa')L/\nu\le s\le(2-\kappa)L/\nu .                         \tag{1}
\]
Choose a date uniformly among the odd states in this interval. With probability tending to one there are a positive number of them, all odd ternary units, with \(N^{\kappa-o(1)}\le m_s\le N^{\kappa'+o(1)}\). Put \(m=m_s\),
\[
 t=\log_2((x-\beta)/m),\qquad e=\min\{u\in\mathbb Z:u\ge t,\ 2^u m=4\bmod9\},
 \qquad y=(2^e m-1)/3 .                                                        \tag{2}
\]
Here \(e\) is positive and tends to infinity on these typical histories. There is a single eligible exponent class modulo six, and \(y\) is an actual positive odd child with \(y=1\bmod3\). We chose a true inverse edge to normalize its carry to the original root's absolute scale.

**Written theorem.** The empirical pair \((t-e,y)\), with \(y\) read in \(\mathbb Z_3\), converges weakly in probability to a product law: the first coordinate is uniform on \([-6,0]\). This conclusion and its independence statement concern the dates of the individual sampled physical path; they persist on all positive-mass source conditionings as above. Thus the factor \(2^{t-e}\) is log-uniform on \([1/64,1]\), independently of the entire limiting ternary state of the new inverse root. The physical ratio \(y/(x-\beta)\) itself is asymptotically log-uniform on \([1/3,64/3]\).

More generally at \(y\) choose another true inverse word by a fixed finite rule depending on finitely many ternary digits and fresh independent randomness. Let \(R\in[0,1]\) be its absolute real carry. The conclusions also hold for limits of these rules with uniformly vanishing truncation error, including the [uniformly contracting positive first-hit subtree](../explorer_a/UNIFORM_ABSOLUTE_CARRY_MEASURES.md). Its combined absolute carry at \(m\) is \(\gamma=2^{-e}(1+3R)\). Define the effective displacement in the starting root coordinate by
\[
 D=(x-\beta)\left(1-\sqrt{1-\gamma/m}\right).                                \tag{3}
\]
It is defined on the good histories. Equivalently, the same real quadratic coefficient \(m/(x-\beta)^2\) sends \((x-\beta-D)^2\) to \(m-\gamma\). Then
\[
            D=\tfrac12(1+3R)\,2^{t-e}+o(1).                                    \tag{4}
\]
Its limiting law is absolutely continuous, with density bounded by \(128/(6\log2)\), even for the single-edge choice \(R=0\). The full effective carry measured from \(x\) is \(\beta+D\). The quadratic coefficient in (3) includes the first square's actual forward additive correction. The comparison is an exact continuous coordinate normalization, not a claim that the perturbed real point has the same finite parity word.

## Rotation and the observed physical histories

The [physical square descent estimate](../explorer_b/PRIME_SQUARE_DESCENT.md) supplies the simultaneous heights in (1) and the [physical joint-window theorem](PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md) supplies fair empirical frequencies for every fixed raw square parity word on this whole interval, in probability. To extract them from the latter use \((a,b)=(1,2)\), ignore the first coordinate, and read the two possible initial positions in each consecutive square bit pair. Prefix discrepancies apply to the difference of any two macroscopic endpoints. The change from \(\log n\) to \(\log N\) costs \(O(1)\). Since \(n=C(x-\beta)\) ranges over a fixed progression in an interval of length comparable to \(N\), unconditioned exceptional fractions tending to zero on the ordinary population still tend to zero on this class, by a bounded multiplicity and density ratio. Positive-mass extra conditionings preserve this conclusion. A positive fraction of all dates are odd by the word law. An odd departure during the preceding trajectory ensures all following states are ternary units; the early word and grade controls ensure there has been such a departure.

Write \(b_s=m_s\bmod2\), \(\alpha=\log_2 3\). For any fixed integral circle circumference \(P\), the actual phase \(t_s=\log_2((x-\beta)/m_s)\bmod P\) has step
\[
      t_{s+1}-t_s=1-\alpha b_s-b_s\log_2(1+1/(3m_s))\pmod P .                    \tag{5}
\]
The last term is uniformly \(o(1)\) over (1). Consider a sequence of typical paths on which every fixed word frequency converges to its fair probability. Shift the raw parity word about each date to give a point of the two-sided symbolic space (values outside the observed finite interval can be extended arbitrarily). Every subsequential empirical limit of this point paired with \(t_s\) is invariant under
\[
           (\omega,z)\longmapsto (\sigma\omega,z+1-\alpha\omega_0)
\]
and projects to the fair two-sided Bernoulli measure. This follows by summing the one-step shift error against continuous tests and discarding a bounded number of endpoints. The same subsequence argument establishes weak convergence in probability: failure at fixed test and tolerance bounded away from zero would allow choosing deterministic failing paths on which increasingly many of the established word frequencies are typical.

There is only one such invariant lift, the Bernoulli product with Haar measure on the circle. For a nonzero integer \(h\), let \(H(\omega)\) be the conditional \(h\)-th Fourier coefficient of the circle. Invariance and invertibility of the two-sided shift give
\[
 H(\sigma\omega)=e^{2\pi ih(1-\alpha\omega_0)/P}H(\omega).
\]
Approximate the bounded \(H\) in \(L^2\) by a bounded cylinder function on \([-k,k]\). Iterate the identity for \(q>2k+1\) and multiply by the conjugate starting coefficient and conjugate phase so that the expectation equals \(\mathbb E|H|^2\). The replacement of the two endpoint functions by their cylinder approximants costs at most twice their \(L^2\) error. The remaining middle \(q-O(k)\) independent bits bound the approximate expectation in modulus by a fixed multiple of
\[
                  \left|\frac{1+e^{2\pi ih\alpha/P}}2\right|^{q-O(k)}.
\]
This tends to zero because \(\alpha\) is irrational. Letting the approximation error tend to zero gives \(H=0\). Fourier uniqueness gives the claimed product lift for every fixed \(P\). This is the input for the ternary independence as well as the real angle. Benford laws for ordinary Collatz segments and irrational-rotation arguments for leading digits are earlier results; the present use keeps the moving physical square interval, the whole local parity process and the new inverse root's ternary digits together. [Kontorovich and Miller, historical Benford comparison](https://arxiv.org/abs/math/0412003) · [Lagarias and Soundararajan, ordinary finite Benford paths](https://arxiv.org/abs/math/0509175).

## Resolving the ternary root and the six-unit normalization

Fix \(h\ge1\). The residue \(m_s\bmod3^{h+1}\) is determined by the previous \(k\) parity bits whenever those bits contain at least \(h+1\) odd departures. Indeed the coefficient of the entering state in the prefix formula is zero modulo \(3^{h+1}\), and all powers of two are units there. The complementary limiting fraction tends to zero as \(k\to\infty\), by the fair word law. Restricting to the positive-frequency dates \(b_s=1\) is legitimate in the symbolic space. Thus \(t_s\bmod P\) is limiting Haar independently of \(m_s\bmod3^{h+1}\) on the odd dates.

Take \(P=2\cdot3^h\), a multiple of six. Conditional on a unit residue \(m\bmod3^{h+1}\), the eligible \(e\)'s have one class modulo six. The map from a uniform real \(t\bmod P\) sends each consecutive interval \((e-6,e]\) to its eligible right endpoint modulo \(P\). Within that interval \(t-e\) is uniform on \((-6,0]\). It is independent of the chosen endpoint and the given \(m\)-residue. The boundary points have limiting mass zero. Now \(y\bmod3^h\) is determined by \(m\bmod3^{h+1}\) and \(e\bmod P\), since \(2^P=1\bmod3^{h+1}\). Its limiting distribution exists by the preceding symbolic past formula. This proves independence at every fixed ternary precision and hence on the compact inverse limit. In particular \(y/(x-\beta)=(2^{e-t}-(x-\beta)^{-1})/3\) has the stated weak law.

The inverse-carry recursion is the exact affine identity \(R_{ew}=2^{-e}(1+3R_w)\). For (4), rationalize (3) and use
\[
 D=\frac{2^{t-e}(1+3R)}{1+\sqrt{1-2^{-e}(1+3R)/m}} .
\]
The radicand differs from one by \(O(1/(x-\beta))\) uniformly on the chosen histories. Conditional on the limiting \(R\), the factor \(2^{t-e}\) has density \(1/(6\log2\,z)\) on \([1/64,1]\). Scaling by \((1+3R)/2\) gives density at most the asserted constant and proves (4)'s absolute-continuity conclusion. Finite-prefix rules apply directly; uniformly contracting infinite rules follow by truncating before taking the date and source limits. Every finite word used here is an actual legal ordinary inverse word.

## The integer target remains unresolved

This is a physical source of continuous weak angular variation with a unit-scale carry. If a full component mark satisfies \(f(x)=1\Rightarrow f(x^2)=1\), then for marked \(x\) the initial \(n\), intermediate \(m\), restarted root \(y\), and all further actual incoming vertices are marked. The angle conclusion by itself also holds without a directed square hypothesis. It does not prove that this hypothesis is sufficient for full convergence, and does not establish either square implication.

For the single-edge experiment on any fixed typical input there are only \(O(\log x)\) physical dates, so intervals of length \(1/x\) about *all* measured offsets have total length \(O((\log x)/x)\), yet capture the entire conditional empirical law. Even allowing all further incoming offsets at each of those finitely many fixed roots, the first-hit support is compact Lebesgue-null and its smooth coordinate image in (3) has measure zero. More directly the chosen integer \(y\asymp x\) always satisfies \(2^e\mid3y+1\) with \(e\ge(1-\kappa'-o(1))\log_2N\), so these physically restarted integers occupy a vanishing fraction of the surrounding octave. Passing from weak angular smoothing to the fate of every unit-resolution target requires an additional comparison on the actual lattice. [PR193, nullity of fixed-root closed carry support](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md).
