# All nearby passing words form one merger cluster

**PROPOSED written theorem.** This is a shorter spatial range
than [LISTS](LISTS.md), with a stronger conclusion. We combine
the two-tape Hellinger argument of [PR 192][H] with the
critical walk in [BALLOT](BALLOT.md). Both the observation and
the competition are in the original integer coordinate.

## 1. Statement

Use $\gamma=\log_2 3,\ p=1/\gamma$, $P_n$ uniform on
$\mathcal B_n$ as in LISTS, and the infinite law $P_\infty$
of BALLOT (7). Let X be the start corresponding to the observed
parity tape. At finite n take the representative in $[0,2^n)$.
At infinity use the binary integer given by the parity bijection.
Take any $L=L_n\to\infty$ with $L=o(\sqrt n)$. Define
$$
  \mathcal D_n=\{d\in\mathbb Z:\ |d|\le2^L,\quad
                Q_j(X+d)\ge pj \text{ for }0\le j\le n\}.
$$
There is no truncation at the endpoints of the period.
On the infinite tape take **all** integer d for which the
companion passes through some finite date t and has merged
there, meaning
$$
         Q_t(X+d)=Q_t(X),\qquad T^t(X+d)=T^tX .                    \tag{1}
$$
Call this set $\mathcal D$. In particular $0\in\mathcal D$.
Equality of grades makes (1) an equality of the affine
functions on the whole prefix cylinder. Either representative
of the input may therefore be used to check it.

**Theorem.** The random set $\mathcal D$ is finite with
exponentially decaying radius and
$$
       \mathcal L(\mathcal D_n)\ \longrightarrow\
                      \mathcal L(\mathcal D)
                  \quad\text{in total variation}.                \tag{2}
$$
With probability tending to one **all** competitors in
$\mathcal D_n$ have merged by n. In fact the last first-merger
date is tight, treating an unmerged competitor as date infinity.
Moreover
$$
                    0<P_\infty(|\mathcal D|=1)<1.                \tag{3}
$$
Consequently, for every such growing L, the fraction of passing
starts uniquely identified by their upper $n-L$ ordinary binary
digits tends to this same nontrivial constant. The optimal
probability of decoding the full starting residue tends to
$\mathbb E_\infty(1/|\mathcal D|)$. No rule for typical
passing residues excludes the exceptional high prefix of all
zeroes.

## 2. The comparison at a fixed shift

On an n-bit X word let e denote its successive bits of parity
and f those for $Y=X+d$. At time t the next pair is known to
agree or disagree from the already revealed prefix as in LISTS.
Write $\mathbb Q_d$ for the experiment using a common bit
of probability p of one on agreements, and a fair choice
between the orientations on disagreements. Put $J_t$ equal
to the number of disagreements before t. For every tape,
$$
        \sqrt{\mathbb P(e)\mathbb P(f)}
               =\mathbb Q_d(e)\,2^{-bJ_n},
          \qquad b=-\log_2(2\sqrt{p(1-p)})>0,                    \tag{4}
$$
where $\mathbb P$ is the iid law. Thus a collection of X
words for which both pass has probability under $P_n$ at
most $O(n^{3/2})$ times its weighted mass on the right.
This follows from BALLOT (6) and the lower bound
$2^{-nH(p)}$ on either iid word probability.

We give the required common-run estimate. At date t with
grades i,j the two states, as functions of an unknown integer
lift of the prefix, have slopes $3^i,3^j$. If $i\ne j$ their
difference has slope of binary order
$$
                 v_2(3^{|i-j|}-1)\le2+\log_2 n.
$$
This bound follows by factoring successive squares, since
$3^{2^k}+1$ has order one for $k\ge1$.
Agreement for h more steps is equivalent to equal states
modulo $2^h$. For $h>2+\log_2 n$ this fixes at least
$\lfloor h-2-\log_2 n\rfloor$ further input digits, hence
the same number of parity bits of X. During agreement these
have the iid weights under $\mathbb Q_d$. Conditional on any
such prefix the probability is therefore at most
$p^{\lfloor h-2-\log_2 n\rfloor}$.

At equal grades and before merger, the difference is a
nonzero integer c independent of the lift. Its binary order
is at most $\log_2|c|$. If both paths have passed through t,
the real identity in LISTS gives
$$
         |c|\le 2^{\gamma S_t(X)} (|d|+2t).                        \tag{5}
$$
When considering a merger exactly at a date m the estimates
can be applied to the preceding $m-1$ steps. They require
only passage up to the start of each run and absence of any
earlier merger.

## 3. Elimination of unmerged competitors

Fix a large constant K. Outside $P_n$-probability $O(1/K)$,
the maximum of $S_t(X)$ is below $K\sqrt n$ by BALLOT.
On this event and before merger every equal-grade run has
length at most $h=\lceil(\gamma K+3)\sqrt n\rceil$ by (5).
For any single d the unequal-grade runs exceed h with
$\mathbb Q_d$-probability at most $np^{h-O(\log n)}$.
Otherwise an unmerged tape satisfies
$n\le J_n+(J_n+1)h$. By (4) its weighted probability,
including the possibility of an excessive unequal-grade run,
is $O_K(\exp(-c_K\sqrt n))$. Multiply by $O(n^{3/2})$ and
sum over all $|d|\le 2^L$. This tends to zero. Now increase K.
The maximum event on X was removed only once, before summing.

## 4. Uniform tightness after merger

At any equal-grade merger,
$$
                   d=R_t(X)-R_t(X+d).
$$
For positive d this gives $d\le R_n(X)$. Thus the expected
number of such d above M is $O(\exp(-cM))$ by BALLOT §2.
For negative d the **same expectation** follows by exchanging
the two paths and reducing the new starting point modulo
$2^n$. A common translation by a period preserves the grades
and the equality of states at that equal-grade date. This
proves the uniform radius bound for the merged part.

For any fixed d the probability of first merging at m while
both pass to m is bounded by
$$
                        O_d((m+1)^3 e^{-c m^{1/3}})                \tag{6}
$$
under $P_n$ for $m\le n$ and under $P_\infty$. To check this,
on a merger at m the two iid prefix probabilities coincide.
Their common value is the left side of (4) at m. The prefix
probability under $P_n$ is at most $O(m+1)$ times this
value for $m\le n/2$ by BALLOT §3, and at most
$O((m+1)^{3/2})$ times it for $n/2<m\le n$ by (1),(6)
of BALLOT. Under $\mathbb Q_d$, the conditional chance of
a one on X is p or $1/2$. The probability that $S_t(X)$
exceeds $m^{2/3}$ at any $t\le m$ is at most
$m\exp(-2m^{1/3})$ by the bounded-increment inequality.
The same run argument as §3 with $h=O_d(m^{2/3})$ on the
remaining paths up to date $m-1$ now proves (6). The
infinite bound follows also by prefix convergence.

The merged set restricted to $|d|\le M$ and dates through
a fixed k is a finite prefix observable. Its law converges by
BALLOT (7). First take such finite restrictions in the radius
bound to pass it to the infinite merged set, then increase both
restrictions by monotonicity. Equations (5)–(6), the radius
bound and §3 now give (2) and tightness of the merger dates.

For the aligned observation it remains to remove the event
that the low L digits of X lie within M of either end. For
fixed M the possible residues are prefixes of finitely many
fixed binary integers. Each length-L word has probability
$O((1+L)p^L)$ by BALLOT §3 for large n. Thus the probability
vanishes, after which M may be increased. Every candidate
in the aligned cell has the same posterior weight, proving
the decoding assertions.

## 5. Both strict inequalities

The two starts
$$
                    15231450875,\qquad 15231450879
$$
pass through time 34 with grade 22 and common state
27822043514. Every lift of the first starting residue through
34 digits has this merger at shift four, by (1). This prefix
has positive probability by BALLOT (7). See [Pair.lean](Pair.lean).

For a singleton, condition the infinite experiment on an
initial run of N ones. Its probability is at least $p^N$
by (7). By the exponential radius bound we may restrict to
$0<|d|\le B N$ with conditional error tending to zero, using
a sufficiently large fixed B. Since every passing word starts
with two ones we need only multiples of four.

The reference is $-1$ modulo $2^N$. Run the competitor from
the signed integer $d-1$ for N steps. If it fails, discard it.
Otherwise write m for its even count. Its conditional probability
of ever merging in the infinite experiment is at most
$$
                         r^m,\qquad r=(1-p)/p=\gamma-1.            \tag{7}
$$
Indeed equality of grades requires catching up from m behind.
For large N each considered nonzero d has $m>0$ since a run
of N ones requires $2^N\mid d$. On the cylinders of the
first subsequent grade equality the iid weight of the whole
X prefix equals that of Y, and their $V^-$ factors in BALLOT
(7) are also equal. The map from the X suffixes to the Y
suffixes is bijective at every depth given the initial pair.
The resulting Y cylinders are disjoint since the mapping
preserves prefixes in both directions. Restrict to both
passing. The total probability ratio is therefore bounded by
$r^m V^-(S_N(Y))/V^-(S_N(X))\le r^m$. This also covers any
earlier meeting: an equal-grade merger before N would force
all N bits equal.

To sum (7), put $u=Y+1$, initially d. On an odd departure
from Y the value u is multiplied by $3/2$, and on an even
one it goes to $(u+1)/2$. Suppose u never vanishes through
date N. A run of ones has length at most $\log_2|u|$ at its
start. During the run this logarithm grows to at most
$\gamma\log_2|u|$, and an even step cannot increase it.
Summing the geometric bound on $m+1$ runs gives
$$
       N\le m+(\log_2(BN))(\gamma^{m+1}-1)/(\gamma-1).
$$
Consequently the sum of (7) over these shifts is
$O(N(N/\log N)^{\log r/\log\gamma})+o(1)=o(1)$,
splitting off $m>N/2$ if necessary. Here $r\gamma<1$.

Otherwise $d=-D<0$ and $Y$ reaches $-1$. Write q for its odd
count on first reaching that state. Prior odd states have
absolute value at least three, so their absolute-value
multiplier is at least $4/3$. Hence $(D+1)(4/3)^q\le2^m$.
The affine identity and passage imply $D\le R\le q/3$ at
the hit. Thus $m\ge3D\log_2(4/3)>D$. Summing (7) over
$D=4,8,\ldots$ costs at most $r^4/(1-r^4)<1$.
There is positive conditional probability of no nonzero
competitor for large fixed N. This completes (3).

[H]: https://github.com/GettysburgResearch/collatz/blob/ae48a04cca29abe5fc8273bcda45e7eee0874896/research/astra-sixhour-20261127/transport/HELLINGER.md
