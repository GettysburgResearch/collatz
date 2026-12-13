# Following a prescribed parity profile all the way to a first hit

**PROPOSED written theorem, conditional on the research inputs of
[PRESSURE](../renewal/PRESSURE.md) and its refinement
[TWO_ENTROPIES](../renewal/TWO_ENTROPIES.md).** Prescribing
the odd count in a thin tube at **every** date gives a
simple integral rate. At the natural contraction time it
is attained even on an interval beginning at one, with
a prescribed first hit of one. This is an exponential
counting result for selected families, without an upper
bound on individual stopping times.

## 1. A tube and its rate

Use the positive shortcut map $T(x)=(3^b x+b)/2$,
$b=x\bmod2$, and let $q_j(x)$ be the odd count through
j steps. Set
$$
     \gamma=\log_2 3,\quad \kappa(p)=1-H_2(p),\quad
     G(p)=H_2(p)-\gamma p .
$$
For any measurable $p:[0,1]\to[0,1]$ define
$$
      Q(t)=\int_0^t p(u)\,du,\qquad R(t)=t-\gamma Q(t).
$$
Let $L/n\to\ell>0$. Stop at the first $s\in[0,1]$
with $R(s)=\ell$, taking $s=1$ if there is none.
Assume
$$
                0\le p(u)\le .506\quad
                    \text{almost everywhere on }[0,s].          \tag{1}
$$
After s any measurable profile is allowed.
Take **any** $h_n\to\infty$ with $h_n=o(n)$, and
require
$$
      |q_j(x)-nQ(j/n)|\le h_n\qquad(0\le j\le n).                \tag{2}
$$
For the largest count M in an interval of $2^L$
consecutive positive integers we claim
$$
           \boxed{\displaystyle
             \log_2 M=L-n\int_0^s\kappa(p(u))\,du+o(n).}          \tag{3}
$$
One can include the exact grade $q_n=\lfloor nQ(1)\rfloor$.
If $R(s)<\ell$ then $s=1$ and the exponent holds on
every translation, uniformly. At $R(s)=\ell$ a single
terminal at time $\lfloor sn\rfloor$ suffices for the
matching construction.

There is local rigidity on the paid part $[0,s]$.
For any fixed nonempty binary pattern w with d letters and
a ones, write $B_w(v)=v^a(1-v)^{d-a}$. Fix
$\epsilon>0$. For some $c>0$ at most
$$
       2^{L-n\int_0^s\kappa(p(u))\,du-cn}                        \tag{4}
$$
starts satisfying (2) in any such interval have a
subinterval $[r,t]\subseteq[0,s]$ on which the number
of occurrences differs from
$$
                        n\int_r^t B_w(p(u))\,du                  \tag{5}
$$
by more than $\epsilon n$, for all sufficiently large n.
Count overlapping copies entirely within the steps from
$\lfloor rn\rfloor$ to $\lfloor tn\rfloor$. In contrast,
the lower construction can prescribe a common parity word
on the whole remaining part. The regime of fixed
macroscopic grades, where optimizing the time of
contraction matters, is studied in [SEGMENTS](SEGMENTS.md).

## 2. Exact first hits

Suppose (1) on **all** of $[0,1]$. Put
$$
                k=\lfloor nQ(1)\rfloor,\qquad
                       L=\lceil n-\gamma k\rceil .
$$
On $1\le x\le 2^L$, require (2), $q_n=k$ and
$$
                     \min\{j\ge0:T^j x=1\}=n .
$$
Then the log count is
$$
                \boxed{\displaystyle n\int_0^1 G(p(u))\,du+o(n).} \tag{6}
$$
In fact the size restriction is automatic for a first
hit at this grade, by the nonnegative affine offset.
The integral rate holds also after removing any
of the other conditions besides (2) if the size
restriction is retained. In particular the local
rigidity in (4) holds for near-maximal families
with this exact first hit.

For constant p the count exponent per date in (6)
is $H_2(p)-\gamma p$. The uniform inverse supply in
[PR 230, SUPPLIED](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md)
already gives the basic lower mechanism, in a wider
slope range. We use the strict upper and local
rigidity for a matching bound on arbitrary tubes
of diverging sublinear width.

## 3. Upper bound by a fixed partition

Use strict records of score $\beta i-q_i$ at
$\beta=.54$ as in TWO_ENTROPIES. The first maximum
through any $m\le sn$ occurs at a date $j_m$ with
$$
              0\le m-j_m\le 2h_n/(\beta-.506).
$$
Indeed the profile demands score increase at least
$(\beta-.506)(m-j_m)-2h_n$ from that date to m.
Every segment between successive distinct dates of
this kind is strict. Explicitly each of its nonempty
suffixes has odd fraction strictly below $\beta$.

Take a fixed finite partition of $[0,s]$ and use
these records through the integer parts of n times
the partition dates. Their positions and grades can
be fixed with polynomial overhead. Each resulting
strict segment corresponds to a partition interval
E of length $|E|>0$, with step count $n|E|+o(n)$
and grade fraction tending to
$$
                     p_E=|E|^{-1}\int_E p .
$$
For a fixed terminal the log count of possible
starts on this segment is at most
$$
                    n|E|G(p_E)+o(n).                             \tag{7}
$$
For $p_E>0$ use TWO_ENTROPIES (1) and the strict
estimate PRESSURE (3), with its slightly wider
range through $.50616$. A terminal divisible by
three is impossible at positive grade. For $p_E=0$
the binary words with $o(n)$ ones number $2^{o(n)}$
and each word determines at most one start.

The whole prefix to the last record is strict.
As in [PHASE (5)](PHASE.md), at duration m and grade j
it maps x to $2^{\gamma j-m}x+O_\beta(1)$. Thus the
log count of last-record terminals in the translated
problem is at most $L-nR(s)+o(n)$, since $R(s)\le\ell$.
Apply (7) backwards and sum over the fixed data to get
$$
      \log_2 M\le L-nR(s)+n\sum_E |E|G(p_E)+o(n).                 \tag{8}
$$
Letting the partition mesh go to zero gives (3)
from above, by convergence of the step averages in
$L^1$ and continuity of G. The $L^1$ convergence
also holds on irregular meshes by approximating p
with continuous functions first. Formula (6) follows
from above since $R$ is strictly increasing here.

## 4. Rigidity

For clarity, the cost of forcing a macroscopic
pattern error can be made independent of the
partition used in (8). Take $0<\epsilon<1$ and a
small fixed $\eta>0$, say $\eta=\epsilon/20$.
On a segment of length m corresponding to E with
$p_E\ge\eta/(4d)$, restrict to words for which the
frequency of w differs from $B_w(p_E)$ by more
than $\eta$. Such a restriction saves at least
$c_0 m$ bits in (7) for large n, by PRESSURE (4)
in the range of TWO_ENTROPIES, with $c_0>0$ uniform
on this compact set of slopes. If $p_E<\eta/(4d)$
the restriction is impossible for large n. In fact
at most d times the grade many starting positions
can see a one and $1-(1-p_E)^d\le d p_E$.

Choose a sufficiently fine fixed partition.
The $L^1$ difference between $B_w(p)$ and the
step approximation $B_w(p_E)$ is less than $\eta$.
The two partial intervals at any tested endpoints
together have length less than $\eta$. Moving
partition dates to the strict records and ignoring
copies meeting the cuts affect only $o(n)$ starts
of copies. Hence an error exceeding $\epsilon n$
in (5) requires the restricted segments to have
combined length at least $\epsilon n/2$. One may
sum over their finitely many possible sets. Choose
the same partition so that the sum in (8) differs
from $\int_0^s G(p)$ by less than $c_0\epsilon/4$.
This proves (4).

## 5. Uniform supply, including slopes tending to zero

At any positive terminal prime to three we may
supply strict preimages themselves prime to three
of length m and grade j, with log count at least
$$
                mG(j/m)-o(m)\qquad(0\le j/m\le .5061) .         \tag{9}
$$
The error is uniform. On compact subintervals away
from zero this is the construction in PRESSURE §5,
with the slope range of TWO_ENTROPIES. At slopes
tending to zero one preimage suffices. In fact for
$j\le m/5$ take j successive legal inverse odd
gaps of lengths in $\{2,3,4,5\}$ and fill remaining
steps by inverse even steps. At each current unit
y two exponents e in that set have $2^e y=1\bmod3$.
At most one has $2^e y=1\bmod9$, so one can choose
$(2^e y-1)/3$ a positive unit. Each gap consists
of $e-1$ inverse even steps then one inverse odd
step, with total score $\beta e-1>0$. Thus all
nonempty inverse prefixes have positive score.
This proves (9) by subsequences.

## 6. Building paths in a thin tube

Take $m_0=\lfloor sn\rfloor$. Partition the first
$m_0$ dates into consecutive blocks of integer lengths
between $b_n$ and $2b_n$, where $b_n=\lfloor h_n/10\rfloor$.
Require grade $\lfloor nQ(j/n)\rfloor$ at each block
end j. The resulting block fractions differ from the
averages of p there by at most $1/b_n$, so (9)
applies. At every date inside a block the error in
(2) is at most $1+2b_n$. Supply blocks in reverse
order starting at a prescribed unit terminal.
They concatenate strictly, and the individual
$o(m)$ losses sum to $o(n)$ by uniformity. By
$L^1$ approximation as in §3, including the grade
rounding, the supplied log count is at least
$$
                        n\int_0^s G(p(u))\,du-o(n).              \tag{10}
$$

If $R(s)=\ell$, choose one terminal prime to three
whose future parities follow the increments of
$\lfloor nQ(j/n)\rfloor$ after $m_0$, by the parity
bijection and Chinese remainder theorem. All supplied
starts lie in an interval of length $2^{L+o(n)}$
by the strict affine bound. Cover as in PHASE §5
to obtain (3). If $R(s)<\ell$, we have $s=1$.
Interior terminals as in PHASE §2 permit a factor
$2^{L-nR(s)+o(n)}$ in the number of starts on
**each** translation. Forward determinism makes
all these contributions disjoint.

For (6) instead end the blocks at $n-2$, requiring
the final block to bring the grade to k. This increases
the final prescribed grade by at most two, harmless
for (9) and the tube. Use the terminal **four**.
Its next two steps go to two and then one, both
even departures. No earlier step could have hit
one since its orbit never visits four. Every supplied
start has
$$
                    x\le 4\cdot 2^{n-2-\gamma k}\le 2^L .
$$
Thus (10) gives (6) on the stated initial interval
without choosing a translation.
