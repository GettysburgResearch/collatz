# Large prime labels and multiplicative rank in one inverse cell

**PROPOSED written theorem.** Use the shortcut
$T(2v)=v,\ T(2v+1)=3v+2$ and counts $Q_i$ of odd departures
through i steps. Set $D_i=11i/20-Q_i$. For a positive
target y prime to three take
$$
 E=E_{t,j}(y)=
    \{x\ge1:T^tx=y,\ Q_t(x)=j,\ D_i(x)<D_t(x)\ (0\le i<t)\},
     \qquad R=2^t/3^j,\qquad |j-t/2|\le C\sqrt t.
$$
Let $t\to\infty$ with C fixed, allowing y to vary. These are
strict record inverse cells of [JETS](../renewal/JETS.md).
Each cell has $\asymp_C R/\sqrt t$ actual integer starts.

Take a power of two $N\asymp R$ as below. For uniform x in
**this single cell** the following hold.

* If $y=R^{o(1)}$ then the list of all prime factors of x
  above $N^\alpha$, with multiplicities, agrees in total
  variation up to
  $O_{C,\alpha,\epsilon}(\log(2y)/\log R+t^{-1/4+\epsilon})$
  with that of a uniform integer from $[1,N]$, for each
  $0<\alpha<1$. In particular its ranked log factors
  normalized by $\log R$ converge in law to
  Poisson–Dirichlet(1) in $\ell^1$.
* More generally suppose $y\le R^B$ for fixed B. For any
  $0<\alpha<\beta<1$ the expected number of distinct prime
  divisors in $[N^\alpha,N^\beta]$ is
  $\log(\beta/\alpha)+o(1)$. Except with probability $o(1)$
  no such prime divides x twice.
* Under the second hypothesis E has a subset of size
  $R^{1-o(1)}$ such that each member has a prime divisor
  of valuation one dividing no other member of that subset.
  Thus its prime valuation matrix after omission of 2 and 3
  has an integer left inverse. This single subset is
  independent modulo kth powers and the group generated
  by 2 and 3 simultaneously for **all** $k\ge2$.

The argument combines [SIEVE](SIEVE.md) and
[FACTORS](FACTORS.md) with JETS (2), [TAO §4](../harmonic/TAO.md)
and [INTERVAL (3)](../trace/INTERVAL.md), including their
dependencies. The conclusion applies in particular to a
fixed target in any hypothetical other positive cycle or
escaping trajectory prime to three. Having many independent
ancestors does not show such a target has to reach one.

## Proof

Every nonempty suffix in E has odd density below $11/20$.
Hence in $T^t x=x/R+b$ the offset is
$$
       0\le b\le C_0=\tfrac12\sum_{\ell\ge0}(3^{11/20}/2)^\ell
$$
by summing the odd-step offsets multiplied by the subsequent
suffix multipliers. Take
$$
 N=2^L,\qquad L=\lceil\log_2((C_0+2)R)\rceil,\qquad
 A=\max(1,\lfloor R(y-C_0)\rfloor).
$$
Then $[A,A+N)$ contains E and $x\ll R(y+1)$ throughout.
The count follows from JETS (2) at interval $\mathbb R$
and the uniform upper and positive lower bound on the
limiting row over units modulo three from TAO §4. The
central binomial mass is $\asymp_C t^{-1/2}$ by Stirling.

Use $J_*$ of SPARSE with this L. Since
$L=\mu t+O_C(\sqrt t)$ with $\mu=1-(\log_2 3)/2$,
we have $t-J_*\asymp\sqrt t\log t$. Drop the record
checks through $J_*$, keeping $Q_t=j$, $T^t x=y$ and
all checks at $J_*<i<t$. This larger event is a test
of $(Q_{J_*},T^{J_*}x)$. Its symmetric difference with
E has negligible uniform probability on the interval,
meaning $O_a(t^{-a})$ for every fixed a. Indeed an omitted
failure implies for some $i\le J_*$
$$
    i/2-Q_i(x)\ \ge\ (t-i)/20-(j-t/2)
                         \gg_C \sqrt t\log t.
$$
By INTERVAL (3) each such grade has binomial law up to
negligible total variation. To take the grade marginal
there, sum the periodic weights over each interval, using
the negligible cost of the incomplete period and of the
discarded grades. Apply the binomial tail and a union
bound. Since E has probability $\asymp_C t^{-1/2}$, the
two conditional laws still differ negligibly in total
variation and the larger event qualifies for SPARSE.

The first assertion now follows by FACTORS with $Y=x$ and
$\eta=O(\log(2y)/\log R)$. In the second assertion the
number of primes in the stated range dividing any x in
the interval is $O_{B,\alpha}(1)$. Use SIEVE on these
primes with the condition $p\mid x$, then Mertens. For
repeated primes the trivial interval bound on their
conditional probability suffices, namely
$$
       O_C(\sqrt t)\sum_{N^\alpha\le p\le N^\beta}
                    (p^{-2}+1/N)=o(1).
$$

Consequently $\gg_{B,C,\alpha,\beta}R/\sqrt t$ starts in E
have at least one such prime to exponent one. Select one
of these primes for each such start. Select greedily a
subset of the starts in which no two share **any** prime
in the stated range. At each selection one removes at most
$O_{B,\alpha}(N^{1-\alpha})$ candidates, by counting multiples
of the boundedly many such factors of that start on the
whole interval. This gives $\gg_{B,C,\alpha,\beta}R^\alpha/\sqrt t$
selected starts. Taking $\alpha$ arbitrarily close to one
with $\alpha<\beta<1$ proves the size claim for a largest
such independent subset without prescribing a fixed range
of prime labels. Its corresponding rows of the valuation
matrix form the identity, proving the final assertion.
