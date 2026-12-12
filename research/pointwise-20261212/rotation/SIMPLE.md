# A fluctuation theorem with no common floor

**PROPOSED written theorem.** Let N successive positive odd Collatz states
$x_0,\dots,x_{N-1}$ obey
$$
 \#\{i<N:x_i\le X\}\le C X^\rho\quad (X\ge1)
 \tag{1}
$$
with fixed $0<\rho<1$. Let $S=N^{1/\rho}$, $n=\lfloor\log_2 S\rfloor$,
$L=\log S$ and $\theta=1-\log_2(1+\rho)$. Sample i uniformly among
the N states. Use the **first n bits after the leading one**, appending
zeros if the state is too short. Then the following hold.

* For any $\delta>\theta$, any fixed number of distinct bits between
  $n^\delta$ and $n-n^\delta$ have joint law within $O_A(n^{-A})$ of
  independent fair bits, for every fixed A, uniformly over positions.
* If $\rho>\sqrt2-1$, the linearly interpolated normalized sums of the
  signed bits converge to standard Brownian motion. All fixed moments
  at the endpoint converge to the Gaussian moments. One can remove
  the added zeros, keeping the normalization and holding the path
  constant after the last real bit. This preserves both conclusions.
* For each fixed word, fixed positive tolerance and $\delta>\theta$,
  its frequency is within the tolerance of the fair-bit value in
  **every** subinterval of length at least $n^\delta$, outside a
  fraction $O_A(n^{-A})$ of the sampled states.

In particular take **any N consecutive distinct odd states**. We may
take $\rho=H_2(\log_3 2)=0.94995\ldots$, with $H_2$ binary entropy,
and then any $\delta\ge0.04$ works. Thus the process theorem applies
even on a hypothetical escape, regardless of its speed.
[PR 230, SIMPLE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/altitude/SIMPLE.md)
gives a stronger tail estimate for fixed tolerances on a shorter
prefix of $(1/\rho-\epsilon)\log_2 N$ bits. The point here is to
reach the central limit scale at $\log_2(N)/\rho$ itself. The ratios
$x_i/S$ may still be enormous and the conclusions give no law for
the parity itinerary.

## The occupation input

Here is the argument from PR 230 for completeness. Fill the gaps
between consecutive odd states with shortcut iterates, using
$T(2x)=x$ and $T(2x+1)=3x+2$. The filled path is simple, since an
even repetition would give the same next odd state, and halving
strictly decreases an even string. Write $A(X)$ for the maximum
number of visits to $[1,X]$ on any finite simple shortcut path.

Discard the last $t=\lfloor\log_2 X\rfloor$ dates. From each remaining
visit with at most $t\log_3 2-2$ odd departures in its next t steps,
the date t steps later has value at most
$X/9+(3/2)^t\le X/2$ for X sufficiently large, by expanding the
affine maps. This accounts for at most $A(X/2)$ visits. For the
others, a parity word determines the initial state modulo $2^t$ by
the odd multiplier in the t-step affine equation. Each such class has
at most two representatives. Giving a word with q odd departures
weight $r^q(1-r)^{t-q}$ for $r=\log_3 2>1/2$, each relevant word
has weight $\gg2^{-tH_2(r)}$ and the weights sum to one. Thus
$A(X)\le A(X/2)+t+O(X^{H_2(r)})$. Iteration gives (1).

## Clip before averaging

Use the notation $D(v)$, $u_i$, $y_i$ and the finite-type estimate
of [ROTATION](ROTATION.md), without imposing a floor. For $1\le V\le S$,
$$
 N^{-1}\sum_{i<N}\min(1,V/x_i)\ll(V/S)^\rho.                         \tag{2}
$$
Indeed the terms with $x_i\le V$ contribute at most $CV^\rho/N$.
In shells $2^j V<x_i\le2^{j+1}V$, $j\ge0$, use costs $2^{-j}$ and
sum a convergent geometric series. In particular, for
$E_{i,d}=\sum_{j<d}\log_2(1+1/(3x_{i+j}))$,
$$
 N^{-1}\sum_{i<N-d}\min(1,V E_{i,d})\ll d(V/S)^\rho .               \tag{3}
$$
This follows from subadditivity of clipping and counting at most
d appearances of each term. [Clipping.lean](Clipping.lean) verifies
the finite shell bound, clipping inequality and shift summation.

Angular discrepancy is $O(S^{-a})$ for some $a>0$ depending only
on $\rho$ and the Diophantine type. For example take blocks of length
$\lfloor S^{\rho/4}\rfloor$, discarding whole blocks that touch
$x_i<S^{1/2}$. They cost $O(S^{-\rho/4})$ of all dates by (1).
Compare the others with irrational rotation as in Section 1 of
ROTATION, to accuracy $S^{\rho/4-1/2}$, paying also for the final
partial block. Decrease a so $0<a<\rho/4$. Therefore
$$
 D(v)\ll |v|^{-1}+|v|S^{-a}\quad(|v|\ge1).                          \tag{4}
$$

For $|v|\in[1,S]$, take $H,Q,d,\beta,v_h$ as in Section 2 of
ROTATION. The same inequality now reads
$$
 D(v)^2\le \max_{1\le h<H}D(v_h)+
 O\left(H^{-1}+HQ/N+H/Q+HQ(|v|/S)^\rho+S^{-a}\right).             \tag{5}
$$
For each shift $hd\le HQ$, discard the dates with $E_{i,hd}>S^{-a}$,
costing $O(HQ S^{-\rho(1-a)})$ by (3) with $V=S^a$. Use (5) only
when $HQ\le S^{\rho/4}$, so this cost is $O(S^{-a})$. On the rest
enlarge the endpoint exceptions by $S^{-a}$ and pay the phase
error $O(\min(1,|v|E_{i,hd}))$ on each good date. The average is
bounded by (3), proving (5) with coefficient one on the maximum.

## Growth of the frequency gap

Set $b=a/4$, $k=\log(S/|v|)$,
$\gamma=\log 2/\log(1+\rho)$, and use
$0<\lambda<\min(b/(4B),\rho/8,a/4)$ with B as in ROTATION. We claim
$$
 D(v)\ll |v|^{-1}
   +\exp\left(-\frac{cL(k/L)^\gamma}{\log(2L/k)}\right)
 \qquad (1\le |v|< S).                                            \tag{6}
$$
Take $\sigma=\rho/(100\log(2L/k))$.
Until $|v_i|\le S^b$ put $s_i=\min(\log(S/|v_i|),\lambda L)$,
$H=\lfloor\exp(\sigma s_i)\rfloor$ and
$Q=\lfloor\exp((\rho-2\sigma)s_i)\rfloor$, following a maximizing
child in (5). As before we may assume $\sigma k$ sufficiently large.
The error in (5) is $O(e^{-\sigma s_i})$. Each child has magnitude
at least $S^{b/2}$ by the finite-type lower bound and
$$
 \log(S/|v_{i+1}|)\ge \log(S/|v_i|)+(\rho-4\sigma)s_i .
$$
Before the cap, the gaps grow by a factor $1+\rho-4\sigma$, for at most
$O_\rho(\log(2L/k))$ steps. The accumulated multiplicative loss relative
to $1+\rho$ is bounded by a constant factor. After reaching the cap
only $O_\rho(1/\lambda)$ steps remain. Thus at the stopping index m,
$(1+\rho)^m k\ll L$ and for all $i<m$,
$$
 \frac{s_i}{2^i}\gg k\left(\frac{1+\rho}{2}\right)^i
      \gg L(k/L)^\gamma,\qquad L/2^m\gg L(k/L)^\gamma .
$$
Apply (4) at the final frequency and the backward recursion of ROTATION.
For initial $|v|\le S^b$, (4) suffices directly. This proves (6).

## Restoring the digits

Use [the digit proof](DIGITS.md) with end margins $m'=\lceil n^{\delta'}\rceil$
for $\theta<\delta'<\min(\delta,1)$. Every nonzero frequency of its
polynomial tests has $\log|v|$ and $\log(S/|v|)$ at least a constant
times $m'$ for large n. Since $1-1/\gamma=\theta$, (6) gives an error
smaller than every inverse power of n. For the process choose additionally
$\delta'<1/2$, possible under its stated hypothesis. The proof by mixed
moments and fourth-moment tightness applies unchanged. The same margin is
negligible for the word counts if $\delta'<\delta$. Finally the probability
of padding by at least j zeros is $O(2^{-\rho j})$ by (1), since the
unpadded number of fractional bits is $\lfloor\log_2 x_i\rfloor$.
The maximal change in the normalized path on erasure is bounded by
the padding length divided by $\sqrt n$, which tends to zero in every
fixed positive moment.
