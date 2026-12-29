# Exponential loss for two restrictions on the relaxed moves

Explore · PROPOSED. The arguments use only elementary counting. They are
independent of the analytic inputs to [PR 264](https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Threshold.md).
Here the upper bounds concern **all choices**, through a prescribed number
of halvings. No all-time positive convergence claim follows.

Write $U(x)=3x+1$, $D(2w)=w$ on positive integers. A violation is a $U$
at an even input. A slot ends with a halving and has form $U^kD$,
$k=e+2t$, where $e$ is the parity before the slot and $t$ its number of
violations. Thus $t=0$ on every slot recovers the ordinary shortcut.
A word through $b$ slots with $a=\sum k$ has the form

$$
2^b y = 3^a x + A,\qquad
A=\sum_{j=1}^{b} 2^{j-1}3^{\sum_{i>j} k_i}(3^{k_j}-1)/2.
$$

For each word there is only one possible residue of $x$ modulo $2^b$,
by this identity. Also, for $2^b\le x<2^{b+1}$,

$$
 y\le (3^a/2^b)(x+(2^b-1)/2) <3\cdot 3^a .
 \tag{1}
$$

## 1. A sparse set of legal sites

**Theorem.** Permit arbitrarily many violations, only at even inputs
$s$ with $128\mid s$. Among starts in $[2^b,2^{b+1})$, at most
$100(999/500)^b$ admit **any** path with $a\ge31b/50$ through $b$
halvings. For every other start, **every** choice sequence yields
$y<3x^{(31/50)\log_2 3}$ at that time. The exponent is less than
$0.983$. This includes adaptive choices made with the full integer and
its future available.

**Proof.** At a violation $s=2w$, the slot finishes by $UUD$ from $s$:
the intermediate $9s+4$ is even and not divisible by 128. Its final
state $9w+2$ is $2\bmod64$. Consequently the next six departing
parities are forced to be $010101$. To see why a second violation does
not spoil this conclusion, in the $j$th following slot the input agrees
with the ordinary orbit of 2 modulo $2^{7-j}$. For $1\le j\le5$ the
tested even value agrees with 2 for odd $j$ or 4 for even $j$, modulo
that same power. In particular for $j=5$ it is 2 modulo 4. Thus another
violation is impossible until $j=6$, when only the last departing parity
is still forced. This proves the six-bit assertion by induction.

Use states $i=0,\ldots,6$ recording the number of forced parities still
to read. Weight a slot of size $k$ by $z^k$ where $z=3/2$. In state 0
either parity is allowed. In state $i>0$ use $e=i\bmod 2$. An ordinary
slot goes to $\max(0,i-1)$. An extra pair of multiplications is allowed
in states 0 and 1 and goes to 6. This automaton overcounts legal words,
which is harmless. With row = current state its weighted matrix is

$$
 M=\begin{pmatrix}
 1+z&0&0&0&0&0&z^2(1+z)\\
 z&0&0&0&0&0&z^3\\
 0&1&0&0&0&0&0\\
 0&0&z&0&0&0&0\\
 0&0&0&1&0&0&0\\
 0&0&0&0&z&0&0\\
 0&0&0&0&0&1&0
 \end{pmatrix}.
$$

The column $v=(100000,60000,23365,13648,5314,3104,1209)^t$ satisfies
$Mv\le(2569/1000)v$ entrywise. Therefore total weight at depth $b$
is at most $100(2569/1000)^b$. Divide by $z^{31b/50}$ and use
$(2569/1000)^{50}<(999/500)^{50} z^{31}$. Every counted word accounts
for at most one launch in the octave. Apply (1). $\square$

## 2. A small total budget, at arbitrary sites

Let $u=\log_3 2$, and $H$ denote binary entropy in bits. For $t$
violations through $b$ slots there are at most

$$
 \binom b{a-2t}\binom{b+t-1}{t}
$$

words, by choosing the odd slots and then distributing the extra pairs.
For $a=ub+O(1)$ and $t\le \eta b$, if $0\le\eta<(u-1/2)/2$, the total
number of words is at most

$$
 2^{b(F(\eta)+o(1))},\qquad
 F(\eta)=H(u-2\eta)+(1+\eta)H(1/(1+\eta)).
$$

Indeed the first entropy increases toward the middle and the second
term equals $(1+\eta)\log_2(1+\eta)-\eta\log_2\eta$, also increasing.
The unique root $F(\eta)=1$ in this range is approximately $0.00468946$.
Every strictly smaller budget fraction, in particular $o(b)$, thus
gives exponential loss compared with $2^b$. This is a necessary
counting threshold. Collisions may further reduce the support.

## 3. What the loss rules out

Consider an offset-window criterion of the kind in
[Price's proof](https://github.com/Leeham06972452/relaxed-collatz-conjecture/blob/a6790f95a53b4ff213d022bc57b35788e68a719a/paper.tex)
or [Crnjak's proof](https://github.com/lefttosolve2/open-math-agents/pull/368327).
At large balanced dimensions $2^b/3^a\asymp1$, let the desired offsets
$A$ fill a fixed positive-length interval in $A/3^a$, optionally
restricted to a nonempty class modulo a fixed $2^m3^n$. There are
$\gg 2^b$ prescribed offsets. Under either restriction above only an
exponentially small fraction can be represented. Allowing a terminal
run of $U$'s does not change this bound. Multiplications can be
completed to a slot by appending $D$ when the final value is even or
$UD$ when it is odd. In the latter case both operations are ordinary.
The two offset maps $A\mapsto A$ and $A\mapsto 3A+2^b$ are injective
separately. The appended slot only changes the clocks by $O(1)$.

This obstruction applies equally to criteria stated using actual endpoints
$x\bmod 2^m$, $y\bmod 3^n$ with $3\nmid y$ ($n\ge1$). For $b\ge m$,
$a\ge n$, these prescribe exactly the indicated offset class by the
Chinese remainder theorem. Every such $A$ has positive solutions to
$2^b y-3^a x=A$ with those residues. Indeed integer solutions exist by
coprimality and one may add positive multiples of $(2^b,3^a)$ to
$(x,y)$. Thus the obstruction survives requiring actual positive
integer endpoints. It holds along any infinite sequence of the
specified dimensions.

It does **not** exclude a theorem choosing special clocks for each
individual positive integer. A window whose width or residue density
decays with the dimensions lies outside the assertion. The result is
compatible with the proposal in PR 264, which chooses the intervention
time on each typical trajectory and makes no balanced-clock promise.

[check_pressure.py](check_pressure.py) checks the rational certificate,
brackets the numerical root by integer comparisons, and tests the
automaton against short trajectories.
