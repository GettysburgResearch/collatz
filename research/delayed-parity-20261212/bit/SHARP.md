# An unsmoothed law at the central odd count

**Proposed written theorem.** This extends [the terminal law](../local/TERMINALS.md)
to hard cutoffs on the input, even across a possible atom of an
escaping height profile. The escaping part uses the entire measure of
[CORRECTION](CORRECTION.md). We use the same external input as those
two notes, Tao's Proposition 7.3 through [TAO](../harmonic/TAO.md).
No Diophantine approximation theorem is needed here.

## 1. The law

Use the shortcut map T on positive integers, $q_j(x)$ odd departures
through j steps, $r_j(x)=2q_j(x)-j$, $a=\tfrac12\log3$ and
$\nu=\log2-a$. Put $R=2^n3^{-k}$ and $z=(2k-n)/\sqrt n$.
Assume $|z|\le D$ with D fixed. Let J be **any** half-open interval
in $[-B\sqrt n,B\sqrt n]$, open on the left, with B fixed.
Take any integers $u\to\infty$ with $u=o(\sqrt n)$ and any
$|F|\le1$ on the positive integers. All estimates below are
uniform in k, J and F. Define
$$
 L_n(F,J)=\sum_{\substack{q_n(x)=k\\ \log(x/R)\in J}}
            \frac{F(T^n x)}{x},\qquad
 W_{n,j}(x)=\frac2{\sqrt n}\phi\left(z-\frac{r_j(x)}{\sqrt n}\right)
$$
where $\phi$ is the standard normal density.

Each component C has least member $m_C$ and logarithmic density
$d_C$. At the j-th point $y_j=T^j m_C$, set
$$
 M_{C,j}(J)=
 \begin{cases}
 \sigma_C\{v:\log(v H(y_j))\in J\},
       &C\text{ escaping},\\
 \nu d_C\mathbf1_{\{a r_j(m_C)-\nu j\in J\}},
       &C\text{ eventually periodic}.
 \end{cases}
$$
Here $H(y)=y/V(y)$ is the corrected height on an escape. The
second line includes the standard component. Then
$$
 \boxed{\displaystyle
 L_n(F,J)=\frac{2\phi(z)}{\sqrt n}\sum_{\log x\in J}
           \frac{F(T^u x)}x
   +\sum_C\sum_{j\ge0} W_{n,j}(m_C) F(y_j) M_{C,j}(J)+o(1).}       \tag{1}
$$
The second term is a nonnegative measure in the output before
testing by F. The two measures on the right have bounded mass.
For $F=1$, the first term is $2\phi(z)|J\cap[0,\infty)|/\sqrt n+o(1)$.
For $F(y)=2(y\bmod2)-1$ it is $o(1)$, since the parity at u is
balanced with period $2^{u+1}$. Discard $x<2^{u+1}$ at cost
$O((u+1)/\sqrt n)$ and use partial summation on the rest.

## 2. Keep the edge in the signed expansion

Start with [PROFILE (6)](../harmonic/PROFILE.md) at
$g(t)=\mathbf1_{\{\log t\in J\}}$ and $f_j(x)=F(T^j x)$.
For $h_j(x)=\log x+a r_j(x)-\nu j$ define
$$
 D_j(x,J)=\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}
        \mathbf1_{\{h_j(x)+\log(1-1/(2x))\in J\}}
       -\frac1{2x}\mathbf1_{\{h_j(x)\in J\}}.
$$
With $p(x)=\lfloor(\log_2 x)/4\rfloor$ the signed expansion is
$$
 \begin{split}
 L_n(F,J)={}&\frac{2\phi(z)}{\sqrt n}\sum_{\log x\in J}
                    \frac{F(T^u x)}x\\
   &+\sum_{x<2^I}\sum_{j\ge p(x)}
         W_{n,j}(x) F(T^j x)D_j(x,J)\\
   &+O_{A,B,D}\big((1+u)/\sqrt n+u^{-A}+I^{-A}\big)              \tag{2}
 \end{split}
$$
for $I\ge1$ integral and any $A>0$.

We detail the differences from [TERMINALS §§2–4](../local/TERMINALS.md).
Use its binomial multiplier $P_j=\pi_{n-1-j}(k-1-q_j(x))$ and
support estimates (4), with B enlarged by a constant to include
the shifted argument. On the octave $[2^i,2^{i+1})$ the two
thresholds for each endpoint of J differ by half an integer
in x at fixed grade. As q varies their unshifted values have
ratio three. Consequently at most a bounded number of x on
the octave are affected by the edge for each j. Their total cost
for each j is $O(2^{-i})$ times the supremum of the relevant kernel.
The main cutoff vector indexed by grade also has bounded variation
in the supremum norm as x moves over an octave, since each endpoint
can split at most one grade there. Thus for $j\ge p(x)$ the
replacement of P by W and truncation to $i<I$ follow from (4)
and (5) there, including for the edge by the absolute estimate.
This keeps the exact $D_j$ in (2).

For $j<p(x)$ the support has $i\ll_B\sqrt n$ and the edge now
costs $O(n^{-1/2}\sum_i(1+i)2^{-i})$. For the remaining terms,
as in TERMINALS §4, discard $j\ge u$ and the octaves $i<4u+4$
using the second line of (5) there. Replace P by $2\phi(z)/\sqrt n$
at cost $O(n^{-1/2})$ after summation. To replace the cutoff at
$h_j(x)$ by that at $\log x$, only $O(1+j)$ octaves near the
two boundaries can matter, since $|r_j|\le j$. On those octaves
use the bounded variation just proved and sum the bound
$$
   O_A\left(n^{-1/2}\big((1+j)^{-A}+2^{j-i}\big)\right),
                       \qquad i\ge4u+4,\quad j<u .
$$
The result is $O(n^{-1/2})$ taking $A>3$. In the final telescoping
of TERMINALS §4 the log shifts have size $O(1)$, so moving either
cutoff costs only bounded harmonic mass before the common
multiplier. This proves (2).

## 3. Align the paths before removing the truncation

First fix I. For every retained x the missing finitely many initial
dates can be restored with $o(1)$ error. The orbit of x agrees
with that of $m_C$ after a fixed time shift and finitely many
initial steps. After alignment, $F(T^j x)$ is evaluated at exactly
the same integer as $F(y_{j'})$ and the two r values differ by a
constant. The replacement of W costs $o(1)$ on any first
$D'\sqrt n$ dates by the bounded derivative of $\phi$.
The remaining cost vanishes as $D'$ grows by the support bound
in TERMINALS (4), or by the linear lower bound on r for
nonstandard components. These statements concern fixed x before
I is increased.

In a periodic component the two log arguments differ from
$a r_{j'}(m_C)-\nu j'$ by bounded constants depending on x.
This last expression on the periodic tail is a strictly decreasing
arithmetic progression on each fixed phase of the period. Indeed
the product of the homogeneous multipliers on a cycle is strictly
below one by the positive additive correction. Only $O_x(1)$
terms can therefore cross the two boundaries. The net coefficient
of the resulting common test in this component is
$\sum_{x<2^I,\ x\in C} b(x)$, with b as in PROFILE.

For an escaping component we have the **exact equality**
$$
        \exp h_j(x)=V(x)H(T^j x)=V(x)H(y_{j'}).
$$
Thus at each aligned date the sum of the signed coefficients is
$F_{C,2^I-1}$ from CORRECTION applied to the interval of v
satisfying $\log(vH(y_{j'}))\in J$. No continuity of the
indicator, or of the limiting scaled path at a level, is required.
Now remove I. The sum of W at each nonstandard minimum is bounded
uniformly by the estimate $r_j(m_C)\ge(2\rho-1)j$ from
TERMINALS §5, where $\rho=\log2/\log(10/3)$. At the standard
minimum the cutoff restricts the sum to $O_B(\sqrt n)$ terms.
Use [CORRECTION (1)](CORRECTION.md) for escape and the sum-norm
grouping of [PROFILE §3](../harmonic/PROFILE.md) for periodic
components. This proves (1), including the asserted bounded masses.
