# How much one delayed start costs at the fixed target 4

**Proposed written theorem.** This is a quantitative converse to
[the single-target test](FOUR.md). We use its general trit comparison
and the unrestricted, target-uniform first-arrival floor from
[FLOOR §1](../arrival/FLOOR.md#1-the-problem-with-applying-a-qualitative-comparison-directly).
The two estimates are analytic inputs. [Transport.lean](Transport.lean)
checks the exact shift, weighted flux and its error, and the
three-interval inequality in Lean. The rates below are written
arguments.

Let \(c_n=\sum_{T^n x=4}1/x,\ c=\lim c_n,\ \nu=\tfrac12\log(4/3)\).
There are two versions. For \(L=\nu\), put
\(E_t=\{x>0:T^t x>2\}\). For \(L=c\), use this same set restricted
to starts that eventually hit 1. The former includes every bad
component, the latter only exceptionally late visits in the ordinary
basin. Throughout t is a nonnegative integer.

For any fixed \(0<\theta<1\), take large integer N and put
\[
 J=\lfloor N^\theta\rfloor,\quad
 Q_t(J)=\max_{0\le j\le J}
       \sum_{2^j<x\le2^{j+1},\,x\in E_t}\frac1x.
\]
Use the following probability weights on dates from N through \(2N\).
For \(\eta=N^{-(1+\theta)/2}\), set
\[
 w_N=e^{-\eta N},\qquad
 w_t=e^{\eta(t-2N)}-e^{\eta(t-1-2N)}\quad (N<t\le2N),
 \qquad \bar c_N=\sum_{t=N}^{2N}w_t c_t .
\]
Then for some absolute positive constants a and b and every \(A>0\),
\[
 \boxed{\qquad
  a\,Q_{2N}(J)-O_{A,\theta}(N^{-A})
     \ \le\ L-\bar c_N\
     \le b\,Q_N(J)+O_{A,\theta}(N^{-A}) .
       \qquad}                                                     \tag{1}
\]
The lower bound is one-sided. An individual start x with
\(T^{2N}x>2\) in the selected population contributes at least
\(a/x\) if \(x\le 2^{J+1}\). For larger x this term can be absorbed
in the error at every polynomial order.

In particular if \(L-c_t\le C t^{-\beta}\) for \(\beta>0\), the
time to \(\{1,2\}\) of every start in the selected population is
\(O_\beta((1+C)^{1/\beta}x^{1/\beta})\), with constants also
depending on the analytic inputs. For \(L=\nu\) this includes
convergence itself. For \(L=c\) the conclusion is a uniform upper
bound on the times of **all starts that terminate**, whether or
not other components exist. This follows by taking N to be a
sufficiently large multiple of \(((1+C)x)^{1/\beta}\) in (1)
with \(A>\beta\). We do not prove such a rate.

There is also control of signed oscillation. For every
\(0<\theta<1\) and every A,
\[
  \sum_{t\ge2N}|c_{t+1}-c_t|
       \ll_\theta N^\theta (L-\bar c_N)_+
                     +O_{A,\theta}(N^{-A}).                        \tag{2}
\]
Thus for \(L=c\) the optimal polynomial decay exponent, taken as a
supremum, is identical for the **positive part of the deficit**
\((c-c_n)_+\), the absolute error, and the remaining total variation.
The converse inequalities for this assertion follow from telescoping.
No loss at the supremum itself is claimed to be necessary.

## 1. An exact transition of sets

The sets are nested, and \(T^{-1} E_t=E_{t+1}\). With the notation
of FOUR, in both versions \(B(E_t)=L-c_t\). Define
\[
  F(x)=\sum_t w_t\mathbf1_{E_t}(x),\qquad
  H(Y)=\sum_{1\le x\le Y} F(x)/x,\qquad
  B_F(Y)=\sum_{1\le x\le Y} b(x) F(x).
\]
Then \(0\le F\le1\) and
\[
       F(Tx)\le F(x)\le e^\eta F(Tx)+e^{-\eta N}.
                                                                    \tag{3}
\]
Indeed the weight through date u is zero for \(u<N\), is
\(e^{\eta(u-2N)}\) on \(N\le u\le 2N\), and is one thereafter.
Losing a step at the first jump costs the additive term.
By FOUR (3), uniformly for \(Y\ge2^{J/4}\), for each fixed A,
\[
                  B_F(Y)=L-\bar c_N+O_{A,\theta}(N^{-A}).           \tag{4}
\]
Here and below the power in FOUR can be chosen as large as needed.

For integer Y the elementary identity is
\[
 \begin{split}
  2H(2Y)-H(Y)-H(3Y)&=2B_F(3Y)+D(Y),\\
  D(Y)&=2\sum_{x\le2Y}\frac{F(x)-F(Tx)}x\ \ge0 .                     \tag{5}
 \end{split}
\]
Indeed the positive part of the seed at \(3Y\) sums
\(F(Tx)/x\) on the odd inputs through \(2Y\). On the even
inputs that sum is \(H(Y)/2\). Equivalently for the unsmoothed
indicators \(H_t(Y)=\sum_{x\le Y,x\in E_t}1/x\),
\[
 H_{t+1}(2Y)=\tfrac12 H_t(Y)+\tfrac12 H_t(3Y)
                         +L-c_t+O_A((1+\log Y)^{-A}).
\]
The upper bound in (1) follows already from (4)–(5) with
\(Y=2^{\lfloor J/2\rfloor}\), since
\(2H(2Y)-H(Y)-H(3Y)\le H(2Y)-H(Y)\) and \(F\le\mathbf1_{E_N}\).
For the lower bound (3) yields
\[
       D(Y)\ll\eta H(2Y)+e^{-\eta N}(1+\log Y).                    \tag{6}
\]

## 2. Propagation to all later scales

Write \(D_i=H(2^{i+1})-H(2^i)\), and \(U_i\) for the same sum
restricted to odd integers prime to three. Put
\(M_j=\max_{0\le i\le j}U_i\). The following bounds have absolute
constants, using the floor only for the second:
\[
 \begin{split}
       D_i&\ll M_{i+2}+e^{-\eta N}\qquad(0\le i\le4J),             \tag{7}\\
       H(2^{s+2})-H(2^{s-1})&\gg M_{s-D_0}
                           \quad(s\ge D_0)                         \tag{8}
 \end{split}
\]
for some fixed integer \(D_0\).

For (7) first consider an odd multiple y of three. The odd unit
\(4y+1\) reaches \(Ty\) after three steps because its first
two new states are \(6y+2,3y+1\). None of y or the extra states
has entered the pair \(\{1,2\}\), so \(F(4y+1)\ge F(y)\).
The map is injective, costs a factor at most five in reciprocal
weight, and goes from the ith octave to octave \(i+2\) for odd
\(y>1\). For the upper endpoint use \(y\le2^{i+1}-1\).
For even sources write \(x=2^k y\) with y odd. Iterating (3) costs
at most \(e^{k\eta} F(y)+k e^{k\eta-\eta N}\). Both terms are
summed with the factor \(2^{-k}\). The resulting series are bounded
for large N, and \(F(1)=0\). This proves (7).

For (8) take the maximizing octave i, put \(B=2^{s-i}\), and take
each odd unit y there. As in [RELATIVE §1](../ramanujan/RELATIVE.md)
the floor supplies \(\gg B\) positive starts reaching y with
slope reciprocal in \([B,2B)\) and real affine correction below
\(1/32\). The choice of \(D_0\) ensures B is sufficiently large,
uniformly in y. The starts lie in \((2^{s-1},2^{s+2}]\).
They are disjoint for the different y. In fact if the orbit
passes through an earlier odd unit z in the same octave, the
remaining segment of slope \(\lambda\) contributes at least
\(\lambda/3\) to the real correction. Hence
\(\lambda<3/32\) and \(y\le\lambda z+1/32\le 2^i\), impossible.
Each such start has weight F at least \(F(y)\) by (3), and its
reciprocal is at least \(1/(2By)\). Summing gives (8).

## 3. Boundedness prevents repeated growth

Set \(V(Y)=H(2Y)-H(Y)\) and
\(R(Y)=V(3Y)+V(4Y)+V(5Y)\). Applying (5) at the three arguments
\(3Y,4Y,5Y\) as in [CHARGE](CHARGE.md) gives
\[
 V(9Y)\le R(2Y)-R(Y)
       +\sum_{k=3}^5[2B_F(3kY)+D(kY)].                              \tag{9}
\]
The three intervals \((9Y,12Y],(12Y,16Y],(15Y,20Y]\)
cover \((9Y,18Y]\), and all summands in H are nonnegative.

Fix a large absolute integer l. Sum (9) at \(Y=2^j\) for
\(m\le j<m+l\), with \(J\le m\le 3J\).
The left side is the mass on \((9\cdot2^m,9\cdot2^{m+l}]\).
This interval contains \(\gg l\) disjoint three-octave intervals
from (8), with \(s\ge m\). The lower bound is therefore
\(c_0 l M_{m-D_0}\) with \(c_0>0\) independent of l.
The R terms telescope, and the upper boundary is at most
\(C_0(M_{m+l+6}+e^{-\eta N})\) by (7). Also
\(H(10\cdot2^{m+l})\ll J(M_{m+l+6}+e^{-\eta N})\) by (7).
Writing \(\delta=(L-\bar c_N)_+\), (4) and (6) give
\[
    c_0 l M_{m-D_0}\le(C_0+C_1 l\eta J)M_{m+l+6}
                  + C_2 l\delta+O_{A,\theta,l}(N^{-A}).
\]
Choose l large, then N large, using \(\eta J=o(1)\).
The coefficient of \(M_{m+l+6}\) after division is at most \(1/2\).
Start with \(m=J+2+D_0\), increase m by \(l+6+D_0\) and
iterate while \(m\le3J\). Since \(M_j\le1\), this yields
\[
      M_{J+2}\ll\delta+O_{A,\theta}(N^{-A})
\]
by geometric summation. With (7) and \(F\ge\mathbf1_{E_{2N}}\)
this proves the claimed lower bound in (1) with \(\delta\)
in place of the signed difference. To remove the positive part,
retain \(L-\bar c_N\) in the summed inequality. Dividing by
\(c_0l\) gives a recurrence with a **positive** constant times
\(L-\bar c_N\) (the six terms per date in (9) have coefficient
one after expanding the factor two). Iterating the identical
recurrence gives the signed bound, since the sum of the geometric
weights lies between one and two. In particular a negative
difference is bounded in magnitude by the error.

Finally in (2), sum the absolute differences by duality,
choosing signs on any finite selection of dates \(t\ge2N\).
Discard \(x>2^{J+1}\) using FOUR (3). The remainder is at most
\(O((J+1)Q_{2N}(J))\) by \(|b(x)|\ll1/x\), giving (2).

