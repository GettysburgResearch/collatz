# The finite prefix cutoff is at most cubic

**Lean-checked theorem.** Use the notation of [Finite labels](FINITE_LABELS.md). The exponential term in §2 can be removed. If \(u_i\) is odd, \(Q_j(u_j)\le R\) for \(0\le j\le i\), and
\[
                        i>(R+4)R(R+1),
\]
then \(u_i\equiv5\pmod8\). See [PolynomialCut.lean](PolynomialCut.lean), theorem `PolynomialCut.cubic`. The hypothesis there is stated on the successive truncations \(\lfloor u_i/2^k\rfloor=u_{i-k}\). Equivalently, a late one not preceded by 10 forces an odd count at least of order \(i^{1/3}\) on some prefix. This does not require a source coloring.

The previous proof searches a whole multiplicative period modulo \(3^q\) to bring a numerator to one. Instead truncate high into a run of halvings, then discard low bits until the residual numerator is even. This suffices to change signs under the dynamics.

## A residual numerator of either sign

Suppose \(D=3^q\) with \(q\ge2\), \(0<b<D,\ 3\nmid b\), and
\[
                     Dv+b=2^s z .
\]
Assume the count condition on v through s bits, including every truncation. Then
\[
                     2^s\le(D-b)(D+3)^{R+2}.                      \tag{1}
\]
For \(s>0\), b and v have the same parity. When odd, replace
\((v,b,s)\) by \((\lfloor v/2\rfloor,(b+D)/2,s-1)\). The same hypotheses hold and the deficit \(D-b\) halves. The assertion thus follows inductively, including if precision runs out.

For even b take one even shortcut step. The signed numerator is now \(-d=-b/2\). As long as it stays negative, \(0<d\le D/2\). An even step halves d. An odd step that stays negative replaces it by \((3d-D)/2\le d/2\). There is no exact zero. Initially \(3\nmid d\) and \(9\mid D\), excluding \(3d=D\). After a further negative tick \(d\le D/4\). Once the numerator turns positive, each odd tick grows it by at most a factor \((D+3)/2\) and each even tick halves it. The formal induction gives
\[
       2^{s-1}\le d(D+3)^{Q_{s-1}(v/2)+1}.
\]
Indeed for the transition to a positive numerator use the positive-numerator estimate in [PrefixRigidity.lean](PrefixRigidity.lean) with initial value \((D-3d)/2\). The displayed inequality implies (1) since \(2d<D\), \(D-b\ge1\) and \(Q_{s-1}(v/2)\le R\).

## Apply it at the last odd departure

Fix an odd \(u=u_i\not\equiv5\bmod8\) with the prefix bound. We prove \(i\le(R+4)q(q+1)\) whenever \(Q_i(u)\le q\), by induction on q. With zero odd departures one must have \(i=0\). With at most one odd departure and \(i\ge3\) one has \(8\mid3u+1\), a contradiction.

For \(q\ge2\) put \(p=(R+4)(q-1)q+1\). If \(i\ge p\), by induction all q odd ticks have occurred by time p. The bound on every shortened initial time follows by monotonicity of counts, including for truncated integers. Unrolling gives
\[
             2^i\mid 3^q u+A,\qquad A<3^q2^p,\qquad 3\nmid A.
\]
Set \(D=3^q,\ j=p+2q\). If \(i\le j\) the desired estimate is immediate. Otherwise \(A<2^j\) and
\[
             b=\frac{D(u\bmod2^j)+A}{2^j}
\]
is an integer in \((0,D)\) prime to three. Apply (1) with \(v=\lfloor u/2^j\rfloor\), \(s=i-j\). Since \(D+3\le2^{2q}\), it gives \(i-j<2q(R+3)\), hence \(i<p+2q(R+4)\). Integrality finishes the induction. Set \(q=R\) for the claimed cutoff.
