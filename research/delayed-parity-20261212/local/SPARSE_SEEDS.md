# The largest possible dyadic union with a prescribed number of seeds

**PROPOSED written theorem.** Keep the affine maps,
natural logs, $H(p)$, $p_*$ and R of [ALL_SEEDS](ALL_SEEDS.md).
Use the functions on $[1/2,p_*]$
$$
    I(p)=\log2-H(p),\qquad
    \lambda(p)=\log2-p\log3,\qquad J(p)=\lambda(p)-I(p).
$$
Thus $I$ is strictly increasing, $\lambda,J$ are strictly
decreasing, and $I(p_*)=\lambda(p_*)=c_*$,
$J(1/2)=\lambda(1/2)=\nu$.

Take integers $1\le M_n\le A_n+1$ with
$$
      n^{-1}\log A_n\to c,\qquad n^{-1}\log M_n\to h,\qquad
                                   0<h\le c<\infty .
$$
Choose any $M_n$ **distinct** integer seeds from $[0,A_n]$.
Let $\mathcal V_n$ be the union of their n-step outputs
of exact denominator $2^n$. Define
$$
    \frac{I(p_0)}{\lambda(p_0)}=\frac hc,\qquad
    u=\frac c{\lambda(p_0)},\qquad \Delta=c-h .
$$
All upper bounds below hold for every selection. All
matching assertions hold **in probability** for a uniform
subset of the given size, hence determine the asymptotic
maximum as well.

* If $u<1$, then for any fixed real interval B including
  the whole line,
  $$
   \boxed{\displaystyle
       \frac{\sqrt n}{2^n}\#(\mathcal V_n\cap B)
             \le \frac{\Pr(R\in B)}{\sqrt{\pi(1-u)}}+o(1).}       \tag{1}
  $$
  For a uniform selection the left side converges to the
  leading constant. At $u=1$ it tends to infinity for
  B the whole line under uniform selection.
* For $0\le\Delta<\nu$ define $p_\Delta$ by
  $J(p_\Delta)=\Delta$. The full exponential rate bound is
  $$
  \boxed{\displaystyle
      \frac1n\log\frac{\#\mathcal V_n}{2^n}
          \le
       \begin{cases}
            (c-\lambda(p_\Delta))_++o(1)&\Delta<\nu,\\
            h+o(1)&\Delta\ge\nu .
       \end{cases}}                                               \tag{2}
  $$
  Uniform selection achieves the indicated limit.
  For $\Delta>\nu$ in fact
  $\#\mathcal V_n/(M_n2^{n-1})\to1$ in probability.

The inputs are those of ALL_SEEDS and the finite tilted
estimate [BRIDGE (1)](../trits/BRIDGE.md), with its
dependencies. The transition in (1) is governed by two
quantities at one tilt. The real growth needed to carry
a seed across a prescribed number of steps costs
$\lambda(p)$ per step. The number of possible starting
integers at a typical unit trit address has logarithm
about $J(p)$ per step. This latter count allows random
thinning of the seeds.

[Finite checks](check_seeds.py) compare the covering and
collision formulas with exhaustive subset sampling.

## 1. Arbitrary subsets

In ALL_SEEDS (4) any fixed $1/2<p\le p_*$ can replace
$p_*$ provided that we use
$$
           \theta_p=\log(p/(1-p))/\log3,\qquad
    t^{-1/2+\epsilon}e^{-I(p)t}(A e^{-\lambda(p)t}/Y)^{\theta_p}
                                                                  \tag{3}
$$
on the right up to a constant depending also on p.
Indeed the likelihood in (5) there now uses $I(p)$
and $D=(q-pt)\log3$, the real displacement uses
$\lambda(p)$, and $2-4p/3>1$ still proves the
correction bound. Both geometric sums still converge.
In bounding paths avoiding the fixed bounded interval,
multiply (3) by $M_n2^n$.

For (1) take $p=p_0$ and $t=\lfloor v n\rfloor$
with $u<v<1$. For a fixed large Y equal to the
bounded-interval cutoff, the log rate of this
remaining count after division by $2^n$ is at most
$$
       h+\theta_{p_0}c-v(I(p_0)+\theta_{p_0}\lambda(p_0))
               =(u-v)(I(p_0)+\theta_{p_0}\lambda(p_0))<0.
$$
Use ALL_SEEDS (7) on the paths entering the interval,
and let $v\downarrow u$. This proves the upper bound.

For the first case of (2) take $p=p_\Delta$ and $t=n$.
Put $b=(c-\lambda(p))_+$ and let Y be a sufficiently
large constant times $e^{bn}$. Paths visiting the bounded
interval cost $O(2^n)$ on the whole line by ALL_SEEDS
§2, and final values below Y cost $O(2^n e^{bn})$
by counting the grid. For the rest the exponent in (3)
after the seed factor is
$$
                 h-I(p)+\theta_p(c-\lambda(p)-b)\le b,
$$
since $h-I(p)=c-\lambda(p)$. If $\Delta\ge\nu$
use the number of seed-word pairs. This proves (2).

## 2. Exponentially many eligible starting integers

Fix $1/2<p<p_*$, $\zeta>0$ and let $t/n\to v>0$,
$t\le n$. Suppose
$$
             \liminf_n \frac1n\log(A_n/(1+Y_n))>v\lambda(p),
                         \qquad vJ(p)>\Delta                      \tag{4}
$$
with $Y_n\ge1$. There is a set of exceptional unit
trits of Haar measure $o(1)$ such that, for every
grid point x of exact denominator $2^t$ in
$[\zeta,Y_n]$ with nonexceptional unit residue,
the number of distinct seeds in $[0,A_n]$ realizing x
in t steps is at least $e^{(\Delta+\eta)n}$ for
some fixed $\eta>0$. The set depends only on the
first $\lfloor p' t\rfloor$ trits for fixed
$p<p'<\log_3 2$.

Here are details at a fixed grade. Take a large
constant L and a fixed integer $d\ge0$ with
$2^{-d}L<\zeta$. For $l=t-d$, take $q=\lfloor pl\rfloor$.
For a uniform word of length l and grade q its
intercept $\beta_w=C_w/2^l$ satisfies
$$
                    \Pr(\beta_w>L)\ll L^{-s}                     \tag{5}
$$
for some $0<s\le1$ depending only on p. To see this
choose s with $\rho=(1-p)2^{-s}+p(3/2)^s<1$ by
$\lambda(p)>0$. For each initial segment of i bits
in outer order the conditional-to-independent
likelihood ratio at total grade q is bounded by
$O(1)$ when $i\le l/2$, by the remaining binomial
maximum and the central denominator. Otherwise it
is $O(\sqrt l)$. Thus the expectation of the s-th
power of its slope is bounded by
$O(\rho^i)$ and $O(\sqrt l\,\rho^i)$ in the two
ranges. Sum over the outer bits using subadditivity
of the power and Markov's inequality to obtain (5).

By BRIDGE (1), with v there sufficiently close to one,
$$
         \frac{3^q}{\binom lq}
              \#\{w:|w|=l,\ Q(w)=q,\ z\equiv\beta_w\bmod3^q\}
                   \longrightarrow D_p(z)\quad\text{in }L^1
$$
on ternary Haar space. Indeed $q/l$ lies in a compact
strict range of TILTED (1), and the limiting densities
are continuous in the parameter there. By ALL_SEEDS
§3, $D_p>0$ almost everywhere on the units.
Removing the words with $\beta_w>L$ costs $O(L^{-s})$
in first norm by (5), since each word uses one cylinder.
Thus outside a set of units of measure at most
$$
      m\{z\text{ unit}:D_p(z)\le 2r\}
                          +r^{-1}(O(L^{-s})+o(1))
$$
there remain at least $r\binom lq/3^q$ legal words.
This number has log rate $vJ(p)$ per n at fixed $r>0$.

Append d zero bits in chronological order. Their effect
on the trits is a rotation by $2^{-d}$, preserving Haar
and units. All resulting words have intercept below
$\zeta$ and $A_n3^q2^{-t}\ge Y_n$ by (4).
Each word legal at x supplies an integer seed as in
ALL_SEEDS (10), and these seeds are distinct since
the intercepts at fixed grade are distinct by the
parity bijection. Take $\eta>0$ below $vJ(p)-\Delta$.
The exceptional set can be defined by failure to have
at least $e^{(\Delta+\eta)n}$ legal words of **some
common grade** $q\le\lfloor p't\rfloor$ with the two
real bounds. This definition includes all the preceding
ways of finding them. Its measure is $o(1)$ by letting
L grow and then $r\downarrow0$, proving the assertion.

Under uniform selection the probability of missing a
given set of this many seeds is at most
$$
            \exp\left(-\frac{M_n e^{(\Delta+\eta)n}}{A_n+1}\right)
                            \le\exp(-e^{\eta n/2})
$$
for all large n, by sampling without replacement.
The number of grid points in the interval is at most
exponential in n. Thus with probability tending to one
**all** the indicated grid points are covered at once.
The trit distribution on fixed or growing intervals of
positive length has the equidistribution estimate
of ALL_SEEDS §3 since $p'<\log_3 2$.

## 3. Matching the first two rates

At $u\le1$ choose $v<u$ arbitrarily close to u.
There exists $p\in(1/2,p_*)$ with
$$
                      v\lambda(p)<c,\qquad vJ(p)>\Delta.
$$
In fact solve $\lambda(p')=c/v$ first, possible for
v close enough since $p_0>1/2$ and $p'<p_0$. Then
$vJ(p')=c-vI(p')>c-uI(p_0)=\Delta$.
Increase $p'$ slightly. Apply §2 with $t=\lfloor vn\rfloor$
and fixed $\zeta=1/2,\ Y_n=4$. Except on a selection
event of probability $o(1)$, all but an $o(1)$
fraction of unit interval grid points x of exact
denominator $2^t$ have at least one of $x+1,x+2$
covered by the selected seeds at length t. The
argument in ALL_SEEDS §4 now gives
$$
             \#(K_{n,n-t}(1)\setminus\mathcal V_n)
                              =o(2^n/\sqrt{n-t}).
$$
The constants in the translated fusion and reciprocal
multiplicity estimates are uniform over the choice of
covered points. Thus the lower limit in probability
in (1) is at least $\Pr(R\in B)/\sqrt{\pi(1-v)}$.
Sending $v\uparrow u$ proves (1) and its assertion
at $u=1$.

For (2) with $\Delta<\nu$ and $c>\lambda(p_\Delta)$
take $v=1$, $t=n$, and $Y_n=e^{bn}$ for any
$0<b<c-\lambda(p_\Delta)$. Choose $p<p_\Delta$
sufficiently close that (4) holds. Thus the union
contains at least a fixed positive fraction of the
grid in $[1,Y_n]$ with probability tending to one.
This gives the required lower rate by letting b
increase. In the remaining case
$c\le\lambda(p_\Delta)$ we have $u\le1$.
Indeed if $u>1$ then
$\Delta=uJ(p_0)\ge J(p_0)$, giving $p_\Delta\le p_0$
and $h-I(p_\Delta)\ge(u-1)I(p_0)>0$, a contradiction.
The lower bound already obtained for $u\le1$ therefore
finishes this part.

## 4. Widely separated random seeds

Suppose $\Delta\ge\nu$, so $c>\nu$. There are
$M_n 2^{n-1}$ pairs of a selected seed and a word
of exact final denominator $2^n$, because the first
bit must disagree with the seed's parity. We may
discard the following pairs losing only an $o(1)$
fraction in probability:
$$
 \begin{split}
     &a<A_n/n,\quad\text{or}\quad |q-n/2|> n^{2/3},\quad
                \text{or}\quad \beta_w>n,\\
     &\text{or}\quad
     \frac{3^q}{\binom nq}\#
       \{v:|v|=n,\ Q(v)=q,\ \beta_v\equiv\beta_w\bmod 3^q\}>n .
 \end{split}
$$
The first exclusion uses the expected proportion of
small selected seeds. The next two use the fair
binomial tail and the fair bounded square-root
moment of the intercept. The last uses the bounded
$L^{3/2}$ norm in BRIDGE at the central grades.
Indeed the normalized function $R_{n,q}$ in that
paper is the density of the trit cylinder selected
by the word, so the discarded conditional probability
is at most $n^{-1/2}\int R_{n,q}^{3/2}$. These bounds
on all words suffice before conditioning on the
wrong first bit, at a cost of a factor two.

For retained pairs no output can occur twice from
one seed. At a single grade this follows from distinct
intercepts. Successive homogeneous terms
$3^q2^{-n}a$ differ by an exponential amount for
these seeds and grades since $c>\nu$, whereas the
remaining intercepts lie in $[0,n]$. For each
possible output x, the number of **potential**
retained seed-word pairs over all seeds is at most
$$
               \sum_{|q-n/2|\le n^{2/3}} n\binom nq 3^{-q}
                                      \le e^{\nu n+o(n)} .
$$
At grade q the output fixes the trit class of the
intercept, and a word at x determines at most one seed.

Given that one potential retained pair is selected,
each of the others at x is included with probability
$(M_n-1)/A_n$, as all have different seeds. Thus the
expected further multiplicity is at most
$e^{(\nu-\Delta)n+o(n)}$. For $\Delta>\nu$ the expected
fraction of pairs with any collision among the retained
pairs tends to zero, proving the asserted equivalent.
At equality, for each fixed $\epsilon>0$ the expected
fraction with more than $e^{\epsilon n}$ further
representations tends to zero by Markov's inequality.
Discarding these pairs and dividing by this bound
on multiplicity gives the lower exponential rate h
on letting $\epsilon\downarrow0$. This finishes (2).

## 5. An application to ordinary paths

Let $\rho=1-0.06618$ and define $p_\rho$ by
$I(p_\rho)/\lambda(p_\rho)=\rho$. On any simple
ordinary Collatz path, the states through height
$e^{cn}$, $0<c<\lambda(p_\rho)$, together give at most
$$
       \left(\frac{\Pr(R\in B)}{\sqrt{\pi(1-c/\lambda(p_\rho))}}
                      +o(1)\right)\frac{2^n}{\sqrt n}
$$
distinct n-step affine outputs of exact denominator
$2^n$ in B. Indeed [FOURTH](../tensor/FOURTH.md)
and its stated transfer inputs bound the number of
these states by $O(e^{\rho c n})$. Use the proof of
(1) with this upper bound alone. This height cutoff
is larger than $e^{c_* n}$ on the exponential scale
since $p_\rho<p_*$. The argument gives no such
bound on the portion of a hypothetical escape above
the cutoff.
