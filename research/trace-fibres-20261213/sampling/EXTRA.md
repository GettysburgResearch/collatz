# One extra trit on a critical numerator interval

**PROPOSED written theorem, source-qualified.** At the transition
from the stationary landing law to the ordinary law, a single
extra trit has a signed effect of order the inverse square root of
the depth. We compute the coefficient. A compact landing test
attains the full magnitude. A test for arrival at 1 attains it
if and only if all positive integers reach 1. The time allowance
after landing can tend to infinity arbitrarily slowly.

We use [JOINT (5)](JOINT.md) and its inputs, including the
rounded-path hypothesis in [SIGNED](../angle/SIGNED.md).
For ordinary invariant labels we use [LOCAL](LOCAL.md).
Compare [KERNELS §2](../kernel/KERNELS.md) for the transition
without the extra trit. In contrast to the ordinary one-trit
bound [PR 237, TAO (1)][T], the modulus three here divides
a displayed denominator.

## 1. Finite tests

Write $T(x)=(3^e x+e)/2$ where e is the parity of a positive
rational of odd denominator. Write $o(x)$ for removal of the
whole power of two and $S(x)=o(3x+1)$ on odd numerators.
An odd step from an input of reduced denominator $3^j$, $j>0$,
lowers the exponent exactly by one. Set
$$
 Y_d(a)=S^{(d-v_3(a))_+}(o(a/3^d)),\qquad a\in\mathbb N_{>0}.
$$
This is the first **odd integer** after clearing the denominator,
including the initial odd integer when applicable.

Use binary logarithms, $\gamma=\log_2 3$, $\lambda=2-\gamma$,
$R=\sqrt{2d}$, and $N=2d+tR$ for fixed real t. Write
$\Phi,\phi$ for the standard normal distribution function and
density. Take a uniform among the positive integers at most
$2^{N+u}$, with u uniform on $[0,1]$ and drawn first. Let
$h=h_d\to\infty$ with $h=o(R)$, and let $\beta$ be the stationary
probability of reaching 1 for the odd law $\pi(y)=2f(y)$ in
[TRIADIC](TRIADIC.md). Then
$$
 \boxed{\displaystyle
 R\,\mathbb E\big[(3\mathbf1_{3\mid a}-1)
           \mathbf1_{S^h Y_d(a)=1}\big]
                  \longrightarrow -\lambda\phi(t)\,\beta .}       \tag{1}
$$
For example $h=\lceil\log_2(2+d)\rceil$ works.
Every positive odd y has $\pi(y)>0$. Thus equality of the
limit with $-\lambda\phi(t)$ at just one t is equivalent to
positive Collatz. If y fails, the gap above this value is at
least $2\lambda\phi(t)f(y)$. The test uses finite integer
iterations and a real average of a step function.

There is a version at **one fixed input length**, with no
averaging of u. Now use a uniform through $2^N$. For every
fixed integer $k\ge1$ we have
$$
 \boxed{\displaystyle
 R^k\,\mathbb E\sum_{i=0}^k(-1)^{k-i}\binom ki
              \mathbf1_{S^h Y_d(3^i a)=1}
               \longrightarrow -2^k\Phi^{(k)}(t)\,\beta .}        \tag{2}
$$
The right side at $k=1,t=0$ is $-\sqrt{2/\pi}\,\beta$.
Only the first two sampled inputs a and $3a$ are then needed.
In both tests one can substitute the finite mark
$\mathbf1_{Y_d(a)\le B_d}$, using the same substitution at
$3^i a$, for any $B_d\to\infty$ with $\log B_d=o(R)$.
This gives (1) and (2) with $\beta$ replaced by **one**
unconditionally under the stated inputs. In particular
subtracting the two finite tests measures precisely the
stationary failure mass with the given normalizations.
We do not prove the two coefficients equal.

## 2. Uniform signed laws

Set $\pi_*=(3\pi-S_*\pi)/2$, where $S_*$ means pushforward.
This is the unit landing law in [TRIADIC §2](TRIADIC.md).
For a mark G on the positive odd integers write
$$
        M(j,x)=2^{-x}\sum_{1\le a\le 2^x}G(Y_j(a)),\qquad
     \Delta M(j,x)=M(j-1,x)-M(j,x).
$$
Allow $|G|\le1$ and dependence on the main index d, but keep G
fixed while changing $j,x$ in a difference. In (2) the sum
before multiplication by $R^k$ is exactly $\Delta^k M(d,N)$
up to exponentially small normalization, since
$Y_d(3^i a)=Y_{d-i}(a)$ for $0\le i\le d$. The corresponding
sum for (1) is
$$
               M(d-1,N+u-\gamma)-M(d,N+u).                       \tag{3}
$$

Here are two general classes and their constants $b,p$.

* Take any mark G vanishing unless $S^h y\le B$, where $h\ge0$,
  $B\ge1$, $h+\log B=o(R)$. Use $b=\pi_*(G)$ and $p=0$.
  Both (1) and (2) hold with $-\beta$ replaced by $p-b$,
  with an error $o(1)$ **uniform over all these marks** for
  the specified sequences h and B. In particular this gives
  convergence in sum norm for the signed landing laws restricted
  to $S^h y\le B$.
* Take a fixed invariant mark G with $G(Sy)=G(y)$ and ordinary
  natural mean p after extension by o. Use $b=\pi_*(G)=\pi(G)$.
  The same formulas hold with $p-b$. This class includes the
  indicator of any union of ordinary components by LOCAL.

For the first test of §1 use $G(y)=\mathbf1_{S^h y=1}$.
By monotone convergence $b\to\pi_*(\text{success})=\beta$.
For the compact test use $h=0$ in the first class.

## 3. A uniform transition estimate

Whenever $j/d\to c>0$ and $z=(x-2j)/\sqrt{2j}$ stays bounded,
$$
             M(j,x)=b+(p-b)\Phi(z)+o(1).                          \tag{4}
$$
We give details for the dependence on the mark and the use of
the **reduced** denominator.

First, for $j\ge1$ an exact parity split up to endpoints gives
$$
       M(j,x)=\tfrac12 M(j,x-1)+\tfrac12 M(j-1,x-1)
                    +O(3^j 2^{-x}+3^{-j}).                       \tag{5}
$$
Indeed the even numerators halve. Odd numerators
$a$ go to $m=(a+3^{j-1})/2$ at denominator $3^{j-1}$.
The odd marks agree except possibly for $3^j\mid a$, when
the integer boundary was already reached. This exception is
unnecessary for invariant marks. Replacing the resulting m
interval by $1\le m\le 2^{x-1}$ costs $O(3^j)$ terms.

We also need the compact grid comparison. For $Y$ in
$[1/2,j^C]$, any fixed C, and every A,
$$
        M(j,\gamma j+\log Y)=b+O_{A,C}(j^{-A}).                  \tag{6}
$$
First use positive odd numerators without a unit test and
take j **nominal** steps. By [JOINT §2](JOINT.md) the resulting
law on odd integers is $\pi$ up to $O_{A,C}(j^{-A})$ in sum
norm. Specifically use the starting density
$Y^{-1}\mathbf1_{(0,Y]}$, with the odd grid normalization
$2/3^j$. This holds equally for $j^{-C'}\le Y\le j^{C'}$.
For clarity, the varying interval follows by applying
[SIGNED (1)](../angle/SIGNED.md) to the difference from one
fixed interval before [JOINT (5)](JOINT.md). Removing the
third of the odd numerators divisible by three subtracts
$S_*\pi/3$ up to the same error, by using the lower grid
and one further ordinary step. Renormalizing gives $\pi_*$.
Now split the original numerator as $2^l3^v m$ with m coprime
to six. Restrict to $l,v\le C_A\log j$ by geometric tails,
taking $C_A$ sufficiently large. Use the unit comparison at
depth $j-v$ and width $Y/2^l$, with rounding errors
exponentially small. All retained classes give $\pi_*$,
proving (6) uniformly in the bounded mark.

Iterate (5) with independent fair bits. Let $Q_s$ count ones
through s bits, $L_j$ be the date of the j-th one, and
$W_s=x-s-\gamma(j-Q_s)$ the current log physical width.
Stop on hitting $W_s\le 10\log j$ or on $s=L_j$.
Before the stop the first error term in (5) sums to
$O(j^{-9})$ in expectation since $\mathbb E L_j=2j$.
The second error requires care at **small residual depths**.
One may instead couple to the nominal clock, or proceed as
follows.

For fixed large m stop the iteration of (5) already at
$L_{j-m}$. Up to this change the second error sums to
$O(3^{-m})$ by the geometric mean time two at each depth.
Equivalently, run the *formal* fair walk to that date even
when the width boundary was hit first. Its terminal width is
$$
                W_{L_{j-m}}=x-L_{j-m}-\gamma m .
$$
Divided by $\sqrt{2j}$ this has the asymptotic distribution
of z minus a standard normal by the geometric central limit
theorem. For any fixed $\delta>0$, a value below $-\delta$
after scaling forces an earlier width stop. Except for
probability $o(1)$, any such stop occurs with residual depth
at least $c_\delta\sqrt j$. Indeed, from a residual depth
smaller than this, losing $\delta\sqrt{2j}$ more width would
require at least that many additional bits, whereas the
geometric sum for $\lceil c_\delta\sqrt j\rceil$ ones has
exponentially small probability of that duration for small
enough $c_\delta$. This argument conditions only on the stop.
The overshoot at the width boundary is at most one, so (6)
there gives b.

A terminal scaled width above $\delta$ forces no earlier
width stop except for probability $o(1)$. The increments
$\gamma e-1$ of W have negative mean, so the probability
of a rise by $\delta\sqrt{2j}-10\log j$ after a stop is
exponentially small in $\sqrt j$, by the exponential
supermartingale with a small positive parameter.
At the terminal residual depth m and this large width the
mark average tends to p. For a fixed invariant G this follows
by (5), **without** the $3^{-j}$ error, first at depth zero
by the natural mean, then successively at each fixed depth.
To see the induction one may iterate the equal-depth halving
term any fixed number of times and then let that number grow.

For the first class in §2 the large-width average tends to
zero uniformly. If the log physical width is W, discard inputs
below $2^{3W/4}$ and expose $\lfloor W/2\rfloor$ shortcut bits.
They are exponentially close in sum norm to fair bits since
the numerator interval contains complete binary periods and
the denominator is odd. With probability $1-o(1)$ they
contain more than $m+h$ ones, uniformly for
$W\ge\delta\sqrt{2j}$. The state tested after at most
$m+h$ odd steps, including removal of the initial even
factors, has therefore been attained by that date.
It is at least $2^{W/4}>B$, since one step at most halves.
This proves the claimed vanishing. The remaining band of
scaled widths has probability $O(\delta)+o(1)$. Let j grow,
then $\delta\downarrow0$ and $m\to\infty$. This proves (4)
with the asserted uniformity.

## 4. Differentiating by a whole block

For the k-th difference in depth use the first
$l=\lfloor d/4\rfloor$ bits of (5), before either boundary
can be near. Indeed $x-\gamma j$ starts at $\lambda d+O(\sqrt d)$
and drops by at most one per bit. Both errors are exponentially
small even if the initial depth is reduced by any fixed i.
Thus, writing $P_l(r)=2^{-l}\binom lr$ extended by zero,
$$
      \Delta^k M(d,N)=\sum_r \sum_{i=0}^k(-1)^{k-i}\binom ki
                P_l(r-i) M(d-r,N-l)+O_k(e^{-c d}).               \tag{7}
$$
The differentiation now applies to the **known binomial
kernel**, not to the uncontrolled $o(1)$ in (4).

Here is the local limit detail. Write $\sigma=\sqrt l/2$,
$u_r=(r-l/2)/\sigma$, and $H_k$ for the probabilists' Hermite
polynomial defined by
$H_k(u)\phi(u)=(-1)^k\phi^{(k)}(u)$.
The k-th difference kernel in (7), multiplied by $\sigma^k$,
differs in sum norm by $o(1)$ from
$\sigma^{-1}H_k(u_r)\phi(u_r)$. Indeed its Fourier integrand
on $[-\pi,\pi]$ is the binomial multiplier times
$(e^{i\theta}-1)^k$ using positive exponents. Center,
rescale by $\sigma$ and apply dominated convergence with
$|\cos(\theta/2)|^l\le e^{-c l\theta^2}$. This gives uniform
local convergence with error $o(1/\sigma)$. For the tails,
split l into k nearly equal parts and put one first difference
on each part. The absolute first difference at r for a part
of length n equals
$$
       2\frac{|2r-n-1|}{n+1}P_{n+1}(r).
$$
Thus after scaling by $\sigma$ each such kernel has bounded
absolute sum and uniformly vanishing tails in standard
deviation units by the binomial tails. Convolution proves the
needed tail control for fixed k.

Put $a_0=\lim 2\sigma/R=1/\sqrt8$. On bounded $u_r$ the
argument of $\Phi$ in (4) is
$(t+a_0 u_r)/\sqrt{1-a_0^2}+o(1)$. Inserting (4) into (7)
now gives
$$
 R^k \Delta^k M(d,N)
   = (2/a_0)^k(p-b)\int H_k(u)\phi(u)
              \Phi\left(\frac{t+a_0 u}{\sqrt{1-a_0^2}}\right)du
       +o(1)
   =2^k(p-b)\Phi^{(k)}(t)+o(1).
$$
The constant part vanishes, and the last identity follows by
k integrations by parts and Gaussian addition. This proves
(2), uniformly for t in compact intervals by the same proof.

Finally (5) gives
$$
            M(d,x+1)-M(d,x)=\tfrac12\Delta M(d,x)+O(e^{-c d})
$$
throughout bounded translates of N. The integral of (3) over
$0\le u\le1$ equals
$$
 \int_0^1\Delta M(d,N+u-\gamma)\,du
  -\int_{-\gamma}^0\big(M(d,N+w+1)-M(d,N+w)\big)\,dw .
$$
Use (2) at order one. The coefficient is $2-\gamma$,
proving (1). The averaging of u here removes a possible
periodic dependence on the fractional binary log length.
It is absent from (2) even with no averaging.

[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md

## 5. Finite verification

[Extra.lean](Extra.lean) defines the recursive denominator
calculation. At depth zero remove powers of two. At positive
depth cancel a common trit if available. Otherwise remove
powers of two and take the odd shortcut to the lower depth.
For $U_j(n)=\sum_{1\le a\le n}G(Y_j(a))$ it checks the
integer identity underlying (3) at every cutoff n. For a
zero-one test it proves
$$
   |U_{j+1}(2n)-U_{j+1}(n)-U_j(n)|
         \le \lfloor 2n/3^{j+1}\rfloor+\lfloor 3^j/2\rfloor .
$$
The two terms account separately for an early integer and
for displacement of the interval. The limiting estimates
are written arguments.

[check_extra.py](check_extra.py) independently follows reduced
fractions at depths zero through eight with numerators 1
through 4096. It checked 36,864 landings, 131,072 signed
identities and 49,152 recurrence inequalities.
