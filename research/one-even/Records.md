# Counting visits between two records

**Explore · PROPOSED, SOURCE-QUALIFIED.** We use the shortcut $T(2x)=x$,
$T(2x+1)=3x+2$, and $Q_j$ counts odd departures in the first $j$ steps.
This note uses just the **uniform inverse-row estimate** from
[PR 248, Renewal §7][renewal]. Compare [PR 251, Flux §§2–5][flux].
We spell out the logarithmic estimates we need so that the more precise
limiting row and the independent first-landing theorem are optional.

Define a record time by
$$
       11t-20Q_t>11j-20Q_j \quad (0\le j<t).
$$
Include date zero. At a record value $y$, the waiting time $\sigma(y)$
to the next record is the first $j>0$ with $11j-20Q_j(y)>0$, possibly
infinite. A unit means $3\nmid y$.

## 1. Uniform comparison

For $x$ initially sampled with probabilities proportional to $1/x$
over $1\le x\le X$, let $\mathbb P_X$ denote the law. Let $W_X(y)$ be
the expected number of records at $y$. There is an absolute $y_0$ such
that for $y\ge y_0$,
$$
 \sup_{X\ge2} W_X(y)\ll1/y,\quad
 \liminf_{X\to\infty} W_X(y)\gg1/y\quad (3\nmid y).               \tag{1}
$$
Successive records in this range decrease by at least a fixed factor.
In particular any fixed length interval on the logarithmic axis above
the cutoff contains a bounded number of records, with bound depending
only on the length.

Indeed, on every nonempty suffix of length $s$ ending at this record,
the odd fraction is less than $11/20$. Thus
$$
           y=3^q2^{-s}z+D,\quad 0\le D\le C,\qquad
           3^q2^{-s}\le \kappa^s,\quad\kappa=3^{11/20}/2<1,
$$
by summing the affine contributions using the suffix bounds. Here $z$
is the earlier state, and $q$ counts odd steps on the suffix.
Consequently $z\ge (y-C)\kappa^{-s}$, which for $y_0$ large enough
exceeds $y$ by a uniform factor. For all $t$ the input we use is
$$
        A_t(y)=\sum_{x:\ T^t x=y,\ t\ {\rm record}} 3^{Q_t(x)}2^{-t}
                       \ll1,\qquad
        \liminf_{t\to\infty} A_t(y)\gg1\quad(3\nmid y).
$$
This is the conclusion of Renewal §7 for the same strict suffix condition.
For every term, $1/x$ lies between $3^{Q_t}2^{-t}/y$ and twice that value.
The upper bound in (1) follows since $x\le X$ permits only $O(\log X)$
dates. For the lower bound fix $y$ and include all $t\le\log_2(X/y)$,
for which $x\le 2^t y\le X$ automatically. Divide by the harmonic sum.

Two uses of (1) will matter.

* A set of initial **unit** states in one octave above the cutoff
  whose positive outcome persists on all paths entering those states at
  a record contributes a lower logarithmic density at least a constant
  times its fractional size in the octave. Apply the lower estimate
  to that fixed finite set and use the bounded count per trajectory.
  This applies also when the persistence only holds because earlier
  states are above a specified threshold.
* A union bound for visiting any set $A\subset[y_0,\infty)$ at a record
  costs $\ll\sum_{y\in A}1/y$, uniformly in $X$, with no finiteness
  assumption. This upper estimate includes nonunits.

## 2. A whole octave of missing labels

Let $g$ be Boolean with $g(x)=g(Tx)$ above $M$, and assume its natural
mean is at most $1-\beta$ with $\beta>0$. For all large integers $n$
with $M\le2^{n/3}$, some $m\in[n,n+J]$ satisfies
$$
       2^{-m}\#\{2^m\le y<2^{m+1}:g(y)=0\}\ \ge c_\beta>0.      \tag{2}
$$
Here $J,c_\beta$ and the lower threshold on $n$ depend only on $\beta$,
even if $g$ changes with $n$. There is no assertion of a uniform rate
for the natural mean.

For $2^k\le y<2^{k+1}$, the fraction with $\sigma(y)>l$ is at most
$C e^{-cl}$ whenever $0\le l\le k$. The first $l$ departure bits range
uniformly over the octave, and no record implies $Q_l\ge11l/20$.
By (1), for each $k>n+J$, a record in this octave with no next record
or with next record below $2^n$ costs $O(e^{-c(k-n)})$ in $\mathbb P_X$.
Indeed descent from this octave to below $2^n$ takes more than $k-n$
steps. Choose $J$ so the sum over these $k$ is below $\beta/4$.
Record values strictly decrease while high, so an initial state above
the band must reach a record in the band or incur one of these exceptions.
All earlier values leading to that high record exceed it.

For fixed $g,n$, let $X\to\infty$. The harmonic mass of starts below
the band vanishes, and that with $g=0$ is at least $\beta$ in the
limit by partial summation. Hence the $g=0$ records in the band have
total reciprocal mass $\gg\beta$ by the upper estimate in (1).
Pigeonholing gives (2). No freedom to transport arbitrary information
about the earlier path is needed.

## 3. Converting a uniform harmonic upper bound

Suppose $A$ is an event of seeing a specified even raw site above $2R$
on the ordinary path before first entering $[1,R]$, where $R\ge y_0$.
The test at the even site may include arbitrary deterministic information
about the **future** at that site. Suppose $\sup_{X\ge2}\mathbb P_X(A)\le u$.
For each high octave of units, membership in $A$ persists under entry
at a record, by the earlier-state property above. The first use of (1)
then gives $O(u)$ for its fraction. This bound also holds on any
comparable interval of units by covering with octaves.

To obtain upper natural density $O(u)$ over **all** starts it suffices
that sightings through the raw intermediate state of the
first odd shortcut have upper natural density zero. Indeed for each fixed $j=v_2(x)$, the shortcut just after that
departure sends $x=2^j(2l+1)$ to the unit $3l+2$. The skipped raw site
$2(3l+2)$ is checked separately if the test could occur on it.
If the possible sightings through this skipped site have density zero
for each fixed $j$, apply the unit estimate to the remaining event on
the image interval. The interval covers a fixed fraction of a bounded
number of octaves when the original launches form an octave and $j$
is fixed. The constant is independent of $j$ because the image has
step 3. Sum with weights $2^{-j-1}$ and discard the geometric tail
before removing the truncation. A uniform bound in upper octave fractions
implies the corresponding upper natural density bound by dyadic summation.

[renewal]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/e26ba3b855554b22a62ba2efd0ca579cc9b4429a/research/inverse-circuits-20261220/records/FLUX.md
