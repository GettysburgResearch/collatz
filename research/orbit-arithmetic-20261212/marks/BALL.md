# Radical bounds for a whole undirected ball and a test for actual descent

**Proposed, conditional.** Let \(T(2n)=n,\ T(2n+1)=3n+2\).
Connect every positive n to \(T(n)\) by an undirected edge.
Write \(R(n)=\operatorname{rad}(n)\) and take binary logs.
The core of n is the result of removing every factor of 2 and 3.
The two results below use different statements of the
[December 11 abc preprint](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex).
They apply to paths of ordinary integers. No statistical assumption
on their parities is required.

## 1. Many paths simultaneously

Fix \(m\ge2\), \(\epsilon>0\). For some \(c>0\), all sufficiently
large X and any m vertices \(y_j\) with **distinct cores** in the
undirected ball of radius \(c\log X\) about X,
\[
                  R\left(\prod_j y_j\right)\ge X^{m-1-\epsilon}.       \tag{1}
\]
One may choose the vertices and paths after inspecting the entire
ball. In particular for each fixed \(\delta>0\) there is a radius
coefficient \(c_\delta>0\) for which the ball has only a bounded
number of cores represented by \(R(y)\le y^{1-\delta}\). If
\(R(X)\le X^\theta\) then every other core y in a sufficiently small
ball has \(R(y)\ge X^{1-\theta-\epsilon}\), by taking \(m=2\)
and including X. The precise meaning of the last statement is
that it holds for every representative y in the ball whose core
differs from that of X.

Here is a proof. A path of h steps from X gives
\[
            D y=A X+C-B,\qquad
            1\le A,D\le4^h,\quad B,C\ge0,\quad B+C\le4^h,
\]
with A and D supported on 2 and 3 only. The four updates for
\((A,D,C,B)\), starting at \((1,1,0,0)\), are
\[
\begin{array}{c|c}
 y\mapsto y/2 &(A,2D,C,B)\\
 y\mapsto(3y+1)/2 &(3A,2D,3C+D,3B)\\
 y\mapsto2y &(2A,D,2C,2B)\\
 y\mapsto(2y-1)/3 &(2A,3D,2C,2B+D).
\end{array}
\]
Thus equal zeros of any two forms \(A_j U+(C_j-B_j)V\) force the
ratio of their values at \((X,1)\) to be supported on 2 and 3.
The vertices would have the same core. Adjoin the form V and
apply the moving binary forms input just as in [Moving marks](MARKS.md).
The coefficient height of the product is at most
\(m(1+2c\log X)\), by its coefficient one-norm. The radical of
its value is at most \(6R(\prod y_j)\). This gives (1).
For the bounded count choose \(m\delta>2\), \(\epsilon=1/4\),
and shrink c further so \(mc<1/4\). Every edge changes a positive
integer by at most a factor two in either direction. Consequently
\(\sum_j\log R(y_j)\le m(1-\delta)(1+c)\log X\) for m exceptional
representatives, which contradicts (1) for \(0<\delta\le1\).
Larger \(\delta\) give the conclusion directly.

## 2. Two endpoints with a full logarithmic horizon

For this part only the classical abc inequality is needed. Given
fixed \(K>0,\epsilon>0\), let \(x,y\le X\) meet at
\(T^h x=T^k y\), \(0\le h,k\le K\log X\), and let M be the
least value on the two paths including both endpoints. If their
leading terms differ, then for all sufficiently large X
\[
                        M\le X^\epsilon R(xy).                       \tag{2}
\]
Here **K can be arbitrarily large, fixed before X tends to infinity**.
Distinct cores suffice for the leading term condition. It always
holds if one arm has zero length and the other has at least one
odd departure, even when the cores agree.

To prove it write \(q,r\) for the two odd counts. Let
\(U=2^k3^q x,\ V=2^h3^r y\). These are the leading terms.
The common value after scaling by \(2^{h+k}\) is U times
\(\prod_{i<h,\ T^i x\ {\rm odd}}(1+1/(3T^i x))\), and likewise
for V. In particular when \(M\ge h+k\) we have
\[
               0<|U-V|/\max(U,V)\le 2(h+k)/M .
\]
If \(M<h+k\) the conclusion is automatic. Put \(g=\gcd(U,V)\),
\(Z=\max(U,V)/g\) and \(D=|U-V|/g\). For every \(\eta>0\), abc
on the coprime triple gives
\[
             Z\ll_\eta (6R(xy)D)^{1+\eta}.
\]
Indeed the two divided endpoints involve only primes in \(6xy\).
Consequently
\[
     M\ll_\eta (h+k) R(xy) Z^{\eta/(1+\eta)},\qquad
     Z\le X^{1+K\log 6}.
\]
Choosing \(\eta\) small in terms of K and \(\epsilon\) proves (2).
This uses the first theorem of the cited manuscript only as a
source for abc. It does not require the enormous explicit constant.

As an example, if \(x>1\) is odd, \(0<h\le K\log x\), and
\(R(x\,T^h x)\le x^{1-\delta}\), (2) with \(X=x\) and
\(\epsilon=\delta/2\) still applies after enlarging the exponent
in the upper bound for Z. Indeed \(T^h x\le 2^h x\) and
\(Z\le x^{1+K\log 6}\) for this one-arm comparison. Therefore a
**strict descent below x occurs by date h** for all sufficiently large x.
In a hypothetical counterexample minimal among all starts this
would have to fail for every such h, for each fixed \(\delta>0\).
We have no reason that such a pair of small radicals must occur.
The condition \(U\ne V\) in the two-arm form may not be dropped,
as witnessed by \(x=2y,\ h=1,\ k=0\) for y a large power of two.

## Formal scope

[Walk.lean](Walk.lean) verifies the four step formulas, bounds,
coprimality of the coefficients with every integer prime to six
and separation of the zeros for endpoints prime to six. The
extension to distinct cores uses elementary unique factorization.
The height argument and §2 are written. Replay as for Clock.lean,
substituting Walk.lean.

[Meeting.lean](Meeting.lean) also proves a stronger finite version of
the relative gap bound of §2. For the smaller leading term U with odd
count q, the theorem `leadingGap` gives
\(2M(V-U)\le qV\) when \(q\le M\). The theorem `slack` proves
strictness on a single arm with an odd departure. These proofs use
integer arithmetic directly. Replay with the same command and
Meeting.lean in place of Walk.lean.
