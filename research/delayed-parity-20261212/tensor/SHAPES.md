# The two parts of a most frequent delayed deviation

**PROPOSED written theorem, conditional on the research inputs of
[PHASE](PHASE.md) and the rigidity in
[PRESSURE (4)](../renewal/PRESSURE.md).** At a prescribed
upper deviation near the critical time, an interval can
maximize its exponential count by supplying a long prefix
with **fewer** odd steps than usual and an almost entirely
odd suffix. We identify the local laws in both regimes
and prove exponential scarcity of exceptions to them.

Use all notation and assumptions of PHASE. In particular
$L/n\to\ell>0$, I contains $2^L$ consecutive positive
integers, $q_n$ is the number of odd departures, and
$k$ is a nearest integer to $pn$. Take $0<p\le.5033$.
Let $F=F(\ell,p)$ be the rate in PHASE. We consider the
exact grade $q_n=k$ or either corresponding one-sided
event specified there.

## 1. The profiles

A pair $(s,v)$ prescribes Bernoulli frequencies of bias
v on the prefix of length $\lfloor sn\rfloor$. Thus
each fixed pattern w with j ones and length d has
frequency close to $v^j(1-v)^{d-j}$ on **every**
macroscopic subinterval of that prefix. Frequencies
count overlapping copies entirely inside the interval
and divide by the number of possible starting positions.
The prescription is about these frequencies and does
not assert total variation approximation of the whole
prefix. If $s<1$, we may also specify the suffix as
almost constant, meaning that all but a vanishing
fraction of the n dates there have the stated parity.

For $F>0$ the possible profiles are as follows.

* Include $(1,p)$ whenever $F=\kappa(p)$.
* Below $1/2$, in the middle range of [PHASE (2)](PHASE.md)
  take $s=\ell+\gamma p$, $v=p/s$, and require an
  almost all-even suffix.
* Above $1/2$, in the middle range of [PHASE (3)](PHASE.md)
  include
  $$
      s=\frac{\gamma(1-p)-\ell}{\gamma-1},
      \qquad v=1-(1-p)/s
  $$
  with an almost all-odd suffix whenever $F=s\kappa(v)$.
  At a tie either profile is allowed.

For $F=0$ use $(\min(1,\ell/\mu),1/2)$ with just the
original grade constraint on the remaining suffix.
At the boundaries $\ell=2\mu p$ below $1/2$ and
$\ell=2\mu(1-p)$ above, this constraint itself forces
an almost all-even or almost all-odd suffix respectively.

**Quantitative assertion.** Fix $\epsilon>0$ and any
finite list of patterns. Allow frequency error $\epsilon$
on all subintervals of the prescribed prefix of length
at least $\epsilon n$. For an almost constant suffix
allow at most $\epsilon n$ exceptions. For some $c>0$,
uniformly in I, at most
$$
                           2^{L-nF-cn}                           \tag{1}
$$
starts in the event fail all applicable profiles for
sufficiently large n. In particular this gives conditional
exponential concentration in any sequence of intervals
on which the event attains its maximal exponential rate.

Conversely each listed profile occurs on families
of size $2^{L-nF+o(n)}$ on suitable translations, even
at exact grade. In the zero-rate regime with $s<1$
the remaining word can be chosen arbitrarily at a
suitable grade and then **fixed in common** for the
whole family.

For example, for $\ell=\mu$ and $p=1/2+u$ sufficiently
close to $1/2$ from above, only the contracting profile
occurs. It has
$$
    s=1-\frac{\gamma u}{\gamma-1},\qquad
    v=\tfrac12-\frac{\mu u}{\gamma-1}+O(u^2).
$$
An optimizing sequence therefore contains a change
from a slightly low odd fraction to almost all odd,
despite having only a small aggregate excess.

## 2. Proof in the positive-rate regimes

If (1) fails, along a subsequence there are families
of offending starts of size $2^{L-nF+o(n)}$.
We may fix any polynomially many choices of indices
and grades by keeping one class, losing $o(n)$ in the
log count. This permits all the stopping parameters of
PHASE to be fixed. Also pass to limits of their normalized
values as needed.

We will reach a strict prefix of length t with grade h
satisfying
$$
          t/n\to s>0,\quad h/t\to v,\quad
        m=L-t+\gamma h\ge-1,\quad s\kappa(v)=F .                \tag{2}
$$
Here strict means that $\beta i-q_i$ first attains its
prefix maximum at t, $\beta=.578$. In each application
$v$ lies in the open strict tangent range of
[PRESSURE](../renewal/PRESSURE.md).
Once (2) holds, the output y of the prefix lies in an
interval of length $O(2^m)$ by PHASE (5). At each y
the strict count is at most $2^{tG(v)+o(n)}$ with
$G(v)=H_2(v)-\gamma v$. In fact y is a ternary unit
when h is positive since the final odd step has output
$2\bmod3$ and further halvings preserve the units.
By PRESSURE (4) violations of the prefix prescription
at each such target cost an exponential factor in t.
Since
$$
                m+tG(v)=L-t\kappa(v)+o(n)=L-nF+o(n),
$$
these violations cannot have the assumed rate after
summing over y. Replacing t by $\lfloor sn\rfloor$ and
$h/t$ by v only uses a vanishing fraction of each
allowed error, so this conclusion also holds for
the stated fixed tolerances.

**Lower tail.** Use the time a and first strict crossing
in PHASE §3, with $v=\lim k/a<1/2$. Its use of
$(\beta-v)d_v\ge\kappa(v)$ has strict slack by strict
concavity of entropy, where $d_v=\log((1-v)/v)$.
Thus $a-t=o(n)$ is necessary. Consequently (2)
holds with $s=\lim a/n$, and $h=k+o(n)$. The suffix,
if any, has only $o(n)$ odd departures, proving the
required implication.

**Upper tail with complete periods.** In the first
case of PHASE §4 the suffix length r must be $o(n)$.
Indeed its grade j is at least $\beta r$. The difference
between the tangent to entropy at p and the actual
entropy at $j/r$ is bounded below by a positive constant
when $r>0$. Hence the binomial count in that proof
saves an additional $cr$ bits for some $c>0$.
This case already gives the binomial rate as an upper
count bound, so it can contribute at the assumed rate
only if $F=\kappa(p)$. Also $h+j=k+o(n)$ follows
from $d_p<0$ in the same proof. This gives (2)
with $(s,v)=(1,p)$.

**Upper tail in the other cases.** The strict scalar
slack at $\ell_0$ in PHASE rules out $\ell\ge\ell_0$
here. In the middle range one must have
$F=s\kappa(v)$ at the displayed contracting profile.
For this v the penalty in PHASE (7) is exactly
$$
    \lambda_v L-\tau_v(n-k)
     +\tau_v\big(n-k-(t-h)\big)+m(\kappa(\beta)-\lambda_v).
$$
The first two terms sum to $nF+o(n)$.
Since $v<1/2$, both remaining coefficients are
strictly positive. The unused even steps
$n-k-(t-h)$ are nonnegative and $m\ge-1$.
It follows that $m=o(n)$ and $t-h=(1-p)n+o(n)$.
These two relations give precisely (2), and the
suffix has only $o(n)$ even departures. This finishes
the proof of (1) when $F>0$.

## 3. Zero rate and attainability

Let $s=\min(1,\ell/\mu)$ and fix $0<b<s$.
In a family of size $2^{L+o(n)}$ almost all paths have
$$
                \max_{i\le bn}|q_i-i/2|=o(n).
$$
In detail, at any fixed positive fraction of n through
b both fixed small one-sided deviations have strictly
positive rate by PHASE, since $\ell/b>\mu$. A finite
mesh and the bounded increments give the estimate
with any fixed positive multiple of n on the right,
except on an exponentially small fraction of the family.
Use a sequence of such bounds tending to zero slowly.
On the resulting subfamily a first maximum t of
$\beta i-q_i$ through $\lfloor bn\rfloor$ satisfies
$t=bn+o(n)$ and $h=q_t=t/2+o(n)$, since $\beta>1/2$.
Here $m=L-t+\gamma h$ is positive of order n.
Fixing t and h, (2) applies with $(b,1/2)$ in place
of $(s,v)$ and $F=0$. Thus a family of offending
starts of this rate is impossible, taking b sufficiently
close to s for the stated tolerances. For instance,
discarding the last $(s-b)n+O(1)$ dates of any tested
interval adds at most $O((s-b)/\epsilon)+o(1)$ to
its frequency error. This proves (1) in the final regime.

For the converse use the strict preimages in PHASE §§2,5.
In the binomial regime $\ell>1-\gamma p$ one can use
every translation by the interior construction. At equality
use a single terminal and the covering argument in §5.
For the contracting profile use that same covering argument
with the indicated prescribed suffix. For zero rate with
$s<1$ one can use any suffix with $k-h$ ones at the
lengths chosen there, also at the two boundaries.
When $s=1$ and $F=0$, one has $p=1/2$ and the binomial
construction applies. In all cases the inverse supply
and PRESSURE (4) allow us to keep prefixes satisfying
the specified local laws before covering the input
intervals. The concentration is uniform in the terminals.
Taking tolerances to zero and increasing the finite
pattern lists sufficiently slowly gives the asserted
attainability.
