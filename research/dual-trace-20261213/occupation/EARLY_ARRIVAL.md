# Early arrivals at an individual integer and the period of its cycle

**Proposed written theorem.** Use the densities and stopped
expansion in [LATE_ARRIVAL §1](LATE_ARRIVAL.md). In particular
$J_{n,g}(D)$ evaluates the density of $V+2^{-n}3^g U$ at $(D,D)$,
where $V,U$ are independent stationary fair endpoints on
$\mathbb R\times\mathbb Z_3$. Let
$$
    T(2x)=x,\qquad T(2x+1)=3x+2,\qquad
    \gamma=\log_2 3,\qquad \omega=2-\gamma .
$$
Use S for the next-odd map on positive odd integers. Let d be
the ordinary natural density, among all positive integers, of
the starts visiting 1. For all fixed $\gamma<a<b<2$ we have
$$
  \boxed{\displaystyle
       \lim_{g\to\infty}\frac1g\sum_{ag\le n<bg}J_{n,g}(1)
                             =\frac{b-a}{2}\,d .}                  \tag{1}
$$

More generally fix an odd positive integer D. If D is on a
cycle, let p be its least period for S, t the corresponding
number of T steps, $\lambda=t/p$, and $d_D$ the ordinary density
of starts visiting D. Then $\gamma<\lambda\le2$ and
$$
   \boxed{\displaystyle
       \lim_{g\to\infty}\frac1g\sum_{ag\le n<bg}J_{n,g}(D)
              =\frac{(b-a)\omega}{2(t-\gamma p)}\,d_D
              \qquad(\gamma<a<b<\lambda).}                         \tag{2}
$$
For an odd D off all cycles the left hand limit is zero for
every fixed $\gamma<a<b<\infty$. In (2) summing over all p
targets on a single cycle thus gives the factor
$\omega/(\lambda-\gamma)$ times its basin density times
$(b-a)/2$. This factor equals one for the standard cycle and
would exceed one for every other positive cycle.

The inputs are the Cesàro tightness of the nonnegative-index
terms in LATE_ARRIVAL §2, [LAUNCH_PROFILE](LAUNCH_PROFILE.md)
with its Fourier inputs, and the local trit estimate in
[INVERSE_EXCESS (2)](../labels/INVERSE_EXCESS.md). We also use
the growing additive gap estimate as in [TWO_PROFILE §1](TWO_PROFILE.md).
We give the short single-clock argument to make the residue
class issue for cycles explicit. For related ordinary density
and clock results see [COCYCLE, Inputs and §3](../transfer/COCYCLE.md)
and the proof of
[BOUNDARY §§1–2](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/BOUNDARY.md).

## 1. Counting the first visit

Let $q(x)$ count odd departures before the first visit to D,
including $q(D)=0$, with value $\infty$ on a miss. For any
fixed integer $p\ge1$ the starts with finite q in each residue
class modulo p have ordinary density $d_D/p$. Moreover, among
$1\le x<2^u$, the number of finite hits with
$|q(x)-u/\omega|>\epsilon u$ is $o(2^u)$ for every fixed
$\epsilon>0$.

To see this use the subprobability measure on nonnegative
integer clocks
$$
       M(u)=2^{-u}\sum_{\substack{1\le x<2^u\\q(x)<\infty}}
                                     \delta_{q(x)},\qquad u\ge0 .
$$
Write E for the shift $E\delta_j=\delta_{j+1}$. In sum norm
for large real u one has
$$
 M(u)=\tfrac12 M(u-1)+\tfrac12 E M(u+\gamma-1)
                                            +O_A(u^{-A})           \tag{3}
$$
for every fixed A. Indeed the even part is exact. The odd
part, apart from the single initial hit, uses $y=(3x+1)/2$
in a class $2\bmod3$ with $y<3\cdot 2^{u-1}+O(1)$.
Replace this class by a factor $1/3$. To check the error
against any bounded test of q, discard $y<2^{u/2}$ and
divide the rest into intervals of length $2^l$ for
$l=\lfloor u/4\rfloor$, discarding any incomplete end pieces.
No visit occurs by step l for large u. Thus the clock test
including the miss convention is a bounded function of
$(Q_l(y),T^l y)$, where $Q_l$ counts odd departures through
these l steps. INVERSE_EXCESS (2) gives (3) by duality.

For a root of unity z put $H_z(u)=\sum_j z^j M(u)(j)$.
All its translates along sequences tending to infinity have
locally uniformly convergent subsequences on the real line.
Indeed the oscillation between u and $u+h$, $|h|\le1$, is
$O(|h|+2^{-u})$ by counting the affected integers. A bounded
continuous limit h satisfies
$$
          h(v)=\tfrac12 h(v-1)+\tfrac12 z h(v+\gamma-1).
$$
Iteration m times gives a binomial sum of $z^j h(v-m+\gamma j)$.
The sum norm of the difference between the binomial law and
its unit translate is $O(m^{-1/2})$ by unimodality. Hence
$h(v)=z h(v+\gamma)$, and substitution gives $h(v)=h(v-1)$.
The periods one and $\gamma\operatorname{ord}(z)$ force a
constant by irrationality. Thus $H_z(u)\to0$ if $z\ne1$,
and $H_1$ has vanishing oscillation on any fixed-length
interval at infinity.

For completeness, iterate (3) along the real walk with
increments $-1,\gamma-1$ equally likely, until it first crosses
below a high level U, starting at $u\ge U$. The drift is
$-\omega/2$. Each unit interval has bounded expected total
visits uniformly in its position and in u. After the first
visit, a return after m steps requires a displacement of at
most one in absolute value, of exponentially small probability
for large m by the binomial tail. The sum of the errors with
$A=2$ is therefore $O(1/U)$. The iteration is justified by
first truncating the stopping time, since the masses are
bounded and crossing is almost sure. The stopping position
lies in $[U-1,U)$, so vanishing oscillation there proves
convergence of $H_1$ to some $d_D$. Root-of-unity inversion
proves the residue statement.

At fixed U the crossing time divided by u tends in probability
to $2/\omega$ by the law of large numbers, and the number of
upward steps divided by u tends to $1/\omega$. These steps
are exactly the shifts E in the iteration. The finite clocks
on $[U-1,U)$ use a finite set of starts and hence are bounded
in terms of U and D. The sum-norm error $O(1/U)$, followed by
$U\to\infty$, proves the clock concentration. All these
ordinary results hold on fixed proportional intervals by
subtraction. On odd starts only, the residue densities measured
against all starts are $d_D/(2p)$, since $q(2y)=q(y)$ and D
is odd.

## 2. The clock law under the launch weights

Write $B_r(x)$ as in LAUNCH_PROFILE and put
$$
                    \beta_r(x)=2^{-r}B_r(x).
$$
Their masses are bounded since $\sum_x\beta_r(x)$ is the
average over length-r words w of $\sum_D h_{q(w)}(D)$ from
PHYSICAL_PAIR. They are tight in the variable $x/2^r$, both
near zero and at infinity, with ordinary real limiting density
f of the stationary endpoint. Indeed for any bounded continuous
test their integral is the average of
$$
        \sum_{d\ge1} h_{q(w)}(d)
                     F_0((C_w+d)/2^r)
$$
over the words. On $q(w)\le .60r$, the part $d>\epsilon 2^r$
is negligible by PHYSICAL_PAIR §2. The complementary counts
are exponentially unlikely and all masses are bounded. The
total mass in this expression tends to one on counts tending
to infinity. Use $C_w/2^r\to R$ in law, R having density f.
This proves the weak limit, for instance first on bounded
Lipschitz tests. Since R is positive and finite almost surely,
we have the asserted tightness.

We claim that for any integer $a_0$ and fixed $p\ge1$,
$$
 \begin{split}
 \sum_{\substack{x\ {\rm odd},\,q(x)<\infty\\q(x)\equiv a_0\bmod p}}
        \beta_r(x)&\longrightarrow \frac{d_D}{2p},\\
 \sum_{\substack{x\ {\rm odd},\,q(x)<\infty\\
                    |q(x)-r/\omega|>\epsilon r}}\beta_r(x)
                         &\longrightarrow0\qquad(\epsilon>0).
 \end{split}                                                       \tag{4}
$$
It suffices to work on $c2^r\le x<C2^r$ for any fixed
$0<c<C$. By LAUNCH_PROFILE (2) and Cauchy–Schwarz we may
replace $B_r(x)$ by $G_r(x/2^r,x\bmod 3^m)$ with
$m=\lfloor r^{1/20}\rfloor$, at cost $O_C(r^{-\sigma})$
in the normalized sum.

We remove the trit variable while retaining **any** bounded
test of q. Choose x uniformly on the odd points of the interval
and j independently uniformly on $0,\ldots,3^m-1$. Replacing
x by $x+2j$ changes its law in total variation by $O_{c,C}(3^m2^{-r})$.
The two q values agree except with probability
$O_{c,C}(\sqrt{(1+m)/r})$. Indeed use counted merger at
$\lfloor r/3\rfloor$ steps as in TWO_PROFILE §1, with
initial difference $2j$. The comparison uses only these low
bits, which have odd Haar law up to exponentially small error.
Neither arm could reach D this early. By LAUNCH_PROFILE (5)
the profile is bounded by $O(1+m)$, so the cost is $o(1)$.
Restoring the real argument to $x/2^r$ costs exponentially
little by the derivative bound there. The surviving test now
uses $G_r(x/2^r,x+2j\bmod3^m)$ averaged in j, hence exactly
the trit average $\overline G_r(x/2^r)$.

This last function converges to f in real $L^1$ by
LAUNCH_PROFILE (3), (5), and has Lipschitz constant
$O((1+m)2^{r/20})$. To pass to the grid, approximate f in
$L^1$ on $[c,C]$ by a fixed Lipschitz function. The sampled
absolute difference from $\overline G_r$ is bounded by its
integral plus $o(1)$ by mesh $2^{-r}$. Apply the conclusions
of §1 with the fixed continuous weight by approximating it
on proportional intervals. Letting the approximation error
go to zero and using tightness gives (4).

## 3. The negative indices of the stopped expansion

For odd x let $L_g(x)$ be the number of T steps needed to
reach $S^g x$. LATE_ARRIVAL gives
$$
      J_{n,g}(D)=
            \sum_{\substack{x\ {\rm odd}\\S^g x=D}}
                       W_{n-L_g(x)}(x),\qquad
                  W_{-r}(x)=\beta_r(x)\quad(r\ge1).                \tag{5}
$$
Consequently the negative-index contribution to the left
hand average in (2) is exactly
$$
       \frac1g\sum_{r\ge1}\sum_{\substack{x\ {\rm odd}\\S^g x=D}}
            \beta_r(x)\mathbf1_{ag\le L_g(x)-r<bg}.                \tag{6}
$$

We may restrict to $r\le C_0 g$ for a sufficiently large fixed
$C_0$ depending on b, at negligible cost. Indeed $T^L x=D$
implies $x\le 2^L D\le 2^{r+bg}D$ on the test, and
$\beta_r(x)\ll(1+r)2^{-r}$ by PHYSICAL_PAIR (8).
The part $x\le2^{r/2}$ therefore costs $O((1+r)2^{-r/2})$.
For larger x the first $\lfloor r/2\rfloor$ parities must
contain at most g ones since $L_g(x)>r$. When $r>C_0g$ with
$C_0\ge20$, this occurs on a proportion $O(e^{-c_0 r})$
of each complete binary period by the binomial bound and
parity bijection, for an absolute $c_0>0$. Cover the full
interval up to $2^{r+bg}D$ by periods, allowing an extra one.
The cost is $O_D((1+r)2^{bg}e^{-c_0r})$. Taking $C_0$ large
proves the truncation.

On a first visit at raw time l the exact logarithmic identity
gives
$$
                 l=\log_2(x/D)+\gamma q(x)+O(1).                   \tag{7}
$$
The error is a sum of $\log_2(1+1/(3y))$ over the earlier odd
departures y. These departure states are distinct, and the
[simple-path reciprocal bound](../transfer/ONE_OCTAVE.md#2-a-primitive-with-an-angular-test)
bounds the sum uniformly. If D is off all cycles then $S^g x=D$
requires $q(x)=g$, so $L_g(x)-r=\gamma g+\log_2(x/(2^rD))+O(1)$.
For $r/g\to v>0$ the sum at this r in (6) tends to zero by
tightness from §2 since $a>\gamma$. Uniform boundedness of
the masses and the truncation prove that (6) tends to zero.

Now suppose D lies on a cycle of periods p and t. Applying
the exact logarithmic identity around the cycle gives
$$
            t-\gamma p=\sum_{\text{odd }y\text{ in the cycle}}
                                       \log_2(1+1/(3y)).
$$
This is positive and at most $\omega p$, with equality only
for the standard cycle. Here $S^g x=D$ is equivalent to
$q(x)\le g$ and $q(x)\equiv g\bmod p$. In that case (7) gives
$$
      L_g(x)-r
       =\lambda g+\log_2(x/(2^rD))-(\lambda-\gamma)q(x)+O(1).
                                                                    \tag{8}
$$
When $r/g\to v>0$, (4) and tightness show that the ratio of
(8) to g differs from
$\lambda-(\lambda-\gamma)v/\omega$ by a quantity tending
to zero in $\beta_r$-measure on the tested hits. The constraint
$q(x)\le g$ has vanishing effect if $v<\omega$, and leaves
negligible mass if $v>\omega$. The congruence in (4) may vary
with g since p is fixed. Thus except at finitely many values
of v, the inner sum in (6) tends to
$$
          \frac{d_D}{2p}\,
          \mathbf1_{\{\omega(\lambda-b)/(\lambda-\gamma)<v<
                              \omega(\lambda-a)/(\lambda-\gamma)\}}.
$$
This interval lies in $(0,\omega)$ for the stated a,b. Integrate
the step functions of v corresponding to (6), using the bounded
masses and the preceding truncation. The result is exactly
the right side of (2).

## 4. The nonnegative indices

The remaining contribution is bounded by
$$
     \frac1g\sum_{0\le j<bg}
         \sum_{\substack{x\ {\rm odd},\, S^g x=D\\ L_g(x)<bg}} W_j(x).
$$
For D off all cycles each fixed x eventually drops out because
it can visit D at most once. For cyclic D and $b<\lambda$,
every fixed x again drops out, by (8) with fixed r, or because
it misses D. The Cesàro tightness of $W_j$ on positive odd x
from LATE_ARRIVAL §2 therefore makes this contribution tend to
zero. This proves (2) and the off-cycle assertion. Taking D
equal to 1, with $p=1,t=2$, proves (1).

The exact implication of the factor in (1) is that attaining
the full value $(b-a)/2$ is equivalent to universal convergence,
using the positive-density result for a trit-unit target as
explained in COCYCLE. No independent proof that the full value
is attained is supplied by the calculation.
