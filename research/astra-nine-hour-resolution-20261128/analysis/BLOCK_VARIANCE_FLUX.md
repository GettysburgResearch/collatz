# The dilation variance of ordinary block means

Let \(f:\mathbb N_{>0}\to\{0,1\}\) be constant on shortcut components and
have natural mean \(d\). Write \(f^\#(y)=f(\lfloor y\rfloor)\) for \(y\ge1\).
For \(r\ge1\), \(s\ge1\), define
\[
 F_r(s)=e^{-s}\int_{r e^s}^{(r+1)e^s} f^\#(y)\,dy,\qquad
 a=\log 2,\quad b=\log(3/2),\quad \delta=(a-b)/2 .
\]
Here \(r\) is the ratio of the left endpoint to the physical width.
The integral convention keeps \(F_r\) in the unit interval at every cutoff.

**V1.** If \(r\to\infty\), \(S=S(r)\to\infty\), and
\(S=o(\log r)\), then
\[
 \int_S^\infty |F_r(s-a)-F_r(s+b)|^2\,ds
       \ \longrightarrow\ 4\delta\,d(1-d).                           \tag{1}
\]
For any \(B>1/\kappa\), where \(\kappa\) is admissible in W1 of
[translated windows](TRANSLATED_WINDOWS.md), the same limit holds with
upper endpoint \(r^B\). In particular a nonconstant basin with both colors
of positive density must supply a fixed positive amount of squared
dilation disagreement in each of these moving ranges.

The inputs behind the result include existing native trit and fusion
estimates. PR215 phase 6 already proves relative signed-trit cancellation
uniformly in translated intervals, and PR219 uses the resulting stochastic
dilation recurrence for general smooth log-height tests and branch twists.
The odd-clock derivation in W2 of the translated-window note is another
way to obtain the trit estimate used here.
[PR215, local trit and renewal](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)
· [PR219, moving-band energy](https://github.com/GettysburgResearch/collatz/pull/219)
· [Weaver, Paper 124, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1)

## Flux identity

For every fixed \(A\), uniformly in all \(r\ge1\), the trit input gives
\[
 F_r(s)=\tfrac12F_r(s-a)+\tfrac12F_r(s+b)+O_A((1+s)^{-A}).          \tag{2}
\]
Indeed the even terms of the initial block of width \(H=e^s\) scale
by \(1/2\). The odd terms \(2n+1\) become \(3n+2\) with that target
in the dilate of the initial block by \(3/2\), up to a bounded number
of endpoints. The extra-source-trit estimate removes the target condition
\(y\equiv2\bmod3\) at a relative cost \(O_A((1+\log H)^{-A})\).
At physical date \(\lfloor c\log H\rfloor\) the label is exactly the
label of the true endpoint. For odd-clock W2 instead, partition all
target sources by their initial power of two. Divisibility by more
than \(2^{\lfloor(\log_2 H)/4\rfloor}\) costs \(O(H^{-1/4})\), and
the remaining odd blocks have width \(\gg H^{3/4}\) and a mean-zero
trit after multiplication by their power of two. Summation with their
geometric normalizations proves the same estimate. The integral endpoint
changes cost \(O(1/H)\) uniformly in the translate.

Put \(V(u)=u(1-u)\), \(B_r(s)=V(F_r(s))\).
The identity \(V((p+q)/2)=(V(p)+V(q))/2+(p-q)^2/4\) and
\(|V'|\le1\) on \([0,1]\) give an integrable residual in the equation
for \(B_r\). On integrating (2) in this quadratic form from \(S\) to
\(T\), and then sending \(T\) to infinity at fixed \(r\), one obtains
\[
 \begin{aligned}
 \frac14\int_S^\infty |F_r(s-a)-F_r(s+b)|^2\,ds
   ={}&\delta V(d)-\frac12\int_{S-a}^{S}B_r(u)\,du\\
     &+\frac12\int_{S}^{S+b}B_r(u)\,du+O_A((1+S)^{1-A}).           \tag{3}
 \end{aligned}
\]
Indeed \(F_r(T)\to d\) by the individual natural mean at fixed \(r\).
The finite-\(T\) expression has top boundary
\(\tfrac12\int_{T-a}^T B_r-\tfrac12\int_T^{T+b}B_r\).
All residual constants are uniform in \(r\), without a uniform rate
of convergence at that boundary.

## The two moving ends

At the lower end write \(H=e^S\), \(X=rH\). In the compact log interval
\([S-a,S+b]\), all physical anchor positions are comparable to \(X\)
and widths comparable to \(H\). The mean of the Boolean variance over
this log interval is
\[
 \ll \sqrt{\frac{1+\log H}{\log X}}+O(X^{-1/2}+H^{-1}).               \tag{4}
\]
For \(n=\lfloor re^s\rfloor\), the variance in a block is at most the
mean absolute difference of its entries from \(f(n)\), since for a
Bernoulli variable \(Z\), \(\operatorname{Var}(Z)\le\mathbb E(Z-c)^2\)
for \(c=f(n)\). All offsets are between zero and \(2H+2\), with weight
\(O(1/H)\) each. In the change of variables \(y=re^s\), each such cell
costs \(O(1/X)\) in \(ds\). For each offset \(j\le2H+2\) separately,
the pair \(n,n+j\) has initial canonical offset \(j\) and level zero.
At \(t=\lfloor(\log_2X)/2\rfloor\), Weaver's Lemma 2 bounds its Haar
nonfusion by \(O(\sqrt{(1+\log(2+j))/\log X})\). The event is periodic
modulo \(2^t\), costing \(O(X^{-1/2})\) over the enclosing physical
octave or any fixed finite union of such octaves. A counted meeting
forces the two invariant labels equal. Average the bound over the
offsets. Thus the two lower boundary terms in (3) tend to zero under
the stated hypotheses, proving (1).

At \(S_1=r^B\) one has \(r\le(S_1-a)^\kappa\) for large \(r\).
W1 gives \(F_r(s)\to d\) uniformly for \(S_1-a\le s\le S_1+b\).
Insertion in (3) shows that the integral above \(S_1\) tends to zero.
This proves the finite moving-range version.

The identities are compatible with a nonzero limit in (1), as witnessed
by the actual plus-map indicator of visiting 5. Only the edge out of 5
is defective. On all blocks \(r\ge1\), a prefix of length
\(\lfloor c\log H\rfloor\), with fixed sufficiently small \(c>0\),
stays above this point for large \(H\). Equations (2) and (4) therefore
hold for this indicator as well. Its mean is strictly between zero and
one, by positive predecessor density for 5 and for 85, whose orbit
misses 5. An upper bound forcing the integral to vanish would have
to use the exact low ordinary boundary of a complete label.
