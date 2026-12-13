# Power cancellation against prime-power characters on ordinary intervals

**PROPOSED written theorem.** The input may occupy a very short interval
relative to the conductor. We keep the exact state and odd count after
an initial segment and can test the whole future. The estimate is
relative to the size of the interval, with no requirement of positive
density for individual output labels. We use a fixed number of finite
differences in the prime-power variable. This is an elementary version
of a familiar argument for character sums. It complements the trit-grid
[CURVATURE](../angle/CURVATURE.md) estimate. See §5 for the application
to a power-map trace and the remaining problem.

## 1. Statement

Let $T(2x)=x$, $T(2x+1)=3x+2$, $Q_t(x)$ the number of odd departures
in the first t steps and $e(u)=\exp(2\pi i u)$. Set
$$
             \gamma=\log_2 3,\qquad \mu=1-\gamma/2.
$$
Fix a prime p, a nonnegative integer D, $0<\rho_0\le\rho_1<\infty$,
$0<\tau<1$ and $0<\delta<\mu\tau$. For $p=2$ require that some integer
$k\ge\max(2,D)$ satisfies $\rho_1<k$ and $k\tau<\rho_0$.
No extra condition is needed for odd p. Let H grow and put
$t=\lfloor\tau\log_2 H\rfloor$. Take

* any interval I of H consecutive integers, and $x_j=A+bj>0$ there,
  where A is integral and $1\le b\le H^{\mu\tau-\delta}$ is odd,
* any primitive multiplicative character $\chi$ of modulus $p^r$
  with $H^{\rho_0}\le p^r\le H^{\rho_1}$, extended by zero on nonunits,
* a real polynomial P of degree at most D and an arbitrary function
  $|F|\le1$ of two nonnegative integers.

There is a $c>0$ depending only on the fixed data such that
$$
 \boxed{\displaystyle
 \sup_{J\subset I}\left|\sum_{j\in J}\chi(j)e(P(j))
                     F(Q_t(x_j),T^t x_j)\right|\ll H^{1-c},}       \tag{1}
$$
with the supremum over subintervals. For any fixed conductor range
and D one can take a sufficiently small positive $\tau$ for either
prime type. At odd primes one may take $\tau$ arbitrarily close to one,
so the allowed odd spacing can approach $H^{0.207518\ldots}$.
There is no coprimality condition between b and p. The initial location
and the coefficients of P can all depend arbitrarily on H.

Allowing F to vary freely means that (1) bounds the **sum of absolute
values** over the output classes. For example, one may use every
later departure bit or the entire eventual component of $x_j$ in the
mark. The estimate is independent of the duration of this future.
It does not allow inspection of all the discarded initial bits.

## 2. A finite-difference fact

Here is the character calculation in detail. Write $v_p$ for the
p-adic order. Take integers $a,d,M$, with $p\nmid a$, $0\ne d\in p^2\mathbb Z$
and $v_p(M)=\ell>0$. Suppose
$$
           k\ge2,\qquad (k+1)\ell\ge r,\qquad
           m=r-k\ell-v_p(k!)-v_p(d)>0 .                          \tag{2}
$$
For any real polynomial R of degree below k put
$$
 f(v)=e(R(v))\chi\left(\frac{a+Mv}{a+d+Mv}\right),\qquad
              \Delta_h f(v)= f(v+h)\overline{f(v)}.
$$
The ratio is taken modulo $p^r$, so $|f|=1$. For some unit $c_0\bmod p^m$
independent of the increments and v,
$$
      (\Delta_{h_1}\cdots\Delta_{h_k} f)(v)
                  = e\left(\frac{c_0 h_1\cdots h_k}{p^m}\right).  \tag{3}
$$

Indeed the polynomial disappears. For the multiplicative part use
$$
 \prod_{S\subseteq\{1,\ldots,k\}}
  \left(1+X\sum_{i\in S}h_i\right)^{(-1)^{k-|S|}}
   =1+(-1)^{k-1}(k-1)!h_1\cdots h_k X^k+O(X^{k+1})
$$
as a formal power series over the integers. Its logarithm over the
rationals has zero coefficients below k and the indicated coefficient
at k, by the ordinary k-fold difference of powers. The series itself
is integral since each denominator has unit constant term. Substitute
$X=M/(a+Mv)$ and the analogous value with $a+d$, then divide the two
expressions modulo $p^r$. The answer is
$$
  1+(-1)^{k-1}(k-1)! M^k(a^{-k}-(a+d)^{-k})h_1\cdots h_k .
$$
Replacing $a+Mv$ by a in this coefficient uses $(k+1)\ell\ge r$.
The order of the inverse-power difference is $v_p(d)+v_p(k)$.
For completeness, writing $z=d/a$, raising $1+z$ to a power prime
to p preserves the order of its difference from one by the linear
term. Taking the p-th power increases that order by one, because
$v_p(z)\ge2$. Iterate and divide by units. Thus the coefficient of
the increment product has order $r-m$. Since $2k\ell\ge r$, the
map $u\mapsto 1+p^{k\ell}u$ is additive into the multiplicative group
modulo $p^r$. The character there has full order $p^{r-k\ell}$ because
it is nontrivial on $1+p^{r-1}\mathbb Z$. This proves (3).

If an interval L has length at most V, $V\ge2$, then
$$
  \left(\frac1V\left|\sum_{v\in L} f(v)\right|\right)^{2^{k-1}}
            \ll_k \frac{p^m}{V}+p^{-m/(k-1)}+\frac1V.             \tag{4}
$$
To see this, expand the square, group pairs by their difference
and take absolute values. Repeat $k-1$ times in all, using
Cauchy–Schwarz on the previous differences at each repetition. The
right side before estimation is bounded by a constant times the
sum over $|h_i|\le V$, $1\le i<k$, divided by $V^{k-1}$, of
$$
 \frac1V\left|\sum_{v\in L(\mathbf h)}
                 \Delta_{h_1}\cdots\Delta_{h_{k-1}}f(v)\right|,
$$
where $L(\mathbf h)$ is an intersection of translated intervals.
By (3) with $h_k=1$ each inner sum is geometric. It has magnitude
$O(p^m)$ before normalization unless $p^m\mid\prod_{i<k}h_i$.
In that case some $h_i$ is divisible by $p^{\lceil m/(k-1)\rceil}$,
which gives the last two terms by counting. This includes zero shifts.

## 3. Applying the difference estimate on a dyadic progression

Write $\rho=\log_H p^r$. For odd p choose a fixed integer
$k\ge\max(2,D)$ so large that $\rho_1/k<1-\tau$. At two use the k in
§1. Fix a sufficiently small $\eta>0$ and take
$$
                     \ell=\left\lfloor\frac{\rho-\eta}{k}
                                                   \log_p H\right\rfloor,
        \qquad M=\operatorname{lcm}(2^t,p^\ell).
$$
Uniformly in the given range, $\ell\ge2$, $(k+1)\ell\ge r$ and
$H/M\ge H^{3\eta}$ for large H. At two we have $\ell>t$. Indeed
$\eta$ can first be taken smaller than $\rho_0/(2k+2)$, then small
enough in terms of the fixed strict gaps in the hypotheses on k.

Fix any integer $d\ne0$ divisible by $p^2$ with
$v_p(d)\le(\eta/2)\log_p H$. On any interval of length at most H,
restrict j to one class modulo $2^t$ and one unit class modulo $p^2$.
Then
$$
 \left|\sum_j \chi(j)\overline{\chi(j+d)}e(P(j)-P(j+d))\right|
                                 \ll (H/2^t)H^{-c_1}              \tag{5}
$$
for some fixed $c_1>0$. Indeed split into at most $M/2^t$ classes
modulo M. Write $j=a+Mv$. The polynomial in v has degree less than k,
and $v_p(M)=\ell$. In (2) we have
$H^{\eta/3}\le p^m\le H^{2\eta}$ for large H. Apply (4) with
$V=2H/M$ on each class. This proves (5), uniformly in the location,
class, shift d and polynomial coefficients.

## 4. Pairing starts with the same late record

For a word w of t bits write $q=q(w)$ and
$$
 T_w(x)=\frac{3^q x+C_w}{2^t},\qquad
 C_w=\sum_{i=1}^q 3^{q-i}2^{s_i}
$$
where $0\le s_1<\cdots<s_q<t$ are the odd departure positions.
The $C_w$ at fixed q are distinct, by taking the binary order,
subtracting the corresponding term and continuing. For each w the
starts $x_j$ having this word correspond to exactly one class of j
modulo $2^t$. This is the usual parity bijection and the oddness of b.
It also follows by matching the integer endpoint. A first wrong parity
would give a strictly negative 2-adic order that decreases at every
later step.

Choose $\epsilon>0$ arbitrarily small in terms of all previous fixed
parameters, including $c_1$. Discard words unless
$$
     |q-t/2|\le\epsilon t,\qquad C_w\le2^t H^\epsilon .           \tag{6}
$$
This costs $O(H^{1-c_2})$ in (1) with $c_2>0$. The law on all H
starts is bounded above by twice fair word measure since $2^t\le H$.
The first exception has exponentially small fair probability by the
binomial tail. For fair bits with initial value zero, the expected
real intercept increases by $1/4$ at each step, giving the second
bound by Markov's inequality. These estimates on I suffice for every J.

Split into q and the fixed unit residue $j\bmod p^2$. For this q put
$$
        B=b3^q,\qquad D_0=2^t/B.
$$
By (6) and the spacing hypothesis, $H^{\delta/2}\le D_0\le2^t$
for sufficiently small $\epsilon$ and large H. All endpoints y in this
sum lie in an interval of length $O(H/D_0)$, since
$$
                y=\frac{3^q A+Bj+C_w}{2^t}                       \tag{7}
$$
and $H/D_0\ge H^{1-\tau}$. Use Cauchy–Schwarz in y to remove $F(q,y)$,
at cost $O(H/D_0)$ in the squared estimate. In the square of the
remaining sum at each y expand by pairs of words. Equality of y gives
$$
           j'=j+d,\qquad d=\frac{C_w-C_{w'}}{B},
                 \qquad |d|\le D_0 H^\epsilon .                  \tag{8}
$$
For each w there is at most one $w'$ at each integral d. For fixed
$w,w'$ and integral d in (8), summing the pair over y amounts to
summing over $j\in J\cap(J-d)$ with the two fixed residue requirements
in (5). In fact (7) for w and integrality also give the desired
word $w'$ at $j+d$ by the endpoint argument. If $p^2\nmid d$ the pair
is absent. Otherwise (5) applies except at zero and at the d with
$v_p(d)>(\eta/2)\log_p H$. At each w these exceptions number
$O(1+D_0 H^{\epsilon-\eta/2})$. Use the trivial $O(H/2^t)$ bound for
each exceptional pair.

There are at most $2^t$ first words. Thus at the fixed q and unit
residue the squared sum is
$$
 \ll \frac{H}{D_0}\,2^t\frac H{2^t}
     \left(1+D_0 H^{\epsilon-\eta/2}+D_0 H^{\epsilon-c_1}\right).
$$
Choose $\epsilon<\min(\eta/4,c_1/2,1-\tau,\delta/(4\gamma))$.
Each term saves a power against $H^2$. Summing over $O_p(1+t)$
choices and restoring the discarded starts proves (1).

## 5. Consequences for short intervals of inputs

One can replace F by functions $F_u$, $0\le u\le1$, with
$\sup_u\|F_u\|_\infty+\int_0^1\|\partial_u F_u\|_\infty\,du=O(1)$,
using $u=(j-\min I)/H$ at j and assuming continuously differentiable
dependence. Integrate the derivative from zero and use the subinterval
bound in (1). In particular, on $H\le j<2H$ and for every $n\ge t$,
$$
 \boxed{\displaystyle
 \sup_{\Re z\ge0}
  \left|\sum_{H\le j<2H}\frac{\chi(j)e(P(j))}{j}
                      \frac{z}{z+j3^{Q_n(A+bj)}2^{-n}}\right|
                                  \ll H^{-c}.}                   \tag{9}
$$
Indeed $Q_n=Q_t+Q_{n-t}(T^t x)$ and
$z/((1+u)(z+(1+u)L))$ with $L>0$ fixed has the stated
bounds uniformly. This is the character-weighted positive part of
[CONJUGATES (4)](CONJUGATES.md) when $A=0$ and $2H\le2^n$.
For example at $p=2$, $r=n$, $H=\lfloor2^{\alpha n}\rfloor$ with
any fixed $0<\alpha<1$ and $b=1$, one has a power saving for every
primitive character of the dyadic group on this short interval.
The trivial character is outside the statement. Its contribution
in the trace still requires the estimate in CONJUGATES §5.

For a second version, use any test of $Q_n$ or any T-invariant label
on the positive integers in place of the last factor of (9). The same
proof works. This gives a power saving with respect to H against
prime-power characters with conductors between fixed positive powers
of H, including conductors much larger than H. It gives no absolute
bound on the frequency of any label by itself.

## Verification scope

[Difference.lean](Difference.lean) proves the integral numerator and
denominator expansion for any number k of differences. In the notation
of §2 its final theorem is the divisibility
$$
 M^{k+1}\mid a^k N(a)-\left(a^k+
       (-1)^{k-1}(k-1)! M^k\prod h_i\right)D(a),
$$
where $N/D$ is the k-fold multiplicative difference of $a+Mv$ at zero.
This is the algebra needed on each part of the ratio, before applying
$\chi$. The two public theorems passed Lean 4.36.0 with warnings as
errors and reported only `propext`, `Classical.choice` and `Quot.sound`.
The character and analytic estimates are written arguments.

[check_primitive.py](check_primitive.py) checked 1,050 multiplicative
differences at orders 2 through 8, including the coefficient valuations,
and 238,664 ordered ordinary pairs from equal output classes. These
finite checks do not test any limiting rate.
