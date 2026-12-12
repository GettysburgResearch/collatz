# One date, one octave and the set of distinct corrections

**Proposed written equivalence on finite sets.** Put
$T(2v)=v,\ T(2v+1)=3v+2$, and count odd departures by $Q_t$.
Use the parameters
$$
   \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
   t=\lfloor m/\mu\rfloor .
$$
At each integer $2^m\le x<2^{m+1}$ form just one rational number
$$
     W_t(x)=\frac{2^t T^t x}{3^{Q_t(x)}x}
        =\prod_{\substack{0\le i<t\\T^i x\ {\rm odd}}}
                  \left(1+\frac1{3T^i x}\right).
$$
Divide by a power of $4/3$ to lie in $[1,4/3)$, and mark the
grid cell of mesh $2^{-m}$ containing this normalized number.
For rational $\delta>0$, let $N_m(\delta)$ count distinct
marked cells from normalized numbers in
$[1+\delta,4/3-\delta]$. Repeated values or multiple occupants
of a cell have no additional weight.

* If every positive integer reaches one, then for every fixed
  $\delta>0$ the quantities $\sqrt m\,2^{-m}N_m(\delta)$
  are bounded.
* If any positive integer does not reach one, then for some fixed
  $\delta>0$, and every smaller positive $\delta$,
  $$
                \boxed{\displaystyle
               \sqrt m\,2^{-m}N_m(\delta)\longrightarrow\infty .}   \tag{1}
  $$

Either conclusion holds for any choice of dates
$t=m/\mu+O(\sqrt m)$. The test has no unknown minimum or
eventual-hitting input. At the indicated floor one can even
choose t as the largest integer with $(4/3)^t\le 4^m$.
All cell decisions can be made with integers. This argument
does not bound the statistic independently of eventual behavior.

We measure lengths in the circle of circumference
$D=2-\gamma=\log_2(4/3)$, writing
$\theta_t(x)=\log_2 W_t(x)$ modulo D. Outside a fixed neighborhood
of zero this is a bi-Lipschitz reparametrization of the grid
coordinate. The removed neighborhoods need not have equal lengths
on the two sides. It is enough that smaller rational cutoffs
exhaust the punctured circle.

## 1. Upper bound in the convergent case

Reduction modulo D erases the whole contribution of the alternating
tail after first reaching one. It suffices to consider **simple
segments** from any x to any endpoint, with the terminal site
included in the simplicity condition. For distance at least
$\epsilon>0$ from zero, such a segment must have an odd departure
$u\le B_\epsilon$ by the uniform simple-path reciprocal tail
[PR 230, DENSITY (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md).
Under universal convergence each of the finitely many u has
only finitely many possible simple continuations. The mark
through the first visit to u belongs to
$\log_2 u-K_u$ in [Content](CONTENT.md) for $3\nmid u$, or
is zero if $3\mid u$ since only dyadic lifts can visit u.
By that result each of these finitely many compact sets needs
$O_\epsilon(2^m/\sqrt m)$ cells at the stated scale. Translation,
projection to the circle and a fixed Lipschitz change of variable
preserve the order. The earlier neighborhood upper bound in
[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md)
also suffices for this direction.

## 2. A family supplying a range of first-visit dates

Fix a nonperiodic positive odd integer b prime to three.
Use $l(x),q(x)$ of Content for its first visit. We prove the
following supply assertion. There is an absolute $\alpha>0$
such that for $K=\lfloor\alpha\sqrt m\rfloor$, at least
$\beta 2^m$ integers x in the octave have
$$
          t+K/4\le l(x)\le t+K/2                                   \tag{2}
$$
and simultaneously, for $0\le k\le K$ and **both**
$j=\lfloor\gamma k\rfloor,\lceil\gamma k\rceil$,
$$
    y=\lfloor3^k2^{-j}x\rfloor\ \Longrightarrow\
               l(y)=l(x)-j,\qquad q(y)=q(x)-k .                    \tag{3}
$$
Here $\beta>0$ can depend on b and the date error bound, and
m must be sufficiently large. In (3) the conclusion includes
that y visits b. Requiring x in the original octave makes some
of these partners lie outside that octave. We will only use
the partner with the specified rotation back into the octave.

Take $h=\lfloor m/100\rfloor$ and first drive x by fair low
bits. At common date $s=2K$ compare x with each y started at
date j, with effective grade k there. On fixing $x=r+2^s w$,
$0\le r<2^s$, the corresponding state is
$$
     3^{k+Q_{s-j}(y)} w+
                 T^{s-j}\lfloor 3^k2^{-j}r\rfloor .
$$
The second term is bounded by $\exp(O(K+1))$ even on the
formal zero input, and the grade lies in $[0,3K]$. Include the
base x at $(k,j)=(0,0)$. The remaining binary digits are fresh.
By [PR 222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
the probability of failure of full counted fusion by date h
is $O((1+K)/\sqrt{h-s})$. The constants are absolute. The
decision is a function of $x\bmod 2^h$, since at equal grades
the remaining slopes coincide. Thus it has the same probability
for the actual uniform octave. Take $\alpha$ sufficiently small
and keep also $|Q_h(x)-h/2|\le 3\sqrt m$. At least half the
binary classes are retained, by the binomial bound. All arms
stay above b through the common date by the halving bound.
Agreement gives (3) as soon as x hits b.

It remains important to secure (2) **on these classes**.
At a fixed retained class the remaining state is
$$
              3^g v+r',\qquad
     2^{m-h}\le v<2^{m-h+1},\qquad g=Q_h(x).
$$
Here $0\le r'\le 2\cdot 3^g$ by the elementary prefix
estimate [Translate, small](../translates/Translate.lean)
or by $2^h T^h r\le3^{Q_h(r)}(r+2^h-1)$ for $r<2^h$.
Use [PR 230, SEPARATION §1, regime 1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md)
for **one** arm. Equivalently apply
[PAIR (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md)
at a further $\lfloor m/5\rfloor$ steps to compare to the
full image interval, then the ordinary first-hit CLT.
Indeed $g\sim m/200$, so the spacing-erasure time
$\gamma g/\mu$ is below $m/5$ with a linear margin and all
states on both populations remain above b. The hit probability
tends to $d(b)>0$, and on hits
$$
  \frac{q(x)-(m-h)/(2\mu)-g/\mu}{\sqrt{m-h}}
$$
tends to a centered normal of positive finite variance. The
center differs from $m/(2\mu)$ by $O(\sqrt m)$ uniformly.
The bounded first-hit correction gives
$l(x)=m+\gamma q(x)+O_b(1)$ on this octave. Thus the probability
of (2) has a positive uniform lower bound by compactness of the
possible normalized shifts and positivity of the Gaussian on
each fixed nonempty interval. This proves the supply assertion.

## 3. Placing prescribed suffixes at the very same observation date

Write $v=\log_2 x-m$ and $j_k=\lfloor v+\gamma k\rfloor$.
These $j_k$ start at zero, have gaps one or two and end at
least at K. For any **fixed** $s\ge0$, and all sufficiently
large m, they meet
$$
                 \{l(x)-t+s,\ l(x)-t+s+1\}
$$
by (2). The corresponding y in (3) lies in the original octave,
including after rounding. Therefore there is a time
$i\in\{s,s+1\}$ such that at the common date t the observed
mark of y satisfies
$$
      \theta_t(y)=\log_2 b-z(x)+\theta_i(b)+O(2^{-m})\pmod D,
         \qquad z(x)=\log_2 x+\gamma q(x)-l(x).                      \tag{4}
$$
Indeed $t-l(y)=i$ and
$z(y)-z(x)=\log_2(y/(3^k2^{-j_k}x))=O(2^{-m})$.
The same $\beta 2^m$ good x work for **any fixed finite list**
of such pairs of suffix lengths.

For every fixed i the unnormalized measures on the left
precursor term $\log_2 b-z(x)$ translated by $\theta_i(b)$,
using all octave x visiting b with weight $2^{-m}$, converge
weakly to the translate of the reflected log residual law of
mass $d(b)$. This is the ordinary law in Content, by subtraction
of prefixes. These limits have no atoms. They are mutually
singular for distinct shifts modulo D. To see this, on the
line exponentiate back to the residual $L_b$. All changes here
are positive rational dilations, including every wrap by D.
[PR 230, NONRESONANCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/NONRESONANCE.md)
and [PR 226, the calibrated decoder](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md)
allow common mass at the same nonperiodic root only for the
identity. A nonzero aligned return to b is impossible.
The countable family of possible wraps preserves singularity.

## 4. Accumulating disjoint contributions

If a counterexample exists we can choose such a b in its
component. In a divergent trajectory use an odd unit on the
forward ray. For an extra cycle take a nonperiodic odd unit
parent of an odd cycle site, available by varying the halving
exponent in the odd preimage formula. All later states avoid
one. In either case we can choose arbitrarily many pairs
$\{s,s+1\}$ whose sets of shifts in (4) are pairwise disjoint.

* On escape the unwrapped sums converge by reciprocal packing
  and increase strictly at every odd departure. There are
  infinitely many such departures. Take separated pairs in
  a final interval of length less than D, with at least one odd
  departure between the pairs.
* On an extra cycle of shortcut period P and odd count Q,
  each lap adds $P-\gamma Q$. This is strictly between zero
  and $DQ$, since the product telescopes on a lap and
  $1+1/(3w)<4/3$ at every odd departure there. If the addition
  were a rational multiple of D, irrationality of $\gamma$
  would give $P=2Q$, impossible. Thus taking s at successive
  visits to one phase gives an irrational circle rotation
  of one two-point set. Removing finitely many choices at
  each stage gives the required pairs.

Choose a neighborhood of zero so small that any translate
of the limiting measure puts less than $\beta/16$ in its
closure, possible by uniform atomlessness. For any fixed list
of J pairs, choose pairwise separated compact sets, one per
pair, outside this neighborhood, losing less than $\beta/4$
in total mass from the two translates in each pair. This uses
mutual singularity **between** pairs and inner regularity.
Enlarge the compact sets slightly to open neighborhoods with
separated closures still bounded away from zero by a fixed
distance independent of J, for example half the original radius.
By weak convergence the two empirical populations together lose
less than $\beta/3$ per pair for large m. Hence (4) lands inside
the corresponding separated regions, up to $O(2^{-m})$, on at
least $(\beta/2)2^m$ good inputs per pair.

For any one cell in the output, these inputs cost at most
$O_b(\sqrt m)$ per pair. Indeed for either choice of i they
have $\log_2 b-z(x)$ in a specified arc of length $O(2^{-m})$.
There are $O(\sqrt m)$ possible $l(x)$ by (2). For each,
boundedness of z gives only $O_b(1)$ possibilities for $q(x)$
and for the wrap. With both fixed the logarithm of the input
has spacing $\gg 2^{-m}$ in the octave. Thus all the constants
in this count are independent of J and the suffix dates.
Take a fixed sufficiently small rational cutoff $\delta$.
For large m each pair supplies $\gg_b\beta 2^m/\sqrt m$
cells in disjoint regions. Since J was arbitrary, this proves
(1). The onset may depend on J. In particular no rate of
divergence in (1) has been proved.

## 5. Finite checks

[OneDate.lean](OneDate.lean) verifies lift counts, the common
residue test at unequal durations, transfer of the first visit
under alignment, the two-date selection argument from the floor
inequalities, and the exact multiplicative rounding factor in
(4). The clock law, simultaneous fusion probability, singularity,
support estimate and limiting deductions are written mathematics.
Replay from this packet with Mathlib available and the working
directory included in LEAN_PATH.

~~~sh
(cd translates && lean -DwarningAsError=true -o ../spectrum/Translate.olean Translate.lean)
(cd spectrum && lean -DwarningAsError=true OneDate.lean && python -OB check_one_date.py)
~~~

[Exact finite script](check_one_date.py) checks 197,875
suffix comparisons and 102,205 two-date instances. For
$\delta=1/32$ the grid counts at $m=8,10,12,14,16$ were
$48,176,646,2431,9350$, using dates $38,48,57,67,77$.
These small octaves test the computation only.
