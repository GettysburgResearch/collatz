# The parity profile of the two first-visit tails

**Explore · PROPOSED.** This uses [Moderate](Moderate.md),
including its hypotheses on the slow side. It describes a
conditional empirical law along actual trajectories. The one
probability space in the conclusions is uniform sampling among
launches satisfying the given tail test.

## 1. Statements

Retain $c_0,L,D,G,a(c)$ from Moderate and set
$$
                 p(c)=1/a(c)=\frac{L-1/c}{D}.
$$
Take any fixed length $h$, any $f:\{0,1\}^h\to[-1,1]$ and let
$\overline f_p$ be its expectation on $h$ independent bits of
odd probability $p$. For a finite string $v$ define
$$
 Z(v)=\sum_{i=1}^{|v|-h+1}
                   (f(v_i,\ldots,v_{i+h-1})-\overline f_{p(c)}).
$$
An empty sum is zero. A string on the trajectory records parity
**before** each shortcut.

Use the following samples from $[X,2X)$, optionally within any
one fixed residue class, writing $B=\log(2X)$. All fixed targets
are positive odd units.

* In the **fast** samples use $1/L<c<c_0$ and the minus test
  of Moderate §1 at fixed target $y$, or that of §6 for a floor
  $X^\alpha$ with fixed $0<\alpha<1$. Observe the parity string
  through first visit or first passage, respectively. For every
  $\delta>0$ there is $\eta>0$ such that
  $$
       \Pr\left(\max_{\text{prefix }v}|Z(v)|>\delta B\right)
                                      \le X^{-\eta}              \tag{1}
  $$
  for all sufficiently large $X$.
* In the **slow** samples use $c=c_0+t$ for sufficiently small
  fixed $t>0$. At fixed target require the finite logarithmic
  bound in Moderate §1 and use its plus test on finite visits,
  observing through first visit. For the floor use the plus
  test in Moderate §6 with $M_1t^2\le\alpha\le1/2$ and observe
  through the integer part of the deadline. No hypothesis is
  needed in the floor case. Then (1) holds with
  $$
                    \delta=C_h t^{3/2}\sqrt{\log(1/t)} .         \tag{2}
  $$
  The constant may additionally depend on the fixed-target
  time bound. In the floor case it can be chosen independently
  of $\alpha$. The exponent $\eta$ can depend on $t$.

For example take $f$ to be a single bit. Apart from the same
power-saving exceptions, at all observed times $r$,
$$
           \log T^r x=\log x-r/c+O(\delta B+\log B).            \tag{3}
$$
Indeed the correction to the logarithmic multiplier identity
through the first visit is $O(\log B)$ by distinctness as in
Moderate (2). With a moving floor and observation up to the
deadline on a slow path the total correction is
$O(B/X^\alpha)$. The same statements about $Z$ for subintervals
follow by subtracting prefix sums, with twice the error and
$O(h)$ for the cut. Applying the tests to all length-$h$ words
also describes the empirical residue frequencies modulo $2^h$
by the parity bijection.

In the fast samples the clock divided by $\log X$ concentrates
at $c$, or $(1-\alpha)c$ for the floor. Deviations by any fixed
positive amount have power-saving probability, by strict
increase of $E(c)$ in Moderate §2 and the matching exponents.
For a larger deviation one may bound by a smaller one inside
that same range. In the fixed-target slow sample the probability
of a clock above $(c+C_y' t^2\log(1/t))\log X$ is likewise
power-saving for suitable $C_y'$. Indeed the derivative of
$E(c_0+t)$ is $-G^3t/(2D^2)+O(t^2)$ from its analytic formula.
Thus the leading decrease to this larger coefficient exceeds
the error term of Moderate (1) for large enough $C_y'$. An
$O(1)$ change in a deadline can be absorbed by halving the
increase before applying that estimate.

## 2. A statistic on a string of gaps

Read a segment in reverse. Each full inverse gap $g$ supplies
the parity string $0^{g-1}1$. The remaining doublings supply
zeros. Use the reversed test function when needed, which has
the same expectation. The only cost of adding scores across
a cut is at most $2(h-1)$.

Take $j$ independent gaps with geometric parameter $p(c)$.
For their concatenation $V$ and every sufficiently small real
$\lambda$ we have
$$
        \mathbb E e^{\lambda Z(V)}
                     \le \exp(C_h\lambda^2 j+C_h|\lambda|).       \tag{4}
$$
Constants may depend on a fixed fast $c$, and are uniform for
slow $c$ near $c_0$. To prove it append infinitely many further
gaps and, for each gap $i\le j$, sum centered tests starting
at its positions, allowing the final tests to cross the end
of $V$. This changes the sum by at most $2(h-1)$. Each gap's
sum is bounded by $2g_i$ in absolute value. Its mean is zero,
since the event that a position is still in the gap conditions
only preceding bits, leaving an independent Bernoulli sequence
there. The gap sum depends only on gaps $i,\ldots,i+h-1$.
Separate the $h$ index classes modulo $h$. Within each the
sums are independent, centered, with a uniform exponential tail,
so their exponential moments at $h\lambda$ are bounded by
$\exp(C_h\lambda^2)$ per summand. Hölder gives (4).

## 3. A weighted segment bound

Use a segment of length $k$ as in Moderate §3 with
$A_k=\max A_i$, total $q$ odds, and the restriction $R\le R_0$
there. Set $s=\log_2(a(c)/(a(c)-1))$, so its gap tilt has
parameter $p(c)$. Thus $s<1$ in the fast case and $s>1$ in
the slow case. A score $Z_*$ may be that on the first $d$
full gaps read in reverse, for any fixed $0\le d\le q$.
We also allow instead the length of one specified gap or the
number of leftover doublings. For each endpoint and fixed
$k,q$ the sum over possible launches satisfies
$$
 \begin{aligned}
 \sum \exp(\lambda Z_*)&\le
 \exp\big(s A_k-q\psi(s)+C_h\lambda^2 k+C_h|\lambda|
      +\epsilon_m k+o_m(k)+\mathcal L\big),\\
 \mathcal L&=
  \begin{cases}
       0&\text{fast, no restriction on }R,\\
       (\psi(s)+C_h|\lambda|)R_0&\text{slow}.
  \end{cases}                                                    \tag{5}
 \end{aligned}
$$
Use either sign for the score test. The range of sufficiently
small $|\lambda|$ can depend on the fixed fast $c$, and can be
uniform on the slow side near $c_0$. The small errors have the
same order of limits as in Moderate §3.

To verify (5) split at the last minima there with cutoff $m$.
For a completed block of $j$ gaps use the geometric product
weight multiplied by
$$
          \exp\{\lambda Z_{\rm block}-C_h\lambda^2 j-C_h|\lambda|\}.
$$
Take $Z_{\rm block}$ on just the marked initial portion in
this block, or zero if unmarked. When testing one gap length
take that length in its block alone. These are
subprobabilities by (4) and the geometric exponential moment.
They have uniform exponential tails for totals above $Kj$
for sufficiently large fixed $K$, since
$|Z_{\rm block}|\le2U$ at total $U$.
As in Moderate, truncate these weights at $3^{-j}$. The proof
of Cone applies uniformly over lists of these blocks even
with varying marks. In the supremum defining the pressure
in Cone §3 permit any of these choices independently at
each block. Sublists remain allowed. The only single-block
estimates in that proof are the uniform exponential tail,
the cap, and the final segment restriction used in the
numerator count, all unchanged.

The log of the untruncated normalized block weight is at most
$$
       j(\psi(s)+2\gamma|\lambda|)
                   -(s-2|\lambda|/L)(UL-jD).
$$
For fast $c$ choose $|\lambda|$ so small that the first
coefficient is negative and the second positive. No truncation
is needed. For slow $c$ near $c_0$ the bound can only be
positive if $U<\widehat a j$ in Moderate §3, by choosing
$|\lambda|$ and the neighborhood sufficiently small.
This gives the loss $\mathcal L$ in (5).

The remaining tail of fewer than $m$ gaps costs at most a
constant depending on $m$ by the geometric exponential moment,
even with the test. A test of the leftover doublings $e$ is
absorbed by $sLe$ in converting the normalized weight (3)
of Moderate to the count. The normalization terms $C_h|\lambda|$
and test cuts cost $O_h(|\lambda|(k/m+1))$ in the exponent.
The last-minimum lists cost $\exp(\epsilon_m k+o_m(k))$ with
$\epsilon_m\to0$. Enlarging the constants gives (5).


## 4. Combining segments

We may work with reversed prefixes. Indeed a forward prefix
is a reversed suffix with the reversed test, and the score
on a suffix differs from the full score minus the omitted prefix
score by at most $2(h-1)$.

First consider a fast moving-floor sample. The entire path
through first passage is one segment by Moderate §6. At fixed
target take the cut maximizing $A_i$ through first visit.
The state at this cut is at most $y$, leaving only $O_y(1)$
steps. In either case apply (5) and the counts of times and
endpoints from Moderate §2 or §6. The unweighted exponent is
bounded by the matching lower exponent $P$ there. With a
marked prefix of full reverse gaps or a single gap length,
the upper bound on the weighted sum becomes
$$
          \exp\big((P+C_h\lambda^2+\epsilon'_m)B+o_m(B)\big),
                                \qquad \epsilon'_m\to0 .         \tag{6}
$$
Polynomially many choices of the marked position are harmless.
A reversed prefix ends inside a gap, at a gap boundary or
inside the final zeros. Passing to the preceding boundary
changes $Z$ by at most twice the intervening length plus $2h$.
Consequently (1) follows by testing both signs at boundaries
and testing individual gap lengths and the final zeros against
a fixed fraction of $\delta B$. For each test choose positive
$|\lambda|$ small enough to win against $C_h\lambda^2$, and
then take $m$ large. The lower count in the sample is
$\exp((P-o(1))B)$ or larger.

Now consider the slow samples. Discard the launches in
Moderate (5), a power-saving fraction by the choice of $M$.
On the rest split into at most $J=O(\log(1/t))$ segments.
The unprocessed end of the path has length $O_y(t^2 B)+O_m(1)$,
or $O(t^2B)+O_m(1)$ at the floor. A reversed prefix marks
whole segments and at most one partial segment. Apply (5)
to their full-gap portions, including the marked partial list,
and use $\lambda=0$ elsewhere. **Each segment** has a string of
leftover zeros. To handle these we use (5) also with the zeros
included in a marked whole segment. This adds $\lambda Z(0^e)$
to its exponent and an error bounded by $2h|\lambda|$. Since
$|Z(0^e)|\le 2e$, the factor is paid for by $sLe$ exactly as
in §3. For the one partial segment the same boundary and
individual-length tests as on the fast side suffice.

Cut errors are $O_h(J)$ and all choices cost only a polynomial
at fixed $t$. The sum of segment lengths is $O(B)$. Thus,
using the same $A_k,q$ accounting as in Moderate §§5–6,
the analogue of (6) has exponent coefficient at most
$$
  P+C_h'\left(t^3\log(1/t)+|\lambda|t^2\log(1/t)+\lambda^2\right)
                                                 +\epsilon'_m .
$$
Here $P$ denotes the **lower** exponent in Moderate (1) or
(8). The middle term pays the additional loss in (5) across
$J$ segments, and constants may depend on the fixed-target
hypothesis. Once again $m\to\infty$ at fixed $t,\lambda$ after
the octave limit. Set $|\lambda|=t^{3/2}\sqrt{\log(1/t)}$.
The omitted end contributes $o(\delta B)$ as $t\downarrow0$
after $X\to\infty$. The exponential Markov bound at a fixed
fraction of $\delta B$ now saves a power by taking the constant
in (2) large enough. This proves (1) also on the slow side.


## 5. A one-sided bias bound without a time hypothesis

Here take target one and **include failures**. Fix $c>c_0$,
put $K=\lfloor\log_2 X\rfloor$, and sample uniformly from
$$
       \mathcal A_X(c)=\{X\le x<2X:\ \tau_1(x)>c\log x\}.
$$
Let $q_i(x)$ count odd departures in the first $i$ shortcuts.
For every $\rho>0$ there is $\eta>0$ such that
$$
 \Pr_{\mathcal A_X(c)}
   \left(\exists\, i\le K:\ q_i(x)<i/2-\rho B\right)
                                        \le X^{-\eta}.           \tag{7}
$$
This applies whenever the sample is nonempty, with a threshold
depending on $c,\rho$. In particular no lower density of the
sample is assumed. The comparison is with **its actual size**.

Given a launch in the exceptional set, choose $k\le K$
maximizing $A_i=iL-q_iD$ through $K$. Then
$$
                  A_k\ge kG/2+\rho D B
$$
need not follow just from the maximum at a *different* time.
Instead use the witnessing $i$ in (7) and maximize **through
$i$**, so $k\le i$ and $A_k\ge A_i>iG/2+\rho D B$.
Continue from $T^k x$ by halvings up to the next odd integer
$z$, allowing zero extra steps. Write $j$ for the extended cut.
It is still at the maximum through its own length and
$$
   A_j>jG/2+\rho D B,\qquad
   \log(X/z)=A_j+O(\log B),\qquad j\le 2 B/L+O(\log B).
$$
Indeed $A_k\le KL\le\log X$ and
$xe^{-A_k}\le T^k x\le xe^{-A_k}+k/2$ by maximality,
so the logarithmic comparison holds at $k$, then remains
unchanged by additional halvings. The stated length bound
follows already from $T^k x\le 2X+K$. Since $c_0>2/L$,
the cut precedes the deadline by a linear margin.
At least one odd shortcut must occur by the cut. Otherwise
$z$ may be a nonunit. We treat this case separately below.

For a fixed $j,q_j,z$ with $q_j>0$, the number of exceptional
launches giving that triple is at most $\exp(A_j-dB)$ for
some $d=d(\rho)>0$ and all sufficiently large $X$. Indeed
take $s<1$ close enough to one in the fast unmarked estimate
of §3. Its exponent less $A_j$ is
$$
 -(1-s)(A_j-Gq_j)+O((1-s)^2B)+\epsilon_m j+o_m(j).
$$
Here $A_j-Gq_j=L(j-2q_j)>2L\rho B$. Choose $s$ first and
$m$ large. This proves the bound. The same count holds at
$q_j=0$ since even a single launch per triple is covered.
For $q_j>0$, $z$ is a unit because a forward odd step
produces a unit and halvings preserve it. Also $z\ne1$.

From that $z$ apply [Coefficient §2](Coefficient.md) at mean
gap two and relative scale $Y=X/z$. For each small fixed
$\epsilon>0$ there are at least $Y^{1-\epsilon}$ launches
$w\in[X,2X)$ reaching $z$ after at least
$(c_0-\epsilon)\log Y$ shortcuts. The construction gives
first visits at times $O(B)$ by (2) of Moderate and the
bounded odd count. Since
$\log Y\ge jG/2+\rho D B-O(\log B)$ and $\log Y\le B$,
these visits take at least $j+\rho' B$ steps for suitable
$\rho'>0$ when $\epsilon$ is small enough. The trajectory
from $w$ has not reached one before $z$, since odd $z>1$
is outside the forward orbit of one. Hence $w\in\mathcal A_X(c)$
by following the old suffix, even if that suffix never visits
one. The difference between $c\log x$ and $c\log w$ is bounded.

For $q_j=0$, the old launch is divisible by $2^j$ with
$j>2\rho B$. If the new odd $z$ is a unit the same comparison
works. For a nonunit $z$ replace it by the first odd return
$z'=S z$ and update $j$ and $A_j$ by the additional shortcuts
and their excess. This is one extra odd step together with
halvings. Its excess is at least $L-D$ and, for $r$ added
steps, differs from $rL$ by $-D$. Thus the odd deficit still
exceeds $\rho B-O(1)$ and $\log(X/z')=A_{j+r}+O(\log B)$
by the one-step correction identity. The updated length is
at most $2B/L+O(1)$, since $2^j z=x$ and the next return
takes at most $\log_2(3z+1)$ steps. At fixed updated length
and $z'$, there are at most $O(B)$ choices of the original
launch by prescribing the unique odd position. This replaces
the inverse bound in this case by a stronger polynomial one.
The updated $z'$ is a unit distinct from one.

Sum these comparisons over triples. A new launch $w$ is
counted only polynomially many times because its new target
is visited within $O(B)$ steps and both cut indices and odd
counts have only $O(B)$ choices. At each triple the ratio
of old count to new count is exponentially small in $B$ by
taking $\epsilon<d/2$ and small compared to $\rho$. This
proves (7).
