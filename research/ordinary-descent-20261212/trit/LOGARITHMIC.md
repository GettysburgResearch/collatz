# Every arithmetic progression at logarithmic backward distance

**Proposed written theorem.** Put \(T(2j)=j,\ T(2j+1)=3j+2\),
and let \(Q_t\) count odd departures through t steps.
There is an absolute C such that for each modulus \(d\ge1\)
there are two integers
\[
                     1\le q\le H\le C\log(2d)                  \tag{1}
\]
with the following property. For every positive y prime to
three and every residue u modulo d, there is an ordinary
positive x with
\[
                   x\equiv u\bmod d,\quad
                   T^H x=y,\quad Q_H(x)=q.                     \tag{2}
\]
In particular \(x\le 2^H y/3^q\le (2d)^{C\log2}y\). The
same two clocks work for all the inputs, and even for every
modulus up to d after a minor padding in the proof.

For the underlying sufficiency result see
[Kenneth M. Monks, The sufficiency of arithmetic progressions](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf).
For a quantitative bound on the number of odd inverse moves,
see [Monks, Monks, Monks and Monks §4](https://arxiv.org/pdf/1204.3904#page=8).
The [earlier progression argument in PR215](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)
already gives logarithmic total cost, with an exact mean gap
of two for odd moduli and an upper bound on the largest gap
growing as the logarithm of the grade. It also supplies a
strong density result. Here we give a separate construction
with common clocks even when d is even. For odd d and odd y,
[MASKS](MASKS.md) directly gives logarithmic cost with an
**absolute** upper bound 210 on every gap. That construction
has a larger mean gap. The input for (1) is
[MASKS](MASKS.md), which uses the independent Fourier
lift estimate [LIFTS](LIFTS.md). This statement concerns
a predecessor lying in the progression. It does not require
a forward trajectory from y to visit that progression.

## Proof

For clarity let D be an upper bound for d. Write \(d=2^b m\)
with m odd and take an ordinary positive representative u.
Let \(s=Q_b(u),\ v=T^b u\). For integers z the binary
prefix is fixed under the change \(u\mapsto u+dz\), with
\[
                   T^b(u+dz)=v+3^s m z .                       \tag{3}
\]
This follows by induction on the steps, since through step
\(i<b\) the difference is still divisible by \(2^{b-i}\).
One may work temporarily on all integers. In particular any
positive w in the displayed class on the right has a unique
corresponding positive x in (3). Positivity follows by
undoing the steps from w. Each branch maps positive inputs
of the inverse calculation to positive values when integral.

Choose one integer \(n\asymp\log(2D)\), sufficiently large
for MASKS and such that
\[
             b\le n,\qquad 3^s m\le e^{\delta n}
\]
for all the choices, possible since \(3^s m\le D^{\log_2 3}\).
Use the fixed clocks \(H_*=230n+\lfloor n/2\rfloor+1\),
\(q_*=3n+1\) in that theorem. We will apply it to reach
an odd w in the residue class \(v\bmod3^s m\) from a
positive odd unit.

First make \(n+2-s\) inverse odd steps from y, of total
cost \(7n+18-b\), ending at an odd unit. Indeed take all
but the last two gaps at most six, preserving units. This
works even if the initial y is even, since
\((2^g y-1)/3\) is odd whenever integral. Each gap g
gives exactly g forward shortcut steps and one odd departure
back to the current integer. At least 18 clock units remain
for the final pair. Use the last-two-gap construction of
[MULTIPLICITY §2](MULTIPLICITY.md), keeping a unit at
the end.

Now apply MASKS with the odd modulus \(3^s m\) and finish
by (3) in reverse. The resulting grade and clock are
\[
                   q=q_*+n+2,\qquad H=H_*+7n+18.
\]
These are independent of y, u and the choice \(d\le D\).
The affine upper bound on x follows by dropping the
nonnegative additive terms in \(T^H x\). This proves (1)–(2).
For the worst class over one modulus the order in (1)
cannot be smaller than logarithmic, since an H-step tree
has at most \(2^H\) paths.

For odd y and a specified odd x (choose an odd representative
u and double an odd d if needed), the construction gives
exactly q inverse odd gaps totaling H. Indeed the forward
branch starts and ends odd, so the gaps are read off from
successive odd dates. This is the version used for prescribed
progressions in [RATES](RATES.md).
