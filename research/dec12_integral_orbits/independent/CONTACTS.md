# The two frequencies in the entropy bound

**Written calculus for [MIXTURES](MIXTURES.md).** Put
\(a=\log 2,\ b=\log3,\ \gamma=b/a,\ \alpha=1/\gamma\),
and fix \(1/2<\theta<\alpha\). Use
\[
 \kappa=1-\gamma\theta,\quad c(r)=a-br,\quad
 h(r)=-r\log r-(1-r)\log(1-r),\quad
 I(r)=a-h(r),\quad e(r)=(h(r)-br)_+ .
\]
The value \(0\log0\) is zero.

## 1. Definition and optimum

There are numbers
\[
   1<q<2,\quad 1/2<x<\theta<\alpha<y<3/4,\quad
       w=\frac{y-\theta}{y-x}\in(0,1)
\]
such that
\[
       (1-x)^q+3^{q-1}x^q=1,\qquad y=3^{q-1}x^q,\qquad
       w e(x)=\kappa A,\quad A=w h(x)+(1-w)h(y).                \tag{1}
\]
Here \(h(x)>bx\) and \(h(y)<by\). Set \(v=q-1\),
\(J_x=\log(x/(1-x))\), and \(T=qJ_x+v b\). Then
\[
          h(r)+v e(r)+T(r-\theta)\le A+v\kappa A
                         \qquad(0\le r\le1),                     \tag{2}
\]
with equality precisely for \(r=x,y\). To verify this, maximize
the larger of \(h(r)+Tr\) and \(q h(r)+(T-vb)r\).
The respective maximizers are y and x, since
\(e^T=y/(1-y)\). The maximum values
\(-\log(1-y)\) and \(-q\log(1-x)\) agree. Averaging over the
probabilities w and \(1-w\) at x and y gives (2). In particular
A does not depend on a choice of solution of (1).

The benchmark optimized here is the following scalar expression
related to [WINDOW](../ladder/WINDOW.md). Use any \(Q>1\) and
\(0<z<1\) satisfying
\((1-z)^Q+3^{Q-1}z^Q\le1\). Then
\[
  A=\inf_{Q,z}
  \frac{Q[-\log(1-z)-\theta\log(z/(1-z))]-(Q-1)b\theta}
       {1+(Q-1)\kappa}.                                         \tag{3}
\]
For the lower bound repeat the maximum comparison with \(Q,z\)
in place of \(q,x\). The maximum of the first function is now
at most that of the second by the inequality on \(Q,z\).
Evaluate at the two-point probability law in (1). Equality
is attained at \(q,x\). This is the formal fixed point from
iterating the scalar step (6) of WINDOW, expressed in natural
logs. The benchmark does not assume a prior proof for
infinite iterations, varying horizons or the full range of
\(\theta\) here.

We also use a number B with
\[
        0<T-v(\gamma a+B)\le T-v(\gamma A+B)<B .               \tag{4}
\]
It can be chosen in
\[
     J_x+(v/q)b(1-A/a)<B<(q/v)J_x .                             \tag{5}
\]
Finally
\[
         \tfrac12\log3<A<a,\qquad
         h(\theta)-b\theta<\kappa A<c(\theta).
\]
Indeed \(h(3/4)>\tfrac12\log3\) by \(4^8>3^{10}\).
For the second line, write
\[
     \kappa(a-A)=w I(x)+(1-w)c(y)<I(\theta).
\]
Thus there is a unique \(p_0\in(1/2,\theta)\) such that
\[
    C_{p_0}(\theta)=\kappa A,\qquad
    C_p(r)=-(1-r)\log(1-p)-r\log(3p).                             \tag{6}
\]
Use strict decrease in p on this interval.

## 2. Existence

For each \(q>1\) let \(x(q)\in(0,1)\) be the unique positive
solution of \((1-x)^q+3^{q-1}x^q=1\), by strict convexity.
The function x is continuous and strictly decreasing. Indeed
for fixed x the left side as a function of the exponent is
strictly convex and takes the same value one at 1 and q.
At larger exponents it is larger than one. Also its derivative
at 1 is negative, giving \(h(x)>b x\).
In the limit \(q\downarrow1\), x tends to the unique positive
root \(x_*\) of \(h(x)=bx\). Use the mean value theorem in
the exponent, \(x(2)=1/2\), and the derivative test just given.
In particular \(x_*<\alpha\) by \(h(\alpha)<a\).

The function \(y(q)=1-(1-x(q))^q\) is strictly increasing.
Indeed it solves the same positive-root equation at exponent
\(1/q\), now strictly concave as a function of y and crossing
one downwards. The same convexity in the exponent gives the
stated direction. Its limit at 1 is \(x_*\), and \(y(2)=3/4\).
Let \(q_0\in(1,2)\) satisfy \(y(q_0)=\alpha\).

For \(q\in[q_0,2]\) start at the first q where \(x(q)\le\theta\).
Here and below use \(w=(y-\theta)/(y-x)\). At the start we have
\[
        w e(x) -\kappa[w h(x)+(1-w)h(y)] <0.                    \tag{7}
\]
If \(x=\theta\) this follows from \(I(x)>0\).
Otherwise \(y=\alpha\), and it suffices to check
\(e(x)/c(x)<h(\alpha)/a\), since \(c(\theta)=w c(x)\).
Here \(x=x(q_0)>0.56\). In fact \(x(5/4)>0.56\) by the
defining equation, and
\(y(5/4)>1-0.44^{5/4}>\alpha\), so \(q_0<5/4\).
Then
\[
    \frac{I(x)}{c(x)}
        \ge \frac{2(0.06)^2}{a-0.56b} >0.09,\qquad
             \frac{I(\alpha)}a<0.06 .
\]
The quadratic bound follows from \(I''(r)\ge4\). For the
second inequality one can use \(\alpha<0.631\) and
\(I''(r)<4.4\) between \(1/2\) and 0.631.
This proves (7).

At \(q=2\) the sign in (7) is positive. Here
\(e(x)=c(x)\) and \(c(\theta)<w c(x)\), while the average
entropy is below a. An intermediate q therefore gives (1).
In particular \(x<\theta\), \(y>\alpha\) and \(q<2\).

To see (5) is nonempty, we need
\(J_x>(v^2/q)b(1-A/a)\). We have \(v^2/q<1/2\) and
\(1-A/a<0.19\) by \(A\ge h(3/4)\).
For \(x\ge0.53\) use \(J_x\ge4(x-1/2)\).
For \(x<0.53\) use \(x(8/5)>0.53\), hence
\(y>y(8/5)>1-0.47^{8/5}>0.70\).
By \(\kappa(a-A)>0\) and the identity following (5),
\[
   1-w\le I(x)/(0.70b-a),\qquad
   1-A/a\le (I(x)/a)(1+I(3/4)/(0.70b-a))<5 I(x).
\]
Now \(I(x)\le(x-1/2)J_x\) by integration of the increasing
derivative, which suffices. The elementary numerical comparisons
here are checked in [check_contacts.py](check_contacts.py).

## 3. Values for orientation

The following values are rounded. The comparison in MIXTURES is
strict at the exact A in (1), and the gain is not quantified.

| \(\theta\) | q | x | y | \(A/\log 2\) | \(p_0\) |
|---|---|---|---|---|---|
| 0.556 | 1.43318246 | 0.54783682 | 0.67939144 | 0.98790512 | 0.50463663 |
| 0.600 | 1.21713979 | 0.57442845 | 0.64648506 | 0.96735219 | 0.50281295 |
| 0.610 | 1.18286203 | 0.57928810 | 0.64089133 | 0.96192039 | 0.50200830 |
| 0.620 | 1.15257095 | 0.58375481 | 0.63585616 | 0.95629311 | 0.50109839 |
| 0.630 | 1.12576851 | 0.58784991 | 0.63132687 | 0.95050138 | 0.50009727 |
