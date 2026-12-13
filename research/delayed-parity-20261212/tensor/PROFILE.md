# The rank of a central parity test across every chronological cut

**PROPOSED.** The lower bound is elementary and applies even after
deleting an arbitrary set of words, provided the remaining set
still has the full exponential size. The only external input for
the application to convergence is the proposed
[short suffix criterion](../harmonic/SHORT_SUFFIX.md), including
its dependencies. For rank stability with two errors we give
the determinant argument from
[OpenAI, Arithmetic tensor geometry, Rank under a norm error and a divisible error](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L440-L520)
in the special case needed here.

## 1. The tensor

Logs are binary except in the choice of suffix length.
Write $T(x)=(3^b x+b)/2$ with $b=x\bmod 2$ and let $q_j(x)$
count odd departures through j steps. Put
$$
              a=\tfrac12\log_2 3,\qquad c=1-a,\qquad R=2^{cn}.
$$
For even n and fixed $B>0$ use the ordinary integers in
$$
                R2^{-B\sqrt n}< x\le R2^{B\sqrt n},
                    \qquad q_n(x)=n/2.                             \tag{1}
$$
Let $E_n$ be **any** subset of positive integers. Mark exactly
those words of n chronological parities realized in (1) whose
endpoint $T^n x$ lies in $E_n$. The word determines the start
uniquely, for the interval has length below $2^n$ for large n
and the words biject with residue classes modulo $2^n$.
Indeed, on a j-step class adding $2^j$ changes $T^j x$ by
the odd integer $3^{q_j(x)}$, proving this fact by induction.

The test tensor is the zero-one array of marked words, one
register per consecutive block. To implement reciprocal sampling
we also use the following variant. For each octave
$2^i\le x<2^{i+1}$ meeting the window put $I=\lfloor\log_2 R+
B\sqrt n\rfloor$. Take a separate copy of the array restricted
to this octave for each $1\le h\le2^{I-i}$, in direct sum over
$(i,h)$, with separate coordinates at every register. Write
$A_n(E)$ for this variant and $D_n$ for $A_n(\mathbb N_{>0})$.
Then
$$
  2^I\!\sum_{\text{marked}}\frac1x\ \le\ \|A_n(E)\|_F^2
       \ \le\ 2^{I+1}\!\sum_{\text{marked}}\frac1x.                 \tag{2}
$$
This costs only $2^{o(n)}$ copies. In this note all estimates
are also valid without that replication except (2) and the
probability application.

Take two nonempty consecutive blocks split at $j=\lfloor rn\rfloor$,
$0<r<1$. Suppose $\|A_n(E)\|_F^2=2^{cn+o(n)}$.
Allow decompositions
$$
 A_n(E)=Z+G+L,\qquad Z\in 2^{-b}\mathbb Z,\qquad
 G\in 2^q\mathbb Z,\qquad b/q\to0,\qquad
 \|L\|_F=o(\|A_n(E)\|_F)                                           \tag{3}
$$
entrywise for the lattice conditions with integers $b\ge0,q\ge1$.
The rank over $\mathbb C$ satisfies
$$
 \boxed{\displaystyle\log_2\operatorname{rank} Z
       \ge n\min(ar,c(1-r))-o(n).}                                 \tag{4}
$$
The lower bound still holds if the array in (3) is first
restricted to **any subset of its ones** with $2^{cn+o(n)}$
entries, using the norm after restriction. For the endpoint
test itself a family with $G=0$, integral Z and the matching
upper bound always exists. In particular the largest exponent
for a single cut occurs at $r=c$ and equals $ac$.

The results can be used along arbitrary subsequences. The
large-size hypothesis is important. At an exponentially smaller
size typicality at all cuts can fail.

## 2. Simultaneous typicality from the ordinary starting interval

Here is the counting input. For a binary word u write
$$
 F_u(z)=(3^{p}z+C_u)/2^m,\qquad
 C_u=\sum_{i=0}^{m-1} u_i 2^i 3^{p-q_{i+1}(u)},
$$
where m is its length and p the number of ones. At fixed m,p
the integers $C_u$ are distinct, by looking modulo $2^{i+1}$
at the first differing bit i. A word u reaches a positive
integer z from an ordinary positive start precisely if
$$
                     z\equiv C_u/2^m\bmod 3^p .                    \tag{5}
$$
The inverse steps $z\mapsto 2z$ and $z\mapsto(2z-1)/3$ preserve
positivity when integral. The congruence forces successive
integrality by peeling from the right, and the recovered
inputs have the requested parities.

For any family of $2^{cn+o(n)}$ marked words as in §1, after
removing a vanishing fraction of entries we have simultaneously
$$
  \max_{i\le n}|q_i(x)-i/2|=o(n),\quad
  T^i x\le2^{c(n-i)+o(n)},\quad
  C_u\le2^{|u|+o(n)}\quad\text{for every contiguous subword u}.    \tag{6}
$$
These conclusions use only the bound $x\le2^{cn+o(n)}$ and
multiplicity at most $2^{o(n)}$ per source. The central grade
is not needed. To see the intercept estimate from the parity
estimate, every final segment of u of length h has at most
$h/2+o(n)$ ones, so the summands of $C_u$ are at most
$2^{|u|-ch+o(n)}$ with $h=|u|-i-1$. The state estimate now
follows from the affine formula.

For the parity estimate start at $t=0$. Suppose the first t
steps already have the estimate through t outside a vanishing
fraction. Here and below little-oh bounds can be chosen
deterministically on that retained set. By the preceding
calculation on this prefix the possible outputs z at t are
at most $2^{c(n-t)+o(n)}$. Each z has at most
$2^{ct+o(n)}$ preimages in the retained set. Indeed at any
grade $p=t/2+o(n)$ the intercepts lie in $[0,2^{t+o(n)}]$
and are fixed modulo $3^p$ by (5). Use injectivity, sum over
the grades and include the permitted multiplicity.

Continue for $m=\lfloor c(n-t)\rfloor$ steps. Each m-bit word
occurs at no more than $2^{o(n)}$ possible z, since it fixes
one residue class modulo $2^m$. For any fixed $\delta>0$
the fair fraction of m-bit words with any prefix deviation
above $\delta n$ is $O(n\exp(-2\delta^2 n))$ by Hoeffding and
a union bound. This costs $o(2^{cn+o(n)})$ in the sense of
a vanishing fraction of our original entries, by multiplying
the exceptional word count by the two multiplicity estimates.
Thus the maximum deviation divided by n through $t+m$ tends
to zero in probability. One can choose deterministic bounds
tending to zero by diagonalization. Iterate any fixed number
of times. The fraction of steps left is then at most
$(1-c)^{\#\text{iterations}}+o(1)$, and their total deviation
is bounded by their number. Taking the number arbitrarily
large proves (6).

A useful implementation detail is to retain separately in
each block words whose internal prefix deviations are at
most $\delta_n n$ for a suitably slowly vanishing $\delta_n$.
For any fixed number of blocks these local masks keep all
but a vanishing fraction of the target. Conversely concatenating
any words passing the masks guarantees the parity and intercept
bounds in (6).

## 3. Extracting an identity matrix

For (4) restrict to both local masks, a common octave-copy
tag if present, and a fixed pair of block grades
$p=j/2+o(n)$ and $q'=n/2-p$. Also fix the endpoint y, which
is at most $2^{o(n)}$ on the masks by (6). This last step
is local at the suffix. Its word determines $y\bmod 3^{q'}$
by (5), so it determines the full y in the allowed range.
The resulting matrix rectangles have disjoint entries and
there are only $2^{o(n)}$ of them. We can select one with
$S=2^{cn+o(n)}$ ones and squared error $o(S)$ in L. Indeed
discard those with more than a suitably slowly vanishing
relative squared error. The discarded target mass is little-oh
of the total by summation, so one of the others has the
required size.

Each prefix gives a label $d=C_u/2^j\bmod 3^p$. Each suffix
has at most one inverse start z for y. Keep columns with a
positive integer z at most $2^{c(n-j)+o(n)}$. These columns
are indexed injectively by z by deterministic iteration. On
a one we necessarily have $d=z\bmod 3^p$. Thus the matrix
is supported in matched blocks labelled by d. The row count
in each block is at most
$M=2^{c j+o(n)}$ by (5), injectivity and (6), and the column
count is at most $N=2^{\max(0,cn-j)+o(n)}$ by spacing modulo
$3^p$. The entries inside matched blocks may be arbitrary
zeros and ones.

Pad each group with dummy coordinates to size M or N,
rounding up to integers. Sample independently one row and
one column in each group. The expected number of surviving
ones is $S/(MN)$ and the expected squared error is $o(S/(MN))$,
including errors on the off-diagonal blocks. Thus some choice
has at least $S/(2MN)$ ones and relative error tending to zero.
For instance maximize the number of ones minus a slowly
diverging multiple of squared error. Keeping just the matching
rows and columns with ones yields an identity matrix of order
$$
                 d'\ge 2^{n\min(ar,c(1-r))-o(n)}
$$
with squared error $o(d')$. All maps are coordinate selections.
Padding is by zeros in every summand.

For completeness, let $B'=I_{d'}-L'=Z'+G'$ denote this
restriction, and put $s=\operatorname{rank}B'$.
Since $L'$ acts identically on the kernel,
$s\ge d'-\|L'\|_F^2=(1-o(1))d'$. Any nonzero minor of
size s has magnitude at most $(1+\|L'\|_F/\sqrt s)^s=2^{o(s)}$
by the root mean square of the singular values. If
$R'=\operatorname{rank} Z'<s$, expansion in rows from $Z',G'$
makes the determinant an integer multiple of
$2^{q(s-R')-bR'}$. Indeed all terms using more than $R'$ rows
of $Z'$ vanish. Hence $R'\ge(1-o(1))s$ in this case as well,
which proves (4). With no norm error and an integral Z, reduction
modulo two alone gives the rank bound on the selected identity.

## 4. Matching upper bound

Use the local masks and classify by the same grade pair, tags
and y. The legal inverse starts z at the suffix are at most
$2^{c(n-j)+o(n)}$. With one column per z this gives the second
term in the minimum. Alternatively the ordinary parity condition
at the join uses just d modulo $3^p$. The remaining condition
on a legal prefix is that
$$
                x=2^j3^{-p}(z-C_u/2^j)
$$
lies in the specified interval, including any octave restriction.
The correction $C_u/2^j$ lies in $[0,2^{o(n)}]$. Thus away
from $2^{o(n)}$ individual z near the two scaled endpoints
of the interval, membership is already decided by z alone.
For these ordinary columns use one outer product per d,
and for the boundary columns one per z, testing the interval
exactly. This costs $2^{a j+o(n)}$ outer products. Summing
over the $2^{o(n)}$ classifications proves the matching upper
bound. The only norm error is from deleting atypical entries.

## 5. What this tests

Take $l=\lceil\ln\ln n\rceil$ and
$E_n=\{y:2q_l(y)-l>l^{2/3}\}$. By
[SHORT_SUFFIX §§3–4](../harmonic/SHORT_SUFFIX.md),
the conditioning mass in reciprocal weights stays bounded
above and below by positive constants and its marked fraction
tends to zero under convergence. In case of any failure this
fraction has strictly positive liminf. Therefore
$\|D_n\|_F^2\asymp 2^I$ by (2). In (3) now require only
$\|L\|_F=o(\|D_n\|_F)$.

* If every positive start reaches one, $Z=G=0$ suffices.
* Otherwise (4) holds for every such approximation at every
  fixed $0<r<1$. The exponent is attained as above.

In particular a saving of any fixed positive exponent on any
one such cut, even along a subsequence of even n, would suffice
for convergence. This reformulation does not establish that
saving. The unmarked reference itself always has the full
profile, so an argument assigning the same bound to all endpoint
predicates cannot work.
