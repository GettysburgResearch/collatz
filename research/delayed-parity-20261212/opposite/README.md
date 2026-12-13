# Two Collatz starts with a prescribed sum

**PROPOSED written theorem.** Give each ordered pair of
positive integers with sum N equal probability. Apply the
shortcut map $T(2v)=v,\ T(2v+1)=3v+2$ separately to each
entry. We ask how their two stopping times combine. No
assumption of Collatz convergence is made.

For the first visit to one write $C_i=(t_i,q_i)$ for the
shortcut time and number of odd departures up to arrival
on arm i. The ordinary time counting $3x+1$ and the next
halving separately is $t_i+q_i$. Condition on **both** arms
arriving. The probability of this event tends to $d_1^2>0$
where $d_1$ is the ordinary density reaching one.

## 1. A sharp test for sums and differences

Set $L=\log_2 N$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$.
Take any sublattice $\Lambda\subset\mathbb Z^2$ of finite
index, allowed to change with N. Let
$$
          l=\min_{(r,s)\in\Lambda^*\setminus\{0\}}
               \sqrt{L(r+s/\gamma)^2+s^2/\gamma^2}.
$$
The star indicates integer pairings with the lattice. The
following are equivalent as $N\to\infty$ along any sequence.

* $l\to\infty$.
* $(C_1,C_2)$ modulo $\Lambda$ on each coordinate approaches
  the product of the uniform laws in total variation.
* $C_1+C_2\bmod\Lambda$ approaches uniform in total variation.
* $C_1-C_2\bmod\Lambda$ approaches uniform in total variation.

In particular, for the **sum or difference of the two
ordinary times** modulo m the exact test is
$$
    m=o(\sqrt L),\qquad
        \frac{\sqrt L}{m}\|km\log_6 3\|\longrightarrow\infty
                       \quad\text{for each fixed integer } k\ge1. \tag{1}
$$
Here $\|\cdot\|$ denotes distance to the nearest integer.
It follows by the dual calculation in [TARGET §5](../trace/TARGET.md).
Every fixed modulus works. With m a growing convergent
denominator of $\log_6 3$ and $N=2^{m^4}$, even the
**sum alone** stays a positive distance from uniform since
$m\|m\log_6 3\|\le1$ on every subsequence. The corresponding
constants for shortcut time and odd count in (1) are $1/\gamma$
and $\gamma$ respectively.

**What was already available.** [CURVES](../slopes/CURVES.md)
already includes qualitative independence of fixed component
marks at $x,N-x$, extending
[PR 230, INDEPENDENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
[AFFINE](../meetings/AFFINE.md) treats fixed clock quotients
and several inputs. The new assertions here include varying
quotients with a converse, quantitative bounds for moving
labels, and a comparison retaining **all four integer clocks**
before taking any quotient. The four clocks need not behave
like independent clocks. Section 4 identifies how the
constraint on the sum enters the limit.

**Connection to the new paper.** In [Jared Duker Lichtman's
proof over finite polynomial rings, §§1–2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf),
two representations of a common difference supply
complementary bounds. Here there is a similar separation
of tasks. For a short segment of the trajectory, count
covariance on a common binary tape and use a second reading
of each arm to get a conditional estimate. For the full
trajectory, use two walks and count points of a translated
lattice in a bounded number of dimensions. The integer
problem has no extension-field Frobenius trace in this
proof. We use no prime-counting conclusion of that paper.

## 2. A quantitative bound before conditioning

Take arbitrary real $A,B$ with $L=\min(\log_2 A,\log_2 B)$
and $|\log_2(A/B)|\le L^{3/5}$. Use
$$
         x_1=\lfloor A V\rfloor,\qquad
         x_2=\lfloor B(1-V)\rfloor
$$
for one uniform $V\in[0,1]$. Allow arbitrary deterministic
marks $F_i$ on positive integers satisfying $F_i(x)=F_i(Tx)$
above Y. Their values can range over any countable set. Use
a special value on zero. Each has a limiting ordinary
distribution $d_i$ with the mark held fixed. For some
absolute $c>0$, uniformly for all these choices and
sufficiently large M with $1\le Y\le 2^{M/3},\ M\le L/2$,
$$
       d_{\rm TV}({\cal L}(F_1(x_1),F_2(x_2)),d_1\otimes d_2)
                     \ll M^{-c}+2^M/l_0,                          \tag{2}
$$
where $l_0$ is the value of l for $\Lambda=\mathbb Z^2$.
Here $d_i$ denotes a mark law, distinct from the scalar
hitting density of §1. Finite Diophantine type as in
[WEYL (2)](../trace/WEYL.md) gives $l_0\gg L^{c'}$ with
$c'>0$. Taking $M$ a sufficiently small multiple of
$\log_2 L$ gives a power saving in $\log L$ for a cutoff
Y growing as a small positive power of L. The result
includes the pair of **entire** component labels.

More generally use any $\Lambda$ from §1 and additionally
record each arm's two clocks modulo $\Lambda$ at its first
entry at or below Y. An arm never entering has a separate
symbol in place of the clock. Require the invariant mark
to include its entry state or that symbol. In (2) replace
$l_0$ by l, and on the comparison side supply fresh
independent uniform cosets on entering arms. This bound
holds with no change for clocks at the first visit to
chosen fixed targets at or below Y. One computes any further
clock additions from the entry states, discarding a clock
on a miss. Different cutoffs on the two arms up to Y
work by the same argument.

To see this, apply [TRANSFER (2)](TRANSFER.md) to the
desired labels with the two accumulated times and counts
added to any subsequent clock readings. The resulting
experiment uses two independent fair walks until their log
widths first reach M, followed by the **ordinary** trajectories
on the common real parameter. Apply [RENEWAL (2)](RENEWAL.md)
to $\Lambda\oplus\Lambda$. Its reciprocal mesh parameter is
$O(1/l)$ since $L_i-M\asymp L$. The residual inputs in
that note are sufficient to recover the entire later
experiment given the cosets. The uniform cosets stay
independent under the required additions. Given V, the
residual inputs now use independent continuous overshoots.
Their invariant marks have the required laws up to
$O(M^{-c})$ by RENEWAL (4), except within $2^{-M/8}$ of
the endpoints. Absorb the $O(L^{-1/4})$ term by reducing c.
This proves (2) in both versions.

For the integer sum N take $A=B=N+1$. The floors sum to N
almost surely and dropping zero costs $O(1/N)$. Replacing
$\log_2(N+1)$ by $\log_2 N$ changes lengths by a factor
tending to one. The probability of joint arrival tends
to the product by the unclocked result. For positivity
use [TAO (2)](../harmonic/TAO.md) at 5, followed by its
path to one. Thus $l\to\infty$ suffices in §1 by taking
$M\to\infty$ slowly, for instance $M=\tfrac12\log_2 l$.
This also proves sufficiency for either linear combination.

## 3. The two corrections

For a positive start x reaching one let
$$
                 D(x)=x3^{q(x)}2^{-t(x)}.
$$
By [TARGET §§1–2](../trace/TARGET.md) including its stated
inputs, the conditional limiting law $\omega$ of D on
arrivals is singular with respect to Lebesgue measure,
supported on $[c_*,1]$ for an absolute $c_*>0$. We use
this result with its dependence on Tao's Proposition 7.3,
the simple-path product bound and the interval idea from
[Weaver, Paper 175](https://rstation.ai/problems/collatz/papers/175).
For the uniformly split N, conditional on joint arrival,
we have
$$
 \left(\frac{t_i-L/\mu}{\sqrt L},D(x_i),\frac{x_i}{N}\right)_{i=1,2}
 \quad\Longrightarrow\quad
             (G_i,D_i,V_i)_{i=1,2},                               \tag{3}
$$
where the $G_i$ are independent centered normals of variance
$\sigma^2=\gamma^2/(4\mu^3)$, the $D_i$ are iid of law
$\omega$, $V_1=V$, $V_2=1-V$, and the three groups are
independent.

Here are details on retaining V. In TRANSFER §1 the original
$V$ is replaced by $U+Z$ and then U. One may retain any bounded
Lipschitz test of V throughout, at additional cost $O(w)$
times its Lipschitz constant per stage, since (4) there uses U
and the error estimates are in expected probability. In the
independent model use $U+Z$ again before restoring uniformity.
Thus the additional error summed through TRANSFER §2 is
exponentially small in M for fixed tests. This is weak testing,
not the assertion of a total variation comparison retaining
the full real variable at the outset.

Take the **exact clocks** on first arrival at one, including
the miss symbol, in TRANSFER (2). Use $A=B=N+1$ and fixed
large M. In the comparison let $(t',q')$ denote the
clock pair from the residual input $b=\lfloor 2^{M-z}V_i\rfloor$
on one arm. If it hits, on this arm the complete recorded
pair is $(\tau+t',S_\tau+q')$ with $S_\tau$ the fair odd
count. Consequently the D reconstructed from these clocks
and $x_i/N$ is
$$
    (x_i/(N+1))\,2^{M-z}\,3^{q'}2^{-t'}
                        =D(b)\,\frac{(x_i/(N+1))\,2^{M-z}}{b}.
$$
In using this identity take $x_i/(N+1)=V_i+O(1/N)$.
More explicitly, on $V_i\ge\epsilon$ use the clipped function
$\min(1,V_i (N+1)3^{q_i}2^{-t_i})$ to test D. It is uniformly
Lipschitz in V there regardless of the clocks. The cost of
endpoints goes to zero with $\epsilon$. In the comparison
the displayed ratio is $1+O_\epsilon(2^{-M})$ for large N.
For fixed M the remaining clocks on all hits are bounded by
a finite constant depending on M, since there are finitely
many possible residual inputs. Hence the standardized times
differ from the standardized crossing times by $o(1)$
as N grows.

Apply RENEWAL (2) with the trivial quotient, first sending N
to infinity with M fixed and testing the standardized times
on fixed intervals. This leaves independent Gaussians and
the independent continuous overshoots at the common V, up
to the $O(M^{-c})$ transfer error for fixed tests. Given
$V_i\ge\epsilon$, the limiting mass and law of $D(b)$ on
hits approach $d_1\omega$ as M tends to infinity, uniformly
by partial summation of TARGET (2) against the bounded
variation density in RENEWAL §3. The same holds on the
other arm. Send M to infinity, remove the endpoints and
divide by $d_1^2$. This proves (3).

## 4. Why the shared input does not remove the obstruction

Suppose l stays bounded on a subsequence. Choose nonzero
dual vectors with
$$
           (u_L,v_L)=(\sqrt L(r+s/\gamma),-s/\gamma)
                                 \longrightarrow (u,v)
$$
after further extraction. Every fixed positive integer
multiple is eventually a nontrivial character on the quotient.
Otherwise the multiplied r and s would both be integers,
bounded and with their combination tending to zero. This is
impossible by irrationality as in TARGET §4.

Write $e(w)=\exp(2\pi i w)$ and choose sign $\delta=\pm1$.
Test $C_1+\delta C_2$ by the m-th multiple. Since
$t_i-\gamma q_i-L=\log_2(x_i/N)-\log_2 D(x_i)$ on arrivals,
the absolute limiting expectation by (3) is
$$
 e^{-4\pi^2\sigma^2m^2u^2}
 \left|\int e(-mv\log_2 z)\,d\omega(z)\right|^2
 \left|\int_0^1 e(mv(\log_2 x+\delta\log_2(1-x)))\,dx\right|.
$$
The last factor is the modulus of
$\mathrm B(1+ia,1+i\delta a)$ with $a=2\pi mv/\log 2$,
where the denominator uses the natural logarithm. It is
nonzero by the gamma quotient in the right half-plane.
If $v=0$ the middle factor is one. Otherwise the image of
$\omega$ under $-v\log_2 z$ modulo one is singular and
cannot have all its nonconstant Fourier coefficients zero.
Thus **some fixed m** gives a positive limiting modulus.
This contradicts uniformity for either sign and proves
necessity. The proof needs no assumption that the transform
of the correction is zero-free. It uses the **same target**
on both arms for the square of one modulus.

The sum law and the clock criterion give no lower bound
approaching one for the probability that an individual start
arrives. An additional component of positive density is
consistent with this entire comparison.

The [finite check](check_opposite.py) tests counted lifts,
removal of the binary lag on signed lines, strict and weak
boundaries for the reversed walk, and both sum and difference
identities on ordinary split inputs. It gives no check of the
asymptotic error or resolution of an infinite trajectory.
