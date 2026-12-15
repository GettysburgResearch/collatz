# What a rotating clock can predict about parity

**PROPOSED written theorem.** At a uniform date on a flat path,
let an observer see a label. The labels can have any cardinality
and their assignment may depend on the entire path. The restriction
is how the label evolves. Up to a power-small exceptional fraction,
it must follow a permutation. This includes time modulo an arbitrary
integer. A version with randomized partitions includes any fixed
fraction below one of the *leading* bits of the height.

In this setting, guessing a positive fraction of the *low* bits
has essentially the same success probability as guessing the entire
integer, up to an additive power saving. This holds also for the
parity word, or for the residue modulo any one large integer.
The power saving is small and there is no conclusion about total
variation from uniform.

The inputs are the ideal-rotation case of [PR 232, ROTATION][rot]
and elementary arithmetic. Compare [PR 238, ARC_ENTROPY][arc]
for arbitrary lags on odd paths, much shorter digit blocks and
weaker height assumptions. Here we use ordinary shortcut paths
and obtain power savings. The step from a two-date estimate to
prediction with side information is by an almost invariant
coupling of dates.

[rot]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/ROTATION.md
[arc]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/tensors/ARC_ENTROPY.md

## 1. The prediction statement

Use binary logs. Fix $a,\delta>0$ and $X=2^L\to\infty$. Take a
positive shortcut path with $P\ge X^a$ departures,
$$
        2x_{i+1}=3^{e_i}x_i+e_i,\qquad e_i=x_i\bmod 2,\qquad
        \log x_i=L+o(L)\quad(0\le i\le P)
$$
uniformly. Use the uniform date I in $[0,P)$. For now suppose a
label $D_i$ obeys $D_{i+1}=\pi(D_i)$ except at most $PX^{-a}$
times, for a permutation $\pi$ of the labels. We can ignore the
last transition. Use the notation
$$
      Z=x_I,\qquad W=Z\bmod M,\qquad D=D_I
$$
for any one integer $M\ge X^\delta$. With $p(Z\mid D)$ and
$p(W\mid D)$ denoting the conditional masses at the sampled values,
there exists $c=c(a,\delta)>0$ such that
$$
     \boxed{\quad 0\le \mathbb E[p(W\mid D)-p(Z\mid D)]
                                  \le X^{-c}.\quad}                \tag{1}
$$
All errors from $o(L)$ in the height hypothesis are absorbed by
taking the path sufficiently large. Repetitions are allowed.

Several consequences help interpret (1).

* The optimal probability of guessing W from D with a list of K
  possible values exceeds the corresponding probability for Z by
  at most $\sqrt{K X^{-c}}$. In particular, on a simple path with
  at most A active labels the W probability is at most
  $AK/P+\sqrt{K X^{-c}}$.
* We have the entropy bound in bits
  $$
      H(W\mid D)\ \ge\
       \mathbb E\min\{-\log p(Z\mid D),cL/4\}-o(1).
  $$
  On a simple path $1/p(Z\mid D)$ is the size of the observed
  label class.
* Take $M=2^m$ with $m\ge\delta L$. The same conclusions hold
  with W the length-m parity word from I. This word is in
  bijection with the low m bits. Indeed a common parity word
  produces the difference $3^q(x-y)/2^m$ at its end, with q
  the odd count, and starts congruent modulo $2^m$ give the
  same word by induction. Trajectories may simply be continued
  beyond the observed segment to define the words.

To check the list bound, for each proposed residue guess choose
the most likely integer in that class. If the class has mass p
and that integer has mass q then the contribution to the collision
difference in (1), conditionally on the label, is at least
$p^2-pq\ge (p-q)^2$. Use Cauchy on the list and then on the label
average. The reverse ordering of optimal success follows by
reducing any integer list. For entropy, with probability at least
$1-X^{-c/2}$ the two conditional masses differ by at most $X^{-c/2}$.
On this event
$$
 p(W\mid D)\le (1+X^{-c/4})\max\{p(Z\mid D), X^{-c/4}\},
$$
which gives the stated bound.

## 2. Couplings and large moduli

For fixed $d\ge1$ let $\nu$ be any joint law on d dates
$J=(J_1,\ldots,J_d)$ in $[0,P)$. Suppose advancing all dates by
one, cyclically, changes the law in total variation by at most
$X^{-a+o(1)}$. Suppose also each marginal gives the last H
dates mass at most $X^{-a+o(1)}H$ for $H\le P$. Uniform
marginals suffice.

Here is a more general estimate. Let F be a homogeneous integer
polynomial of fixed degree $r\ge1$ in d variables, with coefficient
absolute values at most B, $B\ge1$. Fix an integer
$M\ge B X^{r-1+\delta}$. Then for $V=(x_{J_i})_{i=1}^d$,
$$
      \Pr_\nu\{F(V)\ne0,\quad M\mid F(V)\}\le X^{-c}.             \tag{2}
$$
The exponent can depend also on d and r. B itself need not be
bounded. Thus for *linear* sums with fixed coefficients and any
such law, the probability of zero modulo M exceeds the probability
of ordinary equality by at most a power saving. The exclusion of
ordinary equality is essential.

### Short translates

Take $0<\beta<\min(a,\delta,1)/10$ and $H=\lfloor X^\beta\rfloor$.
Average the event over simultaneous shifts $0\le h<H$ at cost
$X^{-a+\beta+o(1)}$ in probability by the hypotheses, discarding
any starting tuple too near the end. Fix any remaining tuple j.

Put $\alpha=\log_3 2$. On the interval of shifts,
$$
    x_{j_i+h}=\frac{3^{q_i(h)}}{2^h}x_{j_i}+O(X^{\beta+o(1)}),
      \qquad q_i(h)-h\alpha=o(L),
$$
where $q_i(h)$ counts the odd steps. To see both assertions,
the ratio of the true multiplier to $3^{q_i(h)}2^{-h}$ is the
product of $1+e_t/(3x_t)$, hence $1+O(H X^{-1+o(1)})$.
Use the flat heights at both ends.

Write $u_h=\{-h\alpha\}$ and $k_i=q_i(h)-\lceil h\alpha\rceil$.
There are only $X^{o(1)}$ possible vectors k. For fixed k put
$$
              v=F((3^{k_i}x_{j_i})_i)/M .
$$
Homogeneity and the mean value bound give, on dates with
this vector,
$$
           F((x_{j_i+h})_i)/M
                     = v\,3^{r u_h}+O(X^{\beta-\delta+o(1)}).
$$
The left side in (2) must be a nonzero integer. Thus
$1/(2\cdot 3^r)\le |v|\le X^2$ for large X, and
$\|v\,3^{r u_h}\|\le X^{-\delta/2}$, where the norm is distance
to the nearest integer. We may count this last condition on
*all* shifts for each fixed k. The next paragraph bounds their
fraction by a power saving, proving (2).

### The ideal rotation estimate

For completeness, the progression $u_h$ has interval discrepancy
$O(X^{-b})$ for some $b>0$ depending on $\beta$. This follows
as in [ROTATION §1][rot] by finite Diophantine type and comparison
with a rational grid. Finite type for $\alpha$ follows from the
same lower bound on integer forms in $\log 2,\log 3$. Take $b<1$.

For $1/(2\cdot 3^r)\le |v|\le X^{b/2}$, the test is a union
of $O_r(1+|v|)$ intervals of total length $O_r(X^{-\delta/2})$
by monotonicity and the derivative bound. Discrepancy suffices.

For $X^{b/2}<|v|\le X^2$, uniformly for integers $1\le l\le X$,
$$
      \left|H^{-1}\sum_{h<H}
                 \exp(2\pi i\,l v\,3^{r u_h})\right|\ll X^{-b'}
$$
for some $b'>0$. Here are the details of the short version of
[ROTATION §§1–3][rot] in this ideal case. Write $D(w)$ for
the supremum of the same absolute average at frequency w
with an extra indicator of an interval in $u_h$.
Discrepancy and integration by parts give
$D(w)\ll_r |w|^{-1}+|w|X^{-b}$ for $|w|\ge1$.
Take $\|\ell\alpha\|\gg\ell^{-A}$ for positive integers $\ell$
and fixed $A\ge1$. Fix a small $\tau>0$ with
$2\tau<\beta/2$ and $2A\tau<b/4$. By Dirichlet choose an
integer $1\le q\le X^\tau$ with
$X^{-A\tau}\ll\|q\alpha\|\ll X^{-\tau}$.
Let $\theta$ be the signed difference of $-q\alpha$ from
the nearest integer and take $R=\lfloor X^{\tau/2}\rfloor$.

Cauchy on the R translates by $0,q,\ldots,(R-1)q$ gives
$$
       D(w)^2\le
       \max_{1\le s<R}D\big(w(3^{r s\theta}-1)\big)
                  +O_r(R^{-1}+Rq/H+X^{-\tau/2}+X^{-b}).
$$
Indeed the diagonal costs $1/R$, and extension by zeros at
the ends costs $O(Rq/H)$. In a correlation, only angles
within $O(X^{-\tau/2})$ of the circle cut can wrap. Their
fraction is bounded by discrepancy. On the rest the two
cutoffs intersect in an interval, giving the displayed
frequency exactly. Each new absolute frequency is between
constant multiples of $|w|X^{-A\tau}$ and
$|w|X^{-\tau/2}$. Starting at $|w|\le X^3$ and following
maximizers until $|w|\le X^{b/2}$ takes a bounded number of
steps, ending above $X^{b/4}$. The first estimate on D then
gives a power saving, which remains a power saving after the
bounded number of square roots. This proves the assertion.

Finally take $K=\lfloor X^{\min(\delta/4,1/2)}\rfloor$.
The nonnegative trigonometric polynomial
$K^{-2}|\sum_{0\le j<K}\exp(2\pi i j y)|^2$ is at least
$1/2$ on $\|y\|\le X^{-\delta/2}$ for large X. Its constant
coefficient is $1/K$ and its coefficients sum to one. Apply
the exponential sum estimate to its other terms.

## 3. Which observers are allowed?

Draw a label at its empirical frequency, then draw two dates
independently and uniformly in that class. These dates have
uniform marginals. A cyclic shift advances an entire partition
of dates. It changes the pair law by $O(X^{-a})$ if the
advanced labels agree with a permutation of the old labels
apart from $O(PX^{-a})$ errors.

Indeed the pair law associated with a class A has mass
$|A|/P$ and is uniform on $A\times A$. Adding or deleting
one member changes this subprobability measure in total
absolute mass by $O(1/P)$, including classes of size one.
Reassign each erroneous member once. Relabeling all classes
bijectively has no cost. Now (2) with $F(x,y)=x-y$ gives
(1), since the excess is precisely the probability of
distinct integers with the same residue in this pair law.

The argument still works if a random seed is included as
part of the observation. It suffices that the law of the
seed is invariant under some seed update and the joint
change of seed and date advances the labels up to a
permutation, with expected error fraction $X^{-a+o(1)}$.
Indeed integrate the pair laws over the seed. We can also
take any fixed number of independent dates in the observed
class and use (2) for their homogeneous tests. The
one-member estimate costs $O_d(1/P)$ in that case.

### Leading bits and time together

Suppose $0<b<1$, $Q=\lfloor X^b\rfloor$. Take a uniform
seed $\omega$ on the unit circle. Observe
$$
          \omega,\qquad
          \left\lfloor Q\{\log_3 x_I+\omega\}\right\rfloor .
$$
Advance the seed by $\alpha$ as the date advances.
The angle in braces then changes by $O(X^{-1+o(1)})$
modulo one. The average probability of crossing a cell
edge is $O(Q X^{-1+o(1)})$. Thus (1) applies, reducing a
to $\min(a,1-b)$ in the power saving. Include any other
permutation label, for example time modulo n, by taking
the product. This works even if n depends on X.

One may give the integer part of $\log_3 x_I$ as extra
information for list prediction, because its range has
$X^{o(1)}$ values. For each seed and cell these data
locate the integer in a union of at most two intervals
of length $X^{1-b+o(1)}$. Thus the ordinary leading
$\lfloor bL\rfloor$ binary digits have a list of
$X^{o(1)}$ possibilities there, including the effect of
the finitely many changes of binary exponent in each
short interval. A rule using those digits and time
modulo n can therefore be tried by a union of lists.
On a simple path its success in guessing any one fixed
residue as in §1, even with a list of $X^{o(1)}$ guesses,
is bounded by
$$
                    \frac{n X^{b+o(1)}}P+X^{-c/2+o(1)}.
$$
In particular this is power small if $n X^b\le P X^{-\epsilon}$
for some fixed $\epsilon>0$. No upper bound on the size of
an individual cell is needed.

The result permits either observer to know the whole path
before choosing a prediction rule, with the date hidden.
It does not force unpredictability once the label itself
usually identifies the date. Nor does it bound the probability
of individual bits by one half.
