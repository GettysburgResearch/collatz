# A prime-square test at the critical date

**PROPOSED written reduction.** The main test uses two input estimates.
They are the [local progression comparison (1), PR 225][prog] and
the [central first-arrival lower bound (1)–(2), PR 230][arrive] with
no prefix or congruence restriction. No conjectural height estimate
is needed for this reduction. We also give an extension allowing
earlier prime-square observations, with [its additional inputs](TRAJECTORIES.md).

Use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$, let $Q_j(x)$ count odd departures
in the first $j$ steps and put
$$
           \nu=\log2-\tfrac12\log3,\qquad
           n_N=\left\lfloor\frac{\log N}{\nu}\right\rfloor.
$$
Let $X$ be uniform on the integers of $[N,4N)$, with $N\to\infty$.
The statistic tests one fixed prime square at one date,
$$
         p_N=\Pr\{9\mid T^{n_N}X+1\}.
$$
Then
$$
 \boxed{\quad
  \text{every positive orbit visits one}
        \quad\Longleftrightarrow\quad
               \liminf_{N\to\infty}p_N\le\frac{11}{63}.
             \quad}                                                \tag{1}
$$
Under convergence we actually have $p_N\to11/63$. If $y$ is
the least positive integer missing one, the lower limit is at
least $11/63+c/y$, with an absolute $c>0$. This includes a
nontrivial cycle or an escape.

More generally take any fixed real $\lambda$ and any sequence
of integer dates
$$
                n=\frac{\log N}{\nu}
                         +(\lambda+o(1))\sqrt{\log N}.            \tag{2}
$$
The same test at these dates works on replacing $11/63$ by
$$
                 \frac{22}{63}\,
                   \Phi\!\left(-\frac{2\nu^{3/2}\lambda}
                                           {\log3}\right),        \tag{3}
$$
where $\Phi$ is the standard normal distribution function. The
strict gap in the failure case is at least $c_\lambda/y$.
A bound in the direction $\liminf\le$ in (1) or its variant
is **OPEN**.

The earlier [harmonic one-date test][one] uses a different
population, a dyadic parity statistic and a signed seed. Here
one contribution comes from the part of the population with many
possible integers still present at the critical date. First arrivals
from above provide a disjoint second contribution if a failure exists.

## 1. The contribution before compression

Write
$$
       W_j(x)=\log(3N)-j\log2+Q_j(x)\log3,\qquad
       U_B=\{W_j(X)>B\text{ for }0\le j\le n\}.
$$
The quantity $e^{W_j}$ is the nominal interval length after
scaling by the linear part of the observed branch. At a collapse
of this length there may still be very large integer states.

For the moment let $M$ be any **fixed** odd modulus and $D$ any
set of its residues. Denote by $\pi_M$ the limiting law modulo $M$
when taking the two affine steps $x/2,(3x+1)/2$ with independent
fair choices, starting with a uniform residue. All inverses of two
here are modulo $M$. Write $M=3^k b$, $3\nmid b$. The $b$-coordinate
stays uniform conditional on any bits and any ternary coordinate,
since both affine maps are permutations modulo $b$. The ternary
coordinates of two paths using identical bits agree as soon as
there have been $k$ odd choices. This proves convergence and also
uniqueness of the stationary law on the ternary part. In order
$1,2,4,5,7,8$ the stationary weights modulo nine are
$$
                    \pi_9=\tfrac1{63}(8,16,11,4,2,22),            \tag{4}
$$
with zero mass on the multiples of three. This follows by applying
the two affine steps to the six entries.

Put $\alpha_\lambda=\Phi(-2\nu^{3/2}\lambda/\log3)$. We will use
$$
 \lim_{B\to\infty}\liminf_{N\to\infty}
       \Pr\{U_B,\ T^n X\bmod M\in D\}
               \ \ge\ \alpha_\lambda\pi_M(D).                     \tag{5}
$$
If every positive orbit visits one and $D$ excludes $1,2\bmod M$,
then without $U_B$ the probability tends to the right side of (5).

### Proof of (5)

We detail the comparison, which is a stopped fair path argument
of the kind in [PR 230, Window][window]. At a uniform integer in
a positive real interval $J$ of length $e^w$ compare genuine
continuation to one fair choice followed by a fresh uniform
integer on $J/2$ or $3J/2$, respectively. For
$h(w)=\lceil\sqrt w\rceil$ the two laws of grade and endpoint
after $1+h(w)$ steps differ in total variation by $O_P(w^{-P})$
for any fixed $P>0$.

Indeed the true first bit is fair to $O(e^{-w})$. On the odd
branch the next state is in class $2\bmod3$ on
$(3J+1)/2$. Split into blocks of $2^{4h(w)}$ consecutive
integers and one remainder. On each full block [PR 225][prog]
applies at date $h(w)$ with logarithmic exponent $2P$. The
total discrepancy of the weights of the full blocks is
$O(2^{-4h(w)}+2^{4h(w)}e^{-w})$ by integer counting. The
remainder and the shift by $1/2$ once unrestricted have
exponentially small costs. The even branch already has the
desired law. Equality of grade and state at the comparison
date preserves everything thereafter.

Iterate the replacement while $w>2B$ and the remaining time
is at least $1+h(w)$. Stop at the first failure of either
condition. Take $B$ large. During a replacement the exponent
of the nominal interval cannot cross $B$ by the comparison
date, since in one step it decreases by at most $\log2$ and
$w-(1+h(w))\log2>B$. Consequently the comparison retains the
test of $U_B$ as well as every test of the final state.

For clarity the accumulated error is bounded by a constant
times
$$
          \mathbb E\sum_{j:\ \widetilde W_j>2B}
                           \widetilde W_j^{-P}
                      \ll_P B^{1-P},                              \tag{6}
$$
where $\widetilde W$ is defined by replacing the grade by a
fair binomial walk. Indeed, compare the laws using the first
$j$ and first $j+1$ fair steps subject to stopping, with genuine
continuation thereafter. Conditional on the common fair prefix
the current interval is its linear scaling of $[N,4N)$.
Sum the one-replacement bounds. The expected number of visits
of $\widetilde W$ to each unit strip is bounded uniformly.
After its first visit, the chance of returning at distance
$l$ is $O(e^{-c l})$ by the strictly negative drift and the
bounded independent increments. This gives (6).

On a time stop, when the remaining time is less than $1+h(w)$
and $w>2B$, run every remaining step genuinely. For large $N$
the stop was preceded by a fair step, so the remaining length
$l$ is at least $h(w)-1$ and at most $h(w)$. Indeed the previous
$h$ differs by at most one. The starting integer of this last
part is uniform modulo $M2^l$ within $O(M2^l e^{-w})$ in total
variation. Under exact uniformity its next $l$ parity bits are
uniform and independent of its starting residue modulo $M$
by the binary parity bijection and the Chinese remainder theorem.
The final residue therefore has law $\pi_M$ up to an error
tending uniformly to zero as $B\to\infty$. Also $U_B$ holds
on every such continuation.

The probability of the time stop tends to $\alpha_\lambda$
at fixed $B$. In fact the fair width at date $n$, divided by
$\sqrt{\log N}$, converges to a normal variable of mean
$-\nu\lambda$ and standard deviation $(\log3)/(2\sqrt\nu)$.
The difference between that final width and its running minimum
is tight, by reversing the independent increments and using
negative drift. Thus the probability it has stayed above $2B$
tends to $\alpha_\lambda$. On the time stop no continuation
of the remaining $O(\sqrt w)$ fair bits can end below $B$,
so these two thresholds squeeze the probability.

Discarding the other stop proves (5). On the width stop the
fresh interval is of the form $[e^w/3,4e^w/3)$ with $w\le2B$.
For fixed $B$ the remaining time then tends to infinity in
probability on this event. For any fixed $K$, a width stop
with at most $K$ remaining steps forces the final fair width
into a bounded interval, an event of probability tending to
zero by the same central limit theorem. If every positive
orbit visits one, all the finitely many possible integers
on the width stop reach $\{1,2\}$ in a common bounded time
and stay there. Thus this stop contributes zero in the limit
for $D$ as in the assertion. Letting $B$ grow proves it.

## 2. A second contribution if a bad minimum exists

Suppose $y$ is the least positive integer never reaching one.
It is odd and all its iterates are at least $y$. Use the
target $v=y$ if $3\nmid y$ and $v=Ty$ otherwise. In both
cases $v$ is prime to three, at most $2y$, and has no future
below the original minimum. We use
$y>10$, verified directly on $1,\ldots,10$.

Since $Tz\le(3+1/y)z/2$ at every odd departure on this path,
$$
       Q_s(v)\ge \frac{s\log2-\log2}{\log(3+1/y)}
                      \ge \tfrac35 s-1.                           \tag{7}
$$
A word of length $s$ with $q$ ones contains at least
$2q-s-1$ neighboring pairs of ones. Two consecutive odd
departures at $x$ force $T^2x=(9x+5)/4\equiv8\bmod9$.
Consequently for $R=\lfloor\sqrt{\log N}\rfloor$ there are
at least $R/5-O(1)$ distinct $s\in[1,R]$ with
$T^s v\equiv8\bmod9$.

For **every** $s\in[1,R]$ put $t=n-s$. Choose an integer $m$
so that $Z=2^t/3^m$ satisfies
$$
                      \tfrac54N\le Zv<\tfrac{15}4N .
$$
This works by the factor of three between successive choices.
The interval $(Z(v-1/8),Zv)$ lies in $[N,4N)$. For fixed $v$,
$$
     m=\frac{t\log2-\log N+\log v+O(1)}{\log3}
                 =t/2+O_\lambda(\sqrt{\log N})
$$
once $N$ is large enough in terms of $v$. Thus the [central
arrival bound][arrive] gives $\gg_\lambda Z/\sqrt m\gg_\lambda
N/(y\sqrt{\log N})$ starts in this interval first hitting $v$
from above at precisely time $t$ with grade $m$. The populations
for the different $s$ are disjoint because the first visit
time is unique. Moreover $W_t(X)=\log(3N/Z)\le\log(3v)$.
These starts are disjoint from $U_B$ for every $B>\log(3v)$.

Sum over the indicated dates with residue eight and combine
with (5) at $M=9$. This gives the strict excess over (3).
In the other direction $8\notin\{1,2\}\bmod9$, so §1 gives
the asserted limit under convergence.

## 3. Earlier words and prime-square information

The very same excess or limit holds after prescribing a word of
$s\le c\log N$ initial parities, with $h$ ones, and adjusting
the date to
$$
              s+\left\lfloor\frac{\log N'}{\nu}
                              +\lambda\sqrt{\log N'}\right\rfloor,
                  \qquad N'=N3^h/2^s .
$$
One may also prescribe a residue of the remaining binary quotient
modulo any odd $a\le N^c$. Take $c$ sufficiently small. At the
end of the word the states form one residue of step $3^h a$
in a translate of $[N',4N')$ by $O((3/2)^s)$. By the [local
comparison][prog] the terminal law is unchanged up to $o(1)$
when removing this residue, and the translation then costs
$o(1)$ by integer counting. The proof above allows real $N'$.

For the version prescribing only the word we may additionally
condition on any earlier arithmetic event of probability at
least $(\log N)^{-K}$ given the word, with $K$ fixed, on taking
$c$ small enough depending on $K$ and the fixed family. The event
may use the entire repeated-prime record in
[Trajectories §1](TRAJECTORIES.md). Indeed the joint comparison
there with exponent $K+2$ makes this conditioning cost $o(1)$
in the terminal law. This last observation uses the additional
geometric input of [Clusters](CLUSTERS.md).

[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[arrive]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
[one]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/ONECLOCK.md
[window]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md
