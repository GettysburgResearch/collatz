# Uniform error at one grade and a two-dimensional local limit

**PROPOSED written theorem.** Use [SHARP](SHARP.md)
and [WINDOWS](WINDOWS.md) with their inputs. We obtain
an extra square-root saving when the grade is specified.
For each fixed i in [EXPANSION (2)](EXPANSION.md) and
$|w_r|\le1$ supported on at most S integer grades, $S\ge1$,
$$
       \boxed{\|C_{m,i}(w)\|_2^2
                      \ll_{\epsilon,i} S(1+m)^{-1+\epsilon}.}     \tag{1}
$$
In particular uniformly in **one** integer r,
$\sum_{c\in\mathcal H_m}|B_{-r}(c)|^2
        \ll_\epsilon(1+m)^{-1+\epsilon}$.
For the same support restriction on $b_q$,
the sum of the two global errors in SHARP (2) is
$O_\epsilon(S n^{-1+\epsilon})$.

Consequently in the grade-retaining law with frequencies
$h=3^dc$ and $m=\lfloor\log_2|c|\rfloor$, for **each**
integer q,
$$
  \boxed{\displaystyle
   \sum_{d,c}\left|
      \left|\widehat{\mathbf1_{Q_n=q} E_n}(3^dc)\right|^2-
       \pi_{n-m}(d)^2 |B_{d-q}(c)|^2\right|
                                      \ll_\epsilon n^{-1+\epsilon}.}      \tag{2}
$$
Here $d\ge0$, $c$ runs over both signs prime to six
with $0\le m\le n$, and actual coefficients are zero
outside the centered range. In particular at
$|2q-n|\le C\sqrt n$ the model normalized at that q
approximates the true **conditional** distribution in sum
of absolute errors $O_{C,\epsilon}(n^{-1/2+\epsilon})$.

## 1. Keeping the grade at a mismatch

Use the proof of SHARP (1) with $m-R\le j\le m+R$,
$R=\lfloor m^\eta\rfloor$. The only loss of a power
there was (6), from the quadratic norm at a mismatch.
For $x=x_j=\lfloor2^ju\rfloor$ in that proof the
integral on a period amounts to binary Haar starts for
any event depending only on x modulo $2^j$.
Consider a pair $x,3^h x+a$ with $h=0,1$ and $a\ge0$
as in [MISMATCH §2](MISMATCH.md).

On disagreement of the two marked signs we need
survival through $k=\lfloor j/2\rfloor$ and at least one
of the grades
$$
                     Q_j(x),\qquad h+Q_j(3^h x+a)
$$
in the support of w. The survival event depends only on
the first k binary digits of x and has probability
$O((1+\sqrt a)/\sqrt j)$ by MISMATCH (4) and its proof.
Given these k digits, **each arm separately** has fair
remaining parity bits. Indeed the affine slope is odd,
so the higher binary digits of its initial point are
uniform conditional on the low ones, and the parity
bijection applies. The grade restriction therefore has
conditional probability $O(S/\sqrt j)$ by the binomial
maximum and a union bound. No independence between the
two arms is needed. This also covers $Y_{j+1}-Y_j$
in SHARP by using $h=1,a=2$ when the next digit is one,
or using zero difference when it is zero.

Thus after summing over a with weights $(1+a)^{-2}$ the
squared norm cost is $O(S/j)$. Here one bounds the
square of a sum of weighted indicators by a constant
times the same sum, since the weights are summable.
The polynomial envelope for the truncated density and
the replacement by $Y_{m-R}$ are as in SHARP §2.
This replaces (6) there by
$$
          O_i(R^{D_i}\sqrt{S/m})+O_{i,A}(R^{-A}).
$$
All other errors are arbitrarily small powers of R
regardless of S. This proves (1) by choosing $\eta$
sufficiently small.

For the true high frequency mass in SHARP §3 apply
the same conditioning to $x,x+a$ at half time. For
$a\le16\cdot 2^{2\lceil n^\eta\rceil}$ the first factor
is now $O(n^{-1/2+\eta/2})$ by [GLOBAL §1](GLOBAL.md)
at half time. The conditional grade cost is
$O(S/\sqrt n)$. Averaging translate differences as there
gives $O(S n^{-1+\eta/2})$ for the actual squared mass at
$t=n-m\le n^\eta$. The corresponding model estimate
follows by (1) summed against $(1+t)^{-1/2}$ in this range.
At larger times the products in SHARP §3 cost in total
at most a constant times
$$
      S \sum_{m=0}^n (1+m)^{-1+\eta}(1+n-m)^{-1}
                         \ll_\eta S n^{-1+\eta}\log(2+n)
$$
in addition to a negligible expansion remainder. This
proves the stated global error. At $S=1$, allow missing
model indices as in [NORMAL §1](NORMAL.md), now with
(1) giving $O_\epsilon(n^{-1+\epsilon})$ by the same
exponential tail. This proves (2). Conditional
normalization uses $\pi_n(q)\gg_C n^{-1/2}$ in the
indicated central range.

## 2. Small windows in both profile coordinates

Write $p(y)$ for the continuous, strictly positive density
of $Y=(N+S_0 R)/\sqrt2$ with independent standard normal
N, fair sign $S_0$ and Rayleigh R as in WINDOWS.
For a consecutive interval I of H integers, let
$$
        a_{m,l}=\sum_{\substack{c\in\mathcal H_m,\ r\in\mathbb Z\\
                                   2r-m=l}} |B_{-r}(c)|^2 .
$$
If $K,H\ge M^\delta$ for any fixed $\delta>0$,
$K=o(M)$, $H=o(\sqrt M)$ and the left endpoint of I
divided by $\sqrt M$ tends to a finite y, then
$$
 \boxed{\displaystyle
       \sum_{M<m\le M+K,\ l\in I} a_{m,l}
                         \ \sim\ \frac{K H}{\sqrt\pi M}\,p(y).}    \tag{3}
$$
Both lengths may thus be arbitrarily small fixed positive
powers. This refines the conditional weak limit in WINDOWS.
The proof uses the error at one grade from §1.

Use the second definition of $A_m(z)$ in WINDOWS, so
$A_m(z)=\sum_l a_{m,l} e^{ilz}$. Write $e_{k,l}$ for the
Fourier coefficients in z of the error $e_k$ of WINDOWS
(4). These satisfy
$$
           \sup_l |e_{k,l}|\ll_\epsilon (1+k)^{-1+\epsilon}.      \tag{4}
$$
Indeed that error is the difference of the model and
actual grade characteristic functions in the coordinate
$2q-k$. For the model the coordinates add exactly,
$(2d-t)+(2r-m)=2q-k$. Use (2) at each q.

Put $\alpha=(1+\cos z)/2$, $\beta=(\cos z-1)/2$ and
$b_j=u_j-u_{j-1}$, $u_j=4^{-j}\binom{2j}j$, $u_{-1}=0$.
By WINDOWS (5) the model for $A_m$ with the error removed is
$$
      P_m(z)=[s^m]\frac{\sqrt{1-\alpha s}\sqrt{1-\beta s}}
                                  {1-s\cos z}.
$$
We claim, uniformly for all integer intervals I and $1\le K\le M$,
$$
 \left|\sum_{M<m\le M+K,\ l\in I}
          \left(a_{m,l}-[e^{ilz}]P_m(z)\right)\right|
        \ll_\epsilon M^{-1+\epsilon}
                 \big(H\sqrt K+K\log(2+H)\big).                  \tag{5}
$$
Here brackets $[e^{ilz}]$ denote Fourier coefficient.

First convolve $e_k$ in time with the coefficients
$b_j\beta^j$ of $\sqrt{1-\beta s}$, giving errors
$e'_k$. Bound (4) still holds since the Fourier sum norm
of $\beta^j$ is at most one and
$|b_j|\ll(1+j)^{-3/2}$. Split the convolution at half
time. The remaining factor $\sqrt{1-\alpha s}$
has coefficients $b_j\alpha^j$. The Fourier coefficients
of $\alpha^j$ form the probability kernel of a j-step
walk on the integers with single increments $-1,0,1$
of probabilities $1/4,1/2,1/4$. Write $P^j$ for its
convolution operator.

For $k\le M$ use (4) for $e'_k$ and bound each summation
over I by H times that maximum. With $r=M+1-k$, the
absolute values of $b_j$ sum on $r\le j<r+K$ to
$O(\min(r^{-1/2},K r^{-3/2}))$. The early $k\le M/2$
thus cost $O_\epsilon(H K M^{-3/2+\epsilon})$ in total,
the rest $O_\epsilon(H\sqrt K M^{-1+\epsilon})$.
For $M<k\le M+K$ put $j_0=M+K-k$. Test the error at
that k against
$$
    \sum_{j=0}^{j_0} b_j P^j\mathbf1_I
       =u_{j_0}\mathbf1_I+
                   \sum_{j=1}^{j_0} b_j(P^j\mathbf1_I-\mathbf1_I).
$$
The sum norm of $P^j\mathbf1_I-\mathbf1_I$ is
$O(\min(H,\sqrt j))$ by the mean absolute displacement
of the walk and the symmetric difference of translated
intervals. Hence the sum norm of this test is
$O(H/\sqrt{1+j_0}+\log(2+H))$. Apply (4) for $e'_k$
again and sum over k, proving (5).

## 3. Grade density of the main term

Uniformly for all integers l as $m\to\infty$ we have
$$
    [e^{ilz}]P_m(z)
         =\mathbf1_{l\equiv m\ (2)}
             \frac{2u_m}{\sqrt m}p(l/\sqrt m)+o(1/m).             \tag{6}
$$
Indeed $P_m(z+\pi)=(-1)^mP_m(z)$, by changing s to its
negative and exchanging the two square roots. On
$|z|\le\pi/2$ put $\chi=\cos z/\alpha\in[0,1]$.
Remove the factor $\sqrt{1-\beta s}$ temporarily.
The remaining coefficient is
$$
    V_m(z)=\alpha^m\left(u_m+(\chi-1)
                                 \sum_{j<m}u_j\chi^{m-1-j}\right)
$$
by WINDOWS §3. Thus
$|V_m(z)|\ll (1+m)^{-1/2} e^{-c m z^2}$
since $\alpha\le e^{-c' z^2}$ and $|1-\chi|\ll z^2$.
Restoring the factor costs a convolution in m with
$b_j\beta^j$, where $|\beta|\le1/2$. The same bound holds
with a smaller c, by splitting at $j=m/2$.

At $z=\xi/\sqrt m$ with fixed real $\xi$, WINDOWS §3
gives $V_m(z)/u_m\to\mathbb E e^{i\xi Y}$ and restoration
of the factor costs $o(u_m)$ since $\beta=O_\xi(1/m)$.
By the Gaussian bound the scaled transforms restricted
to this half-period converge in integral norm in $\xi$,
using zero outside the rescaled half-period. Fourier
inversion gives (6) uniformly in l, the other half
giving the parity factor. Summing (6) over the rectangle
of (3) gives the stated main term by continuity of p
and the parity count. Estimate (5) is lower order for
sufficiently small $\epsilon$ depending on $\delta$.
This proves (3).

## 4. A finite law at one valuation

In (3) let M now be the starting octave j in
[LOCAL (3)](LOCAL.md), using the letter j for it here.
Take $d,K,H\ge n^\delta$, $K=o(\min(j,\sqrt d))$,
$|j-(n-2d)|=O(\sqrt d)$, $H=o(\sqrt j)$ and let the
left endpoint of I divided by $\sqrt j$ tend to y.
In the joint grade and frequency law,
$$
 \boxed{\displaystyle
   \Pr(D=d,\ j<m\le j+K,\ 2(q-d)-m\in I)
        \sim\pi_{n-j}(d)^2\,\frac{KH}{\sqrt\pi j}\,p(y).}        \tag{7}
$$
Indeed for each individual q at this d and octave m,
repeat LOCAL (4) using (1) for the weight supported on
$r=q-d$. The leading term is $\pi_{n-m}(d)^2 a_{m,2r-m}$
and the error is $O_{\epsilon,B}(j^{-1+\epsilon}d^{-3/2}
+d^{-B})$. There are $O(KH)$ choices of m and q. These
errors are negligible after taking B large and $\epsilon$
small in terms of $\delta$. The binomial weight is
asymptotic to $\pi_{n-j}(d)^2$ uniformly, by the same
calculation as in LOCAL. Now apply (3).
