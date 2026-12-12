# Critical rational strips at a fixed integer endpoint

**Proposed written argument.** The inverse tree on positive rationals with denominator dividing \(3^k\) has an exact loss of mass at a small real strip. The minimum of its exponential rate is attained there, with a \(k^{-3/2}\) correction. This already happens at a prescribed integer endpoint, with the reduced denominator dropping by a factor of three at every odd step. Thus this rate cannot improve strictly by imposing those two conditions. For a series formed from escaping trajectories this yields a precise obstruction to continuation through the minimizing real parameter. Neither the existence nor the impossibility of integer escape is established here.

## Setup

Write \(T(x)=x/2\) on even inputs and \(T(x)=(3x+1)/2\) on odd inputs. Parity on a rational with odd denominator is the parity of its numerator. Put \(X_k=3^{-k}\mathbb N_{>0}\). Every \(x\in X_k\) is an integer after its first \(k\) odd departures. Indeed, odd steps reduce a nontrivial denominator by a factor of three, and there cannot be an infinite tail of even steps. Call \(x\) escaping if its integer tail has no repeated states.

For an escaping start let \(h_i\) count the odd departures before time \(i\), and put
\[
 H_x=\lim_{i\to\infty} 2^i3^{-h_i} T^i x
     =x+\sum_{i\, :\, T^ix\ \mathrm{odd}} 2^i3^{-h_i-1}.
\]
The successive factors in the normalized limit are \(1+1/(3T^ix)\) on odd steps and 1 otherwise. The integer tail has finite reciprocal sum by [the occupation estimate](../arithmetic/OCCUPATION.md). Consequently the limit is finite. Also \(H_x>x+1\). In fact \(2^i3^{-h_i}(T^ix+1)\) increases strictly at even steps and stays fixed at odd steps. It tends to \(H_x\), since the escaping states tend to infinity. At least one even step occurs, since an all-odd integer tail would make its initial value plus one divisible by arbitrarily high powers of two.

Define on \(\Re s>1\)
\[
 A_k(s)=3^{-k}\sum_{x\in X_k,\ x\ \mathrm{escaping}} H_x^{-s},\qquad
 B_k(s)=3^{-k}\sum_{x\in X_k,\ x\ \mathrm{escaping},\ x\le 1/2} H_x^{-s}.
\]
Both are holomorphic and bounded by \(\int_0^\infty(1+t)^{-\Re s}\,dt=1/(\Re s-1)\), by comparison with a right-endpoint sum. We have \(B_0=0\). The even preimages in \(X_{k+1}\) are \(2y\) for \(y\in X_{k+1}\). The odd ones are \((2y-1)/3\) for \(y\in X_k\), \(y>1/2\). Their heights are respectively \(2H_y\) and \(2H_y/3\). Hence
\[
 A_{k+1}(s)=\rho(s)(A_k(s)-B_k(s)),\qquad
 \rho(s)=\frac{3^{s-1}}{2^s-1}.                                      \tag{1}
\]
Use the constants
\[
 \alpha=\log_3 2,\qquad \gamma=\log_2 3=1/\alpha,\qquad
 c=-\log_2(1-\alpha),\qquad r=\rho(c).
\]
Here \(1/2<\alpha<2/3\), \(1<c<2\), and \(\rho(1)=\rho(2)=1\). The derivative of \(\log\rho\) is \(\log 3-(\log 2)/(1-2^{-s})\), strictly increasing for real \(s>1\) with a simple zero at \(c\). Thus \(r<1\) is the strict minimum on this line.

The main estimate is
\[
 |B_k(s)|\ll_{\sigma_0} r^k(k+1)^{-3/2}\qquad(\Re s\ge\sigma_0>1).       \tag{2}
\]
If at least one escaping positive integer exists, the reverse inequality up to a positive constant holds for each fixed real \(s>1\) and all sufficiently large \(k\). In that direction it suffices to take \(x\in(1/8,3/8)\) of reduced denominator exactly \(3^k\) with a fixed first integer endpoint. We prove a finite word count independent of the existence of escape.

## Coding and a centered walk

For a word \(w\) of length \(E\), let \(h_i\) count ones in the prefix of length \(i\), and set \(k=h_E\),
\[
 S_i=i-\gamma h_i,\quad M_E=\max_{0\le i\le E} S_i,\quad
 Q_w=2^{S_E},\qquad R_w=\tfrac13\sum_{0\le i<E,\ w_i=1} 2^{S_i},\quad C_w=3^kR_w.
\]
Inverting \(w\) from the endpoint \(y\) gives \(x=Q_wy-R_w\). Every positive result of this formula from an integer \(y\) is in \(X_k\) and realizes all prescribed parities. Backward application of the even and odd preimage formulas forces each parity, and a positive starting value forces every intermediate forward value to be positive. Hence distinct words of the same length at \(y\) give distinct positive starts. If the last letter is 1 then
\[
 3^k x\equiv 2^{E-1}(2y-1)\pmod 3.
\]
Thus for \(k>0\) this numerator is prime to three exactly when \(y\not\equiv 2\pmod 3\). In that case the first integer occurs at the final letter and each odd departure drops the reduced denominator by a factor of three.

Concatenation gives \(R_{uv}=R_u+Q_uR_v\), \(C_{uv}=3^{h_{|v|}(v)}C_u+2^{|u|}C_v\). In particular \(C_w\) is integral and injective on words of the same length with the same number of ones. Its parity determines the first letter, then \(C_{0v}=2C_v\) or \(C_{1v}=3^{h_{|v|}(v)}+2C_v\) determines the remaining carry. Use induction on the length.

Take independent letters with probability \(\alpha\) of a 1. Then \(S_i\) is centered, with increments bounded in absolute value by 1. For \(b=E-\gamma k\), the reciprocal probability of each such word is
\[
 (\alpha^k(1-\alpha)^{E-k})^{-1}=(3r)^k2^{cb},                      \tag{3}
\]
since \(3r=\alpha^{-1}(1-\alpha)^{1-\gamma}\).

We need the following elementary ballot bound for all \(N\ge 0\) and \(a\ge\max(0,b)\)
\[
 \Pr(M_N\le a,\ S_N=b)\ll (a+1)(a-b+1)(N+1)^{-3/2}.                \tag{4}
\]
First, for \(u\ge0\), the chance of staying below or at \(u\) up to time \(m\) is \(O((u+1)/\sqrt{m+1})\), for this walk or its negative. For \(m\ge1\), let \(\tau\) be its first exit from \([-\sqrt m,u]\), capped at \(m\). Centering and independence give \(\mathbb E S_\tau=0\) and \(\mathbb E S_\tau^2=\operatorname{Var}(S_1)\mathbb E\tau\) by summing the stopped increments. Since \((S_\tau+\sqrt m+1)(u+1-S_\tau)\ge0\), the second moment is at most \((\sqrt m+1)(u+1)\). The probability of lower exit is at most \((u+1)/\sqrt m\) from the mean. Staying below the upper barrier implies lower exit or \(\tau=m\), giving the claim. For (4), divide the increments into three consecutive groups of sizes differing by at most one. In the first group use the upper barrier \(a\). In the last, reverse and negate the increments and use the barrier \(a-b\). Given those two groups the sum of the middle group is prescribed. Its largest point probability is \(O((N+1)^{-1/2})\) by the binomial mode formula and Stirling's bounds. Independence proves (4).

## Lower bound at each admissible fixed endpoint

First take \(h>0\), \(N=\lceil\gamma h\rceil\), \(d=N-\gamma h\in[0,1)\). The event \(F=\{M_N\le2,S_N=d\}\) has probability \(\gg N^{-3/2}\). Indeed \(\Pr(S_N=d)\gg N^{-1/2}\) by Stirling's bounds since \(h=\alpha N+O(1)\). Rotate each such word to start just after a maximum of its partial sums. The new maximum is at most \(\max(0,d)\), by checking prefixes before and after the wrap. Each output accounts for at most \(N\) original words of the same probability.

Moreover
\[
 \mathbb E\left[\mathbf1_F\sum_{j=0}^{N-1}2^{S_j}\right]\ll N^{-3/2}.
\]
For a possible value \(S_j=z\le2\), apply (4) independently on the two pieces with barrier and endpoint \((2,z)\) and \((2-z,d-z)\). Their probability product is at most a constant times
\[
 (3-z)^2((j+1)(N-j+1))^{-3/2}.
\]
Sum with the weight \(2^z\). The possible \(z\)'s have spacing \(\gamma\), giving a bounded sum of \(2^z(3-z)^2\) below 2. Splitting the sum on \(j\) at \(N/2\) proves the estimate. Thus for an absolute constant \(C_0\), at least a constant times \((3r)^h h^{-3/2}\) words \(t\) of length \(N\) with \(h\) ones have \(R_t\le C_0\), by Markov's inequality and (3).

Fix **any** integer \(y>0\), \(y\not\equiv2\pmod3\). For sufficiently large \(k\), set
\[
 E=\lceil\gamma k\rceil+2,\qquad Q=2^E/3^k\in[4,8),\qquad
 z_0=Q(y-1/2)-1/4>1.
\]
Build a greedy prefix \(u\) of length \(L\), choosing letter 1 and updating \(z\mapsto (3z-1)/2\) when \(z<2\), and choosing 0 and updating \(z\mapsto z/2\) otherwise. Within a bounded number of steps depending only on \(y\), the value lies in the invariant interval \([1,5/2]\). There each 0 is followed by at least four ones. Indeed immediately after a 0 we have \(z\le5/4\), and three ones multiply \(z-1\) by \(27/8\), still leaving \(z<2\). Since \(4\gamma/5>6/5\), this gives \(Q_u\ll_y 2^{-L/5}\). Take \(L\) fixed, large enough that \(z_L\in[1,5/2]\) and \(Q_u(C_0+3)<1/8\) uniformly in \(k\). By construction \(z_0-R_u=Q_u z_L\).

Now let \(h=k-h_L(u)-1\), \(N=\lceil\gamma h\rceil\), \(m=E-L-N-1\). For every one of the preceding good words \(t\) at \(h\),
\[
 2^m=Q/(Q_u Q_t\cdot(2/3))>1,
\]
so we can form \(w=u\,t\,0^m1\). The last letter contributes \(Q/2\) to \(R_w\), whence
\[
 x=Qy-R_w=1/4+Q_u(z_L-R_t)\in (1/8,3/8).
\]
These positive starts are distinct, with reduced denominator \(3^k\) and first integer endpoint \(y\). Their number is \(\gg_y(3r)^k k^{-3/2}\) since \(k-h\le L+1\). An endpoint \(y\equiv2\pmod3\) cannot be the first integer of a primitive word. It can still be prescribed one even step later by using \(2y\) as the first integer.

If an escaping integer exists, it or its double supplies an admissible escaping \(y\), and \(H_x=QH_y\le 8H_y\). This proves the claimed lower bound on \(B_k(s)\) for fixed real \(s>1\).

## Upper bound

Take \(\sigma=\sigma_0>1\) since \(H_x>1\) permits termwise majorization at this real parameter. For \(k\ge1\) use the word ending with the \(k\)-th odd departure, of length \(E\ge k\), with integer endpoint \(y\). Exact denominators are unnecessary. Write \(b=E-\gamma k\), \(m=\lfloor M_E\rfloor\). We have
\[
 0<x=2^b y-R_w\le 1/2,\qquad H_x=2^bH_y\ge 2^b y,\qquad
 H_x>R_w\ge2^{M_E}/3.
\]
Indeed an index attaining the maximum precedes an odd departure because the last letter is odd, and a zero at a maximum would raise the walk further.

Let \(L=\max(0,\lfloor b\rfloor)\), \(n=E-L\ge k\), and split \(w=vz\) at \(n\). For prescribed \(v\), integer \(y\), and suffix weight \(h\in[0,L]\) there is at most one suffix \(z\) yielding the required strip. When \(L>0\), use
\[
 R_w=R_v+2^{b-L} C_z,
\]
where the possible \(C_z\)'s are distinct integers and \(2^{b-L}\ge1\). The case \(L=0\) is immediate. This uniqueness costs a factor at most \(\alpha^L\) in probability. For the prefix, \(S_n=b-L+\gamma h\), \(M_n\le m+1\). By (4) its probability is
\[
 \ll (m+2)(m+2+\max(0,-b))k^{-3/2}.
\]
If the endpoint exceeds the barrier the probability vanishes and the same bound applies.

Choose \(1<a<\min(c,\sigma)\). We have
\[
 H_x^{-\sigma}\le3^{\sigma-a}2^{-ab}y^{-a}2^{-(\sigma-a)m}.
\]
Sum \(y^{-a}\) over positive integers, use (3), and allow \(L+1\) choices of \(h\). Since \(m\ge L\), it follows that \(B_k(\sigma)/(r^k k^{-3/2})\) is bounded by a constant times
\[
 \sum_{E\ge k}2^{(c-a)b}(L+1)\alpha^L
 \sum_{m\ge L}(m+2)(m+2+\max(0,-b))2^{-(\sigma-a)m}.
\]
For \(b<0\) we have a summable negative tail since \(c>a\). For \(b\ge0\) the terms are bounded by a polynomial in \(L\) times \((2^{c-\sigma}\alpha)^L\). This decays geometrically since \(2^c\alpha=\alpha/(1-\alpha)<2\). The bounds are uniform in the fractional shift of the unit-spaced \(b\)'s. This proves (2).

## What the minimum permits

For real \(s>1\), put \(q(s)=r/\rho(s)\le1\), \(b_k(s)=r^{-k}B_k(s)\). By (1) and (2),
\[
 U(s)=\lim_{k\to\infty}\rho(s)^{-k}A_k(s)
     =A_0(s)-\sum_{j\ge0}q(s)^j b_j(s)\ge0.
\]
This is continuous on \((1,\infty)\) and real analytic on both sides of \(c\), using local complex neighborhoods where \(|q|<1\). For \(s>2\), boundedness of \(A_k(s)\) and \(\rho(s)>1\) imply \(U=0\). By continuation and continuity this holds for \(s\ge c\). At the critical parameter, if integer escape exists, the tail estimate is sharp,
\[
 r^{-k}A_k(c)=\sum_{j\ge k} b_j(c)\asymp k^{-1/2}.
\]

In fact under that same escape hypothesis there is a corner at \(c\). Write
\[
 V(s)=A_0(s)-\sum_{j\ge0} b_j(s),\quad
 D(s)=\sum_{j\ge0}(1-q(s)^j)b_j(s),\quad U=V+D.
\]
The function \(V\) is holomorphic for \(\Re s>1\). Near \(c\), the lower bound on \(b_j\) for real \(s\) is uniform since the constructed heights are bounded. Therefore
\[
 D(s)\asymp\sqrt{1-q(s)}\asymp |s-c|
\]
by splitting the sum at \(j\approx 1/(1-q(s))\), using \(1-q^j\le\min(1,j(1-q))\) and the matching lower bound for the tail. The second comparison uses the strict quadratic minimum. Since \(U=0\) to the right and \(V(c)=0\), we have \(V'(c)<0\).

For \(s<c\) near \(c\), take the unique \(s'>c\) with \(\rho(s')=\rho(s)\). Taylor expansion gives \(s'-c=c-s+O((s-c)^2)\). By Cauchy's estimate applied to (2), \(|b_j'(t)|\ll(j+1)^{-3/2}\) for \(t\) near \(c\). Using the same split with the common \(q\), we obtain \(D(s)-D(s')=O((s-c)^2)\). Consequently
\[
 U(s)=2(-V'(c))(c-s)+O((s-c)^2)\qquad(s\uparrow c).
\]
Thus real convergence of the series through its minimizing parameter supplies no analytic identity on the lower side. If an escaping integer exists, this limit actually has different one-sided derivatives.

One can also see positivity throughout \(1<s<c\) under the escape hypothesis. Iterating the inverse construction in blocks of \(G-1\) even letters followed by one odd letter gives
\[
 \rho(s)^{-k}A_k(s)=\sum_{y\in X_0,\ y\ \mathrm{escaping}} H_y^{-s}
 \Pr\left(\tfrac12\sum_{j=0}^{k-1}\prod_{i=1}^{j}(3/2^{G_i})<y\right),
\]
where the \(G_i\) are independent with \(\Pr(G_i=g)=(2^s-1)2^{-sg}\), \(g\ge1\). Indeed each block in inverse order maps \(z\) to \((2^G/3)(z-1/2)\) and its normalized weight is exactly this probability. Positivity after all blocks implies positivity at every stage. For \(s<c\) the mean log multiplier \(\log 3-(\log 2)/(1-2^{-s})\) is negative. The strong law gives almost sure finiteness of the infinite sum. Some sufficiently large escaping \(y\), available by repeated doubling, therefore contributes positively in the limit.

## Scope

The fixed-endpoint count and the estimates above are written mathematics. They explain why a uniform gain over the critical exponential rate cannot come from the strip, exact denominator, and terminal state alone. A contradiction would require some additional property of integer tails or a different argument. No estimate here distinguishes an unknown escaping integer endpoint from an ordinary one by its rational preimages alone.

[Symbolic63Pressure.lean](Symbolic63Pressure.lean) imports [Climb.lean](../complexity/Climb.lean) and checks the following finite ingredients.

- `primitive` verifies the reduced denominator and all prescribed forward parities when the last letter is 1, the endpoint has the required residue and the affine numerator is positive.
- `carry_injective` and `suffix_unique` check the integral spacing argument, even on the wider open strip \((0,1)\).
- `ballot_rotation` checks the maximum-prefix rotation when the total scale is at least 1.
- `fixed_endpoint` and `fixed_endpoint_injective` check the packing step. The prefix condition `Fits` says, after clearing denominators, that \(Q(y-1/2)-R_u\) lies strictly between \(1/8+Q_uB\) and \(3/8\). The proof above supplies this with an integer \(B\ge C_0\) by choosing \(L\) large enough for \(Q_u(B+3)<1/8\). The Lean file assumes that condition and the bulk word bound \(R_t\le B\). The probabilistic estimates and limiting arguments remain written.
