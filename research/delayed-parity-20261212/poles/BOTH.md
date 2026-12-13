# Inverting the pole formula in sum norm over both clocks

**PROPOSED written theorem.** Use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$ and the notation and inputs of
[RESONANCES](RESONANCES.md). Its scalar estimate alone
would allow errors to accumulate over arbitrarily late
arrival times. Here we obtain the same type of accuracy
for the **full joint law** in sum norm. A projection in
one variable keeps the calculation through each deadline
dependent only on small starts observed by that deadline.

This is a pole expansion of the actual first-arrival law.
It does not estimate how much mass at very late dates or
at failure remains in that law. The use of smaller starts
is related to stopping the random walk on interval widths of
[CLOCK §1](../trace/CLOCK.md). Here the operator applied
to those starts is given by local roots and derivatives.

## 1. The formula

Write
$$
       p_X(n,h)=X^{-1}\#\{x\le X:\ x\in H,\ t(x)=n,\ q(x)=h\},
                      \qquad n,h\ge0 .
$$
Fix any integer $B\ge1$ and $\epsilon>0$. Use the parameters
$J,\eta,W$ of RESONANCES §1 with B replaced by $D=B+2$.
Thus $L=\log X$, $J=4D+10$, $\eta=L^{-D-1}$.
Use the same $u_k,R_k,d_k$ and $\delta$ as there.
All phases Z and V below have modulus one.

Compute $A_Y(s,Z,V)$ by [RESONANCES (2)](RESONANCES.md)
keeping only $x\le Y=\exp(L^\epsilon)$ in the signed sum,
retaining also the term $1-Z^2V$. For $|k|\le L^{D+2}$
and $0\le j<J$ set
$$
    a_{k,j}(Z,V)=\frac{\partial_s^j A_Y(iu_k,Z,V)}{j!} .
$$
On the unit circle take a smooth cutoff $\psi(R)$ equal
to one near 1 and supported in $|R-1|<\delta$.
Define the **scalar kernels**
$$
   K_{k,j}(Z,V)=
      \psi(R_k) X^{iu_k+d_k} W(iu_k+d_k)
                          \frac{d_k^j}{-R_k b'(d_k)} ,             \tag{1}
$$
setting them to zero off the support. Here $b'(d_k)$
denotes the derivative of $b(s)=2^{-1-s}(1+3^s)$,
independent of the integer accuracy parameter D.
For each V let $\Pi_+$ keep just the Fourier powers
$Z^n$ with $n\ge0$. Form
$$
          G(Z,V)=\sum_{k,j} a_{k,j}(Z,V)(\Pi_+ K_{k,j})(Z,V).
$$
Project **before** multiplication. For $n,h\ge0$ take
$\widetilde p(n,h)$ to be the Fourier coefficient
of $Z^n V^h$ in G when
$$
       -D\log L\ \le\ n\log2-h\log3-L\ \le\ 1000 ,               \tag{2}
$$
and zero otherwise. Use normalized angle measure in both
integrals. We claim
$$
          \boxed{\displaystyle
          \sum_{n,h\ge0}|p_X(n,h)-\widetilde p(n,h)|
                              \ll_{B,\epsilon} L^{-B}.}          \tag{3}
$$
In particular one may test this formula against any
function of the two clocks bounded in absolute value by
one, with no restriction on its support.

To compute the approximation through $n\le N$, only
the starts $x\le Y$ and their steps through N are needed
for the Collatz-dependent part. In fact the signed sum
in $a_{k,j}$ shifts the power of Z up by one from $t(x)$.
Later powers of Z cannot contribute because of $\Pi_+$.
The formula is an integral representation. No bound on
the numerical effort of quadrature is claimed.

## 2. A norm for the first clock

For each fixed V use
$\|f\|_{\mathcal W}=\sum_{n\in\mathbb Z}|[Z^n]f|$.
This norm is submultiplicative and $\Pi_+$ is contractive.
An everywhere continuously differentiable function on
the circle satisfies
$$
       \|f\|_{\mathcal W}\ll\sup |f|+\sup |df/d\arg Z|
$$
by Cauchy–Schwarz with $(1+|n|)^{-1}$ and Parseval.
The estimates of RESONANCES (3) hold in this norm,
uniformly in V, for A and the tail after Y. Indeed
[ARRIVAL §1](ARRIVAL.md) proves the estimate for
arbitrary bounded marks of time, and TAO (1) retains
the additional odd count. Thus the signed estimate holds
after testing against arbitrary bounded functions of time
times $V^{q(x)}$.

We will show, uniformly in V, that
$$
     \left\|\sum_{n,h}p_X(n,h)Z^nV^h -G(Z,V)\right\|_{\mathcal W}
                           \ll_{D,\epsilon} L^{-D}.              \tag{4}
$$
The replacement of the sharp cutoff by a smooth one
costs $O(\eta+X^{-1})$ in this norm, simply by counting
the affected starts.

## 3. All the local terms

Use the integral [RESONANCES (5)](RESONANCES.md)
on the original line $c_0=1/L$. For small $c_0>0$
one has $|b_V(c_0+it)|\le b(c_0)<1$. The geometric
series therefore gives
$$
     \left\|\frac1{1-Zb_V(s)}\right\|_{\mathcal W}
       =\frac1{1-|b_V(s)|}
          \ll\frac1{c_0+y^2},\qquad
     y=\Im s-u_k
$$
on the fixed small cutoff near $iu_k$, with a bounded
norm away from all these cutoffs. For its j-th derivative
in s the same bound with power $1+j$ follows by
differentiation. All fixed derivatives of $b_V$ are
bounded on this line.

Use the disjoint smooth cutoffs $\chi(y)$ of RESONANCES
near **every** $iu_k$. The bounds just proved give
the same error in $\mathcal W$ in the part away from
all cutoffs and for Taylor replacement of A on the
cutoffs. More explicitly, for the remainder after
degree $J-1$ the j-th derivative inside the cutoff
has norm $O_J((1+|k|)|r|^{J-j})$, $r=s-iu_k$.
On $|y|\le2L^{-1/2}$ use the norm of the geometric
series and absolute integration. On the rest integrate
by parts $l=J/2-1$ times. Derivatives of order j of the
reciprocal denominator in this norm cost at most
$O_j(|r|^{-2-2j})$ there. The total Taylor error is
$O_J(\eta^{-1} L^{-l})$ exactly as in RESONANCES §4.

After factoring out the Taylor coefficients of A, the
exact scalar integral for each power $r^j$ is
$$
   I_{k,j}(Z,V)=\frac1{2\pi i}
    \int_{\Re s=c_0}
          \frac{X^s W(s)\chi(y) r^j}{1-Z b_V(s)}\,ds .
$$
Every $I_{k,j}$ has only nonnegative Fourier powers of Z.
We claim for each fixed $l,N_0\ge1$ that
$$
 \|I_{k,j}-K_{k,j}\|_{\mathcal W}
       \ll_{J,l,N_0}
     L^{-l}(1+|k|)^{-1}(1+\eta |k|)^{-N_0}.                       \tag{5}
$$
For this estimate it suffices to bound the value and
**one** angular derivative in Z by the same right side.
On the support of $\psi(R_k)$ use the simple-root
calculation of RESONANCES §3 with $P_k(r)=r^j$.
The function $d(R)$ and the reciprocal analytic factor
after division by $r-d(R)$ have bounded derivatives on
a fixed small neighborhood. The divided difference in
that calculation and its first angular derivative
are uniformly smooth in y. The same is true on the
tails in Laplace inversion, where the denominator stays
away from zero and one y derivative is integrable.
Thus the error after l integrations by parts has the
claimed bound, including its first angular derivative.
Here $(1+|k|)^{-1}$ from W is retained because A has
been factored out. On the support of $1-\psi(R_k)$ the
denominator in $I_{k,j}$ stays away from zero on the
whole cutoff, giving the same estimate for that part of
$I_{k,j}$ directly. Splitting with this smooth partition
proves (5).

Since $\Pi_+ I_{k,j}=I_{k,j}$, (5) holds with
$\Pi_+ K_{k,j}$ in place of $K_{k,j}$. Multiply by the
Taylor coefficients in norm $O_J(1+|k|)$ and sum. This
costs $O_J(\eta^{-1}L^{-l})$ for $l=J/2-1$.
The value and first angular derivative in (1) give
$$
      \|K_{k,j}\|_{\mathcal W}\ll_{J,N_0}
                L(1+|k|)^{-1}(1+\eta|k|)^{-N_0}
$$
using $\Re d_k\le0$. Hence the tail $|k|>L^{D+2}$
is negligible by taking $N_0$ large. In the remaining
terms replace A by $A_Y$ using arbitrarily high powers
of $(1+\log Y)^{-1}$ in the norm estimate of §2.
This proves (4).

## 4. Returning to both clocks

By Fourier inversion in V and (4), writing $g(n,h)$
for the unrestricted Fourier coefficient of G, we have
$$
            \sum_{n\ge0}\sup_{h\ge0}
                         |p_X(n,h)-g(n,h)|\ll_{D,\epsilon} L^{-D}.
$$
Only $O_D(1+\log L)$ different h for each n are kept in
(2). Every successful x with $X L^{-D}\le x\le X$ lies
in that strip because $n\log2-h\log3=\log x+L(x)$ and
the simple-path correction $L(x)$ of ARRIVAL §2 belongs
to $[0,1000]$. The discarded actual mass is at most
$L^{-D}$. Summing gives (3). No tail estimate for
$t(x)$ was used.
