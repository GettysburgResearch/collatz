# A .9298 exponent for interval compression

**Explore · PROPOSED, written proof with exact finite checks.**
This strengthens [Hybrid](../compression/Hybrid.md) using
a ternary channel in which two previous gaps remain hidden,
a common input exponent $31/20$ in both channels, and
different reference biases for the source blocks and the
observed future. Use the ordinary shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ on nonnegative integers.
Logs are binary.

## 1. Statements and dependencies

Let $I$ consist of $m$ consecutive nonnegative integers and
$k=\lceil\log m\rceil$. Put $\rho=.9298$ and let $J_t(x)$
count odd departures before time $t$.

* At all integer clocks $t\ge10^6 k$ there are $O(m^\rho)$
  distinct pairs $(T^t x,J_t(x))$ from $x\in I$.
* A single orbit has $O(m^\rho)$ distinct states in $I$.
  Consequently the sum of $x^{-s}$ over distinct orbit
  states $x\ge Y\ge1$ is $O_s(Y^{\rho-s})$ for fixed $s>\rho$.
* At most $O(m^\rho)$ positive launches in $I$ fail to
  go strictly below half their own start by time
  $\lfloor1.9 k\rfloor$. This assertion also holds for
  the sparse progressions of [Strides](../compression/Strides.md)
  under its fixed hypotheses.
* In particular the number of positive starts at most $X$
  with infinite stopping time is $O(X^\rho)$.
  No exclusion of an individual escape or nontrivial cycle
  follows.

We use [Hybrid](../compression/Hybrid.md) and
[Runs](../compression/Runs.md), including their reduction to
the rational finite-place Subspace Theorem via
[Observation](../compression/Observation.md). All onsets and
implicit constants are ineffective. We detail every change
below. The channel proof and numerical checks are
[Three](Three.md) and [check.py](check.py). For comparison
the abstract of [Fable and Song, 10 December 2026][fs]
reports $.9335448135897$ for infinite stopping time via
mixed additive energies. We do not depend on that argument.

## 2. Limiting data and tilted references

Write $\gamma=\log3$, $\alpha=1/\gamma$, $\epsilon=10^{-5}$
and $b=31/20$. We show that fewer than $2^{\rho k}$
launches satisfy
$$
       \gamma J_j-j\ge-\epsilon k
                      \quad(0\le j\le \lfloor1.9 k\rfloor) .     \tag{1}
$$
As in Hybrid, include a progression $u+D z$, $0\le z<m$,
with $D=1$ or as in Strides. Argue by contradiction along
a sequence with $k\to\infty$. Apply the common-profile
restriction of Hybrid §1 to the first $k$ letters, with
$B$ parts, each with $l$ blocks. Here $l$ plays the role
of the block count called $b$ there. This gives a uniform
word $W$ of entropy at least $\rho k-o(k)$, fixed weights
and maximum suffix excesses per block, and limiting
cumulative excess curve $F$. Put $V=F(1)$ and let
$v=B\int_I F'$ on each part $I$, so
$-1\le v\le\gamma-1$ and $\langle v\rangle=V$,
using angle brackets for the average over parts.
Take limits with $k$ first, then $B$, then $l$.

For a reference bias $p$ write
$$
 L_p(v)=-\frac{1+v}{\gamma}\log p
             -\left(1-\frac{1+v}{\gamma}\right)\log(1-p),
 \qquad m_p=\frac1\gamma\log\frac p{1-p}.
$$
Then $L_p(v)=L_p(0)-m_p v$. By cross entropy at $p=\alpha$
we have $\rho\le L_\alpha(V)$, so $-\epsilon\le V$
and $V+\epsilon<.042$, using $L_\alpha(0)<.95$
and $m_\alpha>.487$. By (1) the maximum suffix excess
of the entire first window is at most $.042k$ for large $k$.

Use the following table. Rows include the left endpoint
and end just before the next one, the last including
$\gamma-1$. A skipped row has activity zero. The reference
law $Q$ uses independent Bernoulli letters with the given
bias $p$ throughout each part, whether activated or not.
Choose independent stationary schedules in separate parts
as in Hybrid §2 with availability probability rule $\lambda$
and cap $m_0$ on consecutive activations. Force the final
block generated in each part inactive.

| lower $v$ | prime | $p$ | $\lambda$ | $m_0$ |
|---:|---:|---:|---:|---:|
| $-1$ | skip | .48 | 0 | — |
| $-.25$ | 2 | .53 | .98 | 2 |
| $-.16$ | 2 | .545 | .97 | 5 |
| $-.13$ | 2 | .555 | .966 | 6 |
| $-.115$ | 2 | .56 | .96 | 7 |
| $-.106$ | 2 | .564 | .955 | 8 |
| $-.098$ | 2 | .57 | .946 | 9 |
| $-.088$ | 2 | .575 | .939 | 10 |
| $-.08$ | 2 | .58 | .931 | 11 |
| $-.065$ | 2 | .59 | .913 | 14 |
| $-.03$ | 2 | .61 | .874 | 25 |
| $0$ | 2 | .636 | .816 | unrestricted |
| $.02085$ | 3 | .635 | $29/60$ | unrestricted |

As in Hybrid, skip activation on irregular parts where
$\int_I |F'-v|>l^{-2}/(Bl)$, keeping their reference
bias. Their fraction is $o_B(1)$ for fixed $l$.
Use $r=0$ for skipped parts. Otherwise put
$r=(\lambda-\lambda^{m_0+1})/(1-\lambda^{m_0+1})$
for finite caps and $r=\lambda$ in the unrestricted case.
These are stationary marginals before the forced inactivities.
Write $v_+=\max(v,0)$ and
$$
    A=\langle r(1+v_+)\rangle,\qquad
    P_2=\langle r v_+\mathbf1_{\rm binary}\rangle .
$$
The table gives $.48\le r$ on every active row and
$r(1+v_+)<.89$. Less than three quarters of the parts
are below $-.25$, since otherwise
$V\le .25\cdot.585-.75\cdot.25<-\epsilon$.
Hence $.11<A<.89$ for sufficiently large $B$.
Take $t=\lceil(A+l^{-1/2})k\rceil$, less than $.9k$ for
large $l,k$.

## 3. Observed entropy

Write $N(W)$ for the integer numerator in
$2^kT^kx=3^{J_k}x+N(W)$ and take the observation
$$
         f(N)=\big[[2^{-k}(N+3^{J_k}u)]_{3^{J_k}D}\big]_{2^t}
$$
of Hybrid §3, with least nonnegative residues.
The cross entropy of $W$ against $Q$ divided by $k$
tends to $\langle L_p(v)\rangle$ at fixed partition,
because its part totals were fixed. Thus
$$
           D(W\Vert Q)/k\le\langle L_p(v)\rangle-\rho+o_k(1).
$$
Using [Three §4](Three.md) instead of Runs (2), we obtain
$$
   k^{-1}H(f(N(W)))\ge
        A-P_2-b(\langle L_p(v)\rangle-\rho)-o(1) .              \tag{2}
$$

Here are the details of the reuse of Runs.

* Its §1 iteration charges $b D_i$ on available blocks
  and at most $D_i$ on skipped ones, so $b D(W\Vert Q)$
  suffices. The binary charge is still $\lambda P_i$
  conditional on availability, where $P_i$ is the block's
  maximum suffix excess. Thus its limiting expected charge
  divided by $k$ is $P_2$. The ternary lift remains
  negligible because on regular ternary parts $v>0$.
  The binary norm conditions are checked in check.py.
* Its §2 proof of bounded multiplicity within a full residue
  uses the same sign split. On a negative run of length
  $m'\le m_0$, the margin $1+(m'+1)v$ is at least $.019$
  by the table. This fixed positive constant suffices in
  place of $.09$, since the error is $O(m'l^{-2})+o_k(1)$
  in units of a block and $m_0\le25$.
* In §3 replace $.03k$ by $.042k$ for the real size bound on
  each difference, and require $t\ge.1 k$ in place of
  $.035k$. Thus the inactive coordinates are again nonzero.
  The greedy bases, including the extra primes of $D$, and
  all products of valuations are unchanged. The observation
  separates full residues when the active weight
  $\sum_{\rm active}(\ell_i+P_i)$ is at most $t-\xi k$
  for a fixed $\xi>0$, where $\ell_i$ is the block length.
* The independent parts give the same expectation and
  variance as in §4 there. Take $\xi=l^{-1/2}/2$ and
  apply that estimate at each fixed partition to pass
  to the stated limits. This proves (2).

For the upper bound use the future bias $p_f=.623$.
The next $t$ letters have at least
$(t-(V+\epsilon+o_k(1))k)/\gamma$ ones.
Since $p_f>1/2$, the cross entropy upper bound of
Hybrid (4) with this reference gives
$$
   k^{-1}H(f(N(W)))\le
                L_{p_f}(0)A+m_{p_f}(V+\epsilon)+o(1).           \tag{3}
$$
The quotient of the middle state by $3^{J_k}D$ still costs
only $O(\log k)$ bits as in Hybrid. This accounts for
arbitrarily translated intervals and progressions.

## 4. Separation by affine functions

Combining (2)–(3) gives
$$
 \rho\le \langle g(v)\rangle+m_{p_f}\epsilon/b+o(1),
 \quad
 g(v)=L_p(v)+\frac1b\left(m_{p_f}v
          -r\big[(1-L_{p_f}(0))(1+v_+)
                             -v_+\mathbf1_{\rm binary}\big]\right).
$$
On every regular row the function is affine in $v$.
The [rational checks](check.py) verify $g(v)<.929781$
at both endpoints of each row, including the skipped
row and using $.585$ for the upper endpoint of the
last affine extension. The irregular parts have bounded
contribution per part and vanishing proportion.
Since $m_{p_f}<.5$, the upper bound including the fixed
tolerance is strictly less than $.9298$ in the limit.
This contradiction proves (1).

Finally [Compression §5](../compression/Compression.md)
applies with the exponent $.9298$ and deadline $1.9k$.
The common-clock slack still holds since
$10^6\epsilon/2>1.9$. This proves §1. For occupancy the
distinct-state assertion includes a transient preceding a
cycle as there. Finite checks concern only channel inequalities,
constants and margins, not the Subspace Theorem or the limiting
entropy reductions.

[fs]: https://www.alphaxiv.org/abs/2612.mixed-additive-energies-collatz-exceptional-sets
