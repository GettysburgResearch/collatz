# Relative variation and a pointwise trace at every ternary address

**PROPOSED written theorem.** The raw and geometric trit rows
have the same extended limit at **every** ternary address.
At any depth, each row controls its own total variation through
all preceding depths, with an absolute constant. The limit is
lower semicontinuous, and every point of finite value is an
\(L^1\) Lebesgue point. [SPECTRUM](SPECTRUM.md) computes the
Hausdorff dimension of the set of infinite values and the exact
spectrum of exponential growth. These properties do not decide
the escape question, which concerns moving ordinary addresses.

The only analytic input for this note is Tao's Proposition 7.3
through [TAO](TAO.md). We develop a trit version of the record
argument in [FLOOR](../slopes/FLOOR.md) and [FIRST](FIRST.md).
The trit address is unrestricted. In particular no knowledge of
its arithmetic nature, positivity or return times is used.

## 1. Rows and statements

A binary word w, in chronological order, composes the maps
\(F_b(x)=(3^b x+b)/2\) for its bits b. Write
\[
    t=|w|,\quad q=q(w)=\#\{\text{ones of }w\},\quad
    a_w=3^q2^{-t}.
\]
It is legal at \(z\in\mathbb Z_3\) if \(z\in F_w(\mathbb Z_3)\),
a single class modulo \(3^q\). Write \(I_w z=F_w^{-1}(z)\)
when legal. Empty words have weight one.
Put
\[
  L(t,q;z)=\sum_{\substack{w\ \mathrm{legal\ at}\ z\\
                    |w|=t,\ q(w)=q}} a_w,\qquad
  R_t(z)=\sum_q L(t,q;z),\qquad
  W_q(z)=\tfrac12\sum_t L(t,q;z).
\]
The last equality gives precisely the geometric-gap martingale
of [INCREMENTS](INCREMENTS.md). Delete arbitrary leading
zeros, which have total weight two. The rest is q gaps, each
an odd bit followed by zero or more zeros. For \(q=0\) this
gives \(W_0=1\). At a positive integer y we have \(R_t(y)=y h_t(y)\)
by [ENERGY](ENERGY.md). All sums with fixed q converge, by
comparison with \(\sum_{t\ge q}3^q2^{-t}\binom tq\).

**Theorem.** For all ternary units z and all \(n\ge0\),
\[
 \boxed{\begin{aligned}
    1+\sum_{j<n}|R_{j+1}(z)-R_j(z)| &\ll R_n(z),\\
    1+\sum_{j<n}|W_{j+1}(z)-W_j(z)| &\ll W_n(z).
 \end{aligned}}                                                   \tag{1}
\]
Both rows thus admit extended limits everywhere, and
\[
 \boxed{\displaystyle \lim_n R_n(z)=\lim_n W_n(z)=:D(z).}          \tag{2}
\]
On nonunits \(R_n=2^{-n}\) and \(W_n=0\) for \(n\ge1\).
In particular (2) gives the stationary limit of FIRST also
at **even** positive integers. On the whole ternary space D is
a probability density with respect to Haar probability, and
\(W_n\) is its conditional expectation on the first n trits.
In fact on the units the density is a Muckenhoupt \(A_1\)
weight. For every ball B therein,
\[
                  \fint_B D\,dm\ll\inf_B D                         \tag{3}
\]
with m Haar probability. Moreover
\[
 \lim_{k\to\infty}\inf_{z'\equiv z\bmod3^k}D(z')=D(z),\qquad
 \lim_{k\to\infty}\fint_{z'\equiv z\bmod3^k}|D(z')-D(z)|\,dm(z')=0
                               \quad\text{if }D(z)<\infty .       \tag{4}
\]
The first equality holds also at infinite values.
The arguments below identify a series of nonnegative continuous
functions converging to this particular pointwise representative.

## 2. Strict paths at both clocks

Use the integer score \(s(w)=11|w|-20q(w)\).
Call a path strict if every nonempty suffix has positive score.
Let \(L^*(t,q;z)\) restrict L to strict paths, and
\(A_t(z)=\sum_q L^*(t,q;z)\). Put
\[
  P^*(t,q;z)=\tfrac12\sum_{\substack{w\ \mathrm{strict,\ legal\ at}\ z\\
                           |w|=t,\ q(w)=q}}
                   a_w\,(3\mathbf1_{I_w z\equiv2\bmod3}-1).
\]
By [TAO §4](TAO.md), for every B,
\[
 \begin{split}
 \sum_q |P^*(t,q;z)|&\ll_B(1+t)^{-B},\\
 L^*(t+1,q;z)
    &=\tfrac12(L^*(t,q;z)+L^*(t,q-1;z))+E(t,q-1;z),\qquad
                \sum_q |E(t,q;z)|\ll_B(1+t)^{-B}.                \tag{5}
 \end{split}
\]
All terms of negative grade are zero. To spell out the input,
the proof in TAO bounds the signed cost separately at each
grade before summing. The second line follows by prepending
a bit. The odd predecessor in residue two contributes three
halves when available, but must be deleted for total scores
at most nine before prepending. The unsigned cost of those
low scores is exponentially small as shown there. Each finite
calculation through time t uses at most \(t+1\) trits and can
therefore be made on an ordinary positive representative.
The constants in (5) are uniform in z.

We have \(A_t\to A\) uniformly with a continuous limit,
positive and bounded below on the units, zero on nonunits,
as proved in TAO. Also
\[
 \sup_{t,z} A_t(z)+\sup_{q,z}\sum_t L^*(t,q;z)<\infty,\qquad
 \inf_{t,z\ \mathrm{unit}} A_t(z)>0,\qquad
 \inf_{q,z\ \mathrm{unit}}\sum_t L^*(t,q;z)>0 .                  \tag{6}
\]
Indeed the raw-time bound follows from uniform convergence
and the all-even word. At fixed q sum (5) over t. It gives
\[
            \tfrac12\sum_t L^*(t,q;z)
                        =1+\sum_{i<q}\sum_t E(t,i;z).
\]
By absolute summability this tends uniformly to A, as is seen
by instead summing (5) over q first. To handle finitely many
small grades on units, one can successively prepend inverse
gaps \(g\in\{2,\ldots,7\}\), leaving a unit at each step.
Indeed \(2^g z\equiv4\bmod9\) is possible by the order of
two modulo nine, making the predecessor \(1\bmod3\).
Every word so obtained is strict.

## 3. Counting the suffixes at the first maximum

Call a word v a root if all its prefixes have nonpositive
score, including the empty word. Every word decomposes uniquely
as \(w=u v\), with u strict and v a root. Cut at the **first**
maximum of the score among all the prefixes of w. For fixed z
let the sums
\[
       J_n(z)=\sum_{\substack{v\ \mathrm{legal\ root}\\|v|\le n}} a_v,
          \qquad
       K_k(z)=\sum_{\substack{v\ \mathrm{legal\ root}\\q(v)\le k}}a_v
\]
be over roots legal at z. Both sums are finite since
\(q(v)\ge 11|v|/20\). Directly from the cut and (6),
\[
 \begin{split}
 R_n(z)&=\sum_{\substack{v\ \mathrm{legal\ root}\\|v|\le n}}
          a_v A_{n-|v|}(I_vz)\ \ll J_n(z),\\
 2W_k(z)&=\sum_{\substack{v\ \mathrm{legal\ root}\\q(v)\le k}}
          a_v \sum_t L^*(t,k-q(v);I_vz)\ \ll K_k(z).              \tag{7}
 \end{split}
\]

Conversely, on units,
\[
                   J_n(z)\ll R_n(z),\qquad K_k(z)\ll W_k(z).      \tag{8}
\]
The issue is that \(I_vz\) need not be a unit. For each
**nonempty** root v, discard its first bit, necessarily odd.
The remaining suffix \(v'\) has
\(a_{v'}=\tfrac23 a_v\) and \(I_{v'}z\equiv2\bmod3\).
Prepend any strict word at this unit making the full length n
for the first comparison, or the full grade k for the second.
By (6) each family contributes at least an absolute constant
times \(a_v\) to the indicated row. There are at most ten
representations of any resulting full word. Each joining
position is a strict record of the integer score, and after
the first such position the score rises at most nine above
its value there by the prefix condition on v. Hence at most
ten positions are possible. At a given position the discarded
bit is known, so v is recovered. The empty root is covered
separately by (6).

Let P denote \(P^*\) with the strict restriction removed.
By the same cut, using (5) at the root input, one obtains
\[
       \sum_{t<n,q}|P(t,q;z)|\ll J_n(z),\qquad
       \sum_{q<k,t}|P(t,q;z)|\ll K_k(z).                           \tag{9}
\]
Indeed each suffix v costs at most
\(a_v\sum_{t,q}|P^*(t,q;I_vz)|\), uniformly \(O(a_v)\).
Without the strict restriction, the recurrence (5) holds
with L and P in place of \(L^*\) and E. Thus
\[
        R_n=1+\sum_{t<n,q}P(t,q),\qquad
        W_k=1+\sum_{q<k,t}P(t,q).
\]
Equations (8)–(9) prove (1). If the nonnegative root sum
\(J_\infty=K_\infty\) is finite, (9) proves equality of
the limits by absolute convergence. If it is infinite,
(8) forces both limits to be infinite on units.
On nonunits only the empty root is possible. This proves (2).

One also has a bound on every legal inverse path. If
\(w_i\) is its i-bit suffix ending at z, then
\[
                    \sum_i a_{w_i}\ll J_\infty(z).                \tag{10}
\]
Indeed split each such suffix as a strict word of length j
followed by a root v. The weight is at most
\((3^{11/20}/2)^j a_v\), and for a given v and j at most
one suffix contributes. On units the right hand side is
comparable with D. In particular this controls the maximum
of the cumulative real intercepts over legal paths, since
each raw odd contribution to the intercept is half the weight
of the following suffix. Compare the rational-point estimates
for that maximum in
[PR225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/TERNARY_MAXIMUM_AND_RATIONAL_LEBESGUE_VALUES.md).

## 4. The pointwise representative

We have at every z
\[
                 D(z)=\sum_{v\ \mathrm{legal\ root}}
                              a_v A(I_vz).                        \tag{11}
\]
For \(J_\infty<\infty\) apply dominated convergence in (7).
To see equality at infinite points, fix M and perform the
construction of (8) at time \(n\ge M\), using just the
nonempty roots of length at most M. The first maximum of
each resulting word occurs at or after the joining position
because that position is a strict record. Thus each word
uses a root of length at most M in the actual splitting (7).
Including the lower bound for the empty root separately gives
\[
      J_M(z)\ll\sum_{\substack{v\ \mathrm{legal\ root}\\|v|\le M}}
                                a_v A_{n-|v|}(I_vz)
                          \qquad(z\text{ a unit}).
\]
Take \(n\to\infty\) before \(M\to\infty\). This proves (11),
a sum of continuous nonnegative terms extended by zero outside
the corresponding clopen classes. Thus D is lower semicontinuous.

Finally \(W_k\) is a mean-one Haar martingale: each word of
grade k is legal on one class modulo \(3^k\), and prepending
a geometric gap and averaging over the three lifts preserves
its contribution. Integrating the second line of (1) on
the units gives \(\sum_j\|W_{j+1}-W_j\|_1<\infty\), also
accounting for the single change on nonunits. Hence \(W_k\to D\)
in sum norm, and the asserted conditional expectations hold.
For \(z\) a unit, \(W_k(z)\ll D(z)\) by (1), uniformly in k,
which gives (3). The average of D on the k-th ball of z
tends to \(D(z)\) by (2). Its infimum tends to the same
value by lower semicontinuity. At a finite point the negative
part of \(D(z')-D(z)\) now tends uniformly to zero there, so
the averaged absolute difference vanishes as well. This proves (4).
