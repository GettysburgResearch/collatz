# Binary words, prediction and first descent

**PROPOSED.** These are exploratory arguments for positive ordinary integers. Collatz and P-hardness both remain open here. Use the shortcut $T(2u)=u$, $T(2u+1)=3u+2$. At binary length $n$ study
$$
 F_n(X)=T^nX\bmod 2,\qquad
 G_n(X)=[\exists\,1\le t\le n:\ T^tX<X].
$$
A sign convention in the Fourier calculations encodes the same bit. The visit-to-1 and ancestor tests have their own definitions.

## What to check first

1. [Five probes for parity](PROBES.md) is independent of the asymptotic arguments. Five parallel calls to $F_n$ plus bit $t$ of the input give its parity at any date $t\le n-3$. A sixth call and two more per additional precision level recover the exact count of odd departures in $O(\log(t+2))$ calls given that much padding. Each query only copies bits and inserts constants. The enabling identity is that after the low $t$ bits have run, a change of one unit in the high part shifts the state by $3^{Q_t}$.
2. [One affine launch](reuse/LAUNCH.md) encodes a formula in one positive integer with nonnegative affine coefficients. Both $F_n$ and $G_n$ give its value. Logarithmic depth costs polynomially many bits. [Circuit reuse](reuse/README.md) separates this from the missing efficient, uniform treatment of general shared gates.
3. [Fixed lower integers](ancestors/FIXED.md) gives a different question equivalent to convergence. For every fixed $m\ge32$, can the two-coordinate no-hit bit on a growing binary cube be approximated with vanishing uniform-input error by a binary polynomial of degree $\lfloor\sqrt n\rfloor$? Here n counts free bits. A counterexample would force a positive limiting mean for some fixed m and an approximation threshold strictly above every constant times $\sqrt n$. The missing step is **constructing** the critical approximations. [Ancestor tests](ancestors/README.md) also includes an independent [finite certificate](ancestors/BLOCK.md) giving exact degree at least $2n/7-O_f(1)$ for every nonconstant invariant binary label.

## Two uses of the same arithmetic claim

[Rows](ROWS.md) argues that, uniformly for odd k, all but $o(m)$ of the rows $k3^q$ for $0\le q<m$ have at least $m^{1-\epsilon}$ binary transitions among their bottom m digits, for each fixed $\epsilon>0$. The multiplier can vary with m. **The highest review priority is §§4–7**, especially the disjointness and area estimates and the passage from integrated loss at births to most individual rows. Both directions below depend on that proposed proof.

* **Ordinary orbits.** [Words](constraints/WORDS.md), [Precision](constraints/PRECISION.md) and [Low](constraints/LOW.md) imply a restriction on every escape and every sequence of primitive cycles with growing odd period. In the band from $a$ to $b$ of the bit length, measured from the right, $0\le a<b<1$, each fixed word must occur at least $h^{1-\epsilon}$ times for a fraction at least $(1+b(\gamma-1))/\gamma-o(1)$ of odd dates. Here $h=\log_2 x$ at that date and $\gamma=\log_2 3$. The lower half gives about 81.55%. This allows exceptional dates and gives no prescribed frequency at the rightmost digit. It does not force a negative drift. See also [Drops](DROPS.md), [Moving bands](constraints/MOVING.md) and [Ramps](constraints/RAMPS.md).
* **Restricted circuits.** [Parity §1](PARITY.md), [Probes §2](PROBES.md) with [Decode](constraints/DECODE.md), and [Peak](PEAK.md) propose randomized binary polynomial degree $>n^{1/2-\epsilon}$ at pointwise error $1/3$ for F at every sufficiently large length and G on a density-one set of lengths. Hence for each fixed depth $d\ge1$, randomized AND/OR/NOT/XOR circuits at that error require $\log S>n^{1/(2d)-\epsilon}$. The proof for G uses two finite checks in [peak.py](peak.py). [Middle](MIDDLE.md) extends the G claim to all sufficiently large lengths assuming the additional Fourier profile there. [Window](WINDOW.md) and [Descent](DESCENT.md) give weaker exponents at every large length with vanishing advantage under specified distributions. The descent distribution is a mixture, while the parity input is uniform.

For polynomial size, the degree bound also gives at least $(1/2-o(1))\log n/\log\log n$ layers of AND or OR along a path, with the same length qualifications. Indeed choose independent substitutes of degree $C\log n$ for each nonlinear gate, taking C large enough to union bound over all gates and copies as in [Parity §5](PARITY.md). XOR and NOT preserve the current degree bound. Amplifying the original success probability by majority on $O(\log n)$ copies costs at most an extra factor $O(\log n)$ in degree. Compare $O(\log n)(C\log n)^d$ with the claimed degree. This argument gives no lower bound against arbitrary threshold gates or unrestricted polynomial time.

## Transfer and replay

The [Anthropic notes](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes) are source material. [207](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound) motivated the extension from equal angles to a different phase at every digit. The new step is to find a large Collatz Fourier coefficient whose frequency has enough binary transitions to contradict low degree. [160](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000160-circuit-size-to-depth) gives a source-qualified subexponential extrapolation in Launch. Local notes specify earlier repository dependencies and which results are conditional.

Run from this directory with Python 3.11 or later, assertions enabled and NumPy installed.

~~~sh
set -e
for f in *.py */*.py
do
  (cd "$(dirname "$f")" && python3 -B "$(basename "$f")")
done
~~~

These replays check finite identities, certificates, bounds and examples. They cannot certify the asymptotics. No Lean proof of the proposed results is supplied.
