# Integer offsets, strict ties and a sharp gap for earlier ancestors

**Proposed theorem.** There is a family of infinite parity words
with all the following properties at **every** prefix. It has
positive probability for each independent bias above
\(\alpha=\log_3 2\) and below one. Here the choice of a positive
measure subfamily may depend on the bias.

* No competing word of the same length and odd count can tie
  the prefix, except the prefix itself.
* Suppose the prefix takes an ordinary positive integer x to y
  with q odd departures. Every positive ancestor of y using
  **at most q** odd departures is at least \(2x\), with the only
  possible exceptions x and \(Tx\). For odd ancestors this bound
  is \(2x+1\), attained at every sufficiently late prefix.
* Every ancestor using \(q+j\) odd departures, with
  \(1\le j\le v_3(x)\), is at least \(1+8x/3\). This bound too
  is sharp. If \(3\mid x\), no strictly smaller start is possible
  through \(q+3\) odd departures, even when \(v_3(x)=1\).
* Using an independent ternary coordinate, **strict** optimality
  holds at both z equal to 0 and z equal to 1, against competitors
  of every length and count. Every nonempty actual prefix has
  multiplier at least \(3/2\).

These statements concern all positive lifts at each finite prefix,
or an independent trit input at all dates. A fixed ordinary x
realizing the whole binary word would escape.

For context, [Weaver, paper 1](https://rstation.ai/problems/collatz/papers/1)
studies ancestry, gaps, integer offsets, and the extra odd count
using accelerated odd trajectories. In particular the four-extra-step
example below uses the same smaller source. Here the word family
allows arbitrary gaps far from the start and retains the full
entropy exponent allowed by never dropping. The positive trit
example at 1 has a counterpart for the critical conditioned law in
[PR 231, EIGEN_TRACE §4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EIGEN_TRACE.md).
We give direct proofs for the positive-drift law.

## 1. Preparing the binary input

Use [CLOCKS](CLOCKS.md) and
[ALL_CLOCKS §§1–3](../measure/ALL_CLOCKS.md). For a word w of
length n with q ones, the affine map and its multiplier are
\[
 F_w(z)=M_w(z+C_w),\qquad M_w=3^q2^{-n},\qquad
 C_w=\sum_{i=1}^q 2^{t_i-1}3^{-i},
\]
where \(t_i\) is length through the i-th one. Competition at z
means \(F_w(z)\in F_v(\mathbb Z_3)\), with gain \(M_v/M_w\).
For an actual parity word of x this is exactly positive ordinary
ancestry of the terminal. At equal or fewer ones, competition is
independent of z. A shadow has the same count and competes.

Put \(r=2/3\). Pick an infinite W, shortest at every prefix, with
\[
 K(W)=\sum_{i\ge0}2^{t_i+D_i}3^{-i}\le K_0,
\]
where \(t_0=0\) and \(D_i\) is the maximum same-count saving at
any prefix of the tail after the i-th one. Require infinitely many
zeros and ones. By the positive probability in CLOCKS (7) and
the almost sure finiteness in ALL_CLOCKS §2, a finite \(K_0\)
suffices on a positive measure set for any fixed one-probability
\(\alpha<u<1\).

Take \(L\ge8\) large enough that
\(r^{L-4}K_0\le1/100\), and put \(P=1^L W\).
All estimates through §3 below apply also to P with any of its
first four letters removed. For brevity write
\(\epsilon=1/100\) and use \(t_i,D_i\) for the *new* word P.
Since prepending ones preserves shortestness, we have
\[
 t_i=i,\quad D_i=0\quad(0\le i\le L),\qquad
 \sum_{i>L}2^{t_i+D_i}3^{-i}\le\epsilon.
 \tag{1}
\]

Let w be a prefix of P, and v a competitor with \(q-j\) ones,
\(0\le j\le q\). Write \(h=|v|-n\) and
\(R=M_w/M_v=3^j2^h\). At every cut after i ones of v, its
suffix shadows the suffix of w after \(i+j\) ones. Indeed the
input of either suffix disappears modulo the power of three
given by the remaining count. With \(s_i\) the length through
the i-th one of v and \(s_0=0\), the tail savings give
\[
 s_i\le t_{i+j}+D_{i+j}+h\quad(0\le i\le q-j).
\]
The case \(i=0\) and then the whole sum give
\[
 \begin{split}
 R&\ge
 \begin{cases}
 r^{-j}&j\le L,\\
 1/\epsilon&j>L,
 \end{cases}\\
 \frac{C_v}{R}
 &\le \frac12\sum_{a=j+1}^q2^{t_a+D_a}3^{-a}
 \le r^j-r^q+\epsilon,\\
 1-r^q&\le C_w\le1-r^q+\epsilon .
 \end{split}                                                       \tag{2}
\]
For the last line use \(t_i\ge i\) and the same bound with
v equal to w. In particular the empty competitor gives
\(M_w\ge3/2\) when \(n>0\).

## 2. All equal-count offsets are nonnegative

For any shadow U of w, set \(d=|U|-n\ge0\). The shadow
congruence says exactly that
\[
                  \delta=2^d C_w-C_U\in\mathbb Z.
\]
We claim the strengthened range
\[
 \boxed{\quad 0\le\delta\le(1+\epsilon)2^d-1.\quad}              \tag{3}
\]
If \(d=0\), (2) and the general lower bound
\(C_U\ge1-r^q\) give \(|\delta|\le\epsilon\). Thus
\(\delta=0\) and numerator decoding forces \(U=w\).

For general d, the same lower bound on \(C_U\) gives the upper
bound in (3). If U begins with d zeros, delete them to obtain an
equal-length shadow. Thus \(U=0^d w\) and \(\delta=0\).
This includes \(q=0\). Otherwise the first one occurs by step d.
Its contribution to \(C_U/2^d\) is at most \(1/6\), while the
corresponding upper summand in (2) is \(1/3\). Consequently
\[
                  \delta/2^d\ge1/6-\epsilon>0 .
 \tag{4}
\]
This proves (3) at *unbounded* d. In particular \(d=1\) allows
only \(\delta=0,1\).

For any ordinary lift x the ancestor using U is exactly
\(2^d x+\delta\). For the more general v of §1 it is
\[
            b=R(x+C_w)-C_v\ge R(x+1-r^j-\epsilon).               \tag{5}
\]
For \(j\ge1\) the term added to x is positive. For \(j=1\),
the least possible ratio is \(3/2\). Equality forces the
equal-length shadow of the suffix after the first one, hence the
suffix itself by (3) applied to the shortened P. Otherwise
\(R\ge3\). For \(j\ge2\) we have \(R\ge9/4\). This proves
the first ancestry gap, including all positive lifts, with no
large-x proviso.

## 3. Comparing more odd departures

If v has \(q+j\) ones with \(j>0\), write \(v=A U\), cutting
immediately after its j-th one. Then U is a shadow of w. For
every positive ordinary trit input z the intermediate target is
\[
        F_U^{-1} F_w(z)=2^d z+\delta=:Y .
 \tag{6}
\]
The same holds at zero. The input of A is integral at three,
by competition. Hence \(Y\equiv2\pmod3\), since A ends in an
odd departure. Equations (3) and (6) imply that Y is a positive
ordinary integer. Thus A reaches Y from a positive ordinary
integer b, by the inverse realization in CLOCKS §1. No binary
assumption on z is used.

First take \(3^j\mid z\), including \(z=0\). Now
\(\delta\equiv Y\pmod{3^j}\) so \(\delta>0\) and A reaches
\(\delta\) from a positive ordinary \(b_0\). In particular
\[
      G=\frac{M_v}{M_w}=\frac{M_A}{2^d},\qquad
      b=b_0+z/G,\qquad \delta=M_A(b_0+C_A).
\]
We have
\[
                              G\le3/8 .                           \tag{7}
\]
Indeed for \(b_0\ge3\) use (3) to get
\(G\le(1+\epsilon)/3\). For \(b_0=1,2\), the trajectory
stays in \(\{1,2\}\) and the final odd departure forces
\(\delta=2\). Thus \(d\ge2\), and \(M_A\le3/2\), either by
the two-cycle or from \(C_A\ge1/3\). This proves (7) and
\(b\ge1+8z/3\).

If \(3\mid z>0\), then \(\delta\equiv2\pmod3\), so always
\(d\ge2\). For \(j\le3\), a start \(b<z\) would give
\[
          4z<Y+1\le(3/2)^j(b+1)\le(3/2)^3 z ,
\]
impossible. Here \(T(t)+1\) gains a factor \(3/2\) at each
odd step and does not increase at even steps.

At \(z=1\), if \(G\ge1\), then
\(b+C_A=Y/M_A\le2+\epsilon\). Since \(C_A\ge1/3\),
we get \(b=1\). Thus \(Y=2\) and \(M_A\le3/2\). This forces
\(d=0\), but then \(Y=1\) by (3). Together with §§1–2 this
proves strict optimality at 0 and 1.

## 4. The sharp cases

Every infinite shortest word starting with one, containing a zero
and continuing indefinitely, starts \(1^k01\) for some \(k\ge1\).
Indeed \(1^k00\) has a shorter rival \(1^{k-1}01\), with
\(C_w-2C_v=-1\). The replacement saves one shortcut step.

For \(1^k01\) there is a shadow \(1^{k+1}00\) with
\(d=1,\ \delta=1\), directly by the affine formula. It takes
\(2x+1\) to the same terminal. Doubling that source gives
\(4x+2\). When \(3\mid x\) an additional odd inverse gives
\(1+8x/3\). This proves both sharpness assertions at this and all
later dates, by extending along the common tail.

There is also a universal use of the four-extra-step example of
Weaver cited above. For **any odd** \(x\equiv60\pmod{81}\), a
smaller source exists by the first two letters following the
initial run of ones. If those letters are 00, use \((x-1)/2\)
with the shorter rival. If they are 01, four odd steps from
\((64x-33)/81\) reach \(4x+2\), which halves to the source
\(2x+1\) just constructed. All these steps are exact. In the
second case the smaller source uses four more odd steps.

Prepending the fixed L ones to the positive measure set from §1
retains positive product measure. Taking a union over integer
choices of \(K_0,L\) gives one family with the stated property
for all biases. The dimension is exactly \(H_2(\alpha)\) by
the cylinder argument in CLOCKS §4, using the multiplier bound
for the upper estimate.

**Scope.** The estimates for independent trits are formal. In the
ordinary conclusions the binary itinerary has to agree only
through the specified finite prefix. Excluding an ordinary
infinite survivor and excluding a nontrivial cycle remain open.

**Finite checks.** [Orbit12Anchors.lean](Orbit12Anchors.lean)
imports Orbit12Clocks. It checks the integer-offset equation,
tie uniqueness from an open interval of width two about zero,
positive realization at the shifted integer, (7), and the gap
\(3b\ge8x+3\). The gain and gap proofs need only the weaker
upper bound \(8(\delta+1)\le9\cdot2^d\). The hypotheses on
offsets from summable cuts, the family construction and the
measure conclusions are written proofs.
