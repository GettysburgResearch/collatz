# Actual standard-cycle clock phase can oscillate maximally under real dilation

Let \(p(n)=(-1)^{j(n)}\) if \(n\) reaches 1 at first raw shortcut
clock \(j(n)\), and put \(p(n)=0\) otherwise. Write \(d_1>0\) for
the natural density of the basin of 1, using the predecessor-density and
natural-limit inputs in [Weaver 12 v1, §8](https://rstation.ai/problems/collatz/papers/12/v1).
For \(\lambda>0\) define the ordinary octave covariance
\[
 C_X(\lambda)=\frac1X\sum_{X\le n<2X}p(n)p(\lfloor\lambda n\rfloor)
\]
at positive integer \(X\) sufficiently large for the displayed floors.

**Written consequence.** There is a dense \(G_\delta\) set of real
\(\lambda>0\) such that, along the ordinary dyadic octaves,
\[
       \limsup_{j\to\infty} C_{2^j}(\lambda)=d_1,\qquad
       \liminf_{j\to\infty} C_{2^j}(\lambda)=-d_1.                 \tag{1}
\]
This uses the actual known standard cycle and holds whether or not any
other component exists. The genericity here is in Baire category;
no full-Lebesgue-measure assertion is made.

The standard clock phase satisfies \(p(Tn)=-p(n)\) on all integers,
including the two cycle vertices and the zero-valued complement.
For a fixed \(\lambda=3^r/2^t\), the [relative-clock comparison](CALIBRATED_SCALE_COMPARISON.md)
puts the two states at a common site at clocks \(t+J,J\) outside a
set of octave density tending to zero. Thus
\[
              C_X(3^r/2^t)\longrightarrow(-1)^t d_1.            \tag{2}
\]
The values \(3^r/4^b\), \(r,b\ge0\), are dense in the positive
line by irrationality of \(\log3/\log4\) and ordinary irrational
rotation. Multiplying that dense set by \(1/2\) supplies the odd
clocks. Both limiting signs in (2) occur in every open interval.

To apply category, define \(P(x)=p(\lfloor x\rfloor)\), assigning
zero at floors below 1, and replace the octave sum by
\[
              V_X(\lambda)=X^{-1}\int_X^{2X}P(x)P(\lambda x)\,dx .
\]
This is continuous for \(\lambda>0\) by dominated convergence, since
the dilation hits a jump at only finitely many \(x\) in a compact
octave. Uniformly for \(\lambda\) in any compact subinterval \(K\)
of the positive line, \(V_X-C_X=o_K(1)\). Indeed replacing \(x\)
by its floor in the second factor can change it only if the interval
between \(\lfloor\lambda n\rfloor\) and \(\lfloor\lambda(n+1)\rfloor\)
contains an adjacent phase disagreement. Over the octave each boundary
is counted \(O_K(1)\) times, and the relevant heights lie in
\([c_KX,C_KX]\). Adjacent counted-fusion at density one implies zero
density of phase disagreements since a raw synchronous meeting
preserves the two-phase mark even after an earlier visit to 1.

For each \(N,m\), the union over \(j\ge N\) of the open sets
\(\{\lambda: V_{2^j}(\lambda)>d_1-1/m\}\) is dense by the even
scales in (2). The corresponding unions for
\(V_{2^j}(\lambda)<-d_1+1/m\) are dense by the odd scales. Intersect
these countably many open dense sets and use
\(|V_X|\le X^{-1}\int_X^{2X}|P(x)|\,dx\to d_1\). This proves (1)
and its transfer to the integer sums.

## An unsigned consequence if there are two positive-density colours

For any saturated binary label \(f\) of natural density
\(0<d<1\), define its ordinary mismatch fraction
\[
          D_X(\lambda)=X^{-1}\sum_{X\le n<2X}
                    |f(n)-f(\lfloor\lambda n\rfloor)|.
\]
For a dense \(G_\delta\) set of \(\lambda>0\),
\[
       \liminf_jD_{2^j}(\lambda)=0,\qquad
       \limsup_jD_{2^j}(\lambda)\ge 2d(1-d).                     \tag{3}
\]
The dense calibrated scales have limiting mismatch zero. The continuous
replacement \(\widetilde D_X\) has, for every fixed \(0<a<b\),
\[
         (b-a)^{-1}\int_a^b\widetilde D_X(\lambda)\,d\lambda
                      \longrightarrow 2d(1-d).
\]
For each \(x\in[X,2X]\) the inner average of
\(f(\lfloor\lambda x\rfloor)\) is \(d+o(1)\) uniformly by natural
density on \([ax,bx]\). Now use the identity
\(|u-v|=u+v-2uv\) for binary values and the octave mean of \(f\).
As before, the continuous and ordinary functions are uniformly close
on compact dilation intervals. The positive average makes the open
limsup-threshold unions dense in every interval. The rank-two scales
make the open liminf-threshold unions dense. This gives (3).

In particular, existence of an octave joint fate law on a nonmeagre
set of ordinary real dilations for the indicator of reaching 1 would
exclude \(0<d_1<1\). Such existence for the unsigned label has not been
proved here. The standard signed phase in (1) rules it out for that mark.
