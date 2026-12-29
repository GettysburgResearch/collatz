# Exact joint translation distance and a sharp central average

**Explore · PROPOSED.** This combines the affine separation in
[AffineCoding][ac] (also [PR 252, Solenoid][sol]) with
[Translations][tv]. For the lower bound we condition the count
at the final date and use the two ends of the same finite random
bridge. All total variation distances are suprema over events.

## 1. Exact formula

Use the joint fair law $\mu$ on $G=\mathbb R\times\mathbb Z_3$
and the projection $\eta$ on $G/\Delta\mathbb Z$ from
[AffineCoding][ac]. At length $n$ let $D_x$ and $Q_n(x)$ be the
intercept numerator and number of odd departures of the shortcut
on the startup residue $x\bmod2^n$, as in [Translations][tv] §2.
For integer $h$ put
$$
       P_n(h)=2^{-n}\#\{(x,y)\bmod 2^n:
             Q_n(x)=Q_n(y),\ D_y-D_x=h\}.
$$
Then
$$
 \boxed{\begin{aligned}
  1-d_{\rm TV}(\mu,\mu+h/2^n)&=P_n(h),\\
  1-d_{\rm TV}(\eta,\eta+\pi(h/2^n))&=\sum_{j\in\mathbb Z}P_n(h+2^n j).
 \end{aligned}}                                                  \tag{1}
$$
Thus these distances at dyadic shifts are finite computations.

For the first identity compare two prefix pieces, whose samples
after scaling by $2^n$ are
$$
                 3^{Q_n(x)} Z+D_x+h,\qquad
                 3^{Q_n(y)} Z+D_y,\qquad Z\sim\mu .
$$
If the difference of the integer offsets is not divisible by the
smaller power of three, the trit supports are disjoint. Otherwise
divide by that power and use [AffineCoding][ac] (1)–(2). The laws
are mutually singular unless the grades and integer offsets match
exactly, when the laws are identical. Given either word there is
at most one exact match at a fixed shift since the grade and
intercept residue modulo $2^n$ determine the startup residue.
Hence the sum of the matched masses gives the overlap exactly.

For the quotient identity use the same comparison allowing a
diagonal integer shift before scaling. If there is no match for
any such shift, countably many separating sets give disjoint
supports up to null sets after projection, as in [AffineCoding][ac]
§4. Once again there is at most one matched word given either
one, now using the intercept only modulo $2^n$. This proves (1).

In particular for any fixed $k\ge0$ and integer $m$, at $h=m3^k$
the distance in the first line is **exactly** the failure
probability in [Translations][tv] (4) with cutoff $N=n$.
Indeed for a startup $x$ of grade $q$ a matching residue must be
$y\equiv x-m3^{k-q}\bmod 2^n$, by parity recovery. With the exact
binary displacement $y=x-m3^{k-q}$, matching is equivalent to
equal states and grades at $n$.

## 2. Averaging the numerator

Uniformly for $1\le u\le n$, integer $k\ge0$ and any interval
$I$ of $2^u$ consecutive integers, for all sufficiently large $n$,
$$
        \frac{1}{2^u}\sum_{m\in I}
              d_{\rm TV}(\mu,\mu+m3^k/2^n)\gg\sqrt{u/n}.           \tag{2}
$$
Together with [Translations][tv] (2) this gives the matching order
$$
 \boxed{\quad
   \frac1{2^u}\sum_{m=1}^{2^u}
     d_{\rm TV}(\mu,\mu+m3^{\lfloor n/2\rfloor}/2^n)
                      \asymp \sqrt{u/n}
           \quad(\sqrt n\le u\le n).\quad}                       \tag{3}
$$
The upper bound uses the trivial estimate if $u$ is a fixed
positive proportion of $n$. The lower bound (2) also holds on
the quotient. We give the common proof below.

## 3. Conditional ballot argument

Sample $x$ uniformly modulo $2^n$ and $m$ independently uniformly
in $I$. Put $q=Q_n(x)$ and $y=x-m3^{k-q}$ in the binary integers.
By the second line of (1), the averaged projected distance is
exactly $\Pr(Q_n(y)\ne q)$. We lower bound this probability using
a positive lead of the first arm.

Write $r=\min(u,\lfloor n/2\rfloor)$ and $l=n-r$.
Restrict to $2\sqrt n\le q-n/2\le3\sqrt n$, which has probability
bounded below by a positive constant for large $n$. Given any
such $q$, set $a=Q_r(x), b=Q_r(y)$. Conditionally on the entire
$x$, $y\bmod2^r$ is uniform because $3^{k-q}$ is an odd unit and
$m$ covers complete residue systems. Thus $b$ is independent of
$x$ with binomial law of parameters $r,1/2$. The conditional law
of $a$ given $q$ is hypergeometric. Uniformly with probability
bounded below we have
$$
       0\le a-r/2\le\sqrt r,\qquad
        H=a-b\ge c\sqrt r .
$$
For instance for large $r$ take $b-r/2$ between $-2\sqrt r$
and $-\sqrt r$. The condition on $a$ has probability bounded
below by the local binomial estimates for $a$ and $q-a$ before
conditioning, since $l\ge n/2$. For bounded $r$ use
$a=\lceil r/2\rceil,\ b=0$ and decrease $c$ if needed.

Now fix the first $r$ parities of $x$, $q$ and $m$ on this
retained event. The other $l$ signs, coding odd as $+1$ and
even as $-1$, are a uniformly ordered list with fixed sum
$$
                   T=2(q-a)-l\ge2\sqrt n .
$$
Whether the next two parities disagree is determined **before**
reading the next parity of $x$. Indeed the previous parities of
$x$ fix the same number of its low bits, thus also the low bits
of $y$. In the two current states the next common input bit has
odd coefficients, so it flips both departure parities. Hence
the count difference changes by the sign for $x$ on a predictable
disagreement and by zero otherwise.

Generate one uniform ordering of the remaining signs. Read from
its front on disagreements, and from its back on agreements.
This has the required conditional law by exchangeability of the
remaining list after each choice. The count difference stays
positive throughout if all initial partial sums of the original
ordering are greater than $-H$, since the signs used for changes
come consecutively from its front.

By reflection of the walk at $-H$, the conditional probability
of this sufficient event equals
$$
     1-\frac{\binom l{p+H}}{\binom lp},\qquad p=(l+T)/2,
$$
using zero for an invalid upper index in the bottom slot.
The ratio is at most $((l-p)/(p+1))^H\le e^{-H T/l}$ by its
product formula, so the probability is at least
$c'\sqrt{r/n}$. This proves (2), since $r\gg u$. In particular
when $u$ is of order $\sqrt n$ the power $n^{-1/4}$ in
[Translations][tv] cannot be improved uniformly over the
numerator window. No matching lower bound at a single prescribed
numerator is deduced.

## 4. Finite checks

[check_translations.py](check_translations.py) checks the connection
between the count in (1) and exact coalescence on finite grades.
It uses positive and negative shifts. The proof of equality
with the infinite-law distance uses the separation argument above.

[ac]: AffineCoding.md
[tv]: Translations.md
[sol]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
