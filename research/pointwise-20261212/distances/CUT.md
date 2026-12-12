# Separation at the end of a fourfold run

**Proposed computer-assisted theorem.** Let $S$ be large. Start with
all positive odd integers x and take n successive odd transitions
$2^{a_i}x_{i+1}=3x_i+1$. Retain those staying in $[S,4S)$ through
the last state. Fold each **terminal** odd value y to $Y=cy\in[2S,4S)$
with $c\in\{1,2\}$. Count distinct terminal labels, allowing arbitrary
multiplicity of preimages. Write $\gamma=\log_2 3$.

* If $n\ge 5000$, any interval of length $2^{24}$ contains at most
  **two** terminal labels, for all sufficiently large S. This part
  uses no irrationality exponent.
* Use the external input $\|h\gamma\|\ge h^{-2-o(1)}$ as $h\to\infty$,
  for example the bound on the irrationality exponent stated in
  [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
  If
  $$
            n\ge S^{(2\gamma-3)/\gamma+\epsilon}
  $$
  for any fixed $\epsilon>0$, each such interval contains at most
  **one** label. The exponent before the $\epsilon$ is about 0.107211.
  Section 5 gives a further source-qualified reduction to 0.064327,
  using the sign recurrence of PR 229.

Neither assertion requires a cycle, a fixed initial integer or
alignment of the input schedules. In particular they concern different
ordinary trajectories. Distances greater than the displayed constant
remain possible. This result does not exclude an isolated high orbit.

## 1. A finite test at one rotation phase

Use [the backward setup](SECTIONS.md) with $\alpha=\gamma-1$. For now
assume common windings $b_j=1+\lfloor u_j+\alpha\rfloor$,
$u_{j+1}=\{u_j+\alpha\}$. From the later to the earlier date we have
$$
               2^{b_j}Y_j=3Y_{j+1}+c_{j+1}.
$$
Take a pair ordered from lower label to upper. Their positive distance
obeys the rounded law $d_{j+1}=R_{b_j}(d_j)$. The remainder
$$
           w_j=2^{b_j}d_j-3d_{j+1}\in\{-1,0,1\}
$$
is the upper tag minus the lower tag at date $j+1$. At $b_j=1$
neither tag can increase, because
$a=b_j+\log_2 c_j-\log_2 c_{j+1}\ge1$ on the corresponding forward
edge. Thus at every such date after the first,
$$
                             w_{j-1}w_j\ge 0 .                     \tag{1}
$$
Moreover if either signed difference is nonzero they jointly determine
both tags at both dates. [Triangle.lean](Triangle.lean) checks these
implications and the parity obstruction for a triple.

Consider a block of 384 transitions ending at a phase
$$
                       u\in I=[0,485-306\gamma).
$$
Its windings, read from the last edge to the first, are
$\lceil t\gamma\rceil-\lceil(t-1)\gamma\rceil$, $1\le t\le384$.
Indeed the first interior breakpoint for the past is the smallest
$\{t\gamma\}$ for $1\le t\le384$. More precisely the past winding
sums are $\lceil t\gamma-u\rceil$, so the required interval must end
no later than this positive minimum.

The enumeration [Bound.cpp](Bound.cpp) tests every
$1\le d_{\rm in}\le 2^{32}$ against (1) on this one schedule. Exactly
11 inputs pass. The possible final values are
$$
                              5,\quad 9,\quad 117.                 \tag{2}
$$
Here and below the tests outside Lean are part of the numerical
evidence. To see how the enumeration works, a chunk of eight roundings
has the same remainder string after adding a multiple $z3^8$ to the
input. The output then increases by $z2^{\sum b}$. Thus a table on
6561 residues suffices per chunk. Both the within-chunk tests and
the test at the first member of a chunk are performed. For any h
consecutive steps, a product of the factors $2^{b}/3$ is at most
two by the rotation formula. Rounding costs at most $1/3$ at a step.
Consequently
$$
                         d_h\le 2d_0+2h/3.                         \tag{3}
$$
This bounds the chunk table arithmetic and the 64-bit run.

## 2. What survives the test

At every position of a sufficiently long common calendar with
initial distances at most $2^{28}$, a visit to I occurs between
dates 384 and 2431, by the gap test below. At that visit the
preceding 384 steps have starting distances at most $2^{32}$ by (3).
Hence three paths are impossible, since all three distances would
be odd. For a pair, after that visit its distance is forever one
of the three following step functions of u, until the common
calendar ends.

Use the h+1 cells cut on $[0,1)$ by $\{j\alpha\}$ for $0\le j\le h$,
listed in **increasing angle**, with left endpoints included. The
cell values are given here in that order.

| h | Values |
|---|---|
| 2 | 5, 4, 3 |
| 4 | 9, 8, 7, 6, 5 |
| 28 | 117, 113, 111, 108, 105, 104, 100, 99, 96, 93, 92, 89, 88, 85, 83, 81, 79, 78, 75, 74, 72, 70, 69, 67, 66, 64, 62, 61, 59 |

Each satisfies (2) of [the distance theorem](SECTIONS.md) and is
constant on I. Determinism now proves the claim.

For each $b_j=1$ pair the remainders at $j-1,j$, ignoring the two
edges of a finite word at bounded cost. Such pairs are disjoint since
$\alpha>1/2$. A pair allows at most three tag patterns on the upper
path when both remainders vanish and just one otherwise. A remaining
singleton allows at most two patterns when its remainder vanishes and
one otherwise. The frequencies of the free letters are as follows.

| Initial profile value | Singletons | Pairs |
|---|---:|---:|
| 5 | $2\gamma-3$ | 0 |
| 9 | 0 | 0 |
| 117 | $12\gamma-19$ | $24\gamma-38$ |

These are lengths of finite unions of intervals. The count on
any m consecutive steps equals m times this frequency plus $O(1)$,
since both endpoints of every interval belong to the orbit of
zero under the rotation. Indeed the visit indicator to $[0,\{j\alpha\})$
minus its length is $\{u-j\alpha\}-\{u\}$ and hence telescopes with
bounded error for each fixed j. Translate to obtain the other intervals.

[Cut.py](Cut.py) verifies the ceilings, coverage, profiles and table
of frequencies using integer comparisons. The order suggested by fixed
point positions is always checked with integer powers of two and
three. The profile relations and paired tests are constant between
the listed breakpoints. The maximum gap on the first 2048 points
is smaller than the length of I.

## 3. Different schedules and a possible wrap

Suppose two or three terminal labels are within $2^{24}$ of one
another. Take their last T transitions, with $T=5000$ in the first
claim. In the second take $T=\lfloor S^\beta\rfloor$ where
$(2\gamma-3)/\gamma<\beta<0.12$ and $T\le n$. At backward date j
write $u_j^*=\{-\log_2(Y_j/(2S))\}$ for each path. Using the exact
backward identity gives, modulo one,
$$
  u_{j+1}^*=u_j^*+\alpha+\log_2(1+1/(3x_{j+1})).
$$
Here $x_{j+1}$ is the earlier odd value, and the last term is in
$(0,1/S)$. For a reference rotation starting at the first path's
terminal phase, every phase differs from it by at most
$(2^{24}+j)/S$ on the circle. At most one reference date is
within $(2^{24}+T)/S$ of zero. This follows from irrationality
for fixed T and from $T^{-2-o(1)}\gg T/S$ in the growing case.

Delete that date if present. On each remaining interval the phases
lift to $(0,1)$ with the same successive wraps as the reference,
so the windings of **all** paths are its windings. In particular
the order is preserved there. Distinct terminal odd values guarantee
distinct labels at every earlier date by the forward map.

Each interval starts with diameter at most $2^{28}$. This is immediate
for the first one starting at date zero. For a restart after the
deleted date, if the preceding interval has fewer than 2432 dates,
the individual phase error bound at the restart and the derivative
bound $4S\log 2$ for the folded label give diameter at most
$8\log(2)(2^{24}+2433)<2^{28}$. Otherwise a triple is already
impossible, and for a pair the last diameter before the deletion is
at most 117 by §2. The two extra transitions cost at most $2/S$
in pairwise phase error in addition to $117/(2S\log 2)$. Since at
the restart the paths lift on the same side of the reference,
this bounds the ordinary angular difference as well. All phase
differences here use the same integer lifts on the retained dates.

A surviving interval has at least $T/2$ dates, which proves the
first claim. In the second claim retain a longest interval and
discard its initial 2432 dates. This leaves $\gg T$ dates with
one fixed profile for the pair.

## 4. Counting short tag strings

On a consecutive word of m dates on this remaining interval, there
are $O(m+1)$ possible patterns for the calendar, the distance
profile, the locations of the free letters and all forced tags.
Indeed all are determined by the phase on a partition with $O(m+1)$
endpoints. By the table, for each pattern the number of possible
strings on either path is at most
$$
                    2^{(2\gamma-3)m+O(1)}.
$$
In the last row we used
$(12\gamma-19)+\gamma(24\gamma-38)<2\gamma-3$.

Take $m=\lceil\log_3(16S)\rceil$. With m transitions, the m
remainders' corresponding **individual tags** on one path and
the calendar determine its label at the most recent end.
Indeed $3^m$ divides the difference of two such labels, by
subtraction of the backward equations and coprimality. This
is larger than $4S$. Labels on each path are distinct over
the interval, since repetition would give
$\|j\gamma\|\le T/S$ for some $1\le j\le T$. Therefore
$$
 T\ll (m+1)2^{(2\gamma-3)m}
        = S^{(2\gamma-3)/\gamma+o(1)} ,
$$
a contradiction.

## 5. Optional improvement using sign recurrences

Use in addition the proposed argument of
[PR 229, Parity Rank §§1–6](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PARITY_RANK.md),
including [Dobrowolski's lower bound](https://doi.org/10.4064/aa-34-4-391-401)
on Mahler measure. In this section the exponent in the second claim
can be replaced by
$$
               \frac{3(2\gamma-3)}{5\gamma}=0.06432644\ldots.
$$

Repeat §3 with $\beta$ strictly between this exponent and $0.07$,
with $T\le n$. In the long remaining interval take the **upper**
of the two folded paths. It stays in a strict range of ratio below
four in its physical odd coordinates. Indeed as the reference phase
tends to 1 from below, the incoming remainder for each profile is
$-1$. This follows from (3) of [the distance theorem](SECTIONS.md),
since the common input is 1 modulo three. Thus the upper tag is 1
in a fixed left neighborhood of 1. An odd value within a sufficiently
small fixed relative margin of S would have tag 2 and actual phase
in that neighborhood, since $u=\{-\log_2(Y/(2S))\}$. At the exact
endpoint $Y=2S$ the date would have been deleted. The retained
phases lift on the same side as the reference, at distance $o(1)$.
This proves a range $[s,Rs]$ with $s\asymp S$ and fixed $R<4$.

Read that path forward and take
$r=\lfloor S^\lambda\rfloor$ with $3(2\gamma-3)/(5\gamma)<\lambda<\beta$.
Use the angular packet of Parity Rank §1, consisting of $\gg r$
offsets, and its last common window of
$m=\lceil\log_3(32s)\rceil+2$ tags. Thin to one pattern from §4,
also retaining the original physical windings on the window.
This leaves $\gg r/(m+1)$ offsets. The tags of Parity Rank are
related to the original folded tags by a multiplicative factor at
each date. Keep a most frequent such factor on the first date,
at cost at most three. That factor is then common on **every**
date of the window. In fact the successive ratios of the factors
are powers of two determined by the difference of the two windings,
as the same native forward exponent occurs in both. All fixed
coordinates are therefore common, and the number of variable
coordinates is no larger than for the original tags.

In the last two profiles the full word count from §4 already has
exponent at most $0.051435$, too few for the distinct states on
this packet. For the first profile the surviving words have at most
$k=(2\gamma-3)m+O(1)$ free binary positions. If nonzero ordered
differences were unique, the number M of words would satisfy
$\log_2 M\le (3/5)k+o(k)$. To see this, fix a prefix of
$\lceil3k/5\rceil$ positions. Take one word X uniformly, then
another uniformly in its prefix class. If M exceeds the claimed
bound by a positive exponential factor, the probability that they
agree is $o(1)$ by counting classes. The suffix difference thus
has entropy at least $(1-o(1))\log_2 M$, since a nonzero difference
specifies the ordered pair and each pair has probability at most
$1/M$. Every coordinate has probability at least one half at zero
by conditional independence. Its entropy is at most $3/2$ bits.
This proves the bound by subadditivity, as in
[Prefix Spread §1](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md).
It contradicts our choice of $\lambda$.

So there is a collision of two different unordered pair sums of
the tag words. This is precisely the input of Parity Rank §2.
The segment has length $L\gg T$ with $L/(r(\log s)^5)\to\infty$.
The steps in §§2–5 of that argument apply on the finite segment,
since the packet has a fixed positive margin and a repeated
physical state is impossible. At the start of §6, the two slopes
of denominators at most $4r$ must satisfy
$$
    \min(1,L|\lambda_1-\gamma|)
    \min(1,L|\lambda_2-\gamma|)\ll L/s .
$$
Both factors are at least $\min(1,Lr^{-3-o(1)})$ by the external
irrationality exponent. Their product exceeds $L/s$ by a factor
tending to infinity, since $6\lambda<1$. This contradiction uses
no comparison to a denominator of an actual cycle.

## Reproduction

Run in this directory with Python 3, a C++17 compiler and Lean 4.36.
The integer enumeration and rotation checks are not verified by Lean.

```sh
python3 -B Cut.py
g++ -O3 -std=c++17 Bound.cpp -o /tmp/distance-bound
/tmp/distance-bound
lean Triangle.lean
```
