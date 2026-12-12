# Simultaneous histories at every forward ray

**Status.** Proposed written theorem. The finite combinatorial arguments
have Lean counterparts. The asymptotic results here use the two-test
bounds from the pursuit branch and the proposed estimates in
[LANDING](LANDING.md). No assertion about existence of a nontrivial
component is needed.

Use the shortcut map T and odd map U of [LANDING](LANDING.md). Let
\(Q_j(x)\) count odd departures in the first j T-steps, so
\(C_j(x)=(T^jx,Q_j(x))\) is the labelled endpoint. Call B a *spine*
when it is a subset of the positive integers, forward invariant under
T, on which T is injective. Examples are the union of all cycles and,
optionally, one infinite simple forward ray from each of any collection
of other components. The choices may be arbitrary. In particular one
can take a spine met by every trajectory, by choosing one forward ray
per unbounded component. Two integers are in the same component if
some forward iterates coincide, with the dates allowed to differ.

For \(d\ge0\) put
\[
 B_d=\{x:\exists j\ge0,\ T^jx\in B,\ Q_j(x)\le d\},\qquad
 M_d=\{v:\exists j\ge0,\ T^jv\in B_d,\ \min_{0\le i\le j}T^i v=v\}.
\]
Arbitrarily many even steps are allowed. For a start x meeting B,
let \(V_d(x)\) be the minimum through the first entrance to \(B_d\),
including both endpoints. Give all starts avoiding B a single separate
symbol. Then \(V_d\in M_d\) on success.

For odd starts, \(V_d\) determines the first odd point of B reached and
the last d odd points before it, or the entire shorter incoming history.
Indeed from \(V_d\) one can continue to the first entrance to \(B_d\)
and then into B. If the original start belonged to \(B_d\) then
\(V_d=x\). Otherwise the first entrance to \(B_d\) leaves exactly d odd
departures before B. To see this, the number remaining before B changes
by either zero or one in a T-step. A first entrance to B at an even
point continues inside B to its first odd point with no additional odd
departures. The label also determines the full trajectory **after** this
arrival, whether or not it is bounded.

## 1. Uniform result

Let \(g=0.06102\) and \(\rho=1-g\). For each \(\epsilon>0\) there is
\(C_\epsilon\ge2\), independent of B and d, such that

* in every translated interval I of m positive integers,
  \[
                   |M_d\cap I|\le C_\epsilon^{d+1}m^{\rho+\epsilon};
                                                               \tag{1}
  \]
* for a uniform odd source in \([X,2X)\), \(X\ge2\), or a uniform odd
  source in an initial interval, and any \(R\ge2\),
  \[
   \Pr(V_d\text{ is finite and }>R)\le C_\epsilon^{d+1}R^{-g+\epsilon}.
                                                               \tag{2}
  \]
* For every \(\rho<a<1\), the probabilities p of the labels, including
  the extra symbol, satisfy
  \[
                \sum_v p(v)^a\le C_a^{d+1}.                   \tag{3}
  \]
  Consequently all the histories above have Shannon entropy
  \(O(d+1)\), with absolute constant, and the same bound for Rényi
  entropy with constant depending on the order a. These statements
  also hold along any limiting laws of the labels.

This includes incoming histories simultaneously over all components.
It gives a tail for the minimum **before reaching** the last d odd
departures. It places no such bound on the physical size of an odd point
in those departures. A large excursion from a small known seed already
has a short description.

## 2. The finite compression

For any integers \(k\ge l\ge0\) let
\[
   S_l=\{v\in I:T^i v\ge v\ \text{for }0\le i\le l\},\qquad
   F_k=|C_k(I)|,\qquad W(k,d)=\sum_{j=0}^d {k\choose j}.
\]
Here and below binomial coefficients are zero above k. Then
\[
   |M_d\cap I|\le l+1+|S_l|
       + F_k(l+1)^2(k+1)W(k,d).                                 \tag{4}
\]
For the exact spine B in place of \(B_d\) the factor \((k+1)W(k,d)\)
can be omitted.

Discard sources \(v\le l\) and those in \(S_l\). A remaining marked v
has a witness \(t\le l\) with \(T^t v\in B_d\) and all values through
time t at least v. Record

1. \(C_k(v)\), t, and the residue of v modulo \(l+1\),
2. the number n of further steps until the first entrance to B or time
   k, whichever comes first, and the parity mask of these n steps.

The mask has at most d ones. Two records agreeing give the same state
at \(t+n\) by injectivity on B, or immediately when \(t+n=k\). The
mask recovers the state at t by exact reversal. The tail is now known,
so the total odd count at k recovers the one at t. Finally if \(v>l\)
and \(v\le T^i v\) throughout \(0\le i\le t\le l\), then
\[
                3^{Q_t}v\le 2^t T^t v\le 3^{Q_t}(v+t).
\]
The upper bound follows by induction. At an odd departure i one adds
\(2^i\) to three times the previous lifted numerator. The earlier
upper bound and \(T^i v\ge v\) give \(2^i\le 2\cdot3^{Q_i}\).
Thus the two possible sources differ by at most t and their residue
identifies them. Counting the records proves (4).

The Lean statements are
[Marked.marked_bound](Marked.lean) and
[Marked.marked_near](Window.lean) in namespace Kepler. There is also a
fully finite bound independent of the pursuit input. For \(t\ge1\),
\(m=2^{64t}\) and \(A=4060000000000000000\), it is
\[
     |M_d\cap I|\le 64t+1+
      A^t\left(1+3(39t+1)(64t+1)^3 W(64t,d)\right).              \tag{5}
\]
Indeed for \(k=64t\) the sum of
\(3^{Q_k(x)}2^{k-Q_k(x)}\) over I is at most \(5^k\) by binary
splitting. The population with \(Q_k\ge39t\) has size at most \(A^t\).
The remaining large sources drop below themselves by time k since
\(2\cdot3^{39t}<2^{64t}\). For each smaller odd count q the possible
endpoints lie in a translated interval with at most \(3\cdot3^q\)
integers by the affine formula. Thus one can apply the short part of
(4) to those sources. This is [Marked.uniform_near](Window.lean),
using [Uniform](Uniform.lean), with the base inequalities checked as
integer comparisons. The exponent \(\log_2(A)/64\) is below 0.966.

## 3. A linear deadline for the labelled compression

Here is how to use the stronger proposed pursuit estimates without
incurring a quadratic clock in \(\log m\). We indicate exactly where
their four-factor estimate enters.

Take \(m=2^{3L}\), \(D=\lceil3L/100000\rceil\),
\(\theta=\log_3 2\). In every interval of that length, the number of
sources with
\[
              Q_i\ge\theta(i-D-2)\qquad(i=L,4L)               \tag{6}
\]
is \(O(2^{3\rho L})\). This is the two-test proof in
[FREE](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/arithmetic/FREE.md)
with the growing deficit in
[BARRIER](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/arithmetic/BARRIER.md).
The use of BARRIER here is just the change of the two thresholds. The
proof in FREE allows arbitrary translation. In its spacing step
\(L-D-2>(1-10^{-4})L\) for large L, and dividing out the weight costs
the extra factor \(1.46608^{\theta(D+2)}\). The resulting exponent
before absorbing polynomial factors is at most
\(0.93894+10^{-4}/4+10^{-5}=0.938975<\rho\).
Sources above \(4L\) in \(S_{4L}\) satisfy (6) by the displayed
no-descent upper bound in §2. Thus
\(|S_{4L}|\ll2^{3\rho L}\).

Let \(G_L\) be the supremum of \(F_{k_L}\) on these translated
intervals at \(k_L=4000000L\). For a failed test i in (6), fix
\(q=Q_i\). The diameter of the possible images at i is at most
\[
               2^{3L-D-2}+(3/2)^{4L}.
\]
This follows from the affine formula and the upper bound \(3^i\) on
its correction numerator (replace every bit by one). Hence for all
large L they fit in one interval of \(2^{3(L-j)}\) integers where
\(j=\lfloor L/100000\rfloor\). There are \(O(L)\) choices of i and q.
Since \(k_L-i\ge k_{L-j}\) and a labelled endpoint determines all
later labelled endpoints, we have
\[
              G_L\le C_0 2^{3\rho L}+ C_1 L G_{L-j}.
\]
After division by \(2^{3\rho L}\), the coefficient of the preceding
normalized quantity is \(O(L 2^{-3\rho j})\), eventually below 1/2.
Induction proves \(G_L\ll2^{3\rho L}\). This uses a large absolute
clock coefficient to obtain a genuinely linear deadline.

For \(0<z<1\), \(W(k,d)\le z^{-d}(1+z)^k\). Given
\(\epsilon>0\), choose z so small that
\((1+z)^{4000000L}\le2^{(3\epsilon/2)L}\). Substitute the two counts
in (4), absorb the polynomial factors and enlarge an arbitrary interval
to the next length \(2^{3L}\). This proves (1). Formula (5) gives the
same type of assertion with \(\rho\) replaced by 0.966 without the
two-test input.

## 4. The label law

The set \(B_d\) is forward invariant. If a finite \(V_d(x)\) is
greater than R, every value through first entrance to \(B_d\) exceeds
R. Thus the first odd landing below or at R either fails or belongs to
\(B_d\cap[1,R]\). This containment is also
[Marked.near_landing](Window.lean). Since \(B_d\subset M_d\), apply
(1) with \(\epsilon/3\) and [Theorem A in LANDING](LANDING.md), using
\(\Psi_C(s)\ll_\eta s^{1-\eta}\) for every \(0<\eta<1\). This proves
(2) for \(X\ge R\) after choosing \(\eta\) sufficiently small. When
\(X<R<2X\), only starts greater than R contribute, and the relevant
numerator is bounded by the count in \([R,2R)\), with comparable
denominator. The case \(2X\le R\) is empty. Dyadic summation gives
the initial-interval version, absorbing bounded endpoints separately.

In \([R,2R)\), the sum of the a-th powers of label probabilities is
at most
\[
          |M_d\cap[R,2R)|^{1-a}\Pr(V_d\ge R,\ V_d\text{ finite})^a
           \ll C_\epsilon^{d+1}R^{\rho+\epsilon-a}.
\]
Take \(0<\epsilon<a-\rho\) and sum over dyadic R to get (3).
Identifying labels under a deterministic map can only decrease this
sum. Monotonicity of Rényi entropy gives the Shannon bound as well.
The tail is uniform, so no mass can escape to unbounded labels at
fixed d. Along convergent subsequences the same shell argument with
strict exponent slack also gives convergence of these entropies.
