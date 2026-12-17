# Effective loss at a real or trit frequency center

**Proposed written theorem assuming EffectiveSubspace.** Use the rational
specialization and numerical parameters in [Bands §5](BANDS.md). We combine
the cost of long zero runs in [Bands §3](BANDS.md) with the two arithmetic
alternatives of [PR 243, Packets §3][packets]. This strengthens the
arbitrary-power decay there and in [Exceptional][exceptional], including
some moving frequency centers. It also quantifies the two pure masks in
[Six §5](SIX.md), whose sixth-power argument itself is elementary.

Logs below are binary. For sufficiently large n put
\[
  L=\log n,\qquad l=\log L,\qquad
  \mathcal R(n)=L^2 l/\log l .
\]
Fix a compact interval \(I\subset(0,\log_3 2)\) for the bit bias p.

## 1. Statements

A phase \(x=(a,u)\) has \(-1/2\le a\le1/2\) and \(u\in\mathbb Z_3\).
On \(z\in\mathbb Z[1/3]\) it gives
\[
             \chi_x(z)=e(az-\{uz\}_3),\qquad e(b)=\exp(2\pi i b),
\]
with the trit fractional part in \([0,1)\). One may always reduce
both coordinates by the same element of \(\mathbb Z[1/3]\), choosing
it to give these representatives. Set
\[
 Q_t=\sum_{i<t}\epsilon_i,\qquad
 D_t=\sum_{i<t}\epsilon_i 2^i3^{Q_t-Q_{i+1}},\qquad
 G_t(x)=\sum_{k=0}^t\left|
      \mathbb E[1_{Q_t=k}\chi_x(-D_t/3^k)]\right|
\]
using iid Bernoulli-p bits. The following bound holds for some
effective \(c=c(I,\theta)>0\) whenever \(0<\theta<1\) is fixed and
either condition below is satisfied.
\[
                  \boxed{\quad G_n(x)\le 2^{-c\mathcal R(n)} .\quad} \tag{1}
\]
* **Real center.** For some integers \(b\in[0,n^\theta]\) and m,
  \[
       |a-m/3^b|\le 2^{-n},\qquad
                       v_3(3^b u-m)\le n^\theta.
  \]
* **Trit center.** For an integer m with
  \(\log(2+|m|)\le n^\theta\),
  \[
         v_3(u-m)\ge n,\qquad |a-m|\ge 2^{-n^\theta}.
  \]

In particular both \(R_n\) and \(W_n\) in Six satisfy (1) by using m zero
and, where needed, b zero. For the first condition the mismatch is automatic
at a nonintegral trit-denominator center in lowest terms, as is the real
separation for the second condition with nonzero m. One may replace either
precision n by a fixed positive multiple of n by using a shorter prefix
and increasing \(\theta\) slightly. The proof below also gives (1) when
arbitrary tests of modulus at most one, depending on the consecutive pair
counts and on the unpaired last bit if present, are inserted separately
inside the grade sums.

There is an application in the notation of Packets. Use
\[
 B_t=\sum_{i=0}^{t-1}\epsilon_i 3^{Q_i}2^{-1-i},\qquad
 M_{t,q}(z)=\mathbb E[e(-zB_t+\{zB_t\}_3)\mid Q_t=q].
\]
The variables in this display use a fresh tape. Let \(b=m/2^s\)
with s a nonnegative integer, \(3\nmid m\) and \(|b|\ge1/4\).
For \(q/t\in I\) and integral k, put \(N=|k|\). If
\[
     N\ge C\log(2+|b|),\qquad k+q\ge0,\qquad
             3^{k+q}|b|\,2^{-t}\le 1/2 ,
\]
then, with effective constants depending only on I,
\[
                 \boxed{\quad |M_{t,q}(3^k b)|\ll_I
                              2^{-c_I\mathcal R(N)} .\quad}       \tag{2}
\]
Use sufficiently large N throughout. In the infinite tape limit
\(B_\infty\) in the real and trit coordinates, the same bound holds
for the unconditional transform at bias \(p\in I\), under just the
first condition on N. This includes the packet tails for positive
and negative k. It says nothing about a pointwise density on a
prescribed trit target.

## 2. A path for a large mask

Work with \(m_0=\lfloor n/2\rfloor\) consecutive pairs, their counts
\(r_i\) and \(R_i=\sum_{j<i}r_j\). Write
\(x_i=(a_i,u_i)\) for the reduced phase \(4^i 3^{-R_i}x\). The same
integers \(d_i\), of size at most seven, give both equations
\[
       3^{r_i} a_{i+1}=4a_i+d_i,\qquad
       3^{r_i} u_{i+1}=4u_i+d_i.                                  \tag{3}
\]
Indeed the common reduction is in \(\mathbb Z[1/3]\), and after
multiplication by \(3^{r_i}\) it is trit integral. Fix a half-open
convention after the first phase. A jump is an index with \(d_i\ne0\).
Conditional on the pair counts, the two orders at a mixed pair have
equal probability. Their intercept difference is one, and the
absolute value after averaging that pair is
\[
             |(1+\chi_{x_i}(1/3))/2|.
\]
Multiplying these factors over all mixed pairs gives W. Independence
of their orders and the triangle inequality give \(G_n(x)\le\mathbb E W\),
also with the indicated tests.

We will need this path assertion. If \(0\le M\le L^3\) and
\(\mathbb E W\ge2^{-M}\), one choice of counts satisfies
\[
 \begin{aligned}
      |R_j-2pj|&\le \sqrt n L^2\quad(0\le j\le m_0),\\
      \#\{i:d_i\ne0\}&\ll_I 1+M,\\
      \#\{\text{maximal zero runs of length at least }2\sqrt n\}
                    &\ll_I 1+M/L .                               \tag{4}
 \end{aligned}
\]
Here the trit coordinates need not be rational. We detail the
adaptations to [Bands §3](BANDS.md) since (4) is used at a larger M.

At a jump at least one of the two incident real coordinates has
magnitude at least \(1/18\). With that real size, the mixed mask
is at most \(\cos(\pi/54)\) since cubing its unit phase gives
\(e(a_i)\). This test is known before the pair count is drawn,
so iterated conditional expectation gives
\(\mathbb E[W2^{\delta J}]\ll_I1\) with J the number of jumps and
\(\delta>0\). This allows the second line of (4) at discarded
weighted cost at most \(2^{-M}/8\). By binomial concentration we
may require the first line and both regularity inequalities in
[Bands (4)](BANDS.md) on every subinterval of length at least
\(n^{1/100}\). Their exceptional probability is
\(O_I(2^{-c L^4})\), enough throughout this range of M.

Scan disjoint intervals from a date z through the next jump
\(t=z+h\), including \(H_0=\lfloor n^{1/10}\rfloor\) positions
starting at t before resuming. Stop if there is no such jump or
insufficient room, allowing one final interval. Every zero run of
length at least \(2\sqrt n\) supplies a different interval with
\(h\ge\sqrt n\), except possibly the final one. With
\(V_j=v_3(u_j)\), allowing infinity, and \(b'=R_t-R_z\), we have
\[
          a_t=4^h 3^{-b'}a_z,\qquad V_t=V_z-b'.
\]
The following are the three cases of the scan.

* If \(|a_t|\ge1/8\) and \(V_t\le2H_0\), there are at most
  \(2H_0+1\) choices of \(b'\) and at most two choices of h
  for each by real size. Each prescribed count at \(h\ge\sqrt n\)
  costs \(O_I(n^{-1/4})\) in conditional probability.
* If \(|a_t|\ge1/8\) and \(V_t>2H_0\), the numbers
  \(4^j3^{-S_j}a_t-a_{t+j}\), where \(S_j=R_{t+j}-R_t\),
  are integers for \(0\le j\le H_0\). Indeed the corresponding
  real and trit differences agree by (3), with denominator
  dividing \(3^{S_j}\) and trit integrality. Their size is at
  most \(4^j\) and they are nonzero for \(j\ge n^{1/100}\)
  by regularity. A zero run starting there requires divisibility
  by three to the power of the count in that run. Its length is
  \(O_I(j)\) by regularity. Reaching \(H_0\) from
  \(\lceil n^{1/100}\rceil\) by one run and one jump at a time
  requires \(\gg_I L\) jumps.
* If \(|a_t|<1/8\), (3) gives \(0<|d_t|<3^{r_t}\) and
  \(V_t\in\{0,1\}\). Take \(P=\lceil C_0 L\rceil\) positions
  from t. Except with conditional probability \(O_I(n^{-c_I})\)
  these contain \(\gg_I L\) jumps. For detail, sum over h using
  the same independent P future counts after each possible h
  and average that string at the end. Its total R is below pP
  at cost at most \(n\exp(-c_I P)\) in the union bound.
  Otherwise the labels of this string give an integer Z with
  \[
        4^{P+h}3^{V_t}(3^{-V_z}u_z)\equiv-Z\pmod{3^R}.
  \]
  For each \(V_t=0,1\) the unit in parentheses is fixed at z,
  and at most one h is possible by the order
  \(3^{R-V_t-1}>n\) of four modulo \(3^{R-V_t}\). Here choose
  \(C_0\) large, and use successive cubing for the order.
  Thus \(b'=V_z-V_t\) costs the same binomial atom bound as
  in the first case. Strings with fewer than \(\varepsilon P\)
  jumps number at most \(2^{o_{\varepsilon\to0}(1)P}\) by
  counting supports. Choose \(\varepsilon\) small enough
  after \(C_0\).

Every long completed interval thus charges \(\gg_I L\) jumps or
has a conditional exception of probability \(O_I(n^{-c_I})\)
measurable at its end. Among the first \(O_I(1+M)\) intervals
the probability of at least \(k=\lceil C_2(1+M/L)\rceil\)
exceptions is at most
\(\binom{\lceil C_3(1+M)\rceil}{k}(C_4 n^{-c_I})^k\)
by conditioning at the successive entrances. This is below
\(2^{-M}/8\) for large \(C_2\) since \(M\le L^3\).
The remaining long intervals are paid by the jump bound.
This proves (4).

## 3. The integer alternatives

Use a path from (4). For the real center put
\[
           I_j=3^{b+R_j}a_j-3^b4^j(a-m/3^b).
\]
These are integers by (3). Also
\(I_j\equiv4^j(m-3^bu)\bmod 3^{b+R_j}\) by the trit
equation. Thus they are nonzero as soon as \(R_j>n^\theta\).
They satisfy
\[
        I_{j+1}=4I_j+3^{b+R_j}d_j,\qquad
                         |I_j|\le2\cdot3^{b+R_j}.                \tag{5}
\]
For the trit center put
\[
               T_j=4^j3^{-R_j}(a-m)-a_j .
\]
These are integers, since the corresponding trit differences
are integral by \(R_j\le n\), and the rational differences
given by (3) have denominator dividing \(3^{R_j}\). We have
\[
                 3^{r_j}T_{j+1}=4T_j-d_j .                        \tag{6}
\]
Fix \(\alpha\in(\max(\theta,3/4),1)\) and set
\(\rho=2p\log3\in(0,2)\).
Uniformly for \(j\ge n^\alpha\) in the path we have
\[
 R_j\log3=\rho j+o(j),\quad
       I_j\ne0\text{ in (5)},\quad
       \log|T_j|=(2-\rho)j+o(j)\text{ in (6)} .                  \tag{7}
\]
These follow from the first line of (4) and the size restrictions
on the centers. The bounds are effective uniformly on I.

## 4. Many clusters on each geometric interval

Write \(d=\lfloor l/(100\log l)\rfloor\). Group consecutive jumps
when their intervening zero run is shorter than \(2\sqrt n\).
By (4) the resulting clusters have diameter below \(n^{.55}\)
and number \(O_I(1+M/L)\).

Take a fixed integer D so large that
\[
        \min(2-2/D-\rho,\rho-2/D)>\eta
\]
for some fixed \(\eta>0\) uniformly on I. We claim that every
interval \([h,H)=[D^s,D^{s+1})\) inside
\([n^\alpha,m_0]\) meets at least d clusters. Suppose it meets
at most \(d-1\). Use these clusters restricted to the interval
and also place an initial singleton at h, before any jump
there. There are at most d groups initially.

We separate the groups quantitatively. There are at most \(d-1\)
gaps between them, using distances between the extreme indices
of consecutive groups and allowing zero distance at h. Among
the d intervals
\[
 [b_i,1000 d b_i),\qquad
                 b_i=n^{.56}(1000d)^i,\quad 0\le i<d,
\]
some interval contains none of those distances. Set \(B=b_i\)
for such an interval. Merge through all gaps smaller than B.
The resulting groups have diameter at most \(2dB\), and their
separations are at least \(1000d B\). Here \(dB<n^{.6}\)
for large n.

Expand (5) or (6) from h to H. The corresponding left sides are
\(I_H\) and \(3^{R_H-R_h}T_H\). The initial terms are
\(4^{H-h}I_h\) and \(4^{H-h}T_h\), and the jump terms are
respectively
\[
       4^{H-1-j}3^{b+R_j}d_j,\qquad
                         -4^{H-1-j}3^{R_j-R_h}d_j.
\]
Sum within the new groups. If z is one past the last jump
in the initial group, or h when none is included, that group
has value
\[
           Y_0=4^{H-z} I_z\quad\text{or}\quad
                      Y_0=4^{H-z}3^{R_z-R_h}T_z ,
\]
nonzero by (7). Omit any other zero groups. For every other
surviving group Y, with first and last jump indices a' and b',
factor off
\[
       4^{H-1-b'}3^{b+R_{a'}}\quad\text{or}\quad
                     4^{H-1-b'}3^{R_{a'}-R_h},
\]
as applicable. The remaining integer has log magnitude at most
\(10(1+b'-a')\), by \(|d_j|\le7\) and \(r_j\le2\). It follows
that distinct groups, including the first, have two-orders
separated by more than B. For the first use the lower bound
\(2(H-z)\), for every later one the two-order differs from
\(2(H-1-b')\) by at most \(10(1+2dB)\).

Apply the coordinate frames of [Bands §5](BANDS.md) at infinity,
two and three, changing just the first form to the coordinate
sum at infinity in (5) and at three in (6). All later groups
together cost at most \(2^{10d(1+2dB)}=2^{o(H)}\) in the product
of absolute values. In (5) the first coordinate now costs at
most
\[
           |I_H|\,4^{-(H-z)}\le
                   2^{(\rho-2+2/D)H+o(H)}.
\]
In (6) it costs at most
\[
           3^{R_z-R_h}|T_z|\,3^{-(R_H-R_h)}
                     \le2^{(2/D-\rho)H+o(H)}.
\]
This uses \(z=h+O(dB+1)\). The full product is below
\(2^{-\eta H/2}\). A single surviving group would contradict
the product formula for a nonzero integer.

With at least two surviving groups the primitive log height
is between B and \(8H\). Use the two-orders for the lower bound
and the displayed expansions for the upper one. Passing to a
primitive vector cannot increase the product. Thus the inequality
in Bands holds with \(u_*=\lceil 16/\eta\rceil\). The relevant
dimension r is at most d, so that
\[
  \log B(r,u_*)\le(\log n)^{3/100+o(1)},\qquad
                2\cdot4^r(r+1)^2=o(B),
\]
where \(B(r,u_*)\) denotes the height threshold function of Bands.
In particular \(6B(r,u_*)<B\) for large n. The resulting nonzero
integer relation has coefficients of log size \(o(B)\). Its
least two-order among nonzero terms is unique, a contradiction.

There are \(\gg_{I,\theta}L\) disjoint such intervals, and each
original cluster meets at most two of them. The number of
clusters is thus \(\gg_{I,\theta} Ld\). This contradicts (4)
when \(M=c\mathcal R(n)\) and c is sufficiently small.
This proves (1), in fact with \(\mathbb E W\) in place of
\(G_n\). Every asymptotic comparison used here is effective
given fixed rational margins. We have not verified the underlying
EffectiveSubspace formal proof.

## 5. Reversing a prefix to prove (2)

Use iid bits with p equal to \(q/t\) before conditioning their
total. In the order of the display defining \(B_t\), put
\[
                       z_i=3^{k+Q_i}b\,2^{-i}.
\]
The mixed pair beginning at an even i has absolute mask
\[
             |(1+e(-z_i/4+\{z_i/4\}_3))/2|.
\]
This follows by swapping its two orders. The other pair counts
give factors one, and we may discard any factors after a chosen
even prefix. The choice below depends only on counts of complete
pairs. When the pair is mixed, \(z_i/4=z_{i+2}/3\). Consequently
for a prefix of even length s, its mask product is exactly W
of §2 on the reversed pair sequence, with initial phase the
reduction of \((z_s,z_s)\).

Work up to \(\min(t,\lceil C_1 N\rceil)\) bits, with \(C_1\)
sufficiently large depending on I. For any nonnegative test
of this prefix, conditioning the full count to q increases its
expectation by at most \(O_I(\sqrt{N+1})\). Indeed if the
prefix has at most half the t bits use the ratio of the
remaining binomial maximum atom to the full mean atom. Otherwise
use the reciprocal full mean atom. Require the even prefix
counts there to differ from their means by at most \(N^{3/4}\).
The exceptional probability before conditioning is
\(O_I(\exp(-c\sqrt N))\). Ignore any unmatched bit in the
following choices.

For \(k=N\) choose the first even s with \(|z_s|\le1\).
Such an s exists by the final real constraint, even allowing
a last unpaired step which shrinks by at most two. It is within
the indicated prefix by regularity and \(p\log 3<1\) uniformly.
Every step shrinks by at most two, so \(s\gg N\) and
\(1/4<|z_s|\le1\). On reducing by the nearest integer j,
the trit coordinate is congruent to \(-j\) modulo \(3^N\)
and the real separation from \(-j\) is at least \(1/4\).
Thus the trit center applies to a reversed prefix of length
comparable to N, shortened to precision N if necessary.

For \(k=-N\) choose the first positive even s with
\(Q_s\ge N-1\). If only a last unpaired step attains N
this s still exists, and always \(Q_s\in\{N-1,N\}\).
By regularity \(s\asymp_I N\) within the indicated prefix.
Here \(|z_s|\le 2^{-c_I N}\) for large C, since
\(|b|\le 2^{N/C}\). If \(Q_s=N\) the trit coordinate is
a unit, so use the real center zero. If \(Q_s=N-1\), reduce
by \(j/3\) for \(j=1\) or \(-1\), as appropriate.
The real center \(-j/3\) has mismatch of three-order zero
since \(3z_s\) is a unit. Again a reversed prefix of length
comparable to N suffices.

For each fixed choice of s and its count the phase just used
is fixed. Drop the event specifying that choice after bounding
by the reversed mask product for this fixed phase, which is
nonnegative. The reversed counts without the event have the
same iid law as in §2. Sum the bound (1) for W over the
\(O_I(N^2)\) possible choices, also paying the stated conditioning
cost for the initial observed prefix. The discarded exceptional
event is negligible. This proves (2).

Finally at fixed k and b let \(t\to\infty\) with \(q/t\to p\)
in a slightly larger compact interval. Then
\(M_{t,q}(3^k b)\) tends to the unconditional infinite-tape
transform. Each fixed initial window converges by sampling
without replacement. With probability tending to one as the
window size grows, uniformly for sufficiently large t, the
trit tail is invisible and the real tail is geometrically
small by binomial concentration at all subsequent prefix
lengths. More explicitly keep all counts after the window
between two linear slopes strictly inside \((0,\log_3 2)\)
surrounding p, using the prefix comparison above up to half
the tape and paying the reciprocal full mean atom after that.
This proves the stated infinite version.

**Finite checks.** Running `python3 -B check_pure.py` checks the integer
recurrences on 10,920 paths and the phase reversal on 6,015 mixed
pairs by exact rational arithmetic. This checks the identities only.

[packets]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/PACKETS.md
[exceptional]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/EXCEPTIONAL.md
