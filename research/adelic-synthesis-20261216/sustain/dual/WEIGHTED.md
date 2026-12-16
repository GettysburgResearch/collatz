# Two pairs with arbitrary short prefix weights

**PROPOSED, conditional on the estimates of [Two groups §1](TWOGROUP.md).**
At a separation of order the square root of the rank, one can
retain the cost of two rare prefix events **and** the subsequent
survival cost. Both coordinates use the same real variable. This
is needed to estimate a signed correlation after subtracting its
local averages.

## 1. Weighted estimate

Use $\alpha=\log_2 3$. Fix $0<\rho<1$, $\epsilon>0$. Write
$n\asymp\sqrt R$, $M,\nu$ positive integers with
$$
 M\ge100n,\qquad M\ll\sqrt R,\qquad
                    \lambda=3^M2^{-\nu}\in[1/8,8].
$$
All constants may depend on the fixed comparisons. Take
$0\le q_i\le 2n$, $0\le t_i\le3n$ integers, and
$G_i=3^{q_i}2^{-t_i}\le 1$. In variable $x_i$ consider two starts
$$
       \lfloor G_i x_i\rfloor + c_{i,j}(x_i),\qquad j=1,2 .
$$
The integer shifts are periodic of period $2^{t_i}$, bounded by
$2^{n^\rho}$ in absolute value. Each is constant on at most
$2^{10n}$ intervals on a period, with point exceptions counted
separately. Let $E_i$ indicate failure of a counted merger within
this pair through $l=\lfloor R/4\rfloor$ shortcut steps. This
tests equality in value and in odd count at the same time.

Let $0\le W(x_1,x_2)\le1$ have the separate periods $2^{t_i}$,
and have variation at most $2^{10n}$ on each second period with
the first variable fixed. Write $\langle W\rangle$ for the
normalized **product** torus average. On any real interval I of
length $2^{R+O(1)}$ one has
$$
 \boxed{\qquad
  \frac1{|I|}\int_I W(x,\lambda x) E_1(x) E_2(\lambda x)\,dx
       \ll_{\epsilon,A} R^{-1+\epsilon} n^\rho
                              \langle W\rangle+O_A(R^{-A})
                  \qquad(A>0).\qquad}                         \tag{1}
$$
We use the parity rule extended to signed integers for periodic
tests. The estimate applies to subintervals of such an I by
nonnegativity, with normalization by $|I|$ unchanged.

## 2. Prefix cost

Replace the two deadlines by n. The events have periods
$2^{t_i+n}$ since translating by that period changes both starts
by $3^{q_i}2^n$. With $x_i\bmod 2^{t_i}$ fixed and the next n
bits uniform, the first start in the pair is uniform modulo
$2^n$. The difference is fixed. The pair bound (2) of Two groups
bounds the conditional probability by $O(n^{(\rho-1)/2})$.
Consequently the weighted product average on the two enlarged
periods is $O(n^{\rho-1}\langle W\rangle)$.

For the line average we may first work on a complete period
$2^{\nu+t_2+l}$. The relative error from an incomplete period is
$O(2^{-R/2})$ by boundedness. On this period fix x modulo
$2^{t_1+n}$. As x runs through its lifts, $\lambda x$ runs on a
uniform translated grid of spacing $2^{t_1+n-\nu}$ on its second
enlarged period $2^{t_2+n}$. This follows from oddness of $3^M$.
The variation in the second variable of the integrand at the
shortened deadlines is at most $2^{15n}$, counting repetitions
of the shift and weight bounds and the integer jumps of the floor.
Thus the grid average and integral differ by at most
$2^{15n+t_1+n-\nu}=O(2^{-n})$. The required bound on the line
at these deadlines follows. This is a version of the grid argument
in [Critical pair §3](../renewal/CRITICALPAIR.md).

## 3. Continuing the clocks

On the long complete period write $x=A_0+2^{\nu+t_2}U$ with
$A_0$ uniform real in $[0,2^{\nu+t_2})$ and U a fresh binary Haar
variable, using only l bits of U. First run group one for
$h=\nu+t_2-t_1$ steps. Then start the common clock. At its date
zero the grades in group one are $q_1$ plus the corresponding
counts through h. Both grades in group two are $M+q_2$. The
integer shifts and W were already determined by $A_0$.

All individual counts, including those before registration,
have fair binomial laws. For group one this follows by fixing the
residue of x modulo $2^{t_1}$ and using the odd slope on successive
binary lifts. For group two it follows even conditional on $A_0$.
The expected separation of the groups at every common date is
$$
               M+q_2-q_1-h/2\ \ge\ c M
$$
for an absolute $c>0$ at large R. This uses $M\ge100n$ and
$|\nu-\alpha M|\le3$. Take common dates
$$
      t_0=\lceil M\log^2 R\rceil,\qquad
      b=\lfloor R/\log^4 R\rfloor .
$$
They satisfy $n<t_0<b$ and $h+b<l$. Up to date b, group
separation stays at least $cM/2$ except on an event of probability
$O_A(R^{-A})$ by binomial tails, including the case where the
constant in $M\asymp\sqrt R$ is small. At date $t_0$ the internal
gaps are at most $C\sqrt{t_0}\log R$ with the same exceptional
cost. The absolute intercepts at date zero are bounded by
$\exp(O(M))$ using the bounded range of $A_0$ and the formula for
h shortcuts. The half-moment recurrence of Two groups gives
$\log(2+|B_i|)=O_A(M+\log R)$ through b outside a further such
exceptional event.

Apply [Two groups (4)](TWOGROUP.md) at the geometric stages
beginning at $t_0$ and ending by b, with its nonnegative gap
weight. Its proof needs separation divided by the square root of
the stage time tending to infinity, here $M/\sqrt b\to\infty$.
The log-intercept bound is $o(t_0)$ and the grades are $O(R)$.
Bad histories are discarded only when first observable and charged
by the unconditional exceptions above. At $t_0$ the gap weight
is $O((\log R)^8)$, and W and both shortened tests are measurable.
Thus the expectation sought is at most
$$
 O_{\delta}\big((\log R)^8 (b/t_0)^{-1+\delta}
              (n^{\rho-1}\langle W\rangle+2^{-n})\big)
                 +O_A(R^{-A})
$$
for each fixed $\delta>0$, by choosing the stage ratio sufficiently
large. Since $M\asymp n\asymp\sqrt R$, taking $\delta$ small gives
(1). The long survival estimate is applied **after** the grid
calculation. A grid uniform at the shortened deadlines would not
itself justify independence at the long deadlines.
