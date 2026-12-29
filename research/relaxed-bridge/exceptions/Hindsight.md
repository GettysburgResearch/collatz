# Full-information destination probabilities

**Explore · PROPOSED, SOURCE-QUALIFIED.** We combine the finite-tape
limit [Choices](Choices.md) with the affine comparison
[Arcsine §3](Arcsine.md), including the assumptions and sources
there. The extra comparison needed for more than two arms is given
in §2. Here the observer may read the entire integer and test every
allowed continuation. This differs from the low-prefix rule in
[Optimal](Optimal.md).

## 1. A probability generating function

Use $T(2x)=x,T(2x+1)=3x+2$. Fix a Boolean mark $f$ invariant above
a fixed cutoff, of ordinary natural mean $p$. Take $x$ uniform in
$[2^n,2^{n+1})$. By division $h=\lfloor\beta n\rfloor$ allow at most
one violation and thereafter follow the ordinary path. Assume
$0<\beta<1$. Write $\alpha=1-\tfrac12\log_2 3$ and put $b=\alpha\beta$.
Use the finite integer-valued law $N(b)$ of Choices and set
$$
                   G_b(z)=\mathbb E\,z^{N(b)-1},\qquad 0\le z\le1,
$$
using $0^0=1$. For an arrival mark the observation is whether
the path visits the fixed target. For a general mark read $f$
at the end of the editable window.

**Claim.** The limiting probabilities for a change in the
specified direction are
$$
 \boxed{\begin{aligned}
   \Pr\{f(x)=0,\ \exists\text{ choice marked }1\}
      &\longrightarrow (1-p)\big[1-G_b(1-p)\big],\\
   \Pr\{f(x)=1,\ \exists\text{ choice marked }0\}
      &\longrightarrow p\big[1-G_b(p)\big].
 \end{aligned}}                                                   \tag{1}
$$
For example the fraction able to visit a fixed target of ordinary
visit density $p$ tends to $1-(1-p)G_b(1-p)$. The parameter of
the count law is the fraction of the **nominal arrival time**
used for edits. The construction in Choices uses only coalescing
Brownian transitions, independent of the mark. It gives an
approximation to either expression with outer error bounded by
Choices (3) and an inner mesh limit.

For $0<p<1$ both changes have positive probability, yet each initial
class has positive resistance. Put
$$
      U(b)=\frac2\pi\arcsin\sqrt b,\qquad
      F(b)=U(b)+\frac2\pi\sqrt{b(1-b)} .
$$
For $0\le z\le1$,
$$
 (1-z)\big[F(b)+z(2U(b)-F(b))\big]
      \ \le\ 1-G_b(z)\ \le\ F(b).                                 \tag{2}
$$
Moreover at small $\beta$ the limiting fraction for either specified
change is
$$
              \frac4\pi p(1-p)\sqrt{\alpha\beta}+O(\beta^{3/2}) .   \tag{3}
$$
The order of limits here is first $n\to\infty$, then $\beta\downarrow0$.
The corresponding optimal low-prefix fraction from Optimal (2) has
leading coefficient $3/\pi$ instead of $4/\pi$.

## 2. A fixed list chosen on the prefix

Consider a fixed finite list of one-edit paths including the base.
The dates can depend on the low $h$ bits. Here is a way to sample the
limiting joint mark law, with an error tending to zero in total
variation on the finite list of Boolean outcomes:

* Read the same fair prefix. Beyond $h$ give the input an independent
  continuation of fair digits up to $\lfloor n/\alpha\rfloor$.
  Continue all the chosen arms ordinarily using this same extension.
* Give each **distinct** terminal label an independent Bernoulli
  mark of parameter $p$. Copy the mark to every arm of its class.

In the first step the extension is an auxiliary experiment. We do
not identify an actual trajectory's late parities with independent
bits.

To prove the assertion condition on the prefix. With arbitrarily
high probability all grades $p_i$ at $h$ obey
$|p_i-h/2|\le C\sqrt n$, by Window (6), and all residuals are
polynomial by the fixed-schedule union bound. Set $m=n-h$,
$a=\min p_i$, $d_i=p_i-a$. The states have form
$$
       3^{a+d_i}W+c_i,\qquad 0\le c_i\le C'3^{a+d_i}
$$
with one common high word $W$ uniform on its octave. If $c_0$ is
an offset at the smallest grade then
$\log(2+|c_i-3^{d_i}c_0|)=o(m)$ by cancellation of the linear term.
Pass to a subsequence with $d_i/\sqrt m\to u_i$ for all $i$.
Writing $\gamma=\log_2 3$ and $A=\beta/(2(1-\beta))$, we have
$a/m\to A$ and the scaled remaining time is
$$
              S=\frac{1+\gamma A}{\alpha}
                   =\lim\frac{n/\alpha-h}{m}.
$$

We explain the finite-list version of Arcsine §3. Its common
prediction now uses $3^a W+c_0$, still with just one affine
record. At any positive cut the extra displacement of each arm
is exponentially suppressed by the marginal bound as there.
All prospective grades lie in one $O(\sqrt m)$ range on compact
scaled sets. The record and order estimates in [Separated §§2–3][sep]
and [Reference §§3–5][ref] thus read the same family for every
arm. On a short fresh piece the simultaneous evaluations have
the finite coalescing Brownian transition of Choices §2.
Rational bracketing, the independent limiting maps and removal
of the initial short piece proceed arm by arm, with a finite sum
of the bracketing errors. Consequently the adjusted centered grades
$(d_i+Q_j(i)-j/2)/\sqrt m$ have the law in the limit of the
coalescing motions from $u_i$ through every fixed time below $S$.
This holds also in the localized sense before the crossing cut of
Arcsine §3, by the same strict-slack comparison on cells and
full-sample removal of freezing in mean.

At the crossing of octave $B=\lfloor\kappa m\rfloor$, use the common
angular phase and crossing bins as in Arcsine §3. The scaled crossing
grades, centered there, have limiting law the coalescing positions
at $(1+\gamma A-\kappa)/\alpha$ divided by $\alpha$. The rounding
and cell errors cost at most the sum of the individual errors,
since all mark tests are bounded. For clarity, the following
justifies the passage from this vector to marked classes in the
successive limits.

For each partition into equal positions, the subprobability law of
the distinct values at a positive time has a density in those
coordinates. To see this, run independent motions giving a fixed
priority at each collision. Each final representative is one of
the original independent motions, so on each fixed choice of
representatives the sublaw is dominated by their joint Gaussian
law. These densities converge in $L^1$ as time approaches $S$.
Indeed freeze the partition a small fixed duration before $S$,
and then allow independent increments on its distinct values,
ignoring subsequent collisions. This replacement costs at most
the chance of a collision in the final short interval, tending
to zero by the finite list and the pair hitting law at positive
time. At each fixed freeze the resulting densities vary continuously
in $L^1$ by Gaussian convolution. This proves the assertion for
the actual partition sublaws by approximation.

Equal limiting positions use the same crossing bin and hence the
same mark. For the distinct coordinates approximate their limiting
density by a finite sum of rectangle indicators in $L^1$. Each
coordinate then averages its rotated label over an interval of
order $\sqrt m$ consecutive grades. As in [Rotation §§3–4][rot]
and [Single (3)][single], the circle $L^2$ error of each average
from its mean goes to zero as $m\to\infty$ followed by
$\kappa\downarrow0$, uniformly over interval origins. The product
estimate follows by telescoping since the labels and the averages
are bounded. This step is made after removing the bin rounding
errors at each fixed $\kappa$ as in Arcsine §3. It gives independent
Bernoulli marks on the distinct values at time $S$.
In the auxiliary experiment the class partition at this same time
converges to precisely the coalescing partition by Choices §2.
Thus the distributions of the two Boolean lists have the same
limit. The subsequence argument gives uniformity over the compact
entering grade and polynomial residual bounds, so averaging the
prefix and removing the bounds proves the assertion.

## 3. All dates at once

For a fixed outer mesh size $q$, choose the extremal grades from
each birth interval as in Choices §3, plus the ordinary arm. These
choices use only the prefix through $h$. On the **actual** input
compare at date $n$, still a fair-tape date. By Choices (6) with
$H=\beta,T=1$ the limiting upper probability of missing any
distinct label is $O_\beta(q^{-1/2})$. All arms stay above any
fixed cutoff through $n$ with probability tending to one. Indeed
before $h$ their states are at least $2^{n-h}$ and after $h$
the smallest grade at $h$ is $h/2+O_{\Pr}(\sqrt n)$ by Optimal (1)
and ordinary concentration. The linear predictor alone therefore
keeps all states exponentially large through $n$. Thus when all
labels are represented at $n$, the selected list already includes
every mark realized by any choice. This reduction allows the
original observer to have full information.

For the selected list, §2 gives the auxiliary experiment ending
at $\lfloor n/\alpha\rfloor$. In that experiment the terminal
count for this same selector tends to $N_q(\alpha\beta)$ by
Choices §4, now with $T=1/\alpha$. Its base and all other
distinct classes are marked independently. Conditional on count
$N$, the probability of base zero and at least one one is
$(1-p)(1-(1-p)^{N-1})$, and similarly in the reverse direction.
Send $n$ to infinity and then $q$ to infinity using Choices (3).
This proves (1).

## 4. Explicit bounds

The event $N(b)\ge2$ has probability $F(b)$ by Choices (2).
Among all discrete candidates take only the two extremes at $h$
and the base. By Optimal (1) and Choices §2 their scaled gaps
at $h$ tend to the two reflected gaps, each with marginal density
$2e^{-x^2}/\sqrt\pi$ on the positive half-line in units of
$\sqrt h$. They then follow coalescing Brownian motions. Each
adjacent pair survives separately with limiting probability
$U(b)$ by averaging the error function, just as in Arcsine §4.
The outer pair does so with probability $F(b)$ by Persistence §1.
In the ordered coalescing limit, the event that all three are
distinct has probability $2U(b)-F(b)$ by inclusion-exclusion.
Consequently $\Pr(N(b)\ge3)\ge2U(b)-F(b)$.
Summing the first two terms of
$$
      1-G_b(z)=(1-z)\sum_{j\ge1}z^{j-1}\Pr(N(b)>j)
$$
gives the lower bound of (2), and the upper bound follows from
$1-z^{N-1}\le 1_{\{N>1\}}$. The error from retaining only the
first term is bounded by $\mathbb E(N(b)-2)_+=O(b^{3/2})$ by
Choices (2). Expansion of $F$ gives (3).

With $p$ the density of reaching 1, the positive-basin input of
[Renewal §7][renew] makes any nonzero instance of the limiting
change probability equivalent to the existence of an ordinary
counterexample. The count law itself gives no reason for such a
change to occur for that mark.

[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[rot]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ROTATION.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
