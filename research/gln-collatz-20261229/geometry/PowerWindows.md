# An exact Fourier and collision identity through a complete turn of powers

**Explore · PROPOSED.** The proofs are elementary. We work with actual integer
trajectories, with no bound on the starting height and no hypothesis on escape
or convergence. We use the shortcut $T(2a)=a$, $T(2a+1)=3a+2$. For odd
departures write $2^{g_i}x_{i+1}=3x_i+1$. Exponents are positive integers.

The all-powers argument in [SourceRoutes](SourceRoutes.md), step 5, suggested
looking for observations whose conditional information is monotone in the lag
*at each fixed character*. Here the relevant rotations are by inverse powers
of 3 modulo powers of 2, and by inverse powers of 2 modulo powers of 3.
A full turn gives an exact conditional identity without using a mixing
hypothesis. The two clocks have to be chosen differently.

Compare [PR 264, Columns](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/orbit-sums/Columns.md)
and [Windows](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/cycle-pressure/Windows.md).
Those use conditional entropy of the entire lower suffix and limits of
moving columns. Our question concerns the **mean square of an individual
conditional complex Fourier coefficient**, with the lower suffix and
extra data retained. Its controlling quantity is a conditional collision
probability. No result of those notes is used below.

## 1. Two observation schemes

Sample a date $I$ from any finite probability law. It can be restricted
to an arbitrary subset of dates. There may be multiple trajectories.
The same sampled date is used at all lags. Let $Z$ be any extra label of
the sample, fixed independently of the *choice of lag*. It can depend on
the entire trajectory. For example a full future parity word of prescribed
length from date $I$ is allowed in the binary scheme.

**Binary.** Index the trajectory by odd dates $x_i$. For lag $t$ look $t$
odd steps into the past and reveal
$$
 \mathcal F_t=\sigma(Z,g_{I-t},\ldots,g_{I-1}),\qquad
 S_t=\sum_{j=I-t}^{I-1}g_j,\qquad Y=(x_I-1)/2.
$$
The observation is
$$
 V_{t,r}=x_{I-t}/2^{S_t+1+r}\pmod1.
$$
Thus we test the leading end of a block of $r$ bits immediately above
the $S_t+1$ low bits. The lower bits are known exactly. For two samples
in the same fibre, writing primes on the second sample, iteration gives
$$
      3^t(x_{I-t}-x'_{I'-t})=2^{S_t+1}(Y-Y').
$$
Each occurrence of a power with a negative exponent in a residue ring
below means the inverse of a unit. In particular,
$$
 V_{t,r}-V'_{t,r}=3^{-t}(Y-Y')/2^r\pmod1 .                 \tag{1}
$$

**Ternary.** Index a shortcut trajectory by $z_i$ and write
$w_i=z_i\bmod2$. At lag $t$ look $t$ shortcut steps into the future.
Reveal
$$
 \mathcal F_t=\sigma(Z,w_I,\ldots,w_{I+t-1}),\qquad
 Q_t=\sum_{j=I}^{I+t-1}w_j,\qquad Y=z_I .
$$
Now set $V_{t,r}=z_{I+t}/3^{Q_t+r}\pmod1$. The lower $Q_t$ ternary
digits are known exactly, and
$$
 V_{t,r}-V'_{t,r}=2^{-t}(Y-Y')/3^r\pmod1 .                 \tag{2}
$$
Here one may include a prescribed past window in $Z$.
In both schemes the complete range of dates needed for the whole
experiment must exist. Cycles may be followed for any number of turns.
All formulas are valid for $t=0$ with the empty word.

## 2. Exact comparison at each conductor

Take $(p,b)=(2,3)$ or $(3,2)$, respectively. Put $e(v)=\exp(2\pi i v)$.
For $p\nmid u$ and $r\ge1$ define
$$
 B_{t,r}(u)=\mathbb E\left|\mathbb E(e(u V_{t,r})\mid\mathcal F_t)\right|^2,
 \qquad
 C_{t,r}=\mathbb E\sum_{a\bmod p^r}
           \Pr(Y=a\bmod p^r\mid\mathcal F_t)^2 .
$$
Set $C_{t,0}=1$ and $D_{t,r}=(pC_{t,r}-C_{t,r-1})/(p-1)$.
Then $0\le D_{t,r}\le C_{t,r}\le1$. For the period
$$
 d_r=\begin{cases}
       2^{\max(0,r-2)}&p=2,\\
       2\cdot 3^{r-1}&p=3 ,
     \end{cases}
$$
whenever $d_r\mid L$ and $s\ge0$,
$$
 D_{s,r}\ \le\ \frac1L\sum_{t=s}^{s+L-1} B_{t,r}(u)
                 \ \le\ D_{s+L-1,r}.                          \tag{3}
$$
In general,
$$
 \left|\frac1L\sum_{t=s}^{s+L-1}(B_{t,r}(u)-D_{t,r})\right|
            \le 2d_r/L,\qquad
 \frac1L\sum_{t=s}^{s+L-1} B_{t,r}(u)
           \le \frac{\lceil L/d_r\rceil d_r}{L}D_{s+L-1,r}.   \tag{4}
$$

**Proof.** Put
$$
 M_t(k)=\mathbb E|\mathbb E(e(kY/p^r)\mid\mathcal F_t)|^2 .
$$
For each fixed $k$ these energies are nondecreasing in $t$ by conditional
Jensen, since the revealed information is nested. Equations (1) and (2)
give $B_{t,r}(u)=M_t(u b^{-t})$. The omitted phase is constant on each
fibre, even though it need not be the same across fibres.

The average of $M_t(k)$ over units $k$ equals $D_{t,r}$. Indeed, sum
over all residues $k$ by orthogonality to get $p^r C_{t,r}$ and subtract
the contribution $p^{r-1}C_{t,r-1}$ from multiples of $p$. This also
proves monotonicity of $D_{t,r}$ in $t$. For $p=3$, 2 generates the
units by $v_3(4^{3^a}-1)=a+1$, by cubing. For $p=2$, $r\ge3$, the
order of 3 modulo $2^r$ is $2^{r-2}$ by $v_2(9^{2^a}-1)=a+3$, by
squaring. The subgroup misses $-1$ already modulo 8. Include its negative
and use $M_t(-k)=M_t(k)$ to average over all units. For $r=1,2$ a
single mode suffices. This proves (3) by replacing the information at
each lag by the first, then last, information set.

For (4), apply (3) on successive complete periods. The average of the
$D_{t,r}$ within one period also lies between its two endpoints. The
sum of their endpoint increments over all complete periods is at most
one. The incomplete period costs at most $d_r$ more terms. The second
bound in (4) follows by freezing at the last information set and
majorizing the incomplete period by a full period of nonnegative terms.
This proves all claims. In particular no uncontrolled sum over $L$
exceptional sets occurs.

One direct consequence, which avoids assuming any decay as $r$ grows,
is the uniform inequality
$$
 \frac1L\sum_{t=s}^{s+L-1} B_{t,r}(u)
   \le \left(1+d_r/L\right) C_{s+L-1,r}.                       \tag{5}
$$
If there is appreciable conditional Fourier bias in a **single**
primitive mode on many of the dates, the terminal revealed word and
label permit a successful exact residue guess. This is stronger than
an entropy deficit alone. For a finite-valued extra label $Z$ with at
most $q$ values the right hand collision probability is bounded by
$\sqrt{q C^0_{s+L-1,r}}$, where the superscript omits $Z$. In each
unlabelled fibre, the best guess after seeing $Z$ succeeds on at most
the total mass of $q$ residues. Apply Cauchy–Schwarz, then average.
In particular the labels need not be functions of small residues.

## 3. Beyond one complete period

The following elementary extension permits much longer blocks than
the logarithm of the number of tested dates. All logarithms in this
section are binary. Fix $0<\epsilon<1$. Uniformly in $s$, in all
sampling laws and labels, and in $u$ prime to $p$, as $L\to\infty$,
$$
 r\le (1-\epsilon)(\log L)\log\log L
 \quad\Longrightarrow\quad
 \frac1L\sum_{t=s}^{s+L-1}B_{t,r}(u)
                      =D_{s+L-1,r}+o(1)                       \tag{6a}
$$
**if** the endpoint energies differ by $o(1)$. Without that assumption
the following relations hold:
$$
 D_{s,r}-o(1)\le\frac1L\sum_t B_{t,r}(u)\le D_{s+L-1,r}+o(1),
 \qquad \frac1L\sum_t(B_{t,r}(u)-D_{t,r})=o(1).               \tag{6b}
$$
We give the proof below for $p=2$. For $p=3$, replace the displayed
upper bound on $r$ by $(1-\epsilon)(\log_3 L)\log_2\log_2 L$.

It suffices for (6b) to check that the average of $e(v b^{-t}/p^r)$
over a length-$L$ interval differs by $o(1)$ from the full unit average
of the **real part**, after taking real parts on both sides. Indeed
$M_t$ at a fixed information set is an average of these real characters
applied to pair differences. Freeze at each endpoint. This proves the
sandwich. For the second assertion, split into any fixed $J$ consecutive
pieces of almost equal length. The same bound applies with $\epsilon/2$
on each piece for all sufficiently large $L$. As in (4) the total error
from the endpoint increments is at most $(1/J+o(1))$, then let $J$
grow.

Here are details of the exponential sum. Reduce the conductor to
$p^a$ by removing common powers from $v,p^r$. For $a=0$ the value
is constant, for $a\le \tfrac12\log_p L$ use the complete periods
including the real-part observation above. For larger $a$, write
$H=\lfloor L^{1-\epsilon/4}\rfloor$ and $h_0=\log_p L$. At any
stage with current conductor exponent $a'>h_0/2$, apply the elementary
van der Corput inequality with shifts
$$
 m,2m,\ldots,Jm,\qquad
 m=p^k\cdot d,\quad
 d=\begin{cases}1&p=2\\2&p=3,\end{cases}
 \quad k=\lfloor\min((1-\epsilon/2)h_0, a'-h_0/4)\rfloor,
 \quad J=\lfloor L^{\epsilon/16}\rfloor.
$$
For a nonzero difference of shifts $jm$, $1\le |j|<J$,
the conductor loss is $k+c+v_p(j)$, with $c=2$ for $p=2$
and $c=1$ for $p=3$, by the same lifting identities. Thus for large L
the next exponent stays positive and decreases by at least $k$.
The new phase is again of the same form, multiplied by the unit
left after removing these powers. Uniformly $Jm\le H$ for large L.

For clarity, replacing a length-$L$ average by the average over
those translated sums incurs $O(H/L)$ from the ends. Squaring and
using Cauchy–Schwarz in the time index bounds the square by
$O(H/L)+1/J$ plus the largest absolute differenced average. The
length remains $L$. A branch reaches exponent $\le h_0/2$ after
at most
$$
 R\le (1-\epsilon)/(1-\epsilon/2)\cdot\log_2\log_2 L+O(1)
$$
steps, as the second choice of $k$ immediately ends that branch.
The **complex** average at the last level is $O(L^{-1/2})$ if
$p=3$ and the exponent is at least 2, or if $p=2$ and the exponent
is at least 4. For the latter claim the subgroup is the set of units
congruent to 1 or 3 modulo 8, and every one of those two classes
has zero additive sum. The last exponent on these branches is at
least $h_0/8$ for large L, so this applies. Repeated squaring now
bounds the initial absolute average to the power $2^R$ by
$O(2^R L^{-\epsilon/16})$ (use $0\le x,y\le1$ and
$x^d-y^d\le d(x-y)$ when $x\ge y$). Since $2^R=o(\log L)$
with a power saving in $\log L$, the initial average is $o(1)$.
This proves (6).

## 4. Exact point of failure for a direct application

An arbitrary escape can have every sufficiently long revealed past
word identify the sampled date. A long primitive cycle also permits
such experiments. Then all $C$ and $B$ equal one. Conversely, decay
of the conditional collision probability will imply uniformity of
many intermediate digit tests even while the next parity is biased.
Equations (3)–(6) retain the whole revealed word and the same sampled
trajectory, but do not themselves ensure either the collision decay
or the passage down to the units digit.

## 5. Reproducible checks

Run `python3 -B check_power_windows.py` from this directory. The program
constructs 1,300 odd histories and 1,300 shortcut histories, taking
25 possible lags with a fixed extra label. It verifies the congruences
exactly and compares the conditional sums and both inequalities on
every subinterval numerically, using tolerance $10^{-10}$. It covers
$1\le r\le6$ in the binary case and $1\le r\le3$ in the ternary case.
The asymptotic assertion and general identity have written proofs above.
