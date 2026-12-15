# One tangent for all late inverse counts, including first arrivals

**Proposed theorem with research inputs.** Fix an ordinary positive integer $y$ prime to three. Look at exact-length rows of its inverse tree, allowing all visits, or require **first** arrival at y. For either rule the upper exponential rate near the fair clock has just one possible departure from the binomial curve. The rate becomes a straight line tangent to that curve. Once it departs, the same line works all the way down to its first contact with a sparse family of unusually fast prefixes. The tangent point can be measured on those prefixes alone. Its distance from two is comparable to the excess of the fastest asymptotic inverse clock over $\log_2 3$.

[PR 230, ROOTS][R] gives the fixed-root pressure dichotomy, including some sharp interval in the logarithmic case. [PR 231, DELAY][D] characterizes saturation of the linear upper bound. We use the strict-record estimates of [PR 237, PRESSURE][P] and [TWO_ENTROPIES][E] to locate the transition by a single variational test and identify the macroscopic pieces of families attaining it. First arrivals remove any contamination of that test by repeated laps. The test leaves open which curve applies at one.

## 1. Statement

All logarithms and entropies use base two. Put
$$
 \gamma=\log 3,\quad \beta=.54,\quad h=1/\beta,\quad
 a_0=1/.50616,\qquad
 F(u)=u\log u-(u-1)\log(u-1)-\gamma\quad (u>1).
$$
Thus $\gamma<h<a_0<2$. Use the tangent
$$
 J_v(u)=F(v)+(u-v)F'(v)
             =u\log(v/(v-1))+\log(v-1)-\gamma.
$$
In particular $J_2(u)=u-\gamma$.

Starting at $y_0=y$, one inverse gap e sends $z$ to $(2^e z-1)/3$ if integral, for $e\ge1$. Its raw inverse steps are $e-1$ doublings followed by one odd inversion. Write $y_i$ for the successive values after gaps and $T_i$ for cumulative gap totals. The forward map on individual dates is $T(2x)=x,\ T(2x+1)=3x+2$. Fix either rule throughout.

* **Visits** allow every legal word.
* **First arrivals** require all states at positive inverse dates through the end to differ from y, including intermediate doublings.

Let $N(n,t)$ count such words of n gaps with total exactly t. One can require $y_n$ prime to three or omit this requirement. Define
$$
 b=\liminf_{n\to\infty}\frac1n\min\{t:N(n,t)>0,\
                       \text{with the unit requirement}\}.
$$
Then $\gamma\le b\le1/\theta_*<h$, where $1/\theta_*$ is the zero of F. There is a number $v\in[h,2]$ computed in §2, satisfying
$$
                 2-v\asymp b-\gamma.                              \tag{1}
$$
The constants are absolute. For **every** integer sequence $t_n/n\to a\ge a_0$ with a finite,
$$
 \boxed{\displaystyle
 \limsup_{n\to\infty}\frac1n\log N(n,t_n)=
 \begin{cases}
          F(a),&a\ge v,\\
          J_v(a),&a<v .
 \end{cases}}                                                     \tag{2}
$$
Use $\log 0=-\infty$. The first line is an actual limit. If $v\ge a_0$, the second line holds down to **every** $c_*<a<v$, for a contact clock $b\le c_*\le h$ in §2. In particular a departure at any $a\ge a_0$ forces the same linear formula on a full interval extending past h. Counts with the budget $T_n\le t_n$ have the same rates in these ranges.

For the two rules at a given y, the following three conditions are equivalent.

1. $v=2$ for either rule.
2. $b=\gamma$ for either rule.
3. The first arrival times $\tau_y(x)$, restricted to starts that ever reach y, have unbounded ratio to $\log(2x)$.

In this case $c_*=\gamma$ and the linear formula holds at every $\gamma<a<2$. The precise effect of repeated laps is computed in §5. In particular, at $y=1$, this detects long **finite** paths even if there are other basins.

## 2. Measuring the tangent

Require a unit at the end of each prefix used here. Write $W(j,t)$ for the count under the chosen rule, with the additional restriction
$$
              T_j-hj\le T_i-hi\qquad(0\le i\le j).                \tag{3}
$$
Include the empty prefix. At $c\in[\gamma,h]$ write $w(c)$ for the upper limit of $j^{-1}\log W(j,t)$ along $j\to\infty,\ t/j\to c$. Equivalently take the supremum of subsequential limits on nonempty rows, using $-\infty$ for empty support. This is upper semicontinuous, with every finite value attained along a sequence, by diagonal selection and the elementary upper bound $2^{hj}$ on total words.

We have
$$
 b=\min\{c:w(c)>-\infty\},\qquad
       0\le w(c)\le H_2(\beta)(c-\gamma)
                   \quad\text{on this support}.                 \tag{4}
$$
Here $H_2$ is binary entropy. Define
$$
 \Phi(v')=\max_{\gamma\le c\le h}\{w(c)-J_{v'}(c)\},
                      \qquad h\le v'\le 2 .
$$
If $\Phi(h)<0$ put $v=h$. Otherwise take the unique zero v on $[h,2]$. At this zero call all c with $w(c)=J_v(c)$ **contacts**, and let $c_*$ be their minimum. This minimum is defined whenever $v\ge a_0$. The maximum is also a pressure on a finite set at each j,
$$
       \Phi(v')=\limsup_j\frac1j\log
                \sum_{t\le hj} W(j,t)2^{-jJ_{v'}(t/j)} .         \tag{5}
$$
The polynomial number of totals proves (5). Neither the definition nor (5) involves the unrestricted row counts.

Here is a proof of (4). First $0<y_j\le y\,2^{T_j-\gamma j}$. Thus $b\ge\gamma$. The upper bound $b\le1/\theta_*$ follows by the supplied lower bound of [TILT §5](../coordinator/TILT.md) at every slope above $1/\theta_*$. For first arrivals first take a fixed large legal inverse gap giving a unit $z\ne y$, chosen off the cycle of y if there is one. Such gaps exist by working modulo nine and letting the length grow by multiples of six. Their intermediate doublings exceed y. Every continuation avoids y, since a return to y after passing z would make them both periodic. Use the same supplied lower bound at z. Now split minimizing words along a sequence attaining b at the **last** minimum of $T_i-hi$, allowing date zero. The remainder, if any, has slope greater than h. The prefix thus has length at least a fixed positive fraction of n and mean at most $b+o(1)$, so its mean tends to b by the definition of b. This also proves the support claim.

At given $j,t,y$ the positive starts $x=y_j$ determine their words by forward iteration, even when y is even. Reversing (3), the first k full forward gaps have total at most $hk$ for $k\le j$. Put $m=\lfloor\log y+t-\gamma j\rfloor$. Then $1\le x<2^{m+1}$. For large j, $0\le m\le t$ when the row is nonempty, and at least $\lfloor m/h\rfloor$ of the first m departures are odd. Those parity patterns occur at most twice apiece in this interval, by the parity bijection modulo $2^m$. Thus the log count is at most $m H_2(\beta)+O(\log(2+m))$. This proves (4).

The tangents $J_{v'}(c)$ increase strictly with $v'\ge h$ for each $c\le h$, since the derivative in $v'$ is
$$
                       (v'-c)/(v'(v'-1)\ln 2).
$$
Consequently $\Phi$ is continuous and strictly decreasing, and (4) gives
$$
 -(b-\gamma)\le\Phi(2)\le -(1-H_2(\beta))(b-\gamma).
$$
This proves all the assertions defining v. The derivative above is bounded and has a uniformly positive lower bound for $(h+2)/2\le v'\le2$. The two-sided comparison (1) follows by integration when v is in this last interval. Below it, $\Phi(2)$ is bounded away from zero by integrating over that interval and using $\Phi(v)\le0$. Both sides of (1) are then bounded above and below by positive constants.

To check the first-arrival criterion, suppose first that $\tau_y(x)/\log(2x)$ is unbounded. On paths through first arrival, the exact identity for the number q of odd steps and total length t is
$$
 t-\gamma q=\log(x/y)+
        \sum_{0\le i<t,\ T^i x\ {\rm odd}}\log(1+1/(3T^i x)).
$$
All the states are distinct, so the sum is $O(\log(2+t))$ by the harmonic series. Thus $q\sim t/\gamma$. Remove initial halvings to reach an odd start, and if it is divisible by three remove one odd step and the following halvings. This discards $O(\log(2x))$ steps and leaves an odd unit launch on the sequence in question. Its path to y gives an inverse word with total per gap tending to $\gamma$. Conversely, if visits have $b=\gamma$, take words attaining it asymptotically. Their launches satisfy $\log(2x)=o(n)$. If y is periodic, each repeated lap contributes a fixed strictly positive amount to the displayed sum, so only $o(n)$ dates occur after first arrival. First arrival takes $(\gamma+o(1))n$ steps. The inclusions between the two rules prove all the equivalences.


## 3. Why one tangent suffices

Let $B_z(l,s)$ count words of l gaps of total s at a unit z satisfying $T_i>hi$ at each nonempty prefix. The strict record theorem [PRESSURE][P], with [TWO_ENTROPIES][E], gives for each fixed $d\ge a_0$ and uniformly over z,
$$
                \log B_z(l,s)\le l J_d(s/l)+o(s).               \tag{6}
$$
It suffices to apply that theorem at bit bias $1/d$ since strictness in gap order is exactly strictness in inverse bit order. The bit tangent times s is $l J_d(s/l)$. Conversely for $l\to\infty,\ s/l\to d\ge a_0$, the log count is $l F(d)+o(l)$, even requiring a unit end. This uses the **gap-word construction** in [PRESSURE §5][P]. The initial extra doublings there enlarge the first gap. Equivalently one may use the construction of TILT §5, raising the fixed initial gap enough to keep the score positive within each bounded block, and using blocks of positive net score. These are the only exponential estimates imported for the strict words.

Use a unit end in the upper bound first. Fix $d\ge\max(v,a_0)$. Split each word at the last score minimum as in §2, recording the cut position j and total r through it. The prefix is counted by W, the remaining $n-j$ gaps by B at the new state. By the definition of $\Phi$ and its sign, uniformly for prefixes with $j\le n$,
$$
                 \log W(j,r)\le jJ_d(r/j)+o(n).
$$
This follows immediately by compactness for $j\to\infty$ and by bounded cost at bounded lengths. The empty contribution to the exponent is zero. Apply (6) to the remaining suffix and add the affine exponents. For bounded totals in (6) allow a bounded cost. Summing over the polynomial number of cuts and prefix clocks gives
$$
               \log N(n,t)\le nJ_d(t/n)+o(n)
                           \qquad(t=O(n)).                       \tag{7}
$$
Dropping the unit requirement costs at most a sum of the corresponding unit counts with $n-1$ gaps at smaller totals, by removing the final gap. Since $J_d$ is increasing this preserves (7). Summing over budgets preserves it too.

If $a\ge\max(v,a_0)$ take $d=a$ for the upper bound. The lower bound follows from the strict supply, with one fixed initial gap as in §2 for first arrivals. This proves the limit in (2). For $v\ge a_0$ take $d=v$ in (7) and fix any contact $c<a<v$. Use a sequence $j\to\infty$ of weak prefixes with $r/j\to c$ and log count $jJ_v(c)+o(j)$. Choose n nearest to
$$
                         j(v-c)/(v-a).
$$
Then $(t_n-r)/(n-j)\to v$. From **each** of the terminal units of these prefixes append the strict supply of $n-j$ gaps and total $t_n-r$. For first arrivals a long admissible prefix is off the cycle if y is periodic, since it has already avoided a complete lap. Otherwise there can be no return in any case. Thus every such suffix is allowed. The resulting words have log count at least
$$
             jJ_v(c)+(n-j)F(v)+o(n)=nJ_v(a)+o(n).
$$
This proves the claimed upper limit for every indicated sequence. No assertion of a limit on the linear part follows from the contact argument.

## 4. Structure of families attaining the exponent

Take exact totals with $t_n/n\to a\ge a_0$. Use the uniform law on **any** sequence of subfamilies whose log counts attain the right side of (2) up to $o(n)$, passing to subsequences if necessary. Write $d=\max(a,v)$. The following statements hold outside a fraction exponentially small in n for each fixed positive tolerance.

* For $a\ge v$, the last-minimum prefix has $o(n)$ gaps.
* For $a<v$, the pair consisting of the prefix mean clock and the fraction of gaps in the prefix approaches the compact set
  $$
                  \{(c,(v-a)/(v-c)): w(c)=J_v(c)\}.
  $$
* The remaining strict suffix has mean clock tending to d. On each interval of at least a fixed positive fraction of n raw dates in this suffix, the frequencies of every fixed finite list of parity words approach the Bernoulli law of bias $1/d$.

In particular if the finite first-arrival ratios at y are unbounded and $a_0\le a<2$, the prefix fraction tends to $(2-a)/(2-\gamma)$, and its mean tends to $\gamma$. At its end the inverse state has log size $o(n)$ and the number of possible prefixes on the concentrating scale is $2^{o(n)}$, by (4). The strict remainder is fair on every macroscopic interval. In the case $v=2$ all these assertions continue to hold at $\gamma<a<a_0$ for unit ends by the same proof below, now using $d=2$.

To prove this, take any violating sequence of probability $2^{-o(n)}$, fixing j and r as before. Take limiting length fractions and limiting slopes as available. Except for an empty suffix in the extended range, the suffix counts are bounded by (6) whether or not units are required. For $a\ge a_0>h$ the prefix cannot be the entire word. A suffix of $o(n)$ gaps has $2^{o(n)}$ possibilities at total $O(n)$, by compositions. This would lose a positive rate against (7) if it occupies a positive fraction of dates, as $J'_d>0$. Otherwise $a\le h$ would be necessary and the full prefix would have to make contact at $a$, which is impossible in the extension where the only contact is $\gamma<a$. Thus the remaining suffix occupies a positive fraction of gaps. Equality in (6) forces mean d and all the stated macroscopic frequencies by the strict equality rule [PRESSURE §§3–4][P] and [TWO_ENTROPIES §4][E]. More explicitly, a sequence of strict suffixes violating this rule with no exponential loss could be selected at a single incoming state for each n by taking the largest suffix count over the prefixes, contradicting that uniform rule. A positive prefix fraction forces its limiting mean c to satisfy $w(c)=J_d(c)$. For $a\ge v$ a positive such fraction is impossible since $c\le h<a=d$. For $a<v$ it is necessary and the total clocks give precisely the displayed fraction. This proves the fixed-tolerance claims. For a statement with a vanishing tolerance one may narrow it sufficiently slowly.

## 5. Removing laps exactly

When y is nonperiodic the two rules coincide. Suppose y is periodic with least shortcut period L and q odd departures per period. Put $c_{\rm lap}=L/q>\gamma$ and
$$
       v_{\rm lap}=\min\{d\in[h,2]:J_d(c_{\rm lap})\ge0\}.
$$
Then the v parameters defined in §2 obey
$$
           v_{\rm visits}=\max(v_{\rm first},v_{\rm lap}).
$$
In particular laps around the standard cycle have no effect on v.

For each $d\in[h,2]$, the condition $d\ge v$ is exactly $\Phi(d)\le0$. It passes from visits to first arrivals. It also implies $J_d(c_{\rm lap})\ge0$ trivially if $c_{\rm lap}\ge h$, since $J_d(h)\ge F(h)>0$. Otherwise follow the raw inverse cycle repeatedly, cutting at the last minimum of the score
$$
                \text{number of steps}-h\,\text{number of odd inversions}.
$$
The score change over a lap is negative. These cuts therefore fall within a bounded number of dates of the end and occur just after an odd inversion. They give words counted by W of slope tending to $c_{\rm lap}$, so $J_d(c_{\rm lap})\ge0$ is necessary here as well.

For sufficiency remove all complete initial inverse laps from a visit counted by W. The remaining word, if nonempty, ends in an odd inversion and satisfies the first-arrival rule. Its last date still minimizes the score on the remaining word, since the minimum over gap boundaries was also the minimum over raw dates. This includes an even y, where cutting off laps may split a gap. Each removed lap contributes $qJ_d(c_{\rm lap})\ge0$ to the affine budget. The first-arrival bound on W controls the remaining word with a sublinear error, uniformly over its length up to j by compactness. Summing over the at most $O(j+1)$ lap counts gives $\Phi_{\rm visits}(d)\le0$ as required.


[Tangent checks](tangent_check.py) verify the word decomposition and prefix size test for 30,171 gap words through date 24. They do not test the limiting entropy inputs.

[R]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/ROOTS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DELAY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[E]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/TWO_ENTROPIES.md
