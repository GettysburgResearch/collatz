# Critical residues and dependence on one escape

**Exploratory branch, two open targets.** The [problem statements](START.md) specify the two maps. Start with [Four parity blocks](bridge/FOURTH.md) for repeated visits, [Center](nine/CENTER.md) for the critical test and [Slopes](bridge/SLOPES.md) for a condition that forces dependence. Results below are proposed written mathematics unless the narrower scope of a check is specified. No assertion of universal convergence, exclusion of all cycles or impossibility of escape is made.

## Arbitrary excursions and a finite deadline

[Frequencies](coordinator/FREQUENCIES.md) gives a short proof using the p-adic Subspace Theorem. [Power](coordinator/POWER.md) applies it to the positive shortcut. [Four parity blocks](bridge/FOURTH.md) improves this using a fourth moment and a triangular parity calculation. Put $H=h_2(\log_3 2)=0.9499555\ldots$.

* Every segment of distinct states has $O(Y^{0.9408})$ visits at or below Y. Excursions are allowed.
* With the fixed-cone input, the fraction of starts in $[1,X]$ staying at or above $M$ through the [finite deadline](bridge/HORIZON.md) is $O(M^{-0.0592})$. The deadline is $\log(X/M)/\nu+O(\sqrt{\log X\log M})$. Given convergence below M and the critical comparison this gives an upper limit of $11/63+O(M^{-0.0592})$. The constants are ineffective.
* [Effective](bridge/EFFECTIVE.md) offers a second approach with explicit but much smaller constants in the Fourier estimate. Its onset is far beyond computation.

## The probability of eight modulo nine

Take the shortcut map $T(2m)=m,\ T(2m+1)=3m+2$, uniformly sampled $X\in[N,4N)$ and $n=\lfloor\log N/(\log2-\frac12\log3)\rfloor$.

* [Transfer](nine/TRANSFER.md) and [Center](nine/CENTER.md) trace the critical comparison and arrival lower bound to a Fourier estimate in Tao's paper. Uncompressed paths supply $11/63$ in the limit. One failure with fixed minimum $y$ supplies an additional $\gg 1/y$. The desired upper bound on the lower limit therefore requires ruling out even a single fixed failure.
* [Towers](nine/TOWERS.md) gives a separate elementary proof of the weighted Fourier estimate used by Transfer. [Trit windows](nine/TRIT_WINDOWS.md) treats progressions of frequencies. [Carries](coordinator/CARRIES.md) handles biased and inhomogeneous bits on the two sides of critical density by a quantitative Subspace Theorem.
* [Floor](coordinator/FLOOR.md) bounds the proportion of all starts whose orbits stay above $M$ by $O(M^{H-1}\sqrt{\log M})$, assuming the indicated record cone estimate. Here $H=h_2(\log_3 2)<0.95$. [Packing](coordinator/PACKING.md) bounds visits below $Y$ on a single simple trajectory by $O(Y^H/(1+\log Y)^{3/2})$.
* [Profile](nine/PROFILE.md) separates the contributions of all possible cycles in a lower tail of the odd count. [Diagonal](nine/DIAGONAL.md) expresses the unknown mass $d_1$ of the basin of 1 through a single integral at endpoint 4. The required equality is $d_1=1$.
* [Arm](nine/ARM.md), [Gauge](nine/GAUGE.md) and [Order](nine/ORDER.md) study mergers and the distribution of cumulative log corrections in each component. Distinct integer labels give mutually singular limiting measures under the stated hypotheses. [Reverse](coordinator/REVERSE.md) obtains a separate necessary condition on an escaping path from the histogram of residues modulo powers of three.

### Separating escape from cycles

[Flux](nine/FLUX.md) uses a random ternary sum. Let $h_n(y)$ be $3^n$ times the probability of residue y, represented by the unique odd integer between 1 and $2\cdot3^n$. [Sparse](coordinator/SPARSE.md) gives a proposed formula for the average of the n largest values of $h_n(y)/y$. Its limit detects the largest individual escaping component, with a positive correction weight. Exclusion of escape is equivalent to a zero limit. The upper estimate is open. The finite tests cover 1,093 representatives at depths zero through six.

[Increments](nine/INCREMENTS.md) gives another test, the maximum of the weighted change in one more trit. [Slices](nine/SLICES.md) describes the positive weights at each integer lag on an escaping component. [Minima](nine/MINIMA.md) bounds the part with no strict inverse expansion by $O(y^{0.9408})$. The remaining mass satisfies an exact recursion over smaller integers. Successive strict expansions still permit a positive density to travel along an escaping path.

### Collision energy and atomic measures

Let $E_n=3^{-n}\sum_{y\bmod 3^n}h_n(y)^2$. [Interaction](coordinator/INTERACTION.md) proposes $E_n=\Lambda n+c+O_B(n^{-B})$ for every fixed $B>0$. At each depth the products between distinct first inverse gaps converge in sum norm over Haar measure with the same rate. The proof aligns two parity tapes and charges their disagreements on a biased tape. It uses Transfer and the p-adic Subspace Theorem. One incoming path can still account for nearly the entire mass at an exceptional integer.

[Crossing spectrum](nine/CROSSING_SPECTRUM.md) computes the exact spectral radius of the first strict expansion operator. For the usual weight it is below one for Haar $L^p$, $1\le p<2$, and equals one at $p=2$. A nonzero finite positive eigenmeasure on ordinary odd integers at one exists exactly when an orbit escapes. The Haar bound does not control atoms.

## Which arithmetic relations would escape force?

On odd returns $2^{a_i}x_{i+1}=3x_i+1$ write $A_i=\sum_{j<i}a_j$, $C_i=2^{A_i}x_i-3^ix_0$. Keep two types of dependence separate.

* **Additive.** [Residence](bridge/RESIDENCE.md) shows how sufficiently many consecutive distinct odd states in $[Y,CY]$, for fixed $1<C<\sqrt8$, force a common linear recurrence of $2^{A_i}$ and $2^{A_i}x_i$. The proposed bound is $O_C(\sqrt Y\log^2(2Y))$ steps. The number of returns is uncontrolled. See also [Two octaves](bridge/TWO_OCTAVES.md), [Rank sums](bridge/RANK_SUMS.md) and [Weighted](bridge/WEIGHTED.md) for narrow segments and cycles.
* [Slopes](bridge/SLOPES.md) §§1–2 improves this to $O_C(Y^{1/3})$ when $C<3$, among other cases. It uses [Separation](dependence/SEPARATION.md), [Wronskian](dependence/WRONSKIAN.md) and [Symbolic](bridge/SYMBOLIC.md) §1. Only the separate general symbolic classification uses the relative height input.
* [Entropy](dependence/ENTROPY.md) gives $O_C(Y^{0.223})$ consecutive distinct odd states for $C<3$ and $O_C(Y^{0.084})$ for $C<8/3$. The counts do not by themselves control the number of excursions.
* [Shortcut](bridge/SHORTCUT.md) gives a stronger clock obstruction for escapes and covers wider intervals. [Hankel](dependence/HANKEL.md) gives a linear lower bound in the bit length for local matrix rank. [Pair rank](dependence/PAIRRANK.md) treats exponential clocks.
* [Interruptions](bridge/INTERRUPTIONS.md), [Reward](dependence/REWARD.md) and [Defects](dependence/DEFECTS.md) treat moving companions. The paired halving sequence case reduces to the earlier restricted $9/8$ recurrence cited in Reward.
* **Across launches.** [Shells](dependence/SHELLS.md) and [Lag tails](dependence/LAGTAILS.md) address an arbitrary escape starting at X. For every sufficiently large m there would be $\gg(4/3)^m/\sqrt m$ distinct odd starts x whose offsets satisfy $C_j(x)=2^m C_j(X)+3^j(2^m X-x)$ for all sufficiently large j. Along a subsequence the count rises to $2^{m-o(m)}$ if the growth has a subexponential subsequence.
* **Multiplicative.** [Padé](coordinator/PADE.md) gives rank $\gg_\delta\sqrt N$ modulo every prime on $\delta N$ marked offsets through date $N$. [Moment rank](dependence/MOMENTRANK.md) gives $\gg_\delta N/\sqrt{\log N}$ in characteristic zero for a fixed launch. They are lower bounds. An upper bound or a forced short relation on every escape is missing.
* [Digits](dependence/DIGITS.md) gives injectivity for a box of exponents. [Digits.lean](coordinator/Digits.lean) checks its binary core given odd states and transport identities. It proves separation after normalization and for raw products at fixed size and date sum. [Raw](dependence/RAW.md), [Modular](dependence/MODULAR.md), [Minrank](dependence/MINRANK.md), [Slope rank](dependence/SLOPERANK.md) and [Shadows](dependence/SHADOWS.md) develop variants with their own inputs.
* [Drop](coordinator/DROP.md) uses the cited later PR 245 argument conditionally. A four-offset square with a large final date would force a subsequent drop below the cube root of the current state.

Use `bash replay.sh` in this directory with Python 3, SymPy and Lean. The optional environment variables `PYTHON` and `LEAN` select executables. Run the adjacent `check_*.py` files with Python 3 and `-B` for finite replays. The Lean file uses only Std and was checked with Lean 4.26.0. These checks do not certify the asymptotic arguments. Each source note identifies its own inputs and remaining limitations.
