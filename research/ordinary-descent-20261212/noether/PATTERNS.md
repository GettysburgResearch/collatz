# Every fixed binary pattern on a long simple odd trajectory

**Proposed written theorem.** Let \(X_0,\ldots,X_{q-1}\) be any
q distinct successive positive odd Collatz states, so
\[
        2^{a_i}X_{i+1}=3X_i+1,\qquad a_i\ge1.
\]
Write \(N_w(x)\) for the number of occurrences of a nonempty binary
word w in the ordinary binary expansion of x, from the most
significant bit to the least, allowing overlap and no padding.
For every fixed w, uniformly in the states,
\[
       \boxed{\displaystyle
       \sum_{i<q} N_w(X_i)\ \ge           (2^{-|w|}-o(1))\,q\log_2 q.}                           \tag{1}
\]
In particular this applies to one primitive odd period, whatever
its height or spread. Taking w equal to 01 and 10 shows that
**at least \((1/2-o(1))q\log_2 q\) binary digit changes** are
necessary. The arguments do not require a bound on the valuations,
the initial value or the final value.

There is also a conditional statement about the individual rows.
On any sequence of such samples with
\(\sum_{i<q}N_w(X_i)=O(q\log q)\), for each fixed \(\epsilon>0\)
at most \(o(q)\) rows have
\[
                 N_w(X_i)<(2^{-|w|}-\epsilon)\log_2 q.            \tag{2}
\]
These statements do not force normality per digit if the total
number of digits grows much faster than \(q\log q\). They do
not exclude all cycles or escaping paths.

### Inputs and outline

The window action and entropy argument for invariant probability
measures in [rStation paper 170](https://rstation.ai/problems/collatz/papers/170)
motivate this proof. Here the sampled words are finite ordinary
integers. Their average length divided by \(\log q\) may be
unbounded. Instead we work with a measure on the circle away
from a finite set of rationals. We use the entropy result for
infinite measures in [PUNCTURE](PUNCTURE.md), including its use of
Host's theorem, and the elementary power bound in
[RUNS (4)](RUNS.md). The other external ingredient is
[Furstenberg's topological theorem, see Hochman §12](https://math.huji.ac.il/~mhochman/courses/TD2022/notes-v3.pdf#page=91).
A closed forward-invariant set for doubling and tripling, if
proper, is a finite set of rationals.

In proving both assertions it suffices to assume
\[
      \sum_{i<q}N_w(X_i)\le C Q,\qquad Q=q\log_2 q,              \tag{3}
\]
along a sequence with \(q\to\infty\), where w and C are fixed.
Put \(L(x)=1+\lfloor\log_2 x\rfloor\) for positive integers and
write \(C(x)\) for the number of neighboring bit changes after
padding by zeros at both ends. A digit window at depth r is
\[
                    W_r(x)=x/2^r\pmod 1.
\]
Throughout \(T_a z=az\pmod1\) denotes multiplication on the circle.

## 1. Finding a fixed multiplier with few changes

Let \(I_w\) be the half-open binary interval for w, of length
\(2^{-|w|}\). Then
\[
             N_w(x)=\sum_{|w|\le r\le L(x)}1_{I_w}(W_r(x)).
\]
By the topological theorem the set of z for which
\(T_2^h T_3^j z\notin I_w^\circ\) for **all** \(h,j\ge0\)
is finite and rational. Take a positive integer d annihilating
those points, and write \(d=2^a3^bD\) with D coprime to six.
The compact set
\[
            \{z:T_d z\in[1/4,3/4]\}
\]
is covered by finitely many of the inverse images of
\(I_w^\circ\) under \(T_2^hT_3^j\). We can choose a common
\(\delta>0\) so that every point of this compact set has at
least one of these images inside the interval at distance
at least \(\delta\) from its boundary. Let J be at least b
and all these j. All constants in this section depend only on w.

For \(0\le i<q-J\), \(1\le r\le L(X_i)\), put
\(z=W_r(X_i)\). For any of these finitely many pairs h,j
write \(A_0=0,\ A_s=\sum_{u<s} a_{i+u}\) for the local shifts.
The exact equation is
\[
       3^j X_i=2^{A_j}X_{i+j}
                  -\sum_{s<j} 3^{j-1-s}2^{A_s}.                 \tag{4}
\]
Except at boundedly many r for each i, one therefore has
\[
      T_2^hT_3^j z
            =2^{A_j+h-r}X_{i+j}+O_{\mathbb T}(\delta/2).
\]
Indeed omit \(A_s+h<r\le A_s+h+B\) for each \(s<j\),
where B is fixed large enough that \(3^J 2^{-B}<\delta/2\).
Every term of the error in (4), after multiplication by
\(2^{h-r}\), is then either integral or sufficiently small.
The notation means circle distance at most \(\delta/2\).

For the pair giving the margin \(\delta\), the displayed main
term is in \(I_w^\circ\), hence is nonzero on the circle.
Thus \(r'=r-A_j-h>0\). Also \(r'\le L(X_{i+j})\) by (4).
Omit at most \(|w|\) further depths per pair to ensure
\(r'\ge |w|\). The resulting occurrence of w determines
\((i,r)\) at fixed h,j. Since \(T_dW_r(X_i)=W_r(dX_i)\)
and a change at position \(r-1\) requires that window in
\([1/4,3/4]\), we obtain
\[
        \sum_{i<q-J} C(dX_i)\ll_w q+\sum_{i<q} N_w(X_i).          \tag{5}
\]
Here the additional depths through \(L(dX_i)+1\) cost only
\(O_w(1)\) per row.

Multiplying by two preserves C. Adding a single power of two
alters C by at most a constant, since the changed bit and the
carry through adjacent ones alter only boundedly many boundaries.
Apply (4) with \(j=b\) after multiplication by D. The correction
is a sum of boundedly many powers of two regardless of the shifts.
Thus \(|C(dX_i)-C(DX_{i+b})|\ll_w1\). Define \(Y_i=DX_i\).
By (3), (5),
\[
             F=\sum_{b\le i<q-J+b} C(Y_i)\ll_{w,C} Q.            \tag{6}
\]
The omission of the first b rows here is intentional.

## 2. Paying for the lengths of bit runs

The rows satisfy
\[
                    2^{a_i}Y_{i+1}=3Y_i+D .
\]
We first verify that the rectangle argument of RUNS still works.
Take a constant bit run of length \(l\ge2\) in \(Y_i\), with
upper endpoint v so the run occupies bits \([v-l,v)\).
Using the change immediately above it, including the leading
padding if needed, gives
\[
              Y_i=k2^v+s,\qquad k>0\text{ odd},\qquad
                        0<|s|\le 2^{v-l}.
\]
For zeros take the low v-bit remainder and for ones subtract
\(2^v\) from that remainder. Oddness excludes a zero remainder.
With local shifts as in (4),
\[
          2^{A_t}Y_{i+t}=3^t k2^v+s_t,\qquad
          s_{t+1}=3s_t+D2^{A_t},\qquad s_0=s.                    \tag{7}
\]
The correction \(s_{t+1}\) cannot vanish since \(3\nmid D\).
While \(0<|s_t|<2^v\), (7) forces \(A_t<v\) and
\(2^{A_t}\mid s_t\). Hence \(|s_{t+1}|\le(3+D)|s_t|\).
For \(0\le t<M_l=\lfloor l/(2\log_2(3+D))\rfloor\) we retain
\(0<|s_t|<2^v\). The bits above v then agree with those of
\(3^t k\) shifted up by v, since a negative remainder merely
subtracts one from an odd multiplier.

In the shifted array use absolute bottom shifts
\(B_i=\sum_{u<i}a_u\). For any sufficiently large m with
\(m\le M_l\), the rectangle
\[
               [i,i+m)\times[B_i+v,B_i+v+m)                      \tag{8}
\]
therefore contains \(\gg m^{3/2}\) actual changes if all these
rows are present. Indeed use RUNS (4) with both arguments m and
drop at most two columns. The constants in the power estimate
are independent of k.

Here are two consequences of (8). First, any H consecutive
rows all of length at least H have \(\gg_D H^{3/2}\) changes.
Mark the first H bit positions of each of the first
\(\lfloor H/2\rfloor\) rows, measured from its bottom.
Group runs covering marked positions by dyadic size
\(R\le \min(l,H)<2R\). In one large size use
\(m=\lfloor R/(2\log_2(3+D))\rfloor\). The tops in any
starting row are spaced at least R apart. Thus a change pays
at most m times at this size, once per possible starting row.
If the total changes are \(F_*\), there are \(O_D(F_*/\sqrt R)\)
such runs, covering \(O_D(F_*\sqrt R)\) marked cells. The
bounded small sizes cost \(O_D(F_*)\), since the number of runs
in a row is at most its padded change count. Dyadic summation
gives \(H\lfloor H/2\rfloor\ll_D F_*\sqrt H\), as claimed.

Set \(M=\lceil q^{3/4}\rceil\). Since \(Y_{i+1}\le 2Y_i\),
any row of length greater than \(2M\) at index
\(b+M\le i<q-J+b\) would give M successive rows of length at least
M ending there, contradicting (6) for large q.
Keep the consecutive indices
\[
                     I=[b+M,q-J+b-2M).
\]
There are \(q-o(q)\) of them. Every run there has \(l\le2M\)
and every rectangle in the preceding count fits within the rows
of (6). Applying the same count now with **uncapped** lengths
gives the second consequence, for each fixed \(0<\sigma<1/2\),
\[
          \sum_{i\in I}\sum_{\text{bit runs of }Y_i} l^\sigma
                         \ll_{D,\sigma} F\ll_{w,C,\sigma} Q.       \tag{9}
\]
Indeed the dyadic series \(\sum_R R^{\sigma-1/2}\) converges.
The same argument over many repeated laps on a period, with
no condition (3), gives the moment sum per period bounded by
a constant times its own change count. Using DENSE (1) in (8)
instead permits every fixed \(\sigma<1\).

## 3. Window limits

Consider the measures, writing \(\delta_z\) for a point mass,
\[
        \nu_q=\frac1Q\sum_{i\in I}\sum_{r=1}^{L(Y_i)}
                              \delta_{W_r(Y_i)},\qquad
        \mu_q=\frac1Q\sum_{i\in I}\sum_{r=1}^{L(X_i)}
                              \delta_{W_r(X_i)} .
\]
Work away from zero for \(\nu_q\), and away from
\(R=\{z:T_Dz=0\}\) for \(\mu_q\).
By (9) the first family has uniformly bounded mass on each
compact subset of its domain. In detail, a window at distance
at least \(2^{-n}\) from zero can use only the first \(n+1\)
bits of its current run, reading up from the low end. Each run
therefore contributes at most
\(\min(l,n+1)\le(n+1)^{1-\sigma}l^\sigma\) such windows.
Moreover \((T_D)_*\mu_q=\nu_q+O_D(q/Q)\) in total variation
since the additional depths number at most \(O_D(1)\) per row.
This gives local boundedness for the second family too, by
compactness of the image of a compact set off R.

Pass to a subsequence converging vaguely to Radon measures
\(\nu\) and \(\mu\) on their respective domains, with
\((T_D)_*\mu=\nu\) off zero. Each limit is invariant under
both doubling and tripling on its domain, in the sense of
[PUNCTURE (1)](PUNCTURE.md). For doubling, shift the depth by
one and drop at most one endpoint per row. For tripling, use
\[
                  3W_r(Y_i)=2^{a_i-r}Y_{i+1}-D2^{-r}\pmod1.
\]
On Lipschitz tests supported away from zero, the error sums
to \(O_D(1)\) per row. The main term is zero on the circle
for \(r\le a_i\), and otherwise gives the next row at depth
\(r-a_i\). At most two upper depths of the next row are missed,
since \(L(3Y_i+D)\le L(Y_i)+2\).
The same calculation works for \(X_i\) with correction 1.
The first and last rows cost \(O(M/Q)=o(1)\) by §2.
Composition of a compactly supported test with either map still
vanishes near the omitted points, since R is forward invariant.
Approximation by Lipschitz tests proves the asserted invariance.

## 4. Reading an ordinary integer at entropy cost

Let \(h_2(\nu)\) be the integrated binary inverse entropy in
PUNCTURE. We prove
\[
                              h_2(\nu)\ge1.                       \tag{10}
\]
Choose a row uniformly in I and describe its integer \(Y_i\).
Since the rows are distinct its entropy is \(\log_2 |I|\).
First give its length by a prefix code of cost
\(O(\log_2(2+L(Y_i)))\), for example unary length of the binary
expansion followed by that expansion. This costs \(o(Q)\)
summed over the sample. Indeed
\(L(Y_i)^\sigma\le\sum l^\sigma\), so Jensen's inequality
and (9) give mean cost \(O(1+\log\log q)\).

Read the bits from least significant upwards. For a fixed
integer n at least two, give the first n bits literally, stopping
at the stated length. At subsequent positions use the following
rules.

* If the last n bits were all the same, give the number of
  additional identical bits through the next change or the
  end, allowing zero. If another bit remains, its value at the
  change is determined. This costs \(O(\log_2(2+l))\) by a prefix
  code, at most once per run of length \(l\ge n\). The total
  over all rows divided by Q tends uniformly to zero as n grows,
  by (9) and \(\sup_{l\ge n}\log(2+l)/l^\sigma\to0\).
* Otherwise, use the empirical probabilities of 0 and 1 among
  all next-bit choices with these same last n bits. Charge
  minus the base-two logarithm of the chosen probability.

The last charges may be fractional. The instructions define a
subprobability on finite words by multiplying the bit probabilities
and the Kraft weights of the prefix codes. After the length
each rule advances by at least one position, and the choices
are unambiguously decoded. Thus the total charge bounds
\(|I|\log_2 |I|\) from above by the log-sum inequality.
The probabilities may depend on the whole sample because this
entropy comparison uses a single distribution on possible rows.

For the second rule, if r bits were read, the last n bits in
reverse reading order specify the depth-n dyadic cell containing
\(W_r(Y_i)\). The new bit selects the inverse branch from it to
\(W_{r+1}(Y_i)\). The two constant contexts are precisely the
first and last cells omitted in PUNCTURE §2. For fixed n the
counts divided by Q converge to the corresponding cell masses
of \(\nu\). Indeed the omitted first n positions and the
terminal ends cost \(O(nq/Q)\), and the dyadic boundaries have
zero limiting mass by PUNCTURE §1. Thus the total empirical
entropy charge of the second rule divided by Q tends to
\(V_2(n)\) of PUNCTURE, by continuity of the mass times
entropy, including at zero mass.

First let q grow on the chosen subsequence and then let n grow.
The left side \(|I|\log_2|I|/Q\) tends to 1. By PUNCTURE (6)
the right side tends to \(h_2(\nu)\), proving (10).

## 5. Recovering the original digits

PUNCTURE and (10) give \(\nu=\lambda m+\nu_s\), where m is
probability Lebesgue measure, \(\lambda\ge1\) and \(\nu_s\)
is singular. The absolutely continuous part of \(\mu\) is
also \(\lambda m\). Indeed \(T_D\) preserves absolute continuity
and singularity, so its pushforward carries the absolutely
continuous part to \(\lambda m\) off zero. That part is finite
because the domain omits R. Doubling invariance of \(\mu\)
away from R implies doubling invariance of the absolutely
continuous part there, and hence everywhere since R and its
preimages have Lebesgue measure zero. A finite absolutely
continuous doubling-invariant measure is a multiple of m by
ergodicity, and \(T_D\) preserves m. This proves the claim.

Apply the lower bound for vague convergence to
\(I_w^\circ\setminus R\), or first use compactly supported
continuous minorants. Excluding initial depths \(r<|w|\) costs
\(O_w(q/Q)\). Thus
\[
          \liminf\frac1Q\sum_{i<q}N_w(X_i)
                    \ge \mu(I_w^\circ\setminus R)\ge 2^{-|w|}.
\]
The argument applies on any subsequence satisfying (3), proving (1).

Finally suppose a subset of the retained indices has size
\((\beta+o(1))q\) for some \(\beta>0\). Use the same denominator Q
on that subset and take further vague limits \(\nu',\mu'\).
They are dominated by \(\nu,\mu\), are invariant under doubling
and satisfy the same pushforward relation. Tripling invariance
on the subset is unnecessary. The coding proof shows
\(h_2(\nu')\ge\beta\), since its source entropy multiplied by
the number of rows is now \((\beta+o(1))Q\). The use of (6) in
PUNCTURE for this limit needs only doubling invariance and
the inherited bound (2) there. The singular part of \(\nu'\)
is dominated by \(\nu_s\), on which doubling is invertible
modulo null sets. Thus its inverse entropy is zero too. The
absolutely continuous part is a constant multiple of m by
doubling invariance, of mass at least \(\beta\). The same
pushforward argument yields the lower bound \(\beta 2^{-|w|}\)
on the limiting pattern count divided by Q for that subset.
Taking the subset in (2) gives a contradiction whenever it has
a positive limiting fraction. This proves the final assertion.

### Verification boundary

[RunTransfer.lean](RunTransfer.lean) proves
`Runs.multiplier_transfer` for arbitrary D prime to three. It
uses the actual constant-bit block to prove the comparison of
changes in (8), including when the signed remainder changes sign.
[check_patterns.py](check_patterns.py) tests the local transfers,
the interior covers for the words of length one and two and
nonconstant words of length three, and the code costs on finite
samples. The topological theorem, estimates summing over runs,
limit and entropy arguments and conclusions (1)–(2) are outside Lean.
