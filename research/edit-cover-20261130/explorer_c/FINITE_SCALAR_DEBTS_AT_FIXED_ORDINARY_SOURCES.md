# The strict affine comparisons at one ordinary source have bounded grade debt

Fix a positive odd \(x\). A strict scalar comparison consists of an integer \(r\ge0\), a positive integer \(v<3^r x\), and a common ordinary shortcut date \(t\) with
\[
            T^t v=T^t x,\qquad q_t(x)-q_t(v)=r .
\]
The usual strict-witness criterion additionally requires \(3\nmid v\) for \(r>0\). The conclusions below hold even if this latter requirement is omitted. [Scalar criterion and native polynomial search](../explorer_b/LINEAR_CLOCK_OFFSET_WITNESSES.md).

**Theorem.** At every fixed positive odd \(x\), in every possible fate, there are only finitely many pairs \((r,v)\) giving strict scalar comparisons. Moreover, all successful comparisons already hold simultaneously at some single finite date on the actual orbit of \(x\). The uniform existence of at least one such pair at every positive odd \(x>1\) is a separate open issue.

## Escape

In an escaping component a successful pair has
\[
 H(v)=3^rH(x),\qquad g(v)=g(x)+r,\qquad F(v)=v/H(v)<x/H(x)=F(x)<1.
\]
Here the homogeneous height follows the actual common clock, \(g\) is the signed odd grade, and \(F(2v)=F(v)\). High positive grades have \(F\to1\) uniformly, so \(r\) is bounded. Equivalently, the fixed sublevel \(F\le F(x)\) has a single genuine odd-unit future \(z\) for all its members, by the finite physical-core argument; even starting values may first be stripped of initial factors of two. Then
\[
                  r\le g(z)-g(x).
\]
The limits of positive grades and the physical-core proof are given in [ordinary grade minima](FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md) and [fixed ordinary core](LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md).

There is a concrete finite set behind the escape bound. Since \(x\) is odd, \(F(x)\le3x/(3x+1)\) by its first multiplicative correction. Use the explicit positive simple-path reciprocal tail to choose a physical cutoff \(M(x)\) such that any escaping source whose odd future stays above \(M(x)\) has ratio greater than \(3x/(3x+1)\). Every strict \(v\) has a future odd point \(w\le M(x)\) in the component of \(x\). Thus the maximum of the finitely many relative grades \(g(w)-g(x)\) at the relevant physical points bounds the debt. Simulating all small starts alongside \(x\) enumerates any actual common futures and their relative grades. The physical cutoff is effective. This argument supplies no effective stopping test for deciding which of those small starts will ever meet \(x\).

## A positive cycle

Choose a fixed positive odd base \(b\) of the eventual cycle, with primitive raw period \(P\), odd count \(k\), and \(R=2^{P/k}/3>1\). For a basin source \(n\), let \((t_n,q_n)\) be any true raw and odd clocks to an arrival at \(b\), and define
\[
     A(n)=n2^{-t_n+(P/k)q_n}.
\]
Adding a full lap leaves \(A\) unchanged; stripping leading factors of two also leaves it unchanged. The global all-odd minimum \(A_*\) over the basin is attained and positive. Continue the actual equal-clock meeting of \(v,x\) to \(b\), so their arrival raw clocks are equal and their odd clocks differ by \(r\). It follows that
\[
 A_*\le A(v)= A(x)\frac vx 2^{-(P/k)r}< A(x) R^{-r}.
\]
Hence \(R^r<A(x)/A_*\). In the standard basin \(A_*=1\), and an odd \(x>1\) first reaching one at odd count \(q_x\) has \(A(x)<(4/3)^{q_x}\), by its strictly positive product correction. Thus every strict comparison there has \(r<q_x\). At \(x=1\) there are none. [Cyclic all-odd minima and the standard calculation](PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md).

For a supplied explicit cycle, \(A_*\) itself can be computed from finite ordinary data. For a first-hit path of \(q\) odd departures \(u_i\), positivity and distinctness give
\[
 A(n)=bR^q\prod_{i<q}\frac{3u_i}{3u_i+1}
      \ge bR^q\prod_{i<q}\frac{u_i}{u_i+1}
      \ge \frac{bR^q}{q+1}.
\]
Choose \(Q\) so that \(R^q>q+1\) for all \(q>Q\). This is effective using the known \(R^k=2^P/3^k>1\) and eventual monotonicity of \(R^q/(q+1)\). Since \(A(b)=b\), every global minimum is among the inverse depths \(q\le Q\). At a fixed depth \(q\), the smallest \(A\) equals \(R^q(b-\beta_{\rm max})\), so it is given by the [arbitrary-terminal positive optimizer](POLYNOMIAL_PHYSICAL_OFFSET_OPTIMIZER.md). Earlier visits to \(b\) inside a chosen inverse word cause no change to its actual \(A\). Comparing the positive \(k\)-th powers uses only rational arithmetic.

In either fate, a bound on \(r\) gives finiteness of \(v\) by \(0<v<3^r x\). Once a pair has reached its counted meeting, the equality and the prescribed grade difference persist at every later date. The maximum of the meeting dates over the finite successful family therefore works for the whole family, and date zero suffices for an empty family. A fate-independent computable debt bound in terms of \(x\) alone has not been obtained here.
