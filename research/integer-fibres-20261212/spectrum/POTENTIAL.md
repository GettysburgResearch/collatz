# The exact coefficient for neighboring labels

**Proposed written theorem with finite Lean checks.** We use
[Affine pairs](AFFINE.md) with its written inputs. Let f be a
bounded complex function on the positive integers invariant under
the shortcut map $T(2x)=x,\ T(2x+1)=3x+2$ outside a fixed finite
set. Assume ordinary means p and q of f and $|f|^2$. Put
$V_f=q-|p|^2$ and $\mu=1-\tfrac12\log_2 3$.

We give a constant $h(k,c)$ independent of f, with $h(0,1)\ge1$.
For **any fixed** integers $k\ge0,c$,
$$
 \boxed{\quad
  \lim_{n\to\infty}\sqrt n\,
    \mathbb E_{2^n\le x<2^{n+1}} |f(x)-f(3^k x+c)|^2
      =4\sqrt{\mu/\pi}\,V_f\,h(k,c) .\quad}                        \tag{1}
$$
Here n is integral and the expectation is uniform on the integers.
Moreover, with
$$
              L=1+k+\sqrt{\log_2(2+|c|/3^k)}
$$
one can let $k,c$ vary arbitrarily with $L=o(\sqrt n)$, with
error $o(L)$ in (1) after scaling by $\sqrt n$.
The constant is finite, bounded by $O(L)$ and strictly positive
unless $(k,c)=(0,0)$.

For an indicator, the left side counts the scaled fraction of
disagreements. For example take the indicator of the basin of one.
Its mean exists and a nonempty other component has positive
density by the ordinary mean in
[PR 215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md)
and the logarithmic lower bound in
[PR 237, TAO](https://github.com/GettysburgResearch/collatz/blob/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/harmonic/TAO.md).
Thus failure of convergence would require definite asymptotic
coefficients at **every** fixed nontrivial pair. The adjacent
coefficient divided by the tripling coefficient must be exactly
$h(0,1)/h(1,0)$. The same ratios apply to nonconstant finite-defect
labels of positive variance. Thus the theorem by itself cannot
rule out failure.

## 1. A reflected grade process

Drive two arms $x,3^k x+c$ by one Haar binary input x. This just
means averaging uniformly over residues modulo $2^t$ for any
calculation through t steps. Each arm starts with effective grade
0 or k and adds one on every odd departure. After t steps the
states are affine functions of the unread integer with slopes
3 to the power of the effective grades. A meeting of both grades
and both intercepts is absorbing. Call its first date $\tau$.

The signed grade difference $D_t$ (second minus first) is a
martingale starting at k. Given any prefix, each arm's next bit
is fair because both slopes are odd. Those two bits are either
equal or opposite. The increment is zero in the first case and
a symmetric unit step in the second. Write $K_t=|D_t|$.
In order of increasing grade the two new states have relation
$$
                   y=3^{K_t}z+C_t
$$
for an integer $C_t$. At a tie keep the preceding order.
The bits differ exactly when $C_t$ is odd.
Thus with expectation including the random prefix,
$$
 \begin{aligned}
    \mathbb E K_{t+1}-\mathbb E K_t
                      &=\Pr(K_t=0,\ C_t\text{ odd}),\\
    \mathbb E K_{t+1}^2-\mathbb E K_t^2
                      &=\Pr(C_t\text{ odd}).
 \end{aligned}                                                     \tag{2}
$$
The expectation in the first identity can increase even when the
two original arms had the same grade. Define
$$
           h(k,c)=k+\sum_{t\ge0}\Pr(K_t=0,\ C_t\text{ odd})
                         =\lim_t\mathbb E K_t .
$$
This is at least k. At $k=0$, $c\ne0$, the two bits certainly
differ at the date $v_2(c)$ and agree until then. This proves
the positivity assertion.

[Potential.lean](Potential.lean) verifies the exact update,
including reversing the arms at a crossing, and the two finite
binary-tree moment recursions in (2). The first arm after sorting
remains an odd affine function of the unread bits, so the fair
branch weights used in that tree are exact.

## 2. Bounding the potential and its tail

Use [the mixed-family estimate (1)](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
with center $\beta=c/3^k$ and exponent $1/2$. It gives
$\Pr(\tau>t)\ll L/\sqrt{t+1}$. Consequently
$$
       \mathbb E K_t^2\ll k^2+L\sqrt t,\qquad
       \mathbb E K_t\le
       (\Pr(\tau>t)\,\mathbb E K_t^2)^{1/2}\ll L                   \tag{3}
$$
for $t\ge L^2$, by the second identity in (2). This proves
finiteness and the global bound. Monotonicity supplies the
same first moment bound for smaller t.

Here is quantitative control of replacing the limiting potential
by a long finite prefix. Write $x=r+2^t u$ with $0\le r<2^t$.
At each arm of grade g subtract the common prediction
$3^g(u+(r+\beta)/2^t)$ from its actual state. The residual R
starts at $-\beta$ or zero and updates to $(3^b R+b)/2$ with
its own fair bit b. Thus
$$
     \mathbb E\sqrt{|R_t|}\ll 1+\chi^t\sqrt{|\beta|},
          \qquad \chi=(2^{-1/2}+(3/2)^{1/2})/2<1.
$$
For both residuals this is $O(1)$ at every $t\ge C L^2$ for a
large enough absolute C.

Start at date $m\ge C L^2$. Until the first grade tie at or
after m, the absolute gap stopped at that tie is a martingale,
since it cannot jump over zero. For any finite terminal time,
the possible increase in expectation after m is bounded by
the sum over first ties at times $t\ge m$ with $\tau>t$ of
the expected further contribution. Conditional on such a prefix,
restart (3) at equal grades. The contribution is at most
$$
 O\left(1+\sqrt{\log_2(2+|R_{1,t}|+|R_{2,t}|)}\right)
$$
since the intercept difference at a tie is just the residual
difference. On each date the part where either residual exceeds
$t^{12}$ in absolute value costs $O(t^{-3})$ in expectation,
even before testing for a tie. Indeed the displayed bound is
$O((2+|R_1|+|R_2|)^{1/4})$ and the half moment is bounded.
For the other part, group t in $[u,2u)$ for $u=2^j m$.
The first-tie events are disjoint and require $\tau>u$.
This gives
$$
         0\le h(k,c)-\mathbb E K_m
                     \ll L\sqrt{\log_2(2m)/m}.                    \tag{4}
$$
This also shows how to approximate any one fixed potential by
a finite computation, subject to the implied constant.

## 3. Applying the large-scale law on rare prefixes

Take $m=\lfloor\epsilon n\rfloor$, with $0<\epsilon<1/4$
fixed for now. All states through m are above the exceptional
cutoff for large n, since $|c|/3^k=2^{o(n)}$. Their low prefix
has precisely the preceding Haar law. Omit the absorbed event
on which the two labels agree. By (3), the remaining probability
is $O_\epsilon(L/\sqrt n)$. We also omit

* either residual larger in absolute value than $m^{12}$, at
  cost $O(m^{-6})$ in probability,
* $K_m>\sqrt n$, at cost
  $O(k^2/n+L\sqrt{\epsilon/n})$ by (3).

For any retained prefix the unread u is uniform on
$[2^{n-m},2^{n-m+1})$. In order of increasing grade the states
are
$$
       Z=3^g u+b,\qquad 3^{K_m}Z+e,\qquad
       |e|\le (1+3^{K_m})m^{12}.
$$
Here g is the smaller grade, $0\le g\le m+k$. The center formula
above gives $|b|/3^g\le 2+m^{12}$ eventually.
Reducing b to its natural residue range by translating u costs
only exponentially small total variation. Apply
[AFFINE (1)](AFFINE.md) to this conditional law, so the
conditional squared difference is
$$
       2V_f\,\operatorname{erf}
         \left(K_m\sqrt{\mu/(n-m+\gamma g)}\right)+o(1).          \tag{5}
$$
This error is uniform over retained prefixes by the sequence
form of the result. Crucially it is multiplied by the surviving
probability. Thus for each fixed $\epsilon$ its contribution
after multiplication by $\sqrt n$ is $o(L)$.

Since $n-m+\gamma g=n(1+O(\epsilon)+o(1))$ and
$\operatorname{erf}(v)=2v/\sqrt\pi+O(v^2)$ for nonnegative v,
the scaled mean in (5) can be replaced by
$4V_f\sqrt{\mu/\pi}\,\mathbb E K_m$. The cost of the denominator
change is $O(\epsilon L)+o(L)$ by (3). The quadratic remainder
and the omitted part of the first moment with $K_m>\sqrt n$
both cost
$$
                  O\big(\mathbb E K_m^2/\sqrt n\big)
                            =O(L\sqrt\epsilon)+o(L).
$$
The rare residual event costs $o(L)$ also for this first
moment by Cauchy. Restoring the omitted events in the original
test has the same total error bound by boundedness of f.
Use (4), take the upper limit after dividing errors by L and let
$\epsilon\downarrow0$. This proves (1) and its moving version.

The [finite check](check_potential.py) compares two enumerations
of the moment process. The probability limit, counting estimates
from the cited sources and the transfer in AFFINE are written
mathematics, not conclusions of the Lean calculation.
