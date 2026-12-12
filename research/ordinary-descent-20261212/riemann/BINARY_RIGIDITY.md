# Affine rigidity of stationary binary laws at positive drift

**Proposed written theorem.** We use the conditional entropy
and block convolution method of [ERGODIC](../trit/ERGODIC.md),
with a different translation variable. Its entropy comes from
a **real** limiting correction along a noisy forward path.
We give the argument below, including the comparison under
state-dependent choices.

Write \(T(x)=(3^{e(x)}x+e(x))/2\) on the binary integers
\(\mathbb Z_2\), where \(e(x)=x\bmod 2\). All logarithms are
natural. Write \(a=\log 2,\ b=\log3,\ \alpha=a/b\).

## 1. Consequences

**Affine rigidity.** Let \(\mu\) be any T-invariant ergodic
probability on \(\mathbb Z_2\) with
\(p=\mu\{x:e(x)=1\}>\alpha\). Define
\[
 R(x)=\sum_{i\ge0} e(T^i x)\frac{2^i}{3^{Q_{i+1}(x)}},\qquad
              Q_i(x)=\sum_{s<i}e(T^s x).
\]
This real sum is finite almost surely, by the ergodic theorem.
Its binary sum is \(-x\). There is a **single** Borel set
\(G\) of full \(\mu\)-measure such that
\[
 \boxed{\quad x,\ Ax+B\in G,\quad A,B\in\mathbb Q,\quad A\ne0
              \quad\Longrightarrow\quad
                 R(Ax+B)=A R(x)-B .\quad}                       \tag{1}
\]
Thus on this set the lift \(x\mapsto -R(x)\) respects every
rational affine relation between two points, including
relations outside the stated T dynamics.

In particular each integer-translate class in G has a rightmost
representative, in the sense that for each \(x\in G\) the set
of ordinary integers \(d\) with \(x+d\in G\) has a maximum.
Indeed \(R\ge1\) for a path with infinitely many ones by
comparison with their earliest possible dates, so
\(d\le R(x)-1\). The law cannot be quasi-invariant under a
nonzero ordinary integer translation. It is mutually singular
with any of its images under \(x\mapsto Ax+B\) with
\(A<0,\ B\ge0\) rational, viewing the measures on
\(\mathbb Q_2\). There are no nonnegative rationals in G:
at a rational x use \(A=2,B=-x\).

**Independent additive noise.** Let \(U_i\) be iid with
finite support on nonnegative integers containing both
parities, and take the random shortcut
\[
                          X_{i+1}=T(X_i)+U_i .
\]
For any initial binary integer independent of the noises,
almost surely
\[
                \limsup_n \frac1n\sum_{i<n}e(X_i)\le\alpha .    \tag{2}
\]
For an ordinary nonnegative initial integer this implies
\(\log(1+X_n)=o(n)\) almost surely. The probabilities of
the two parities of the noise may be arbitrarily unequal.
This excludes positive exponential growth, but it gives
neither boundedness of noisy paths nor a bound for the
unperturbed map by taking a limit in the noise law.

## 2. A state-dependent affine kernel

Consider a stationary ergodic Markov path with binary state
\(X_i\). At this state choose a label \(U_i\) by a fixed
measurable finite-alphabet probability kernel depending on
\(X_i\). Then apply
\[
  X_{i+1}=A_{U_i}\,T(X_i)+B_{U_i}=\ell_i X_i+c_i,\qquad
  \ell_i=A_{U_i}3^{e_i}/2,\quad c_i=A_{U_i}e_i/2+B_{U_i},
  \quad e_i=e(X_i).                                             \tag{3}
\]
All \(A_u,B_u\) are rational,
\(A_u\in\mathbb Z_2^\times,\ B_u\in\mathbb Z_2\); the real
slopes may have either sign. Let
\([x]_n\) denote the least residue modulo \(2^n\), and let
\(L_n=\prod_{i<n}\ell_i\), with \(L_0=1\).

**Kernel theorem.** Suppose
\[
            \mathbb E\log|\ell_0|>0,\qquad
            \limsup_n n^{-1}H([X_0]_n)<a .                     \tag{4}
\]
Then the almost surely convergent real variable
\[
                    R_*=\sum_{i\ge0} c_i/L_{i+1}                \tag{5}
\]
is determined almost surely by \(X_0\) alone.

The first condition gives convergence by the ergodic theorem
and boundedness of \(c_i\). To prove the assertion we first
record some entropy facts, without assuming positive drift.
Use two-sided stationary paths and write
\(\mathcal P_i=\sigma(e_j,U_j:j<i)\),
\(h_L=H(e_0,U_0\mid\mathcal P_0)\) and \(h_U=H(U_0\mid X_0)\).
Put \(h=h_L-h_U\). Use \(Z=[X_0]_n\) and \(D=U_{[0,n)}\).
The letter pair word \((e_i,U_i)_{i<n}\) and the pair
\((Z,D)\) determine one another: at each specified step
inversion has odd unit times two as its binary multiplier.
The Markov property and coding give
\[
 \begin{split}
 H(D\mid X_0,\mathcal P_0)&=nh_U,\\
 nh_U\le H(D\mid Z,\mathcal P_0)&\le H(D\mid Z)
             \le \sum_{i<n} H(U_i\mid [X_i]_{n-i})
              =nh_U+o(n).
 \end{split}                                                    \tag{6}
\]
Indeed the initial n bits and previous labels determine the
indicated remaining bits at every step. The last estimate is
martingale convergence and Cesàro averaging, with no continuity
requirement on the noise kernel. The ordinary entropy of n
letter pairs is \(nh_L+o(n)\) by the same argument on growing
finite pasts, and given the full past it is exactly \(nh_L\).
Thus
\[
      H(Z)=nh+o(n),\qquad H(Z\mid\mathcal P_0)=nh+o(n),\qquad
                          I(X_0;D\mid Z)=o(n).                  \tag{7}
\]
In particular the limit in (4) exists.

## 3. Entropy defects at binary scales

Here is the needed version of the local argument in
[ERGODIC §2](../trit/ERGODIC.md). Assume \(h<a\).
For every \(\tau>0\) there exist a fixed integer \(l>0\)
and \(\epsilon>0\) such that for all large j,
the conditional law of the l bits beginning at position j
of \(X_0\), given \(\mathcal P_0,[X_0]_j\), has realized
entropy at most \((a-\epsilon)l\) outside a set of probability
at most \(\tau\). Position zero is the least significant bit.

For \(s\le t\), let \(H_{s,t}\) be the realized entropy of
bit \(t-s\) of \(X_s\), given
\(\mathcal P_s,[X_s]_{t-s}\). If \(s<s'\le t\), giving the
intervening letter pairs refines this conditioning to the
one at \(s'\), and the bit at the coarser origin is a known
permutation of the bit at the other origin. This follows
from (3) since \(2\ell_i\) is an odd unit. Consequently
\(\mathbb E H_{0,j}\) is nondecreasing in j and tends to h
by (7) and the chain rule. Moreover \(H_{s,t}\) converges
in \(L^1\) as \(s\to-\infty\). Indeed the expected relative
entropy of the refined law of the same bit against the
coarser law is the difference of the expected entropies.
This tends to zero when both distances tend to infinity.
Pinsker and continuity of binary entropy give the Cauchy
property. The limiting sequence in t is stationary ergodic
with mean h. The ergodic theorem, then this \(L^1\)
approximation, show that for some \(\epsilon>0\), large
fixed l and all sufficiently large j,
\[
           \sum_{r<l}(a-H_{0,j+r})\ge 2\epsilon l
\]
except with probability at most \(\tau/2\). The conditional
expectation of this sum given \(\mathcal P_0,[X_0]_j\) is
the defect of the conditional block entropy. If that defect
is below \(\epsilon l\), the conditional probability of the
exception exceeds \(1/2\). This proves the assertion.

## 4. A translation over the binary integers

Let N be the vector of counts of the finitely many letter
pairs in the first n positions. Thus \(H(N)=O(\log(n+1))\)
and N determines \(L_n\). Put
\[
 \begin{split}
    W&=(X_0-Z)/2^n,\qquad Y=(2^n L_n)W,\\
    V&=L_n\left(Z+\sum_{i<n} c_i/L_{i+1}\right),\qquad
                     X_n=Y+V,\qquad \mathcal C=(Z,N).
 \end{split}                                                    \tag{8}
\]
The rational value V is the endpoint of (3) from Z using
the same choices and parities, so it is a binary integer.
Its numerator and denominator in lowest terms are at most
\(\exp(O(n))\) in absolute value, since (3) uses finitely
many rational affine maps and \(Z<2^n\). Fix a sufficiently
large integer C and set \(m=Cn\). Reduction modulo \(2^m\)
is injective among these possible V, by clearing the odd
denominators of a pair and bounding the cross difference.

By (7) the following estimates hold:
\[
 \begin{split}
 H([Y]_m\mid\mathcal C)&=mh+o(n),&
 I([Y]_m;[V]_m\mid\mathcal C)&=o(n),\\
 H([X_n]_m\mid\mathcal C)&\le mh+o(n),&
 I([W]_m;\mathcal P_0,D\mid Z)&=o(n).
 \end{split}                                                    \tag{9}
\]
For the last estimate, the past accounts for \(o(n)\)
by (7) for \(n+m\), and D accounts for at most
\(H(D\mid Z)-H(D\mid X_0,\mathcal P_0)=o(n)\).
The first two follow since N,V are functions of \(Z,D\)
and \(2^nL_n\) is a unit known given N. For the third
use stationarity.

We claim
\[
                           H(V\mid\mathcal C)=o(n).              \tag{10}
\]
Here are details. For each position j of the m bits let
\(\mathcal B_j=(\mathcal C,[Y]_j,[V]_j)\). For fixed l
write P and S for the conditional distributions of the
l-bit blocks of Y and V starting at j given \(\mathcal B_j\).
For full blocks,
\[
           \sum_{j=0}^{m-l}\mathbb E[H(P*S)-H(P)]=o(n),          \tag{11}
\]
with convolution on \(\mathbb Z/2^l\mathbb Z\). Indeed
first partition the m bits into l-blocks with at most two
partial end blocks. By (9) the sum over this partition of
the block mutual informations given \(\mathcal B_j\) is
\(o(n)\): condition each Y block further on all V digits
and use the chain rule on Y. Thus the entropy of the true
conditional sum block may be replaced by that of \(P*S\)
with total error \(o(n)\), by Pinsker and continuity on
the fixed alphabet. The carry is already known. The sum of
the true conditional sum entropies is at most
\(H([X_n]_m\mid\mathcal C)\), while the sum of baseline
entropies is at least \(H([Y]_m\mid\mathcal C,[V]_m)\).
The convolution gains are nonnegative. Apply these bounds
for every offset of the partition to obtain (11).

By §3, outside a total exceptional probability sum at most
\(\tau m+o(n)\), the distributions P have entropy at most
\((a-\epsilon/2)l\). To verify the conditioning here,
the block of Y is a known permutation of that of W given
the lower bits and N. For W, the fields \(\mathcal B_j\)
and \((\mathcal P_0,[X_0]_{n+j})\) both refine
\([X_0]_{n+j}\) and are refined by
\((\mathcal P_0,D,[X_0]_{n+j})\). The sum of expected
relative entropies of each refined block law against the
baseline given \([X_0]_{n+j}\) is \(o(n)\), by the last
line of (9) and the chain rule over fixed-offset partitions.
Pinsker and continuity therefore transfer §3.

If (10) fails along a subsequence, the first-digit
entropies \(H(S\bmod2)\) exceed some fixed \(\xi>0\)
on a total probability sum at least \(\delta m\) over
full-block starts for some \(\delta>0\), for every fixed l
and large n along that subsequence. Indeed the sum of
the expected first-digit entropies over all positions is
at least \(H([V]_m\mid\mathcal C,[Y]_m)\) by conditioning
further on all Y digits, and use (9) and the injectivity
in (8). Choose \(\tau<\delta/2\) and the corresponding l.
At every start with both the entropy defect of P and this
ambiguity of S, the gain in (11) is bounded below by a
strictly positive constant. Equality in entropy concavity
would require invariance of P under translation by an odd
difference, hence uniformity. Use compactness for the
strict lower bound. This contradicts (11), proving (10).

## 5. The real series carries information about the choices

Write \(R_k\) for (5) stopped after k terms. From (8),
the data \(X_0,N,V\) determine \(R_n\). Given also the first
i choices, they determine the remaining series
\(R_{n-i}\) at date i by subtracting the initial terms
and multiplying by \(L_i\). Thus
\[
 H(D\mid X_0,N,V)
         \le \sum_{i<n} H(U_0\mid X_0,R_{n-i})
         \le n H(U_0\mid X_0,R_*)+o(n).
\]
The first inequality uses the chain rule and stationarity.
For the second use almost sure convergence and finite
partitions of the real variable by intervals with null
boundaries, together with finite binary precision. Their
entropies converge at fixed partitions, and refining the
partitions gives the stated limsup by martingale convergence.
On the other hand \(H(D\mid X_0)=nh_U\) and
\[
        H(N,V\mid X_0)\le H(N)+H(V\mid\mathcal C)=o(n)
\]
by (10). Hence \(I(U_0;R_*\mid X_0)=0\).

This forces \(R_*\) to be determined by \(X_0\). Indeed,
conditioned on \(X_0\) and the first i choices the law
of the remaining path is the Markov law from \(X_i\).
The full series is a known invertible affine function of
the remaining series. Its conditional mutual information
with the next choice is therefore again zero, by stationarity.
Consequently every finite prefix of choices is conditionally
independent of \(R_*\) given \(X_0\), and the same holds
for the full choice sequence. But \(X_0\) and that sequence
determine \(R_*\). This proves the kernel theorem.

## 6. Proof of affine rigidity

Return to the T-invariant law of §1. Its binary entropy
rate is strictly below a. Indeed the first n parity bits
and \([X_0]_n\) determine each other by the binary parity
bijection, so their entropy is at most
\(n[-p\log p-(1-p)\log(1-p)]<na\).

Fix a rational affine bijection \(g(y)=Ay+B\) of the binary
integers with A a binary unit. Let
\(\sigma=\mu\wedge(g^{-1})_*\mu\) be the greatest common
submeasure, obtained by taking the minimum of densities
with respect to the sum. Both \(\sigma\) and \(g_*\sigma\)
are dominated by \(\mu\). Starting at x first pass to
\(y=T x\), then choose
\[
 \begin{array}{c|c}
       \text{state} &\text{probability}\\ \hline
       g y & \tfrac14\,d\sigma/d\mu(y)\\
       g^{-1} y & \tfrac14\,d(g_*\sigma)/d\mu(y)\\
       y & \text{remaining probability}.
 \end{array}
\]
Use separate labels even if the new states coincide.
The two exchanges of mass balance, so \(\mu\) is stationary.
The mean log slope is still \(pb-a>0\), since the uses of
g and its inverse have equal probabilities.

The stationary Markov law is ergodic. For detail, a
shift-invariant event can be read from the future at every
date, modulo null sets, by approximating it by cylinder
events and shifting them forward. Its conditional probability
given the history through the current state and before the
new label is a function of that state alone by the Markov
property. These conditional probabilities are a stationary
bounded martingale and thus constant along each path almost
surely. Since the transition \(x\mapsto T x\) always has
positive probability, the state function is T-invariant
almost surely and hence constant by ergodicity of \(\mu\).
Martingale convergence now gives probability zero or one.

Apply the kernel theorem. Write the resulting real correction
as \(r(X_0)\). By separating the first term of (5) we have
\(r(X_1)=\ell_0 r(X_0)-c_0\) almost surely. In particular
on the unchanged choice,
\[
              r(Tx)=(3^{e(x)}r(x)-e(x))/2
                                        \quad\mu\text{-a.e.}
\]
Iterating this equation gives \(r=R\) almost surely. The
remainder \(2^n3^{-Q_n(x)}r(T^nx)\) tends to zero in
probability by positive drift, stationarity and finiteness
of r. The changed choice therefore gives
\[
                   R(gy)=A R(y)-B\qquad\sigma\text{-a.e.}
\]
For the Borel set of failures with both points in the
domain of R, the two defining measures of \(\sigma\) are
mutually singular on that set. Partition it into one
\(\mu\)-null set and another whose g-image is \(\mu\)-null.
Discard the first and the image of the second. Taking
countably many such exclusions gives one full-measure set
on which the assertion holds for every rational affine
bijection of \(\mathbb Z_2\) whenever both points belong to
the set. Intersect also its nonnegative T-preimages so the
set is forward invariant.

To remove the unit restriction, if \(v_2(A)=k\ge0\) apply
\(T^k\) to \(z=Ax+B\in G\). With the k parities at z fixed,
\(T^k z=Cz+D'\) with \(C=3^{Q_k(z)}/2^k\). The slope
\(CA\) is a binary unit and the new intercept is integral
in the binary integers since x and \(T^k z\) are. The
already proved assertion applies. The identity
\(R(T^k z)=C R(z)-D'\) then gives (1).
If \(v_2(A)<0\), interchange the two points and use the
inverse relation. This proves (1).

## 7. Independent noise and ordinary starts

First consider any stationary ergodic Markov law taking
\(A_u=1,B_u=u\), with the choices iid independent of the
present and past states. If \(p>\alpha\), both hypotheses
in (4) hold. Indeed for any fixed choice word the n
parities still encode \([X_0]_n\) by the same triangular
bijection. Thus
\[
         H([X_0]_n)=H(e_{[0,n)}\mid D)
                         \le n[-p\log p-(1-p)\log(1-p)] .
\]
The kernel theorem makes the real series deterministic
given the initial state. This is impossible. Put
\(v=\max\operatorname{supp} U>0\). For any given state
and positive integer m one can force the states at dates
1 through m even, choosing successively an allowed noise of
the needed parity. Then take noise v at date m.
This event has positive conditional probability. The term
at m in (5) is at least \(2^{m+1}v/3\) since through
date m there was at most one odd bit and
\(c_m=e_m/2+v\). All terms are nonnegative. Thus on a
set of initial states of full measure the conditional
support is unbounded, a contradiction. Hence \(p\le\alpha\).

For completeness, this stationary conclusion controls all
macroscopic portions of almost every path from the initial
law of (2). For every finite test of the history through
\(X_i\) and before \(U_i\), formed from a bounded window
of earlier labels and state residues, multiply its indicator
by \(1_{\{U_i=u\}}-\Pr(U=u)\). The sums through n are
\(o(n)\) almost surely by the bounded martingale difference
law, simultaneously for this countable family.
The same errors are \(o(n)\) uniformly on subintervals of
the first n dates by subtraction. Any subsequential limit
of empirical path measures on intervals of length at least
\(\epsilon n\), for fixed \(\epsilon>0\), is stationary by
telescoping. Such limits exist on subsequences by compactness
of the path space, with arbitrary padding at the left.
The transition equation passes by continuity. The tests
show that the fresh label has its stated independent law.
This also holds on almost every ergodic component since
the component is measurable in the past by backward
averages of a countable family of finite-window tests.
The stationary conclusion therefore bounds the limiting
odd frequency by \(\alpha\). Taking the full interval
gives (2). More generally
\[
    \max_{0\le i\le j\le n}
       \left(b\sum_{i\le k<j}e_k-a(j-i)\right)=o(n)
\]
almost surely: any fixed positive linear excess would need
a macroscopic interval. For an ordinary nonnegative start
expand (3) through n. Each product of consecutive slopes
is bounded by \(\exp(o(n))\) by this last assertion, the
translations are bounded, and there are at most n of them.
This proves the subexponential height claim.

## 8. Finite verification

[BinaryRigidity.lean](BinaryRigidity.lean) proves affine
splitting, recovery of a remaining real correction from
the endpoint, composition of the chart relation, the
integer-noise binary translation and correction identities,
and existence of the forced even prefix with the lower bound
used in §7. [check_binary_rigidity.py](check_binary_rigidity.py)
checks the identities on rational slopes including a negative
one, the noise construction, and finite parity coding.
The entropy and stationary arguments are written proofs.
