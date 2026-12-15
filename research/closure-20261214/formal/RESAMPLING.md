# Independent pieces almost never fit a flat trajectory

**PROPOSED written theorem.** On an ordinary high segment, read one
binary height of shortcut parities in any fixed number of intervals.
Resample the different pieces from independent dates, each drawn
from the same segment. The chance that these words, in the specified
positions, can all occur on **any** ordinary flat segment with one
more test interval is exponentially small. The starts of the candidate
segments are unrestricted apart from height. No independence of the
parities within any one trajectory is assumed.

This gives a strict entropy gap for **all stationary limits** of
long flat paths, including nonergodic limits. The conclusion complements
[PACKING](PACKING.md), whose strict estimate applies even without
uniform flatness of the path but assumes an ergodic limiting law.
Here the exclusion of a fair Bernoulli component is unnecessary.
We strengthen the group lifts from one-word recovery to bounded
additive relations and use the single-orbit moment bounds of PR 232.

## 1. A finite-scale statement

Write $T(x)=(3^e x+e)/2$ for the shortcut on positive integers,
$e=x\bmod 2$. All logs are binary. Put $X=2^L$,
$\alpha=1/\log 3$, $\rho=H_2(\alpha)<1$ where $H_2$ is binary entropy.
Call a family of segments flat at height $L$ if all their states
including both ends have $\log x=L+o(L)$ uniformly.
Fix $\eta>0$ and let an integer $L$ tend to infinity.
For each $L$ take $P\ge X^\eta$ consecutive launch dates on
one ordinary trajectory. Require flatness from the first launch
up to and including $N=O(L)$ steps after the last launch.
Repetitions are allowed.

Take a sufficiently large **fixed** integer $k=k(\eta)$, and
$m=\lfloor L/k\rfloor$. Specify $k$ pairwise disjoint groups
of observation dates in $[0,N)$, each group consisting of
$m$ dates in a bounded number of intervals. Specify one disjoint
test interval of length $m$. Choose another $L-km$ unassigned
observation positions disjoint from all these sets. The total
is one height of observations, plus $m$ test dates. Cuts may
depend on $L$. The groups and test can occur in any order.

Consider **any** flat family of candidate segments of length $N$,
with an arbitrary number of positive starts. A tuple of $k$
parity words is admissible if some candidate realizes them in the
$k$ specified groups. The extra observations and the test word
are not required to match anything. For $1\le i\le k$ sample
the $i$-th word $W_i$ from the $i$-th group relative to a launch
chosen uniformly among the $P$ dates, with all launches independent.
Then
$$
    \boxed{\displaystyle
       \Pr\{(W_i)_i\text{ admissible}\}
           \ \le\ 2^{-(1-\rho)m+O_\eta(2^{-c_\eta k})L+o(L)}.}       \tag{1}
$$
Here $c_\eta>0$. In particular we can keep $k$ fixed so that
the exponent is at most $-(1-\rho)m/2$ eventually. Each group
can even use its own trajectory, with a common lower exponent
$\eta$ for the lengths. For independent launch laws $p_{ij}$
at dates $j$ on the respective trajectories of lengths $P_i$
multiply the bound by $\prod_i(P_i\sum_j p_{ij}^2)^{1/2}$.

Inputs are the proposed results
[GROUP_LIFTS §§2–5][lifts], [ERASURE_SMOOTHING §§1–3][smooth]
and [RESTRICTION (1)–(2)][rest] at PR 232, with their dependencies.
The first two use the rational Subspace Theorem. The estimates are
ineffective. We give the details transferring the moment estimate,
since mere injectivity of the summands would not suffice.

[lifts]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/GROUP_LIFTS.md
[smooth]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_SMOOTHING.md
[rest]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md

## 2. Relations in one observation group

Partition the candidate segments into $2^{o(L)}$ classes as in
[GROUP_LIFTS][lifts]. Also freeze the fewer than $k$ extra
parities. On each class the state at the test date is, modulo
$2^m$,
$$
                  A+\sum_{i=1}^k Y_i(W_i),                       \tag{2}
$$
where $A$ is constant. Each $Y_i$ is defined on the words in
its group that occur in that class. A block here is a piece
of a fixed common interval partition, cutting at all group
and test endpoints. For a block $j$ of length $\ell_j$ starting
at $t_j$, let $q_j$ count its odds and define $C_j$ by
$$
          2^{\ell_j}x_{t_j+\ell_j}=3^{q_j}x_{t_j}+C_j.
$$
Both $q_j,C_j$ are functions of its word. The $q_j$ are fixed
on the candidate class. Put
$U_i=(x_{t_j}\bmod 2^{\ell_j})_{j\in i}$, over all blocks of
group $i$, with addition coordinatewise in the residue groups.
By the block equation this vector too is a function of $W_i$,
independent of the rest of the candidate.

For every balanced combination $\Delta$ of words in this class
with integer coefficients of bounded total absolute value, we have
$$
      \Delta Y_i=0\bmod 2^m
           \quad\Longrightarrow\quad
      \Delta C_j=0 \ (j\in i)
           \quad\Longrightarrow\quad
      \Delta U_i=0 .                                              \tag{3}
$$
Balanced means that the coefficients sum to zero. For the first
implication retain the short representatives of GROUP_LIFTS (4)
and use its proof of §5 with $\Delta$ in place of a pair difference.
Here is the size check. At fixed small $\epsilon>0$, each
representative has initial entry bounded by $2^{L-\epsilon L}$
and hidden entries bounded by $2^{\ell_j-\epsilon L}$. Their
translation labels are constant in the class. The test entry
determines $Y_i$ by an invertible multiplier modulo $2^m$, so
its combination is a multiple of $2^m$ of size
$O(2^{m-\epsilon L})$ and vanishes. The observed $C_j$'s lie
in fixed intervals of widths $2^{\ell_j-\epsilon L}$ from the
last class refinement of GROUP_LIFTS §5. Taking the combination
of (4) of that proof cancels the translation labels. It gives
its equation (3) with internal set consisting of the hidden
blocks other than the test and the blocks of group $i$.
Their total length is $(N-L)-m+m=N-L$. All entries meet the
required bounds with $\epsilon/2$ in place of $\epsilon$ for
large $L$, absorbing the fixed cost of the combination. Thus
they are zero. Taking $\epsilon$ to zero sufficiently slowly
gives the subexponential class count simultaneously for
combinations of cost at most $2k$. The second implication in
(3) follows by reducing the block equations modulo $2^{\ell_j}$.

## 3. Testing an independent tuple

Fix one candidate class. For each $i$ restrict its sampling law
to words in the domain of $Y_i$ without renormalizing. Denote
the resulting subprobability measure on $Y_i$ by $\nu_i$.
For even $r\le k$, use normalized measure on the finite dual
groups. Expanding the Fourier moment and using (3) gives
$$
  \int|\widehat\nu_i|^r
    \le\int\left|\sum_j p_{ij}\,\chi(U_{ij})\right|^r\,d\chi
    \le X^{\epsilon+o(1)}2^{-m}
                   \big(P_i\sum_j p_{ij}^2\big)^{r/2},              \tag{4}
$$
when $r$ is the least even integer at least
$C_\eta\log(2/\epsilon)$ and $0<\epsilon<1/4$. The vector
$U_{ij}$ uses the $i$-th group's block starts on the sampling
trajectory at launch $j$. Even for a sampled launch outside
the candidate class its vector agrees with every realization
of the same word. In the comparison of moments, dropping the
domain restrictions adds nonnegative terms. The last bound
is [ERASURE_SMOOTHING (7)][smooth] with $D=m$.

Choose $\epsilon$ exponentially small in $k$ with $r\le k$.
Hölder applied to the Fourier inversion of the convolution of
$r$ of the measures bounds each atom by
$X^{\epsilon+o(1)}2^{-m}\prod_i(P_i\sum_j p_{ij}^2)^{1/2}$.
Remaining independent measures can only decrease this maximum.
The omitted weight factors are at least one.

On each candidate, the odd count on the test is $\alpha m+o(L)$.
This follows by taking logs of the shortcut equation, since the
cumulative logarithmic correction on the segment is
$O(N 2^{-L+o(L)})$. There are at most $2^{\rho m+o(L)}$
such parity words. Each gives one residue at the beginning
of the test modulo $2^m$, by the same block equation. Thus (2)
requires the independent sum to lie in a set of at most that
size. A union bound over the classes proves (1).

## 4. Correlation that survives side information

Now choose **one common uniform launch** and let $P_*$ be the
joint law of the observed words on that trajectory. Let $P_i^*$
be its marginals and $Q=\bigotimes_i P_i^*$. All logarithms of
likelihood ratios below are taken on the support of $P_*$.
Use the trajectory itself as a candidate family. With
$b=(1-\rho)/2$ and $k$ large as in §1, equation (1) gives
$Q(\operatorname{supp} P_*)\le2^{-bm}$. Thus
$$
 \begin{split}
 \sum_i H(W_i)-H((W_i)_i)&\ge bm,\\
 P_*\left\{\log(P_*/Q)< bm-u\right\}&\le 2^{-u}
                                      \qquad (u\ge0).
 \end{split}                                                      \tag{5}
$$
These follow by relative entropy after grouping the support into
one event, and by summing the pointwise test. Reordering the
groups or cutting them into disconnected pieces does not remove
this dependence. Even after conditioning all entropies on any
discrete side variable of entropy $o(L)$, the first bound is
$bm-o(L)$, by the entropy chain rule with fixed $k$.

A stronger conditioning statement uses the weighted form of (1).
For **every** subset of launches of relative size at least
$2^{-bm/k}$ take the common launch uniform there, using its own
marginals in $Q$. The extra factor is at most $2^{bm/2}$, so
both bounds in (5) hold with $b/2$ replacing $b$.
Consequently, if a partition into launch classes makes the
$k$ observed words conditionally independent given the class,
every nonempty class has fraction below $2^{-bm/k}$.

## 5. A uniform entropy gap without ergodicity

Consider any sequence of ordinary positive shortcut paths of
length $P\ge X^\eta$ flat at height $L$, with $P$ distinct
departing states. Pass to a subsequence with
$\log P/L\to a$ and with a limiting empirical parity law
$\mu$. Cylinders of fixed lengths are counted along the path,
omitting the last incomplete occurrences. The limit is stationary.
Writing $h(\mu)$ for its entropy rate in bits per shortcut step,
$$
              \boxed{\qquad h(\mu)\ge a+\frac{b}{k} .\qquad}       \tag{6}
$$
Here $k$ may be fixed depending only on $\eta$, increasing it
if necessary to use §1 with length exponent $\eta/2$.
No mixing or ergodicity of $\mu$ is needed.

Indeed take the first $P-2L$ launch dates, use the first $km$
parities as consecutive groups and test at $L$. The joint group
word identifies the launch state modulo $2^{km}$ as before,
leaving at most $2^{o(L)}$ integer lifts by flatness. Thus
its entropy is at least $aL-o(L)$. Each group has entropy
at most $m h(\mu)+o(L)$ in the upper-limit sense. To check this,
fix a block length $d$, split the group into consecutive $d$-blocks
and at most $d$ remaining bits, and use subadditivity. The laws
of all those $d$-blocks converge uniformly to the $d$-cylinder
law since their offsets are $O(L)=o(P)$ from a uniform launch.
Let $d$ tend to infinity after $L$. Combining with (5) proves (6).

The same conclusion holds if the full trajectory can repeat
states, with $a$ replaced by the limiting entropy of its uniform
launch **state** divided by $L$. Removing the last $2L$ dates
changes this entropy by $o(L)$, since the state alphabet has
size at most $2^{L+o(L)}$. On a hypothetical simple trajectory
$x_i=i^{C+o(1)}$ with fixed $C>0$, apply (6) on
$[P/\log P,P]$, taking $L=\lfloor C\log P\rfloor$. Every limit
of the full prefix laws then has entropy at least $1/C$ plus
a strictly positive constant depending only on $C$.

### Scope

Known interval counts already improve the elementary occupation
exponent $\rho$ without entropy hypotheses, for example
[PR 232, DYNAMICS_TWOBLOCK][count]. Equation (6) records a
restriction at the **actual** entropy of a limit, also when it is
small. A flat trajectory may obey (5) through extensive dependence
among its words. We have no argument excluding all such dependence
or controlling arbitrary large changes of height by (1).

[count]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/occupation/DYNAMICS_TWOBLOCK.md
