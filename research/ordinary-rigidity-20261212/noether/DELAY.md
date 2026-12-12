# How the upper tail of one binary grade detects late starts

**Proposed written estimate.** Use the shortcut map, \(q_n\), \(M_n\)
and \(\rho\) of [RAY](RAY.md). For integers \(t,J\ge0\) put
\[
 E_t=\{x\ge1:T^t x>2\},\qquad
 Q_t(J)=\max_{0\le j\le J}\sum_{2^j<x\le2^{j+1},\ x\in E_t}\frac1x .
\]
This is the unrestricted convention of [LATE](../pressure/LATE.md).
For fixed \(0<\theta<1\) take \(J=\lfloor n^\theta\rfloor\). Let
\(u=u_n\) be real with
\[
 u/(J+\sqrt{n\log n})\to\infty,\qquad
 u\le (\rho-1/2)n/8 .
\]
Then with \(K=4/(\rho-1/2)\), some absolute \(a,b>0\), and every A,
\[
 a Q_{\lceil Ku\rceil}(J)\
   \le\ \frac1n\sum_{k\ge n/2+u} M_n(k)\
   \le\ b Q_{\lfloor u/2\rfloor}(J)+O_{A,\theta,u}(n^{-A}).          \tag{1}
\]
In the error the sequence u affects the onset. Both populations
include all nonterminating trajectories. The test is the
positive mass of a Hamming upper tail at a single date n.
For \(u=n^\alpha\) with \(\max(1/2,\theta)<\alpha<1\), a bound
\(O(n^{-\gamma})\) for this normalized upper tail, for any
\(\gamma>0\), would imply a hitting time of \(O(x^{\alpha/\gamma})\)
for every x. Indeed a start x in \(E_{\lceil Ku\rceil}\) with
\(2\le x\le 2^{J+1}\) contributes at least \(a/x\) to the lower
bound. Choose n a sufficiently large multiple of \(x^{1/\gamma}\).
No such upper bound is proved here.

## 1. Upper bound

For \(x\le 2^{J+1}\) a tested grade implies \(x\in E_{\lfloor u/2\rfloor}\),
since after reaching the pair \(\{1,2\}\) any additional grade
excess above half the elapsed time is at most \(1/2\). This part
therefore costs at most \((J+1)Q_{\lfloor u/2\rfloor}(J)\) before
normalizing.

For each remaining octave \((2^{i-1},2^i]\), dominate its harmonic
mass in the test by twice the test probability for a uniform
integer through \(2^i\). Use the stopped comparison of
[PR215, native binomial transfer (1)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md).
Start the fair walk
\[
      L_l=i\log2-l\log2+B_l\log3
\]
with \(B_l\) the count of independent fair bits. Stop at the first
\(L_l\le H=J\log2\) or at \(n-\lfloor u/4\rfloor\), whichever
comes first, and write s for the stop. Given the walk, take m
uniform on the positive integers through \(e^{L_s}\). The actual
grade can be replaced in law by \(B_s+q_{n-s}(m)\) with total
variation error \(O_{A,\theta}(n^{-A})\) for every A. This is
precisely the cited comparison with the state and time margins
\(H,\lfloor u/4\rfloor\), after increasing its exponent.

By a union bound and Hoeffding the probability that
\(B_s-s/2\ge u/2\) is smaller than every inverse power of n.
Otherwise the residual grade must exceed half the residual
duration by at least \(u/2\). This forces the height stop,
and \(m\in E_{\lfloor u/2\rfloor}\). Indeed the time stop leaves
at most \(u/4\) dates, and a visit to the pair by
\(\lfloor u/2\rfloor\) would allow excess at most \(u/4+1/2\).
Now \(2^{J-1}\le e^{L_s}\le2^J\) by the one-step bound.
The number of delayed m through \(2^J\) is bounded by
\(\sum_{j<J}2^{j+1}Q_{\lfloor u/2\rfloor}(J)\), which proves
the required upper estimate after summing over i.

## 2. Lower bound

Choose an octave achieving the maximum for
\(Q_{\lceil Ku\rceil}(J)\). Write each selected integer \(x=2^l z\)
with z odd. For large n, \(l\le J+1\), and
\(z\in E_{\lceil Ku\rceil-J-1}\). At some l the odd z in one
octave have reciprocal mass at least half of the maximum,
by summing the weights \(2^{-l}\). In that octave retain either
the units modulo three or the multiples of three, whichever
has greater weight. In the latter case use \(y=4z+1\) instead
of z. This is an injective map to the octave two places higher,
it costs at most five in reciprocal weight, and
\(T^3 y=Tz\) with no early visit to the pair. Thus in either case
we have one octave of odd units y with mass
\(\gg Q_{\lceil Ku\rceil}(J)\), \(y\le2^{J+3}\), all delayed
through \(L=\lfloor3u/(\rho-1/2)\rfloor\).

For every integer \(n/4\le s\le n/2\) we have \(L\le n-s\).
Before the first visit to the pair the height argument of RAY
applies, and after that visit the grade excess decreases by at most
\(1/2\) from its value at the visit. Consequently
\[
 q_{n-s}(y)-(n-s)/2
       \ge (\rho-1/2)L-\log y/\log(10/3)-1/2\ge 2u
\]
for large n. Apply [RAY (5)](RAY.md) to each y, s and
\(|r-s/2|\le\sqrt s\). The resulting starts have grade at least
\(n/2+u\), and they are below \(2^n\) because \(2^s y\le2^n\).
For each triple their reciprocal mass is \(\gg1/(y\sqrt s)\).
The disjointness argument there applies to the whole collection.
There are \(\gg\sqrt s\) choices of r at each s, giving the
lower bound upon summation.
