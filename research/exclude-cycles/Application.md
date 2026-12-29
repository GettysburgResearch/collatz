# Joint digit constraints on one trajectory and its independent sums

**Explore · PROPOSED.** Throughout, $x_i$ are consecutive odd
positive integer Collatz states
$$
             2^{g_i}x_{i+1}=3x_i+1,\qquad g_i\ge1 .
$$
One lap of a primitive cycle is allowed. All logarithms are binary.
Use the proof of [Energy §2][energy], the oscillation estimate
in [Rotation §1][rotation] and both parts of [Windows (3)](Windows.md).
We give a sharp entropy statement for high fixed orders of addition,
and a bound on what a single orbit can do under the same readings.
We cannot force single states to have uniform low binary digits.

## 1. Exact physical states within a subpower ratio

Let $k\to\infty$, $N/\log k\to\alpha$ with $0<\alpha<\infty$,
and suppose the $k$ states in a segment all lie in
$[2^N,2^{N+o(N)}]$. Set $\gamma=\log 3$,
$p_t=\lfloor\gamma t\rfloor$, $c_t=3^t2^{-p_t}$.
At a date $i$, an observation at relative date $t$ uses
$$
    Y_{i,t}=2^{C+A_{i,t}-p_t}x_{i+t},
 \qquad
    A_{i,t}=g_i+\cdots+g_{i+t-1}
$$
with the signed sum convention for negative $t$. Here $C$ is
a common nonnegative integer of size $o(N)$ chosen so all the
powers of two in $Y$ have nonnegative exponent. Indeed, for
$|t|=O(N)$ and both dates in the segment,
$$
       A_{i,t}-p_t=\log(x_i/x_{i+t})+O(1+|t|2^{-N})=o(N)
$$
by multiplying the exact step ratios. Moreover
$$
              Y_{i,t}=c_t X_i+2^{o(N)}O(1),
                          \qquad X_i=2^C x_i.                   \tag{1}
$$
For this, the relative error in
$x_{i+t}=3^t2^{-A_{i,t}}x_i(1+O(|t|2^{-N}))$ suffices.

Take any fixed number of observations as in [Windows](Windows.md).
Thus observation $j$ has date $t_j$, row $v_j$ of dimension $d$
and modulus $2^{m_j}3^{n_j}$. Draw $d s$ dates $i_{a,b}$ uniformly
and independently with replacement among dates admitting the
readings in the segment, $1\le a\le d$, $1\le b\le s$. Use
the vector of $d$ sums
$$
       Y_t=\left(\sum_{b=1}^s Y_{i_{a,b},t}\right)_{1\le a\le d},
                \qquad R_j=v_jY_{t_j}\bmod 2^{m_j}3^{n_j}.
$$
For every $\epsilon>0$, for every sufficiently large **fixed**
$s$ and all sufficiently large $k$, the output $R$ satisfies
$$
 \boxed{\quad \log\#\operatorname{supp}(R)\le Q+o(N),
                \qquad \max_y\Pr(R=y)\le2^{-Q+\epsilon N}.\quad} \tag{2}
$$
Here $Q$ is exactly (2) of Windows. In particular the Shannon
entropy lies between $Q-\epsilon N$ and $Q+o(N)$. The order $s$
can depend on $\epsilon,d,\alpha$, and the onset on the fixed
parameters and the subpower ratio. The conclusion does not give
small relative errors for individual output frequencies.

For **one** date per row, $s=1$, assuming all $k$ states distinct,
the same support bound holds and
$$
                    \max_y\Pr(R=y)
             \le 2^{-Q+d(N-\log k)+o(N)} .                       \tag{3}
$$
The estimate may exceed one. In particular for $d=1$ and
$Q=N$, the number of attainable labels at order one is at least
$k\,2^{-o(N)}$. When $d=1,s=1$, or for separate readings of
individual states, it makes no difference to these exponents
whether the factor $2^{C+A_{i,t}-p_t}$ is included. For each
possible exponent, knowledge of either residue gives at most
$2^{o(N)}$ possibilities for the other, and there are only
$2^{o(N)}$ choices of exponents. For a sum of many states we
require the aligned powers as written.

### Proof

With $X=(\sum_b X_{i_{a,b}})_a$, equation (1) gives (1) of
Windows in an input box of side $2^{N+o(N)}$, changing the
quantity $Q$ by $o(N)$. The support bound follows and each
output permits at most $2^{dN-Q+o(N)}$ possible $X$.
This proves (3), since distinctness bounds every input
probability by $(k-O(N))^{-d}$ at $s=1$.

For (2) it thus suffices to bound the largest point mass of a
single sum of $s$ independent $X_i$ by $2^{-N+\eta N}$
for any prescribed $\eta>0$, taking $s$ large enough.
The common factor $2^C$ can be dropped in this test. The
following details of the argument of Energy permit the
subpower spread in heights. Write $m_i=2^{\{\log x_i\}}$.
For each sufficiently small fixed $\delta>0$, [Rotation (1)][rotation]
gives some $c>0$ such that
$$
 \sup_{2^{\delta N}\le|\xi|\le2^{(1-\delta)N}}
       \left|\frac1k\sum_i e(\xi m_i)\right|\ll k^{-c},
                    \qquad e(t)=\exp(2\pi\mathrm{i}t).
                                                                    \tag{4}
$$
Choose fixed frequency exponents strictly below $\delta\alpha$
and strictly between $(1-\delta)\alpha$ and $\alpha$ there,
and the low-height tolerance small compared with the last
gap. No state is below the required lower bound.

For even $s$, with $Z=2^{(1-\delta)N}$, majorize the indicator
of $|z|\le 1/(2Z)$ by
$(\pi/2)^2(\sin(\pi Z z)/(\pi Z z))^2$, continuously extended
at zero. Fourier inversion of the triangular function and (4)
show that two independent sums of $s/2$ mantissas differ by
at most $1/(2Z)$ with probability
$$
                O(2^{\delta N}/Z)+O_s(k^{-cs}).
$$
The same bound, with a factor $O_s(1)$, holds on the interval
$|z|\le s2^{-N}$ for all large $N$. Within any one octave
$[2^h,2^{h+1})$, an equality of the corresponding sums of
integers implies the equality of the sums of mantissas.
Therefore the normalized $s$th-power integral over the circle
of $\sum_{i:x_i\in[2^h,2^{h+1})}e(t x_i)/k$ is bounded by
this probability. Restricting the dates to the admissible
subset does not increase the unnormalized count of equalities.
The triangle inequality for $L^s$ combines the $O(N)$ octaves
at a factor $2^{o(N)}$ in the power integral, also allowing
for the normalizer $k-O(N)$ instead of $k$. The power integral
bounds every point mass of the sum of $s$ integers by Fourier
inversion. Take $2\delta<\eta$ and then take $s$ sufficiently
large. Adding one independent summand cannot increase the
largest mass, so even orders suffice. Use $\eta<\epsilon/d$
to conclude (2).

## 2. No upper height assumption

Keep $N/\log k\to\alpha>0$ finite and suppose at most
$k^{1-\sigma}$ states lie below $2^N$, for fixed $\sigma>0$.
This is automatic on distinct segments for $\alpha<1$ by
counting. It is automatic on distinct segments for
$\alpha<1/.90890$ using the interval occupancy bound of
[Sixteen][sixteen]. No bound on the greatest state is needed.

Write $\theta_i=\{\log x_i\}$. Restrict sampling to starts
$i$ for which $[i-C_0N,i+C_0N]$ stays in the segment and
above or at $2^N$ throughout, for a fixed $C_0$ covering
all the dates. These are $k-o(k)$ starts. Let
$E_{i,t}$ be the signed sum of
$\log(1+1/(3x_j))$ over the same dates used to define
$A_{i,t}$. Define
$$
       h_{i,t}=\lfloor\theta_i+\gamma t+E_{i,t}\rfloor-p_t,\qquad
       Y_{i,t}=\lfloor 2^{N+h_{i,t}}m_{i+t}\rfloor,\qquad
       X_i=\lfloor 2^N m_i\rfloor .
$$
These use the leading binary digits shifted by a bounded
number of places, with $h_{i,t}$ compensating for wraps.
Indeed $2^{h_{i,t}}m_{i+t}=c_t m_i 2^{E_{i,t}}$, and hence
$Y_{i,t}=c_t X_i+O(N)$ at every admissible start.
Then (2) holds for these $Y$, by the same proof. In (4)
take the low-height tolerance also smaller than $\sigma$.
For the power integral, an equality of integer sums of the
$X_i$ entails a difference at most $s 2^{-N}$ for the
mantissa sums. The removal of $o(k)$ dates only changes
the normalization by $1+o(1)$ in this upper bound.
Equation (3) is not asserted for this projection.

## 3. Simultaneously omitting lower digits

In either application, omit $u$ binary digits or $b$ ternary
digits before a reading, where $0\le u\le N$, $b\ge0$ are
integers with $|u-\gamma b|=O(1)$. Choose either base at
each reading. Read the residue after taking the floor of the
quotient by $2^u$ or by $3^b$ respectively. To apply (2)
use $N-u$ in the dimension term of $Q$ and move the date
of a ternary reading from $t$ to $t-b$. For example,
$m$ binary digits occupy $[\gamma t,\gamma t+m)$ while
$n$ ternary digits occupy
$[\gamma(t-b-n),\gamma(t-b))$. When a binary reading and
a ternary reading have the same date and $u=0=b$,
they occupy adjoining intervals.

To justify the rule take $X'=\lfloor X/2^u\rfloor$
coordinatewise for the input vector of sums. Each new
binary reading is as in Windows with $X'$ at the same date
within the same error bound. For a ternary reading the new
factor is
$$
      2^u 3^{-b}c_t
               = 2^{u+p_{t-b}-p_t}c_{t-b} .
$$
The extra power of two has bounded exponent, so use Changes
of scale in Windows. If $N-u$ is bounded below by a positive
fraction of $N$, the support and fibre bounds now apply
to $X'$ on the reduced box, with up to $2^{du}$ choices
of $X$ per $X'$. Thus the maximum number of original inputs
for one output is still $2^{dN-Q+o(N)}$, using the adjusted
$Q$. This proves (2) and the corresponding version of (3)
in §1. If $N-u=o(N)$, then $Q=o(N)$, and counting the
possible $X'$ and error terms suffices directly. The two
cases give the general statement by subsequences.

**Limit.** The high-order statement controls probabilities
only after addition of independent samples. It places no
independence assumption on the readings of each sample.
An entropy deficit on a single path can disappear on taking
sums. Even in the bounded-ratio case, (3) alone does not
force single valid words to be uniformly distributed or
exclude the ordinary closing residue.

[energy]: ../orbit-sums/Energy.md
[rotation]: ../bulk-digits/Rotation.md
[sixteen]: ../tilted-compression/Sixteen.md
