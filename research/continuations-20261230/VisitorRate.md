# How much smaller is the least visitor?

**PROPOSED, elementary.** This variant of [OneComponent](OneComponent.md)
applies to every ordinary positive integer $x$, including points
entering a nontrivial cycle. It recovers the cycle's mean odd
frequency and detects escape, without choosing a special
representative or prescribing any ternary digits.

Use the ordinary shortcut $T$. Set $\gamma=\log_2 3$ and
$\mu=1-\gamma/2$. Take $n=400t$ and sample
$$
       2^n\le a<2^{n+1},\qquad a\equiv x\bmod 2^t
$$
uniformly. At $Y=T^t a$ let $u(Y)$ be the least positive integer
ever reaching $Y$, including the empty word. Also use $u_J(Y)$
with incoming time limited to $J=150t$. Write
$$
          Z_t(a)=\log_2\frac{a}{u(Y)} .
$$
All conclusions hold with $u_J$ in place of $u$, giving a finite
test without any efficiency claim.

**Limit.** For each fixed $x$,
$$
 Z_t = \lambda(x)t+O_{\Pr,x}(1),\qquad
 \lambda(x)=
 \begin{cases}
 0&\text{if the orbit escapes},\\
 1-\gamma k/p&\text{if it enters a cycle of period }p
                  \text{ with }k\text{ odd departures}.
 \end{cases}
$$
The remainder is tight. Also $Z_t/t\to\lambda(x)$ in mean.
For the standard cycle the rate is $\mu=0.2075\ldots$.
For every other positive cycle the rate belongs to
$(0,0.08752)$. Thus positive Collatz is equivalent to
$$
 \forall x\ge1,\qquad
 \limsup_{t\to\infty}\Pr\{u_{150t}(T^t a)\le 2^{-t/8}a\}>0 .
 \tag{1}
$$
On a successful $x$ the probability is eventually one. On a
counterexample it decays exponentially.

## 1. A uniform bound on incoming gains

Fix the true base target $y=T^t x$ and write $q=Q_t(x)$,
$g=3^q/2^t$. Thus $Y=y+g(a-x)$. First use a Haar-uniform
ternary variable $V$ in place of $a$. For every $B\ge1$,
$$
 \Pr\{\text{some word legal at }y+g(V-x)
                 \text{ has gain }>By\}\le 2B^{-2}.
 \tag{2}
$$
A word with at most $q$ odd letters legal at the formal target
is legal at the actual $y$, hence has gain at most $y$ by
positivity of its source. For any word with more odd letters,
read inverses only until $q$ odd letters have been consumed,
stopping immediately when this happens. When $q=0$ use the
empty prefix. At $y$ such a prefix starts in forward order at
a positive integer $s$ and has gain $g'$ at most $y/s$. No two
distinct such prefixes give the same $s$. From that source, two
visits at different times would require a positive cycle between
visits, consuming another odd letter, contrary to the specified
count $q$.

For a fixed prefix the remaining ternary argument is
$s+(g/g')(V-x)$ with $g/g'$ a power of two, hence Haar-uniform.
To beat $By$ the continuation needs gain above $By/g'$.
The prefix-free square bound of [OneComponent §3](OneComponent.md)
gives probability at most $(g'/(By))^2$. Sum over $s$ and use
$\sum_{s\ge1}s^{-2}<2$. This proves (2) uniformly, including
base targets on cycles.

## 2. Back to ordinary lifts

On the sampled binary class the ternary digits through precision
$J$ have total variation error at most $3^J/2^{n-t}=2^{-\Omega(t)}$.
The event of an incoming gain above $By$ through clock $J$ is a
function of these digits. Through this clock all intercepts are
at most $(3/2)^J$, negligible compared with $Y\ge2^{n-t}$.
Thus outside probability $2B^{-2}+2^{-\Omega(t)}$ every incoming
source through $J$ is at least $Y/(2By)$. For unlimited time,
any improvement must come from a source at most $a$ reaching
the target later than $J$. The target bound and injectivity
argument of [OneComponent §§2–4](OneComponent.md) give exceptional
probability $O(2^{-c t})$ for absolute $c>0$. In particular
$u_J(Y)=u(Y)$ outside this exception.

The launch and the empty word are both available through $J$.
Since $ga\le Y\le ga+(3/2)^t$, for $t$ large the two bounds give
$$
 \max(0,-\log_2 g-1)\le Z_t
       \le \log_2(y/g)+1+\log_2 B
 \tag{3}
$$
outside probability $2B^{-2}+O(2^{-ct})$. The lower bound
is deterministic. The probability estimates are uniform in
the base start, and $\log_2(y/g)$ is evaluated on the actual
short base trajectory.

If $x$ escapes, $y/g\le W(x)$ from [OneComponent §1](OneComponent.md).
For eventual periodicity, $y$ is bounded for fixed $x$ and
$-\log_2 g=\lambda(x)t+O_x(1)$. This proves tightness. For
convergence in mean use $0\le Z_t\le400t+1$.
The exact product on a cycle gives
$$
 p=\sum_{z\text{ odd on the cycle}}\log_2(3+1/z).
$$
Thus $k/p<1/\gamma$. A cycle missing 1 has $z\ge3$, so its
rate is at most $\kappa=1-\gamma/\log_2(10/3)=0.08751071\ldots$.
This proves (1), taking $B$ to be a sufficiently small positive
exponential in $t$ for the failure side.

## 3. A finite comparison with direct simulation

For all sufficiently large $t$, uniformly for $1\le x\le2^{t/100}$,

* If $x$ hits 1 by $t/10$, the test in (1) passes on every lift.
* If $x$ has not hit 1 by $t$, the test passes on at most
  $O(2^{-c't})$ of the lifts, for an absolute $c'>0$.

For the first claim $q\le0.55t+1$ by alternation after arrival,
and $1-0.55\gamma>1/8$. For the second, factor
$$
  y/g=x\prod_{0\le i<t,\ T^i x\ {\rm odd}}
                    (1+1/(3T^i x)).
$$
The part before a repetition and a final partial traversal each
cost at most an absolute constant by the unrepeated orbit bound
in [FinitePatterns §1](FinitePatterns.md). Complete traversals of a
nonstandard cycle cost at most $2^{\kappa t}$ in total by the cycle
identity. There is no traversal of the standard cycle before
arrival. Thus $\log_2(y/g)\le (0.01+\kappa)t+O(1)$. Take $B=2^{t/100}$
in (3). This proves both assertions.

The uniform estimates identify the obstruction. Bounding the
visitor statistic from below in (1) on all fixed binary addresses
would prove convergence, but any base orbit still avoiding 1 at
$t$ already forces the opposite estimate at that scale. Averaging
over unrestricted addresses loses exactly this dependence.

## 4. An exact deterministic version for finite incoming time

For the finite test there is a shorter formulation which removes
the sampling entirely. Use
$$
       A_t=(1+2^t3^{2t})x,\qquad Y_t=T^t A_t,\qquad
       m_t=u_{2t}(Y_t).
$$
Then for **every** fixed $x$,
$$
       \log_2(A_t/m_t)=\lambda(x)t+O_x(1).
       \tag{4}
$$
Also, the single equality $m_t=A_t$ at **every** $t\ge1$ holds
precisely for the distinguished representative of each escaping
component in [OneComponent](OneComponent.md). For every other
start the equality fails at all sufficiently late dates.

To prove this, $Y_t=y+3^{q+2t}x$. Legality of any incoming word
of length $l\le2t$ is identical at $Y_t$ and at $y$. Write $s$
for its source at $y$, $r$ for its odd count and $g'=3^r/2^l$.
Its lifted source is exactly
$$
      s+2^l3^{q+2t-r}x=s+(A_t-x)\frac{g}{g'} .
      \tag{5}
$$
All sources at $y$ and their lifts are positive integers.
Since $g'\le y$, the minimum is at least $(A_t-x)g/y$.
The empty and native words yield $m_t\le\min(A_t,Y_t)$.
Thus the bounds in (3) hold deterministically with $B=1$
for $t$ large, proving (4).

At a chosen representative, (2) of OneComponent shows $g/g'\ge1$.
In a tie $s\ge x$. At strict inequality the extra amount
$(2^l3^{q+2t-r}-2^t3^{2t})x$ is a positive integer multiple of
$x$, so even $s<x$ cannot improve the minimum. Conversely a
better competing path at one date can be followed by the same
continuation to every later date. Its clock differs from the
native clock by a fixed integer and so eventually fits the
$2t$ budget. Its gain ratio is unchanged. A strictly better
gain then wins by (5), and an equal gain with smaller $s$
always wins. Such a competing path exists for every other
start by OneComponent §2.

This particular deterministic test concerns the **bounded**
incoming time. The unlimited-time result above uses sampling.
Testing a single $t$ can require a large reverse tree. The exact
identity supplies no uniform last date at which a counterexample
could still be hiding.
