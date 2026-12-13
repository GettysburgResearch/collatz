# Signed cancellation below a ternary divisor on the actual interval

**PROPOSED written theorem.** Use the shortcut
$T(x)=(3^e x+e)/2$ where $e=x\bmod2$, the number $Q_n$ of
odd departures in n steps, and
$E_n(x)=2(T^n x\bmod2)-1$. This sign is positive at odd
outputs, so it is the negative of the sign in
[TERMINAL](../trace/TERMINAL.md). Put $P=2^{n+1}$,
$\gamma=\log_2 3$, $\mu=1-\gamma/2$, $e(t)=\exp(2\pi i t)$
in characters. For $A\ge0$ and $X\ge1$ integers set
$$
 \begin{split}
  f_q(x)&=\mathbf1_{Q_n(x)=q}E_n(x),\\
  \widehat f_q(h)&=P^{-1}\sum_{x\bmod P}f_q(x)e(-hx/P),\\
  K(h)&=X^{-1}\sum_{A<x\le A+X}e(hx/P).
 \end{split}
$$
Use representatives $-P/2\le h<P/2$ before testing divisibility.
Let $k\ge1$ be an integer and
$$
           \Delta=\min(n-2k,\log_2 X-(2-\gamma)k)>0 .
$$
Then for some absolute $c>0$ and every $B>0$,
$$
 \boxed{\displaystyle
  \sum_{q=0}^n\left|\sum_{3^k\nmid h}
              \widehat f_q(h) K(h)\right|
    \ll_B \Delta^{-B}+\exp\left(-\frac{c\Delta^2}{k+\Delta}\right)
                   +\frac{n+1}X .}                                \tag{1}
$$
All three errors are **uniform in A**, including the original
interval $A=0$. No averaging over shifts of that interval occurs
in the conclusion. The absolute values are outside the frequency
sums, separately at each grade. The estimate bounds cancellation
in the signed sum, independently of how much squared Fourier mass
is at the discarded frequencies.

At $X=\lfloor 2^{\mu n}\rfloor$ take
$k=\lfloor n/2-v\sqrt n\rfloor$ with $1\le v\le\sqrt n/4$.
The bound is $O_B(n^{-B}+e^{-c'v^2})$ after increasing B in (1).
At any fixed accuracy one can keep only $2^{O(\sqrt n)}$
specified coefficients, all divisible by the same $3^k$,
to compute the signed mean up to that accuracy. See §4.
This leaves their signed contribution unknown. In particular,
we cannot infer the required sign for
[UNWEIGHTED](../local/UNWEIGHTED.md).

**Method and dependencies.** Inspired by the separation of short
and long divisors and the use of two representations of one sum
in [Jared Duker Lichtman, §§1–2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
His theorem over polynomial rings is not an input. Here the
divisor is a power of three in a Fourier index. Compare the
assigned-denominator device of
[PR 229, Profile §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md)
and the fair interval evolution of [EDGE §1](../local/EDGE.md).
The only analytic input to (1) is [TAO (1)](../harmonic/TAO.md),
via [Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).

## 1. The divisor projection is a change of mesh

Let $D=3^k$. Use T also on $\mathbb Z[1/3]$, reading parity
there by reducing modulo two. A number and any integer
representative of it modulo P have identical parities through
date n, by induction on the remaining precision. For
$|b_q|\le1$, write $f=\sum_q b_q f_q$ and
$$
     F_D=\frac1{DX}\sum_{DA<z\le D(A+X)} f(z/D).
$$
Then
$$
       \sum_{D\mid h}\widehat f(h)K(h)
                    =F_D+O((1+\log P)/X).                         \tag{2}
$$
The elementary comparison works for every bounded P-periodic
function extended to the mesh by reduction modulo P.

Indeed evaluate its trigonometric interpolant at
$x+jP/D$ and average over $0\le j<D$ and $A<x\le A+X$.
This gives the left side. Round each shift down to $\lfloor jP/D\rfloor$.
For one shift this changes the sum over x by $O(1+\log P)$,
**before** dividing by X. To see this, with $0\le u<1$ the
fractional part of the shift, write
$$
          m_u(t)=\frac{e(ut)-1}{e(t)-1},\qquad m_u(0)=u .
$$
On $[-1/2,1/2]$ these multipliers have uniformly bounded
supremum and variation by removal of the singularity.
Thus the inverse finite transform
$P^{-1}\sum_h m_u(h/P)e(hx/P)$ has sum norm $O(1+\log P)$,
by summation by parts giving $O((1+|x|)^{-1})$ on centered
residues. The difference of the two sums telescopes to two
boundary evaluations after applying this multiplier to f.
Each is bounded by its kernel sum norm.

On rounding, $x+\lfloor jP/D\rfloor$ represents
$x-\{jP/D\}$ modulo P on the rational mesh. Since P and D
are coprime these fractions run through $0,1/D,\ldots,(D-1)/D$.
This gives exactly the right mesh, including its endpoint
conventions. This step avoids paying a separate error on each
of exponentially many frequencies.

## 2. Comparing the two positive sampling laws

We prove the stronger assertion that for every function
$|G(q,y)|\le1$ on grades and positive $y\in\mathbb Z[1/3]$,
$$
 \left|\frac1{DX}\sum_{DA<z\le D(A+X)}
         G(Q_n(z/D),T^n(z/D))
     -\frac1X\sum_{A<x\le A+X}G(Q_n(x),T^n(x))\right|
 \ll_B \Delta^{-B}+\exp\left(-\frac{c\Delta^2}{k+\Delta}\right).
                                                                    \tag{3}
$$
This is a sum norm statement on grade and terminal value.
Denominators are assigned even if the fraction reduces earlier.
We may suppose $\Delta$ large and $k\le\Delta^2$, by the
trivial bound otherwise.

At date i after r odd choices our common real interval I is
$3^r2^{-i}(A,A+X]$, of length H. On its mesh of step $3^{-d}$
use the sum of $G(r+Q_{n-i}(x),T^{n-i}(x))$ divided by
$3^d H$. The two laws here have assigned exponents $d=k-r$
and $d=0$ respectively. We compare both with fair splitting to
$I/2$ and $3I/2$, adding one to r on the second child.

* For $d>0$ the even branch maps exactly to the entire mesh
  at depth d in $I/2$. The odd branch maps to the entire mesh
  at depth $d-1$ in $(3I+1)/2$, since its numerator update
  is $z\mapsto(z+3^{d-1})/2$ on odd z. With the stated
  normalizations both weights are $1/2$. Dropping the shift
  costs $O(1/H)$ by the two endpoint bands.
* For the integer law the even rule is the same. The odd
  branch gives the interval $(3I+1)/2$ restricted to
  $y\equiv2\pmod3$, with three times the fair density there.
  Dropping the shift costs $O(1/H)$. If
  $H\ge2^{\Delta/2}$ and $n-i-1\ge\Delta/2$, dropping the
  residue costs $O_B(\Delta^{-B})$ for every B. Indeed apply
  TAO (1) on pieces of $\lfloor 2^{\Delta/8}\rfloor$ integers,
  bounding one shorter remainder trivially. The test on y
  reads only its remaining grade and terminal value.

Stop the common fair tree at $r=k$, at
$i=t_0=2k+\lfloor\Delta/4\rfloor$, or at $H<2^{\Delta/2}$,
whichever happens first. At $r=k$ both laws are identical.
At each other stop they have bounded masses since H at first
crossing is at least $2^{\Delta/2-1}$. The errors paid on
continuing nodes sum to $O_B(\Delta^{-B})$ after increasing
the exponent by three since $t_0=O(\Delta^2)$. This is backward
substitution of the two one-step identities on a finite tree.
There is no assumption that a stopping label can be read from
the real trajectory by TAO.

## 3. The cost of stopping before the assigned denominator clears

For a fair sequence with count $r_i$ the log width is
$$
 \log_2 H_i=\log_2 X-\mu i+\gamma(r_i-i/2).
$$
At every $i\le t_0$ its deterministic part is at least
$\Delta-\mu\Delta/4$. Thus either kind of unmatched stop
requires $\min_{i\le t_0}(r_i-i/2)\le-c_0\Delta$ with an
absolute $c_0>0$ for large $\Delta$. For the time stop use
$r_{t_0}<k$. The maximal Hoeffding bound for a fair walk
gives probability $O(\exp(-c\Delta^2/(k+\Delta)))$, as also
follows by stopping its exponential martingale at that lower
level. This proves (3). Apply (3) to $b_qE_0(y)$ and use (2).
The full sum over h is the integer average by inversion.
Taking the supremum over $|b_q|\le1$ gives (1).

## 4. A short explicit list for the interval mean

Suppose $1\le X\le P$ and $1\le K\le X/8$. There are explicit
weights $0\le w_h\le1$ supported on $|h|\le 2KP/X$ such that
the inner sum in (1) can be replaced by
$$
  \frac1X\sum_{A<x\le A+X} f_q(x)
       -\sum_{D\mid h} w_h\widehat f_q(h)K(h)
$$
at additional cost $O(1/K)$. Thus at most $1+4KP/(DX)$
frequencies per grade suffice. For the unmarked sign one
needs just the same number of unmarked coefficients.

To verify this, put $M=\lfloor KP/X\rfloor$. Normalize
$|\sum_{0\le j<M}e(jx/P)|^4$ to a probability J on the
P-cycle, and set $w_h=\sum_x J(x)e(-hx/P)$. The coefficients
are nonnegative by expansion and supported on the stated
frequencies. For centered x we have
$\sum_x |x|J(x)\ll P/M$. Indeed the sum before normalization
is $\gg PM^3$ from $|x|\le P/(4M)$, and the fourth power
is $\ll\min(M,P/|x|)^4$ for nonzero x. Thus replacing f
by $J*f$ changes its mean on **any** integer interval of
length X by $O(1/K)$ by translation of the two endpoints.
Use the rounded-shift proof of (2) on f and on $J*f$
to obtain the same error plus $O((1+\log P)/X)$ on their
divisor projections.

For $X=\lfloor2^{\mu n}\rfloor$, the above choice of k gives
$P/(DX)\ll3^{v\sqrt n}$. For instance taking $v=C\sqrt{\log n}$
and $K=n^B$ with C sufficiently large in terms of B gives
error $O_B(n^{-B})$ with $2^{O_B(\sqrt{n\log n})}$ specified
frequencies. This concerns the mean of the given sample on
the original interval. The different list in
[MULTISCALE](../renewal/MULTISCALE.md) approximates a whole
function on that interval.

[Finite controls](check_split.py) cover the mesh and branch
identities, interpolation, and support and positivity of the
smoothing weights. The limiting estimates are written arguments.
