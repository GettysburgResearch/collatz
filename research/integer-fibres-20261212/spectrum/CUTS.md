# The first-order law of an entire family of nearby starts

**Proposed written theorem with finite Lean checks.** The limit
in [Potential](POTENTIAL.md) extends to the entire pattern of
labels, on a number of inputs as large as $2^{o(\sqrt n)}$.
We obtain a measure on oriented cuts, defined without any choice
of invariant label. It gives both the pattern on the first scale
where a nonconstant label can be seen and the law of the rare
failures of simultaneous counted fusion.

Use the shortcut map T and $\mu=1-\tfrac12\log_2 3$. Take any
nonempty finite family $\mathcal A$ of arms
$$
              x_i=3^{k_i}x+c_i,\qquad k_i\ge0,\quad c_i\in\mathbb Z,
     \qquad L=1+\max_i k_i+\log_2(2+\max_i |c_i|).
$$
Initial effective grades are $k_i$. Add one to an arm's grade
on each odd departure. Work with one common x having independent
fair binary digits. At date t condition on the first t bits,
so each state is an affine function of the unread part with slope
3 to the effective grade. Two arms have fused if these functions
are equal, including their slopes.

For a nonempty proper subset S of the indices, set
$$
    \nu_t(S)=\mathbb E\left[
        \left(\min_{i\notin S}G_i(t)-\max_{i\in S}G_i(t)\right)_+
                     \right],                                    \tag{1}
$$
where $G_i(t)$ is the effective grade. Thus S consists of the
low-grade side of a cut. Write $\|\cdot\|$ for the sum of
absolute masses. Then $\nu_t$ converges to a finite measure
$\nu_{\mathcal A}$ with
$$
 \|\nu_{\mathcal A}\|\ll L,\qquad
 \|\nu_t-\nu_{\mathcal A}\|\ll L\sqrt{\log_2(2t)/t}
                                  \quad(t\ge C L^2).              \tag{2}
$$
Its total mass is at least the expected grade range at **any**
date. The limiting mass separating i from j in either orientation
is their two-arm potential by (1) and [Potential §1](POTENTIAL.md).
For this last identification, if $k_i\le k_j$ use
$h(k_j-k_i,c_j-3^{k_j-k_i}c_i)$, since the lower arm is itself
a Haar input.

Take $x$ uniform on the integers $[2^n,2^{n+1})$, where n is
integral. Let f be a coloring in a fixed finite alphabet with
ordinary color densities $p_a$, invariant under T above some
fixed cutoff. Write $\mathcal L^\circ$ for law restricted to
**nonconstant** outcomes, without renormalizing. For each S
let $P_{S,a,b}$ put color a on S and b on the complement.
With $L=o(\sqrt n)$, allowing $\mathcal A$ to change with n,
$$
 \boxed{\displaystyle
 \left\| \sqrt n\,\mathcal L^\circ((f(x_i))_i)
    - 2\sqrt{\mu/\pi}
       \sum_S\nu_{\mathcal A}(S)
              \sum_{a\ne b}p_a p_b\,\delta_{P_{S,a,b}}\right\|=o(L).}
                                                                    \tag{3}
$$
For instance three or more colors cost $o(L/\sqrt n)$.
For the partition by counted fusion at date n replace colors by
the equivalence classes of identical affine labels. Denote the
law restricted to partitions other than the one-block partition by
$\mathcal Q^\circ_n$. Under the same size condition,
$$
 \boxed{\displaystyle
 \left\|\sqrt n\,\mathcal Q^\circ_n-
       \frac2{\sqrt\pi}\sum_S\nu_{\mathcal A}(S)
                               \delta_{\{S,S^c\}}\right\|=o(L).}     \tag{4}
$$
This assertion uses only the first n binary digits and is exact
in its choice of probability space. It concerns affine labels,
so accidental equality at a single completion of a prefix does
not count as fusion.

### Consequence for a whole ordinary interval

For $\mathcal A=\{x+i:0\le i<2^l\}$, $l\ge1$, every parity
word of length l is realized once on **every** such interval,
by the parity bijection. Hence $\|\nu_{\mathcal A}\|\ge l$.
For $1\le l=o(\sqrt n)$ we therefore have
$$
 \Pr(\text{at least two colors})=
 \left(2\sqrt{\mu/\pi}\,(1-\sum p_a^2)+o(1)\right)
                        \|\nu_{\mathcal A}\|/\sqrt n.              \tag{5}
$$
The probability of at least two colors conditional on failure
of counted fusion tends to $\sqrt\mu(1-\sum p_a^2)$.
To justify this conditional statement, possible changes below
the fixed cutoff before n cost $o(n^{-1/2})$. Indeed in the
first n binary digits each individual arm has a fair parity word.
Through $n/2$ steps use the halving bound. At later dates $j\le n$
all odd counts exceed $j/3$ except with exponentially small
probability by the binomial bound and a union over all dates
and $2^l$ arms. The homogeneous lower bound
$2^n3^{j/3}2^{-j}$ suffices there. Thus a nonconstant outcome
requires failure of fusion outside that negligible event.

In particular this sharpens the order of failure allowed by
[PR 222, mixed families](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
to an asymptotic coefficient defined by (1). We use that
estimate below, together with [AFFINE](AFFINE.md) and the
common-base fusion limit of
[PR 212, coalescing paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
These are written inputs including the sources they name.

## 1. The number of distinct affine states and the grade span

Let $N_t$ be the number of distinct labels, $R_t$ the grade span.
We can remove duplicate initial arms throughout, copying their
indices back at the end. There are at most $2^{O(L)}$ different
arms. For $x=r+2^t u$ compare each current label of grade g to
$3^g(u+r/2^t)$, and write B for its signed residual. Let
$W_t$ be the sum of $1+\sqrt{|B|}$ over distinct labels.
The packing calculation in the mixed-family input gives
$$
 \mathbb E W_t\ll L+t \quad(t\ge C_0 L),\qquad
 \mathbb E(N_t-1)\ll L/\sqrt t\quad(t\ge 2C_0 L).                 \tag{6}
$$
In detail, the conditional half-moment contracts by a fixed
factor plus a constant, as in [Potential §2](POTENTIAL.md).
At each grade there are at most $2H+1$ residuals of magnitude
at most H by unit spacing. Thus for large fixed H the total
conditional weight contracts by a fixed factor plus $O(1+L+t)$.
This proves the first estimate from $W_0\le 2^{O(L)}$.
At $\lceil C_0L\rceil$ sort all labels by increasing grade.
For each adjacent pair the scalar failure bound after a further
u steps is
$$
 \ll (1+\text{grade gap}+\sqrt{|B_1|}+\sqrt{|B_2|})/\sqrt{1+u}.
$$
Use the common center in the mixed-family estimate. The grade
gaps telescope and the count of differing neighbors bounds the
number of different resulting labels minus one. This gives (6)
on adjusting constants.

We need a second moment **without a logarithmic loss** for the
span. For $u\ge 2C_0L$ and any $0\le v\le u$, conditional on
the prefix at u the subsequent v-step centered increment at each
of the $N_u$ labels has second moment $v/4$. If $N_u=1$ the span
stays zero. Otherwise the absolute change in span is at most
twice the largest absolute centered increment. Thus
$$
 \mathbb E(R_{u+v}-R_u)^2\le v\,\mathbb E[N_u1_{\{N_u>1\}}]
                          \ll L\sqrt u .
$$
Sum the square roots on consecutive doubled intervals starting
at $\lceil2C_0 L\rceil$, clipping the last one. Minkowski gives
$$
     \mathbb E R_t^2\ll L^2+L\sqrt t,\qquad
     \mathbb E R_t\ll L .                                        \tag{7}
$$
The latter follows by Cauchy and (6) for $t\ge C L^2$,
and from the second moment before then. The span is a
submartingale since all centered grades are martingales.

## 2. Convergence of the oriented cut measure

First note a bound for a single pair of grade gap d with
residuals of magnitude at most B about the same center. Whatever
the remaining horizon, its expected absolute gap exceeds d by at
most
$$
                         O(\sqrt{\log_2(2+d+B)}).                 \tag{8}
$$
Indeed its lower state is Haar on an unread prefix, and after
normalizing by the lower grade the offset c satisfies $|c|/3^d
\le 2B$. For
$U=\lceil C(1+d^2+\log_2(2+B))\rceil$ use [Potential (4)](POTENTIAL.md)
to bound the excess after U by $O(\sqrt{\log_2(2U)})$.
Before U, stop at the first grade tie just as in that proof.
The mean of $1+\sqrt{|B_1|}+\sqrt{|B_2|}$ there, with the
indicator that the tie occurs by U, is at most
$O((1+U)(1+\sqrt B))$ by summing the half-moment bounds on
all dates. At a tie the remaining increase is bounded by
$O(\sqrt{\log_2(2+|B_1|+|B_2|)})$ by the two-arm potential bound.
Jensen applied to the half moments gives (8). The input to
Jensen can be set to one when there is no such tie.

Fix $t\ge C L^2$. At this cut sort the distinct labels by
increasing grade, breaking ties deterministically, keeping the
original indices in each. Write $d_i\ge0$ for consecutive gaps
and $S_i$ for the union of indices up to the ith label in this
order. Thus (1) equals the expected measure
$\sum d_i\delta_{S_i}$. At a later date $t+u$ let $\Delta_i$ be
the signed grade increment **across** edge i in this same order.
Conditional on the cut prefix $\mathbb E\Delta_i=d_i$.
Therefore $2\mathbb E(-\Delta_i)_+=\mathbb E|\Delta_i|-d_i$,
which is bounded by (8). Summing and averaging gives
$$
                \mathbb E\sum_i(-\Delta_i)_+
                        \ll L\sqrt{\log_2(2t)/t}.                 \tag{9}
$$
Indeed $d_i\le t+L$, and with residuals at most $t^{12}$ the
bound in (8) costs $O(\sqrt{\log_2(2t)})$ per edge, paid by (6).
For higher residuals add at most $O(|B|^{1/4})$ each time
they occur, at mean total cost $O(t^{-3}\mathbb E W_t)$ by
(6), as each label is used at most twice.

At any height h test which of the later grades exceed h,
still in the order at t. If there is no downward bit transition
then either all are equal or the unique upward transition records
the true cut exactly. Otherwise the unit mass of the actual cut
plus the masses of **all** upward transitions is at most three
times the number of downward transitions, by telescoping.
Integrating over h, the actual later cut measure differs from
$\sum_i(\Delta_i)_+\delta_{S_i}$ by at most
$3\sum_i(-\Delta_i)_+$ in norm. Replacing positive parts by
signed gaps costs another such sum. Conditional expectation
now gives the old measure. By (9) this proves the uniform Cauchy
bound (2) after taking the limit in u. The total mass assertions
follow from (7) and the span submartingale.

## 3. The entire pattern at the terminal time

Take $m=\lfloor\epsilon n\rfloor$ with fixed $0<\epsilon<1/4$.
The first m steps on the ordinary octave remain high for all arms
since $\max |c_i|\le2^{o(\sqrt n)}$. Work conditionally on these
bits and use the same list $S_i,d_i$ at m. A single surviving
label gives a constant outcome in both tests. We may discard
prefixes with a residual exceeding $m^{12}$ or with
$R_m>\sqrt n$. By (6), (7) these have probability at most
$$
                 O(m^{-5})+O((L^2+L\sqrt m)/n) .
$$
The expected omitted cut mass is at most
$O((L+m)m^{-5})+O((L^2+L\sqrt m)/\sqrt n)$, using the deterministic
span bound for the first event. Thus the error in either
proposed conclusion is $O(L\sqrt\epsilon)+o(L)$.

On the retained prefixes compare successive labels on this list,
and also the first and last. For any such pair at gap d, the
probability of terminal disagreement in the fusion test is
$$
                       \operatorname{erf}(d/\sqrt{n-m})+o(1).
$$
Indeed the lesser affine label of the unread variable is Haar,
and the offset of its partner is at most $(1+3^d)m^{12}$.
Apply [the two-arm limit](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
with horizon $n-m$. Haar equality at unequal grades is null,
so this computes the counted fusion probability. For the color
test and any ordered pair $a\ne b$, the terminal probability of
these colors on the two labels is
$$
               p_a p_b\operatorname{erf}
                  \left(d\sqrt{\mu/(n-m+\gamma g)}\right)+o(1),    \tag{10}
$$
with g the lesser grade. Use [AFFINE (1)](AFFINE.md) as in
[Potential §3](POTENTIAL.md), with the same polynomial bound on
the normalized intercept. Polarize the complex covariance identity
on linear combinations of color indicators. The single-arm means
are supplied by AFFINE. Thus the joint law at the pair is the
mixture, up to $o(1)$, of an identical draw with the indicated
erfc weight and two independent draws with the erf weight.
All qualitative errors are uniform by the sequence forms, for
each fixed $\epsilon$.

Let a change mean different final colors or different final
fusion classes, according to which test is in use. Multiply
the conditional probabilities by $\sqrt n$. We may replace
the scaled disagreement probabilities by $A d$, where
$$
     A=\frac2{\sqrt\pi}\quad\text{or}\quad
     A=2\sqrt{\mu/\pi}\,(1-\sum_a p_a^2)
$$
for fusion or color respectively. The analogous coefficient
for ordered different colors in (10) is $2\sqrt{\mu/\pi}\,p_a p_b$.
The **sum** of the expected absolute errors over the consecutive
edges and the end-to-end comparison is $O(L\sqrt\epsilon)+o(L)$.
To see this, use (6) for the $o(1)$ per-edge errors, including
the endpoint test only when there are at least two labels. The
linearization and denominator errors cost
$O(\mathbb E R_m^2/\sqrt n+\epsilon\mathbb E R_m)+o(L)$ by
$\sum d_i^2\le R_m^2$, $g\le m+L$ and the quadratic remainder
for erf, as in Potential §3.

The consecutive gaps sum to the endpoint gap. Consequently
the expected number J of changes minus the probability of different
endpoint labels, scaled by $\sqrt n$ on retained prefixes, is
$O(L\sqrt\epsilon)+o(L)$. Here J denotes the random count before
taking expectation. This difference pays for all unwanted patterns.
For $J\ge2$, the count J plus one is at most three times
J minus three times the endpoint discrepancy indicator.
For $J=1$, the unique changing edge gives exactly the full
nonconstant pattern, with the ordered colors in (10) in the
color case. For $J=0$ there is nothing to record. Thus counting
all changing edges with their own cut patterns in place of the
true law costs $O(L\sqrt\epsilon)+o(L)$ in scaled variation.

Apply the per-edge replacements, restore the omitted cut mass,
and use (2) to pass from $\nu_m$ to $\nu_{\mathcal A}$.
Letting $\epsilon\downarrow0$ proves (3) and (4).
The size of the pattern space does not enter the error.

[Cuts.lean](Cuts.lean) checks the two finite transition bounds
for arbitrary lists. [check_cuts.py](check_cuts.py) verifies
the oriented threshold comparison and the interval span bound
on finite inputs. The probability and limit arguments are written.
They do not give an upper bound forcing every component label to
be constant.
