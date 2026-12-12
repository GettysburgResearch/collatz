# Size and shape of the reflected first-arrival layers

**PROPOSED written theorem conditional on the entropy inputs below.**
Let $U$ be the shortcut map with $3x-1$, and
$\mathcal A_k$ the positive integers first reaching 1 under U
after exactly k **even** departures, as in [REFLECTION](REFLECTION.md).
Here use natural logarithms. Put
$$
             c=\tfrac12\log(8/3),\qquad b=\log(3/2).
$$
We obtain
$$
          |\mathcal A_k|=\exp(bk+o(k)).                         \tag{1}
$$
For a uniform member u let j count the odd departures strictly
before first arrival. With exponentially small probability of
each fixed deviation, as $k\to\infty$,
$$
      j/k\to1/2,\qquad \frac{\log u}{k}\to c.                   \tag{2}
$$
In the same sense the empirical frequencies of all fixed binary
patterns in the path before arrival approach those for independent
bits of one-probability $1/3$. These are frequency statements
on whole words, with no claim of independent conditional
probabilities at a specified date.

Consequently, in (1) of REFLECTION at $a=1$ and $n\ge4k$, all
but an exponentially small fraction of the grade-k inputs y
have displacement
$$
             3^k(x+1)-y = \exp(ck+o(k)) .
$$
The first meeting at equal dates occurs after $(3/2+o(1))k$
steps. In fact if U reaches 1 early, its later steps are odd.
At any earlier meeting of y with x their remaining parities
agree, so the even count is already k and (2) there gives a
hit of 1 on the reflected side. The converse follows from
the same identity since there are no later evens.

We use [PR 231, MULTIPLICITY §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
for exact clocks at the trit unit $-2$, and the proposed entropy
proof of [EXCURSIONS §§1–4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EXCURSIONS.md)
for the upper bound. The latter theorem assumes a positive
ordinary target. The point of the argument in §1 here is to
replace that assumption. The sign affects the estimate at the
beginning of a removed interval.

## 1. A signed inverse tree with no short returns

For $k\ge1$ the last step on first arrival is $2\mapsto1$,
since the only odd predecessor is 1. Read backwards from 2.
At the j successive odd predecessors let $g_i\ge1$ be the
numbers of shortcut steps taken since the preceding cut and
$x_i$ the new positive state. Thus
$$
       x_0=2,\quad x_i=(2^{g_i}x_{i-1}+1)/3,\qquad
                  \sum_{i\le j} g_i \le j+k-1.
$$
All intermediate states are at least two and distinct, since
2 first arrives at the fixed point on the next step.
All odd predecessors are odd by the formula and each predecessor
needed for further odd extension must be a unit. Every legal gap
word at the signed target $-2$, including a possibly nonunit
last arrival, determines **one** input at given k, by filling
the remaining $j+k-1-\sum_i g_i$ places with even inverse
steps. The actual first-arrival word recovers this encoding.

Write $S_i=(\sum_{r\le i}g_r)\log2-i\log3$. We have
$$
       \log x_i = \log 2+S_i+
              \sum_{r=1}^i -\log(1-1/(3x_r)).
$$
The sum is $O(\log(i+1))$ by distinctness, so
$S_i\ge-O(\log(j+1))$ for the whole word.
In EXCURSIONS (3), (4) replace the one possible initial
subtraction by $O(\log(j+1))$. The bound on the number of
removed intervals, based on nested or disjoint score returns,
is unaffected. For the rank bound, at any return interval
$[i,l)$ on which all intermediate scores exceed $S_l$, one has
$$
       x_l=e^{S_l-S_i}x_i+
                        \tfrac13\sum_{r=i+1}^l e^{S_l-S_r}.
$$
Once the length, clock and $x_i$ are fixed, the final term lies
in an interval of length at most $(l-i)/3$. Thus its integer
endpoint costs the same rank as in the positive case.
The endpoint still determines the gap word, either by forward
iteration for the known number of steps or by successive binary
valuations. All ternary states in the entropy argument are taken
with **minus** sign, so the trit update and the stationary input
in EXCURSIONS are unchanged. The initial subtraction divided
by j tends to zero. These are the only modifications to the
retained-index argument. In particular the bound there applies
with
$$
 G(a)=
 \begin{cases}
     a\log2-\log3,&\log_2 3\le a\le 2,\\
     a\log a-(a-1)\log(a-1)-\log3,&a\ge2.
 \end{cases}
$$
For a gap budget $aj+o(j)$ the log count is at most
$jG(a)+o(j)$, with no paths eventually if $a<\log_2 3$.
For equality at $a=3$, the clock per gap tends to three
and the empirical gap frequencies approach those of independent
geometric gaps of mean three, also with the relaxed last unit
by the deletion argument there.

## 2. The count and the location of the starts

Only $0\le j\le3k$ occur by [the Lean deadline](Reflection.lean).
As $j/k\to0$ the bound $\binom{k+j}{j}$ suffices.
Along any other convergent subsequence with $j/k\to r>0$
use the budget with $a=1+1/r$. The upper exponent relative to k
is at most
$$
                  G(a)/(a-1)\ \le\ b.
$$
Indeed the line $(a-1)b$ is tangent to the second branch at
three and above the first branch on its entire domain.
Equality is possible only at $a=3$.
For the lower bound take $j=\lfloor(k-1)/2\rfloor$ and exact
total clock $3j$, which fits. MULTIPLICITY gives at least
$\exp(jG(3)-o(j))$ distinct words with final unit, proving (1).

For every fixed positive deviation in $j/k$ there is a strict
exponential loss by compactness and the polynomial number of
choices of j. The same holds for any fixed gap-frequency test
and for the fraction of remaining even inverse steps. Otherwise
one could restrict to at least $\exp(bk-o(k))$ violating starts
with common j, where equality at $a=3$ applies. For the binary
patterns, cut at consecutive ones and read the gaps in physical
order, reversing the gap order. The contributions of gaps longer
than a fixed cutoff to the total length have arbitrarily small
fraction outside an exponentially small exception, by convergence
of the total clock per gap and of the truncated mean. A fixed
binary pattern starting in a shorter gap needs only that gap
and a fixed finite number of following gaps. Thus the limiting
frequencies are those of the stationary concatenation of
geometric gaps, equivalently independent trials with success
probability $1/3$.
Finally
$$
                   \log u=(j+k)\log2-j\log3+O(\log(k+1))
$$
by the same product identity including the final even step
and the initial evens. This proves (2).

## 3. The initial grades in a synchronized row

Use the two hypotheses of [REFLECTION §2](REFLECTION.md) for a
group of grades through K, allowing any $k\le K$ tending to
infinity. The estimates
$$
    N_t(k)=\exp(bk+o(k)),\qquad
    \frac{\log(3^k(m+1)-y)}k \to c
$$
are uniform in these groups. In the second formula draw y
uniformly from that grade, with the same exponential interpretation
for fixed deviations. Indeed the count lies between
$|\mathcal A_k|$ and $\sum_{e\le k}|\mathcal A_e|$.
The sum up to $(1-\delta)k$ is exponentially negligible for
every fixed $\delta>0$. Apply (2) to the remaining layers in
the exact disjoint formula REFLECTION (5). This yields a
displacement exponent in addition to the count. The assumptions
on the groups are essential here. This argument says nothing
about the entire row at a fixed date without those assumptions.

The check through even count 22 in
[test_reflection.py](test_reflection.py) concerns only the finite
tree. A limit for $(2/3)^k|\mathcal A_k|$ is open in this note.
