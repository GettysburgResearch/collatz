# When a translated interval can force a delayed grade

**PROPOSED written theorem, conditional on the research inputs of
[PRESSURE](../renewal/PRESSURE.md).** We determine the sharp
exponential rate for a prescribed final odd count in the
**worst translation** of a binary interval. This works for
any fixed ratio of the date to the binary length, for odd
fractions from zero to $.5033$. A change of regime comes
from the option of contracting the interval early enough
that a single intermediate state can supply the remaining
parities. Both the lower and the upper estimates allow
unbounded translations.

The input [strict inverse pressure](../renewal/PRESSURE.md)
uses PR 230, including its fixed-block p-adic dimension and
inverse supply hypotheses. The result here has a different
dependency chain from [NEAR](NEAR.md) and
[BALANCE](BALANCE.md). The latter treats a higher odd
fraction. We do not infer convergence from any of these
interval counts.

## 1. Rates

Use the positive shortcut $T(x)=(3^b x+b)/2$, $b=x\bmod2$,
and let $q_n$ count the odd departures through n steps. Write
$$
   \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
   \kappa(p)=1-H_2(p),
$$
where $H_2$ denotes binary entropy. All logs are in bits.
Take $L,n\to\infty$ with $L/n\to\ell>0$. For $0\le p\le.5033$
let $k$ be a nearest integer to $pn$ and define
$$
 M(L,n,p)=\max_I\#\{x\in I:q_n(x)=k\}
$$
over intervals of $2^L$ consecutive positive integers.
We claim
$$
             \boxed{\log M(L,n,p)=L-nF(\ell,p)+o(n)} .         \tag{1}
$$
The same formula holds for the corresponding one-sided
tail, $q_n\le k$ for $p\le1/2$ and $q_n\ge k$ for $p\ge1/2$.
Both tails are allowed at $1/2$.

For $0\le p\le1/2$ the rate is
$$
 F(\ell,p)=
 \begin{cases}
    0,& \ell\le 2\mu p,\\
    (\ell+\gamma p)\,\kappa\!\left(p/(\ell+\gamma p)\right),
                  &2\mu p<\ell<1-\gamma p,\\
    \kappa(p),&\ell\ge1-\gamma p.
 \end{cases}                                                     \tag{2}
$$
For $1/2<p\le .5033$ put
$$
    v_0=.4966,\qquad
    \ell_0=(1-\gamma v_0)\frac{1-p}{1-v_0}.
$$
Use
$$
 F(\ell,p)=
 \begin{cases}
    0,& \ell\le 2\mu(1-p),\\
    \min\big\{\kappa(p),\,s\kappa(1-(1-p)/s)\big\},
                  &2\mu(1-p)<\ell<\ell_0,\\
    \kappa(p),&\ell\ge\ell_0 ,
 \end{cases}
 \qquad s=\frac{\gamma(1-p)-\ell}{\gamma-1}                     \tag{3}
$$
with s used only in the middle case.
The lines join continuously. In (3) the binomial rate
already wins just to the left of $\ell_0$.

**All translations.** Whenever $0<p\le.5033$,
$\ell>1-\gamma p$ and $F(\ell,p)=\kappa(p)$, the
corresponding count on **every** I has log
$L-n\kappa(p)+o(n)$ uniformly. In particular this holds
for both signs sufficiently close to $1/2$ at every
fixed $\ell>\mu$. Exponential lower bounds here do not
give relative count asymptotics.

**Example at the critical time.** As $u\downarrow0$,
$$
 \frac{F(\mu,1/2-u)}{\kappa(1/2-u)}\longrightarrow\mu^2,\qquad
 \frac{F(\mu,1/2+u)}{\kappa(1/2+u)}
                \longrightarrow\left(\frac{\mu}{\gamma-1}\right)^2 .
$$
Indeed the contracting prefix has time fraction tending
to one and its odd fraction is respectively
$1/2-\mu u+O(u^2)$ or $1/2-\mu u/(\gamma-1)+O(u^2)$.
Use the quadratic expansion of entropy. Thus the worst
translation can have exponentially more starts of the
desired grade than a complete-period prediction suggests.

## 2. The strict input

Fix $\beta=.578$. A segment of length t with h odd
departures is called strict if $\beta i-q_i$ on that
segment first attains its maximum at t. Equivalently
each nonempty suffix has odd fraction strictly below
$\beta$. For $0<v\le.5033$ put
$$
 d_v=\log\frac{1-v}{v},\quad
 G(v)=H_2(v)-\gamma v,\quad
 J_v(b)=H_2(v)+d_v(b-v)-\gamma b .
$$
By [PRESSURE (1) and (3)](../renewal/PRESSURE.md),
uniformly in the positive terminal y,
$$
  \#\{\text{strict starts at grade h ending at y}\}
                       \le 2^{tJ_v(h/t)+o(t)}.                   \tag{4}
$$
At $h/t\to v$ with $3\nmid y$ there are at least
$2^{tG(v)+o(t)}$ such starts. We may also take the
starts in this lower bound prime to three, by the
unit supply used in PRESSURE §5. The scalar condition
$J_v(\beta)>(1-\gamma\beta)H_2(\beta)$ holds at
$v=.5033$ and increases in slack on decreasing v.
For convergent fractions tending to $.5033$ use
the same strict inequality on a slightly enlarged
neighborhood. In this note it suffices to use fixed
tangents v in upper bounds. When $0\le t\le n$
the errors can always be taken $o(n)$, with the
empty prefix contributing a count of one.

Write $R=t-\gamma h$. On a strict path
$$
                         y=2^{-R}x+e,\qquad 0\le e\ll_\beta1    \tag{5}
$$
by the geometric sum of suffix multipliers. Thus y
for $x\in I$ is in an interval of length $2^{L-R}+O(1)$
at fixed t and h. When $R\le L+1$, multiplying its
length bound by (4) gives a log count of at most
$$
            L-t\kappa(v)+d_v(h-vt)+o(n).                         \tag{6}
$$
Conversely, if $L-R\to+\infty$ there are
$\gg2^{L-R}$ choices of y prime to three such that
**all** their strict preimages of this duration and
grade lie in I, by taking an interior interval in
(5). At $t=n$ this gives the all-translations lower
bound of §1. For the supremum there is always a
binomial lower bound $L-n\kappa(p)+o(n)$ on the log
count by averaging over translates, since the full
period of $2^n$ starts has one copy of every word.

## 3. Lower tails

For $p=0$, $q_n=0$ means $2^n\mid x$, which gives (2).
For $p=1/2$ translation averaging and the trivial upper
bound suffice. Suppose $0<p<1/2$. At any date $a\le n$
with $a-\gamma k\le L$ and $k/a\to v\in(0,1/2)$,
consider the event $q_a\le k$. At the first t with
$\beta t-q_t\ge\beta a-k$ the prefix is strict, and
$$
                  h=q_t=\beta t-\beta a+k+O(1),
            \qquad t-\gamma h\le a-\gamma k+1 .
$$
Use (6) at v. We have
$h-vt=-(\beta-v)(a-t)+o(n)$, and
$(\beta-v)d_v\ge\kappa(v)$ by the tangent to $H_2$
at v evaluated at $1/2$. Thus the upper log count
after summing the polynomially many choices is
$L-a\kappa(v)+o(n)$.

Take $a=\min(n,\lfloor L+\gamma k\rfloor)$ when
$\ell>2\mu p$. Since $q_n\le k$ implies $q_a\le k$,
this proves the upper bound in (2). For
$\ell\le 2\mu p$ use the trivial upper bound.

## 4. Upper tails and the stopping rule

Now suppose $1/2<p\le.5033$. Let i be the first date
at most n with $i-\gamma q_i\ge L$, taking $i=n$
if there is no such date. Let t be the **first**
maximum of $\beta j-q_j$ on $0\le j\le i$. Write
$$
       h=q_t,\qquad r=n-t,\qquad m=L-t+\gamma h.
$$
Then $m\ge-1$ by first crossing, and the trajectory
starting at y at date t has odd fraction at least
$\beta$ on every prefix through $i-t$. If the width
threshold was reached then
$$
                    m\le (1-\gamma\beta)(i-t)\le i-t .
$$
Split into two cases, giving the threshold case
priority.

* **No threshold and $m\ge r$.** In (5) the output
  interval is covered by $O(2^{m-r})$ complete periods
  of the next r parities. At suffix grade j there are
  $O(2^{m-r}\binom r j)$ possible y. Use (4) with
  $v=p$, and $\log\binom r j\le r H_2(p)+d_p(j-pr)$.
  Since $d_p<0$ and $h+j\ge k$, the total log count
  is at most $L-n\kappa(p)+o(n)$.
* **All other cases.** The survival requirement from y
  extends through at least $\max(0,\lfloor m\rfloor)$
  dates. Cover the interval in (5) by boundedly many
  periods at that length. The final binomial tail at
  fraction $\beta$ bounds the number of possible y
  by $O(2^{m H_2(\beta)})$, also valid if $m\in[-1,0]$.
  For any fixed $v\in[v_0,1/2]$ use (4). The log
  count is at most L less
  $$
               t\kappa(v)-d_v(h-vt)+m\kappa(\beta)             \tag{7}
  $$
  up to $o(n)$.

To evaluate (7) put
$$
             \lambda_v=\frac{-\log(2v)}{\gamma-1},\qquad
                  \tau_v=\gamma\lambda_v-d_v .
$$
Here $0\le\lambda_v\le\lambda_{v_0}<\kappa(\beta)$
and $\tau_v\ge0$. Indeed $\tau_{1/2}=0$ and
$\tau'_v<0$ since $v<1/\gamma$. By direct expansion
(7) equals
$$
       \lambda_v L-\tau_v(t-h)+m(\kappa(\beta)-\lambda_v).
$$
There are at most $n-k$ even steps, so this is at least
$$
                n[\lambda_v\ell-\tau_v(1-p)]-o(n).               \tag{8}
$$
This uses only $m\ge-1$ and allows the rounding in k.

For $2\mu(1-p)<\ell<\ell_0$ the number s in (3)
obeys $1-p=s(1-v)$ and $\ell=s(1-\gamma v)$
with $v=1-(1-p)/s\in(v_0,1/2)$. The bracket in (8)
therefore equals $s\kappa(v)$. For $\ell\ge\ell_0$
use $v=v_0$. The bracket is then at least
$$
               \frac{1-p}{1-v_0}\kappa(v_0)>\kappa(p).
$$
For $\ell\le2\mu(1-p)$ the trivial bound suffices.
Taking the larger count bound in the two cases and
summing over the polynomially many parameters proves
the upper estimate (3).

## 5. Forcing the remaining parities

Here is the matching construction wherever (2)–(3)
use an early contraction. Choose integers t, h with
$$
 0\le t\le n,\qquad 0\le h\le t,\qquad 0\le k-h\le n-t,
 \qquad t/n\to s,\quad h/t\to v,\quad s(1-\gamma v)=\ell .
$$
The choices needed have $s>0$ and $0<v\le1/2$.

* In the middle range of (2) take $s=\ell+\gamma p$
  and $h=k$, rounding t to $sn$ within one.
* In the middle range of (3) take its s and
  $h=k-(n-t)$, again rounding t within one.
* For the zero-rate ranges take $s=\ell/\mu$,
  $v=1/2$. Here $s/2\le\min(p,1-p)$, so h can
  be rounded at $t/2$ subject to the displayed
  constraints, adjusting by $O(1)$.

Prescribe **any** suffix of length $n-t$ with $k-h$
ones. Choose a positive terminal y for the prefix that
is prime to three and has exactly this suffix beginning
there. This is possible by the parity bijection modulo
$2^{n-t}$ and the Chinese remainder theorem. By (4)
and its lower counterpart there are
$2^{tG(v)+o(n)}$ strict preimages at the chosen grade.
All have the desired full grade. They lie in one
interval of length $O(2^{t-\gamma h})=2^{L+o(n)}$
by (5), so $2^{o(n)}$ intervals of the required width
cover them. This gives a log count at least
$L-t\kappa(v)+o(n)$ on a suitable translation. Together
with the full-period lower bound this proves (1).
The chosen y may be very far out. This construction
makes no assertion at a prescribed left endpoint.

[Exact scalar checks](check_phase.py) verify the
comparisons with $\beta$ and $v_0$, and a small finite
control checks the stopping alternatives. They do
not verify the inputs of PRESSURE.
