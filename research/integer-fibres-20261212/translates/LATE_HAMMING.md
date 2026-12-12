# Detecting failure in a distant block of parity bits

**Proposed theorem with partial Lean checks.** Write
\(T(2u)=u,\ T(2u+1)=3u+2\), and \(b_i(y)=T^i y\bmod2\).
For \(m\ge1\) choose **one** integer \(z\) uniformly from
\([2^m,2^{m+1})\). Compare the last m departure bits of two
\(25m\)-step paths, with the same z used for every low offset x.
Put
\[
 H_m(x,z)=\#\{0\le j<m:
 b_{24m+j}(2^{24m}z+x)\ne b_{24m+j}(2^{24m}z+1)\}.
\]
The test reads only parity bits of **large ordinary integers**.
For \(x\le2^m\) both paths stay at least \(2^m\) throughout the
entire test. The first \(24m\) steps preserve the lower bound z by
repeated halving as a worst case. Also \(Q_{24m}(x)\ge11m\) by
\(2^{24m}\le4^{Q_{24m}(x)}x\), where Q counts odd departures.
Thus (3) below gives a lower bound of \(3^{11m}\) after even m
further halvings.

* For \(1\le x\le2^m\) with \(T^{24m}x>2\), uniformly in x,
  for each fixed \(0<\epsilon<4/13\),
  \[
       \Pr_z\{H_m(x,z)<(4/13-\epsilon)m\}
                \ll_\epsilon \exp(-c_\epsilon m/\log^2(2m)).       \tag{1}
  \]
* If x first reaches 1 after r steps and \(r\le24m\), then
  \[
             \Pr_z\{H_m(x,z)>m/4\}\ll (1+r)/\sqrt m .            \tag{2}
  \]
  This direction uses the known scalar coupling estimate
  [PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/synchronization/PAIR.md),
  which gives a proof and earlier references.

Thus for **each fixed x**, reaching 1 is equivalent to
\(\liminf_m \mathbb E_z H_m(x,z)/m<4/13\).
On reaching 1 the normalized expectation tends to zero.
At threshold \(m/4\) a single draw of z identifies every failure
up to \(2^{m/\log^3(2m)}\) at once with probability tending to one,
by (1) and the union bound. This assertion is one-sided.
Long finite delays can be identified as failures at a small scale.

As a density consequence, with the additional inputs in section 4,
the fraction above that threshold among \(x\le2^{m^{1/4}}\)
converges in probability to the **natural density of failures**.
The mean fraction has the same limit, which is zero exactly under
universal convergence. The argument gives no upper bound forcing
the limit to vanish.

## 1. A gap at entry

Write \(Q_k(x)\) for the number of odd departures in k steps.
Through departure \(24m-1\) the two parity lists are just those
of x and 1, regardless of z. At date \(24m\) the actual states are
\[
       3^{Q_{24m}(x)}z+T^{24m}x,\qquad 3^{12m}z+1.              \tag{3}
\]
This is the affine lift of [Translate](TRANSLATE.md).
If \(T^{24m}x>2\), all earlier states of x exceed 2. There
\(2Ty\le(10/3)y\) on odd departures, with
\((10/3)^4<2^7\). On even departures \(2Ty=y\). Therefore
\[
 2^{96m}\le (2^{24m} T^{24m}x)^4
       \le 2^{7Q_{24m}(x)}x^4
       \le 2^{7Q_{24m}(x)+4m}.
\]
In particular
\[
           m<D=Q_{24m}(x)-12m\le12m .                            \tag{4}
\]
The two initial counts cannot become equal during the next m
steps, even if their difference decreases at every step.

For (2), on reaching 1 the subsequent counts alternate in parity
increments, so \(|Q_{24m}(x)-12m|\le r+1\), and both intercepts
in (3) are at most two. Take the state of smaller count first.
The other has the form \(3^d X+c\) where d is the absolute count
gap and \(|c|/3^d\le4\). The first state X is uniform modulo \(2^m\)
since its coefficient of z is odd. We may equivalently take X
Haar on the binary integers for all the tested bits.
PAIR (1) bounds the probability of not having met with equal counts
by date \(\lfloor m/4\rfloor\) after (3) by \(O((1+r)/\sqrt m)\).
On such a meeting the remaining bits coincide. For a fixed r the
same argument works at every fixed positive fractional date, giving
the asserted limit zero in expectation.

## 2. The two outgoing offsets constrain the next wait

For (1) continue on the Haar binary tape. At a date with
positive count gap i, put the two states in increasing order
of count, \(X,3^i X+c\), with c an ordinary signed integer.
Given the past, X has fresh Haar law, and the parities differ
exactly when c is odd. On a mismatch the counts change their gap
by \(+1\) or \(-1\) with equal probabilities. In the first
case the new offset is u, in the second v, where
\[
              2u=3c+1,\qquad 2v=c-3^{i-1}.                     \tag{5}
\]
Indeed the first state is even in the first case and odd in the
second. After each step its new value is fresh Haar by the
invertible odd multiplier on the remaining binary digits.
This is valid at stopping dates determined before reading the
new parity. All arguments until m comparisons can use the Haar
tape since only the first m digits of X at entry determine them.

Use the waiting estimate of PAIR §1. At a positive gap h, from
any offset, the expected number of dates through the next mismatch,
including the mismatch, is at most \(v_h+2\), with
\(v_h=\nu_2(3^h-1)\). In fact l consecutive matches require equality
modulo \(2^l\), giving probability at most \(2^{-(l-v_h)_+}\).
This follows directly by the parity bijection. For odd h one has
\(v_h=1\), and for even h, \(v_h=2+\nu_2(h)\), by factoring
successive squares. If the offset is odd the wait is exactly one.
If its valuation is one and \(v_h\ge2\), the wait is at most two,
since equality modulo four is impossible.

Here we use both branches (5) together. Their offsets satisfy
\(2u-6v=1+3^i\).
For i even, \(3^i\equiv1\bmod8\), so at least one of u and v
is odd. Both neighboring gaps are odd. Thus the mean wait from
just after the mismatch through the next mismatch, **before**
choosing the branch, is at most \((1+3)/2=2\).

For odd \(i>1\), \(3^i\equiv3\bmod8\), so at least one of u and v
is not divisible by four. Both neighboring gaps are even.
That branch costs at most two in expectation. For the other use
\(4+\nu_2(a(i))\), where \(a(i)\) is the unique member of
\(\{i-1,i+1\}\) divisible by four. We have proved the upper bound
\[
 B(i)=\begin{cases}
 2 & i\text{ even},\\
 3+\tfrac12\nu_2(a(i)) & i>1\text{ odd}
 \end{cases}                                                     \tag{6}
\]
for this conditional expectation. In our use \(i\ge2\) by (4)
before the first m mismatches. The deterministic gap estimate
and both restrictions in (5) are checked in
[LateHamming.lean](LateHamming.lean), with the counting and
probability estimates given here in writing.

## 3. Concentration through a prescribed number of mismatches

Every interval I of integers in \([2,13m]\) satisfies
\[
             \left|\sum_{i\in I}(B(i)-13/4)\right|\ll\log(2m).
                                                                    \tag{7}
\]
Indeed use \(B(i)=2+2\mathbf1_{i\ {\rm odd}}+
\frac12\sum_{r\ge3}\mathbf1_{i\equiv\pm1\bmod 2^r}\).
There are two residues per modulus. Counting them to within
two each through \(2^r\le 16m\), and summing the remaining
mean contributions by the geometric series, proves (7).

Let \(\tau_j\) be the zero-based date of the j-th mismatch
after (3), and \(D_j\) its incoming gap. Record the filtration
just before deciding the sign at this mismatch, including all
previous signs and waiting times. For \(j\le m\) these dates are
almost surely finite, by the holding bound and (4).
Then \(D_1=D\), \(D_{j+1}-D_j\) is conditionally a fair sign,
and \(V_j=\tau_{j+1}-\tau_j\) has conditional expectation
at most \(B(D_j)\). The relation to the original observable is
\[
           H_m(x,z)<l\quad\Longleftrightarrow\quad \tau_l\ge m
\]
on the common tape, for \(1\le l\le m\).

Write \(R=\log(2m)\). For every fixed \(\eta>0\) and any
\(l\le m\), outside probability \(O_\eta(\exp(-c_\eta m/R^2))\),
\[
 \tau_1\le\eta m,\qquad
 \sum_{j<l,\ j\ge1}(V_j-B(D_j))\le\eta m,\qquad
 \left|\sum_{j<l,\ j\ge1}(B(D_j)-13/4)\right|\le\eta m.          \tag{8}
\]
For the first estimate use the holding tail directly. For the
second, \(V_j\) given the past is bounded in tail by \(C R\)
plus a geometric variable with probabilities \(2^{-h}\) at
positive h, because each possible outgoing gap is at most \(13m\).
For \(Z=V_j-B(D_j)\) this gives
\(\mathbb E[Z^2\exp(\lambda |Z|)\mid\text{past}]\ll R^2\)
for \(0\le\lambda\le c/R\) with a small absolute c. Expanding
the exponential through its linear term and using the nonpositive
conditional mean gives
\(\mathbb E[\exp(\lambda Z)\mid\text{past}]\le\exp(C'\lambda^2 R^2)\).
Iterate and use Markov with \(\lambda=c_\eta/R^2\) for sufficiently
small \(c_\eta\).

For the third estimate, on integers \(1\le i\le13m+1\) set
\(F(1)=F(2)=0\) and prescribe
\[
        F(i+1)-2F(i)+F(i-1)=2(B(i)-13/4)\qquad(2\le i\le13m).
\]
First differences of F are \(O(R)\) by (7). Hence
\[
 F(D_{j+1})-F(D_j)-(B(D_j)-13/4)
\]
is conditionally centered and \(O(R)\). Its partial sum through
\(l-1\) is at most \(\eta m/2\) in absolute value, off the stated
exceptional probability, by the same exponential argument in both
signs. Also \(|F(D_l)-F(D_1)|\ll R|D_l-D_1|\), and the fair
sign sum on the right has the requisite tail by that argument.
This proves (8).

Take \(l=\lceil(4/13-\epsilon)m\rceil\) and
\(0<3\eta<(13/4)\epsilon\). By (8),
\(\tau_l\le(13/4)(l-1)+3\eta m<m\) outside the exceptional
probability. This gives (1).

## 4. The density statement

Use the fixed-target hitting-time input at 1 cited in
[PR 229, PARITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/PARITY.md)
and the positivity for every nonempty component cited in
[PR 230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
These are external to the two probability estimates above.
Write \(X=\lfloor2^{m^{1/4}}\rfloor\), and let
\[
                 U_m(z)=X^{-1}\sum_{1\le x\le X}
                                \mathbf1_{H_m(x,z)>m/4}.
\]
By the fixed-target law, the fraction of \(x\le X\) that hit 1 but
require more than \(m^{1/3}\) steps tends to zero. Indeed this
threshold dominates every fixed multiple of \(\log X\).
For faster hits the uniform bound (2) is \(o(1)\).
For true failures use (1), taking \(\epsilon\) so that
\(4/13-\epsilon>1/4\). Thus the expected fraction on which the test
differs from the decision of never reaching 1 tends to zero.
In particular \(U_m\) converges in mean absolute difference, and
hence in probability, to the failure density. This proves the
claim including the equivalence by positivity.

**Open.** A uniform bound showing \(\liminf_m\mathbb E U_m=0\)
would suffice. The estimates here separate the two types of offsets
after appending a large high part. They do not show how to obtain
that bound for the Hamming test itself.

To check the finite lemmas in this directory with Lean and Mathlib
4.36, put the directory on the Lean search path, compile
\(\texttt{Translate.lean}\) to \(\texttt{Translate.olean}\) and run
\(\texttt{lean -DwarningAsError=true LateHamming.lean}\).
