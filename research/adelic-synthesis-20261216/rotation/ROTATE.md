# Joint rotation at every growing digit depth

**Proposed written theorem.** We use the scalar cancellation theorem
[Endpoint (2), PR 236][E] with its stated dependencies. This gives
cancellation for simultaneous folded tracks, even for a combination
whose typical size is much smaller than that of the tracks. Compare
[No atoms, PR 238][A], which treats individual small arcs, allows
unfolded heights as well, and has a different input chain.

Fix $d\ge1$, $a>0$. For $1\le j\le d$ and $0\le t<N$ take
angles $u_{j,t}\in[0,1)$ with
$$
 u_{j,t+1}=u_{j,t}+\gamma+\epsilon_{j,t}\pmod 1,\qquad
 \sum_{j,t}|\epsilon_{j,t}|\ll N/X,\qquad
 N\ge X^a,\quad \gamma=\log_2 3.
$$
Use $X\to\infty$, $M\to\infty$ real. Write
$Y_{j,t}=X2^{u_{j,t}}$, $F_t=\sum_j c_jY_{j,t}$ for any real
$c_j=O(1)$, possibly varying with X. Let $w$ be the indicator
of any product of circular intervals. Put $e(z)=\exp(2\pi iz)$.

Uniformly for every real $\theta$, put
$u'_{j,t}=\{u_{j,t}+\theta\}$,
$F'_t=X\sum_j c_j2^{u'_{j,t}}$. Then
$$
 \boxed{\quad
 N^{-1}\sum_t w(u_t)e(F_t/M)
   =N^{-1}\sum_t w(u'_t)e(F'_t/M)+o(1).
 \quad}                                                          \tag{1}
$$
The transformation on the right acts on the exact angles of
the sample. In particular we may integrate it over $0\le\theta<1$.
A consequence is the following vanishing criterion:
$$
 \forall R<\infty,\qquad
     N^{-1}\#\{t:w(u_t)=1,\ |F_t|\le RM\}\to0
 \quad\Longrightarrow\quad
             N^{-1}\sum_t w(u_t)e(F_t/M)\to0.                      \tag{2}
$$
For $d$ simultaneous positive odd trajectories take
$u_{j,t}=\{\log_2(x_{j,t}/X)\}$. The sole size condition apart from
length is $\sum_t 1/x_{j,t}\ll N/X$ for each j, with no upper cap
on any excursion. Arbitrary lags of one cycle are included. The
conclusions concern the **folded** heights. A mask using the
actual exponent $\lfloor\log_2(x_{j,t}/X)\rfloor$ is not justified.

## 1. Common rotation on a block

Set $b=\min(a,1)/3$ and split the dates into consecutive full blocks
of length $H=\lfloor X^b\rfloor$, ignoring the negligible remainder.
Write $q_t=X\sum_j|\epsilon_{j,t}|$ (zero on the last date).
Fix a large constant K. We may omit blocks where $\sum q_t>KH$,
losing $O(1/K)$ of the dates. On one retained block number dates
locally from zero and put
$$
 v_t=\{t\gamma\},\quad
 a_{j,t}=u_{j,0}+\sum_{s<t}\epsilon_{j,s},\quad
 V_{j,t}=X2^{a_{j,t}}.
$$
Thus $a_{j,t}=a_{j,0}+O(KH/X)$, and
$|V_{j,t+1}-V_{j,t}|\ll q_t$. For the given $\theta\in[0,1)$
we have
$$
 X2^{u'_{j,t}}
    =2^{\{v_t+\theta\}}2^{-\lfloor a_{j,t}+\{v_t+\theta\}\rfloor}V_{j,t}.
$$
When deciding the floors and the membership of $u'_t$ in the box,
replace $a_{j,t}$ by $a_{j,0}$, **keeping $V_{j,t}$ exact**.
The exceptional fraction is $o(1)$ uniformly in the parameters,
since $v_t$ has interval discrepancy $o(1)$ on blocks of length H
and the changes lie in boundedly many arcs of length $O(KH/X)$.
This works simultaneously for $\theta$ and zero.

Partition $[0,1)$ into a bounded number of intervals using the cuts
for the floors and the box. Each active interval J contributes
$$
        \mathbf1_J(\{v_t+\theta\})
              e\left(2^{\{v_t+\theta\}} D_t/M\right),\qquad
        D_t=\sum_j c_j2^{-f_j} V_{j,t},                           \tag{3}
$$
where $f_j$ are its constant floors. J and $D_t$ are the same
for every $\theta$, with $|D_t|\ll X$, $|D_{t+1}-D_t|\ll q_t$.
It remains to show that the mean of (3) is independent of $\theta$
up to an error tending to zero after K is chosen large.

## 2. Cutting a possibly small signed combination at its own size

We may assume $M\le X^2$ since otherwise the phases are uniformly
$1+o(1)$ and the claim follows from the interval discrepancy above.
Call a date bad if some interval containing it has mean q above K.
Bad dates occupy $O(N/K)$ indices. Indeed order witnessing intervals
by decreasing length, select a disjoint sublist greedily, and cover
the union by the threefold dilates of that sublist.

For a fixed D as in (3), subdivide its block into halves (rounding
to integer lengths) until each resulting interval I satisfies
$$
    n=|I|\le\sqrt{A_I},\qquad
    A_I=\max(M,\max_{t\in I}|D_t|).
$$
This subdivision is independent of $\theta$. Discard intervals
containing only bad dates, losing $O(N/K)$ dates overall for each
of boundedly many active intervals. On every other I,
$$
 \operatorname{osc}_I D\ll Kn=o(A_I),\qquad
             n\gg A_I^{b/2}.                                    \tag{4}
$$
The first bound uses one nonbad date and $A_I\ge M\to\infty$.
For the second, either I is a full block, when $A_I\ll X^2$
suffices, or its parent has length $\le2n+1$ and failed the
stopping test with a maximum at least $A_I$.

Consider any sequence of such intervals. Pass to a subsequence
where $A_I/M$ is bounded or tends to infinity. In the bounded case
$D_t/M$ varies by $o(1)$ on I, so interval discrepancy of the rotation
shows the average of (3) is
$$
                   \int_J e(2^zD_{\min I}/M)\,dz+o(1)
$$
uniformly in $\theta$. Here the integrands have bounded variation.

In the other case $D_t$ has constant sign on I and
$|D_t|/A_I=1+o(1)$. Write
$$
 w_t=\{v_t+\theta+\log_2(|D_t|/A_I)\}.
$$
This is rotation by $\gamma$ with mean absolute error $O(K/A_I)$
by (4) and the variation estimate. By interval discrepancy of the
original rotation, off $o(n)$ dates the mask can be replaced by
$\mathbf1_J(w_t)$ and the phase becomes exactly
$e(\pm(A_I/M)2^{w_t})$. In this assertion we delete dates where the
logarithmic perturbation crosses the cut of the representative.
Apply [Endpoint (2)][E] on I with scale $A_I/M\to\infty$.
The required length is available by (4), and the mean error times
this scale is $O(K/M)=o(1)$. The mean is therefore $o(1)$.

Both conclusions are uniform for fixed K by sequential contradiction.
Summing, then sending K to infinity, proves (1).

## 3. Why the vanishing test has no unspecified resonances

Integrate (1) over the common angle. For each t cut the integral
at the finitely many winding and box boundaries. On an active piece
the phase has the form $e(2^\theta D/M)$ with D constant there.
If its magnitude parameter $|2^\theta D|/M$ ever exceeds R, the
whole integral over that piece is $O(1/R)$ by one integration by
parts, since it varies by at most a factor two. More directly,
on every piece we may majorize the part with $|F'_t|\le RM$ by
its length and bound the remaining integral by $O(1/R)$.

To compare the rotated small set to the original one, take a smooth
compactly supported real function $\phi$ in $[0,1]$ in value, equal
to one on $[-R,R]$ and zero outside $[-2R,2R]$. Fourier inversion
and (1) applied at every fixed multiple of the coefficients show
$$
 N^{-1}\sum_t\int_0^1 w(u'_t)\phi(F'_t/M)\,d\theta
           = N^{-1}\sum_t w(u_t)\phi(F_t/M)+o(1).
$$
Dominated convergence uses the integrable Fourier transform.
This proves (2) on sending R to infinity.

For example, if the small-set hypothesis holds with $w=1$ for
every fixed nonzero integer vector $c$, the d folded heights
divided by M converge jointly modulo one to Haar, independently
of the angle vector in the sense of all box tests. This follows
by (2) for each Fourier character. Exact or approximate rational
relations can genuinely obstruct this conclusion.

[E]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/ENDPOINT.md
[A]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/tensors/NO_ATOMS.md
