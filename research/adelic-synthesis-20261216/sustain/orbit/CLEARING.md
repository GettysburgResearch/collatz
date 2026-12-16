# Clearing the ternary denominator in an affine pair

**Proposed elementary derivation and extension.** At integer intercept
the upper tail below is [Lyapunov Weaver 124, Lemma 2][W124], building
on the work of David Leen and Said Duran cited there. We give a
self-contained proof using a decomposition of the walk into successive
unit descents and a fresh trial at a count tie. This also allows
intercepts with a denominator supported at three.

## 1. The estimate

Let $X$ be Haar on $\mathbb Z_2$. Use the shortcut with arms
$X,Y=3^gX+c$ of initial grades $0,g$ for a nonnegative integer $g$.
Each arm increments its grade at each odd step. Let $G_t$ be the signed
grade difference, second minus first, and let $\tau$ be the first date
of simultaneous agreement in value and grade.

Suppose $c\in\mathbb Z[1/3]$ with denominator dividing $3^P$, $P\ge0$.
With $V=|c|/3^g$ in the real absolute value,
$$
 \boxed{\quad
   \Pr(\tau>n)\ll
       \frac{1+g+\sqrt{P+\log(2+V)}}{\sqrt{1+n}},
   \qquad
   \sup_n\mathbb E|G_n|
           \ll 1+g+\sqrt{P+\log(2+V)} .
 \quad}                                                         \tag{1}
$$
In particular the displacement capacity $K(D)$ of
[Triangles](TRIANGLES.md) is finite exactly on $\mathbb Z[1/3]$
among the binary integers. Finiteness follows here. For the converse
a merger forces the rational denominator condition by the two affine
words, while finite capacity forces a merger almost surely as in
Triangles §5.

## 2. First tie from positive gap

Both next parities are predictable permutations of the same fair bit
in the unread quotient. This holds after all finite stopping histories.
Thus $G_t$ is a martingale, and at the mixed steps where the parities
differ it takes simple symmetric walk steps. If the current absolute
gap is $k>0$, the higher arm is $3^k Z+b$ for the lower Haar arm $Z$
and a binary integral intercept $b$. A shared run of length $r$ needs
$$
                   (3^k-1)Z+b\equiv0\pmod{2^r}
$$
since equal parity words of length $r$ mean congruence modulo $2^r$.
This last fact follows by induction from the odd slope on the unread
bits. Hence the mean wait including the next mixed step is bounded by
$2+v_2(3^k-1)\le4+v_2(k)$, by repeated squaring. The sign at that
step remains fair, independently of its wait.

Write $S$ for the first grade tie starting at gap $g$, allowing $S=0$.
For every integer $n\ge1$,
$$
                        \mathbb E\min(S,n)\ll g\sqrt n .        \tag{2}
$$
To see this, split the descent into stages from height $a+1$ to the
first visit to $a$, for $a=g-1,\ldots,0$. All such visits occur almost
surely by recurrence of the mixed walk and the finite waits. In a
stage, the probability of being at height $a+k$ after $j$ mixed steps
without having ended is
$$
       \psi_j(k-1)-\psi_j(k+1)
             \ll k(j+1)^{-3/2}e^{-c_1 k^2/(j+1)},\qquad k\ge1 ,
$$
by reflection, the consecutive-binomial ratio and Stirling, where
$\psi_j$ is the unrestricted walk mass from zero. To bound the
duration of each stage truncated at $n$, sum the conditional mean
waits up to $n$ mixed steps or the end of that stage. Combine stages
using, for integer $R\ge1$,
$$
       \sum_{a=0}^{g-1}\sum_{1\le k\le R}(4+v_2(a+k))
           \le4gR+\min(g,R)\sum_{i\le g+R}v_2(i)\le6gR .
$$
The last sum is at most $g+R$ by counting multiples of powers of two.
Splitting $k$ at $\sqrt{j+1}$ and then into doubling ranges gives
$O(g/\sqrt{j+1})$ for the combined mean waits at index $j$.
Summation proves (2). This argument also proves the single excursion
tail used in [Branching](BRANCHING.md).

## 3. A tie with small expected residual height

Put $L=1+g+P+\log(2+|c|)$. Use a large fixed absolute $A$ and stop
at the first time $U\ge\lceil A L\rceil$ at which the second arm has
made at least $P$ odd steps. Then $\mathbb E U\le\lceil A L\rceil+2P$
by the fair parity stream, and
$\mathbb E|G_U|\le g+\sqrt{\mathbb E U}$ by the bounded martingale
increments, first truncating $U$. Let $\sigma$ be the first grade
tie at or after $U$. Equations (2) and
$\min(u,n)\le\sqrt{un}$ give
$$
                  \mathbb E\min(\sigma,n)
                              \ll (g+\sqrt L)\sqrt n .           \tag{3}
$$
In particular $\mathbb E\log(2+\sigma)\ll\log(2+L)$ by summing
the tail $\min(1,C(g+\sqrt L)/\sqrt n)$ on doubling scales.

At $\sigma$ write $d$ for the difference of the endpoint states.
If $M_t=3^{p_t(Y)}2^{-t}$ and $R_t^1,R_t^2$ are the intrinsic
affine corrections on the two arms, then
$$
             d=cM_\sigma+R_\sigma^2-R_\sigma^1\in\mathbb Z .
$$
Here the superscripts on $R$ label the arms. The slopes on $X$
are equal at the tie. All remaining terms are dyadic rationals,
since $p_\sigma(Y)\ge P$, and the result is binary integral. The
future pair therefore has the shift form with ordinary difference
$d$ and a fresh Haar first state.

The square-root multiplier mean is
$r=(1+\sqrt3)/(2\sqrt2)<1$. On either arm the affine update gives
$\sup_t\mathbb E\sqrt{R_t^i}\ll1$ by geometric summation. Also
$\mathbb E\sqrt{|c| M_t}=\sqrt{|c|}r^t\le1$ for $t\ge A L$,
taking $A$ sufficiently large. The random variable
$$
         Z=\sup_{t\ge\lceil A L\rceil}
            \frac{\sqrt{|c|M_t}+\sqrt{R_t^1}+\sqrt{R_t^2}}{(1+t)^2}
$$
has bounded expectation by summation. Since
$\sqrt{|d|}\le Z(1+\sigma)^2$, we have
$$
                 \mathbb E\log(2+|d|)\ll\log(2+L).              \tag{4}
$$
This step uses a bound on all deterministic dates before passing to
the random tie.

## 4. A finite trial for the remaining ordinary shifts

Now take $g=P=0,\ c=D\in\mathbb Z\setminus\{0\}$. There is a
positive probability for each such $D$ of merger in at most
$C\log(2+|D|)$ steps. By interchanging arms it suffices to take
$D>0$. At every tie choose the following binary prefixes, each of
positive conditional probability, writing $x$ for the first state.

* If $D$ is even, take $x$ even. The difference becomes $D/2$.
* If $D\equiv3\bmod4$, take $x\equiv2\bmod4$. The two words are
  $01,10$ in chronological order and the new difference is
  $(3D-1)/4$.
* If $D\equiv1\bmod4$ and $D>1$, take $x\equiv1\bmod4$. The words
  are $10,01$ and the new difference is $(3D+1)/4$.
* For $D=1$ use $x\equiv4\bmod8$. The steps from $4$ and $5$
  lead in three shortcuts to $2$ with one odd step each. Both
  terminal states change by the same amount on every lift.

At $D\ge2$ each ratio is at most $7/8$. Increase the fixed $A$
of §3 to allow all the trials by time $U$ for ordinary shifts.

Let
$$
             W(D)=\mathbf1_{D\ne0}\big(B+\sqrt{\log(2+|D|)}\big)
$$
for a sufficiently large fixed $B$. With the fresh difference of
§3 there is a constant $\eta>0$ such that for $D\ne0$,
$$
                  \mathbb E W(d)\le W(D)-\eta\sqrt L .          \tag{5}
$$
For all sufficiently large $|D|$, (4) and Jensen give this even
using $B$ as an upper bound on the constant part of $W(d)$.
For the finitely many remaining shifts there is a fixed positive
minimum probability of $d=0$ by the explicit trials, so increasing
$B$ suffices.

Induct on the integer $n\ge1$ to prove
$\mathbb E\min(\tau,n)\le C_2 W(D)\sqrt n$ from an ordinary shift,
including the trivial shift zero. Charge $\min(\sigma,n)$ first
and, on $\sigma<n$, apply the induction hypothesis to the new
shift with $n-\sigma$ dates. By (3) and (5) the sum is at most
$$
           C_3\sqrt L\sqrt n+C_2\sqrt n\,\mathbb E W(d)
                             \le C_2\sqrt n W(D)
$$
for $C_2$ sufficiently large. This also covers $n=1$ since
$\sigma\ge1$. The same induction gives
$\mathbb E|G_n|\le C_4W(D)$. In this case the absolute gap
through $n\wedge\sigma$ has expectation at most $\sqrt{\lceil AL\rceil}$
because $U=\lceil AL\rceil$ and until the first subsequent tie
the absolute gap has zero conditional drift. Then use (5) as before.

## 5. General intercept

For arbitrary $g,c,P$ use §3 once. Apply the ordinary shift result
conditionally at $\sigma$, using (4), (3), and
$\mathbb E|G_{n\wedge\sigma}|\le g+\sqrt{\mathbb E U}$.
For the last bound first stop at $n\wedge U$ and use zero drift
from $U$ up to $\sigma$ when $U<n$. This gives
$$
       \mathbb E\min(\tau,n)\ll(g+\sqrt L)\sqrt n,\qquad
       \mathbb E|G_n|\ll g+\sqrt L .
$$
Now $\log(2+|c|)\le g\log3+\log(2+V)$. The truncated first moment
bounds the survival probability upon division by $n$, proving (1).

For example the special rationals $D=(4/3)^j$ have
$K(D)\ll(1+j)^{1/4}$. After $2j$ shared steps the displacement is
$3^{A-j}$ for $A\sim\operatorname{Bin}(2j,1/2)$. Apply (1) at that
displacement and average, using $\mathbb E|A-j|\ll\sqrt j$.
A lower exponent above $1/4$ in terms of height for all rational
displacements is therefore impossible. An ordinary integer
restriction could lead to a different result.

[W124]: https://rstation.ai/problems/collatz/papers/124/v1
