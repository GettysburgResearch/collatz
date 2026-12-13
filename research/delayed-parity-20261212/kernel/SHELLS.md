# A Gaussian upper bound after summing each exact valuation

**PROPOSED written theorem.** Use [FILTER](FILTER.md) including
its stated inputs. Here $X$ is an integer with
$\log_2 X=\mu n+O_C(1)$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$.
Write $P=2^{n+1}$, $E_n(x)=2(T^n x\bmod 2)-1$ for
$T(x)=(3^{x\bmod2}x+(x\bmod2))/2$, and
$$
 S_k=F_k-F_{k+1}=
   \sum_{\substack{-P/2\le h<P/2\\v_3(h)=k}}
         \widehat E_n(h)\,\frac1X\sum_{x=1}^X e(hx/P).
$$
There is no zero frequency since the full-period mean vanishes.
Here $v_3(h)$ counts the factors of three in the **centered
integer** h. For all $k\ge0$ and every $A>0$,
$$
 \boxed{\displaystyle
   |S_k|\ll_{A,C} n^{-A}+\frac1{\sqrt n}
   \begin{cases}
       \exp(-c(n/2-k)^2/n)&k\le n/2,\\
       \exp(-c(k-n/2))&k\ge n/2
   \end{cases}}                                                    \tag{1}
$$
with an absolute $c>0$. In particular $\sum_{k\ge0}|S_k|\ll_C1$,
and every set of $o(\sqrt n)$ entire valuation classes
contributes $o(1)$ in total. This is cancellation in the
signed mean on the given interval. It differs from the
pointwise coefficient estimates of
[TERMINAL](../trace/TERMINAL.md) and the shifted second moment
of [EDGE](../local/EDGE.md).

For every $v\ge1$ the total **absolute** contribution of all
$k<n/2-v\sqrt n$ is $O_{A,C}(n^{-A}+e^{-c'v^2})$ by (1).
Thus under any positive Collatz failure there are constants
$c_1,c_2,c_3>0$ such that for all sufficiently large n at least
$c_1\sqrt n$ different k between $n/2-c_2\sqrt n$ and $n/2$
satisfy $S_k\ge c_3/\sqrt n$. Indeed
[UNWEIGHTED](../local/UNWEIGHTED.md) then gives a strictly
positive lower limit for $\sum_k S_k$. Choose $c_2$ to
discard less than one fourth of it, discard the upper side by
(1), and choose $c_3$ small enough that the smaller positive
terms cannot carry another fourth. The asserted count follows
from the maximum bound. We have not excluded this possibility.

## 1. Two elementary estimates

We use, for fixed integer $m\ge0$, $t\asymp n$,
$$
       |\nabla^m\pi_t(r)|\ll_m
          n^{-(m+1)/2}\exp(-c_m(2r-t)^2/n)                        \tag{2}
$$
with comparison constants on t understood. For the binomial
bound itself use Stirling in the middle half of the grade
range and Hoeffding elsewhere. For one difference use the
adjacent ratio in that middle half, with exponentially small
errors elsewhere. For m differences split into m nearly equal
lengths and apply a single difference to each. In any convolution
summand one deviation has size at least $|2r-t|/m$.
Keep half the Gaussian saving there and bound the remaining
convolution by one supremum and $m-1$ sum norms. In using
(2) we may choose the Gaussian constant **independent of m**
by extracting the common exponential before the convolution
using Cauchy–Schwarz, since the sum of squared deviations
divided by the respective block lengths is at least
$(2r-t)^2/t$.

Put $\delta=n/2-k$ and $b=-\log_2 M=\gamma\delta+O_C(1)$.
The functions of j
$$
      D_j(3M_j),\qquad
      R_j(c_m,M_j)-R_j(c_m,3M_j)
$$
are bounded by $O_{B,m}((1+|j-b|)^{-B})$ for every B by
FILTER (4), (6). If $\delta\le0$ the bound can instead be
taken $O_{C,m}(2^{-(j+|\delta|)/2})$ for the second expression.
For the first one it is important to use the **actual sign**:
for $Y\ge1$ the period bound in FILTER §2 gives
$|D_j(Y)|\ll 2^j/Y$. Thus it is $O_C(2^{-\gamma|\delta|})$
on this side. For summation in j one may combine this with
the preceding polynomial bound by a geometric mean.

## 2. Subtracting consecutive projections

The range $k<n/4$ follows from [SPLIT (1)](SPLIT.md) applied
at both exponents, using the full sum for $k=0$.
If $k\ge 3n/4$ the sum is empty for large n.
Otherwise use FILTER (5) to sufficiently high fixed order J
at k and $k+1$. We may sum both j ranges from 1 to
$n-\lfloor n/5\rfloor$, since at $n-j<k$ a kernel
$\nabla^m\pi_{n-j}(k)$ is zero except within m of that
boundary, where it is exponentially small. We may also extend
the d sums to infinity by zero extension.

The difference of the two H terms is
$$
 \pi_n(k+1)A_0(3M)+
      \sum_{j=0}^{n-1}\pi_{n-j-1}(k)D_j(3M_j).                    \tag{3}
$$
In the second term only $n-j-1\ge k$ is needed.
For $\delta\ge0$ and $|j-b|\le\mu\delta+O_C(1)$,
the binomial deviation has magnitude at least
$\mu\delta-O_C(1)$ since $2\delta-b=2\mu\delta+O_C(1)$.
Extract the exponential in (1) there and sum the kernel.
In the complement use arbitrary polynomial tails if
$\delta\ge\sqrt n$ and the uniform maximum otherwise.
The $A_0$ term vanishes at $3M<1$. For $\delta<0$
use the exponential bounds in §1 and $|A_0(3M)|\le1/(3M)$.

The two R terms at order m yield, with $t=n-j$,
$$
 \begin{split}
  &\nabla^m\pi_t(k)\big(R_j(c_m,M_j)-R_j(c_m,3M_j)\big)\\
  &\hspace{30pt}+\nabla^{m+1}\pi_t(k+1)R_j(c_m,3M_j).
 \end{split}                                                       \tag{4}
$$
The first line uses the preceding argument verbatim with
the localized difference. On the second line when
$\delta\ge0$, at $j\le b+\mu\delta$ we again have
$|2(k+1)-t|\ge\mu\delta-O_C(1)$. Keep half the Gaussian
saving, and sum the other half over j at cost $O(\sqrt n)$.
The additional difference in (2) pays for this cost.
Above this j cutoff, FILTER (6) gives a geometric tail.
For $\delta<0$ the geometric bound applies throughout.

Finally, if $\delta\ge0$, the deviation of $k-d$ from
$n/2$ is at least $\delta$ for $d\ge0$, and the same holds
for $k+1-d$ up to an additive one. The U terms thus satisfy
(1) by their summable d bound. For $\delta<0$ the factor
$M^{-1/2}$ supplies the exponential. This proves (1)
on choosing $J>2A$. Only $O(n)$ classes can be nonempty,
so all polynomial errors remain negligible after summation.

## 3. The orders in the transition

For later use let $0\le b\ll\sqrt n$, with the implicit
constant fixed. For $m\ge1$, (4) summed over j is $O(n^{-1})$
by exactly the preceding proof. The U terms for $m\ge1$ are
also $O(n^{-1})$. Hence the order $m=0$ terms alone,
together with (3), give the shell to error $O(n^{-1})$.
The first line of (4) then uses the function f itself
and the second uses a single binomial difference. Although
each of these latter differences is only $O(1/n)$, there
can be order $\sqrt n$ of them. Omitting that line can
change the leading term.
