# A square-root test for sparse targets before a low visit

**PROPOSED written theorem.** All integers are positive.
Use $T(2u)=u,\ T(2u+1)=3u+2$, $I_i=[2^i,2^{i+1})$,
and $\Pr_X$ for a uniform start x from 1 up to X.
For any set A of integers finite or infinite write $r_A$
for the first visit date including zero, infinity on a miss.
On a hit write $y_A$ for the integer reached. Let
$$
        e_i(A)=2^{-i}\#(A\cap I_i),\qquad a_i=\sqrt{e_i(A)}.
$$
Thus the $a_i$ in this note are nonnegative numbers at most one.
In particular the estimates include finite targets that may move
with X. Let $r_{\le M}$ be the first visit to $[1,M]$.

* For $M\ge2$, uniformly over X and A,
$$
 \boxed{\displaystyle
 \Pr_X(r_A<r_{\le M})\ll
               M^{-c}+\sum_{i\ge\lfloor\log_2 M\rfloor}a_i}       \tag{1}
$$
  for an absolute $c>0$.
* If $a_i\le d_i$ for a **common nonincreasing summable**
  sequence $d_i\ge0$, then
$$
 \boxed{\displaystyle
 \lim_{M\to\infty}\sup_{X\ge2,\ A}
 \sqrt{\log X}\sum_{y\in A}\sup_{n\ge0}
     \Pr_X(r_A=n,\ y_A=y,\ r_A<r_{\le M})=0 .}                   \tag{2}
$$

For a single octave, (1) improves the dependence on the target
density from exponent $1/90$ in
[APPLICATIONS (8)](../slopes/APPLICATIONS.md) to $1/2$,
with no effort to maximize the exponent of M here.
The use of [TAIL (1)](../harmonic/TAIL.md) and the strict
rows of [VARIATION](../harmonic/VARIATION.md), including
their use of Tao's Proposition 7.3, is important. The
split of a path in APPLICATIONS and VARIATION is the same.
We charge all short final pieces **at their target octaves
together** by an integral of a function with a weak $L^2$ bound.
This gives summability at the indicated exponent.

[Windows](WINDOWS.md) shows sharpness for a common nonincreasing
envelope. [Landings](LANDINGS.md) uses (2) for a local limit
theorem including both clocks and values at the first visit.
The dependence on A enters neither through a bound on its size
nor through a last allowed date.

## 1. Mass up to the first maximum

For a binary word w, let $t=|w|$, $q=q(w)$ its number of ones,
and $\lambda_w=3^q2^{-t}$. The word has score $11t-20q$.
Call it strict if every nonempty suffix has positive score.
Call it a root if every prefix has nonpositive score.
Cut the parity word through the arrival in A at its first
maximum of the score, considering all prefixes including
the empty one. Denote the state at the cut by z.
The first piece is strict and the final piece v is a root.
On the event in (1), $z>M$. The visited states up to and
including the target are distinct. On each subpath $x'\to y'$
of this segment with word w,
$$
       x'=U y'/\lambda_w,\qquad
       U=\prod_{u\ {\rm odd\ departure}}\frac{3u}{3u+1}
                       \in[c_*,1]
$$
for an absolute $c_*>0$ by [ONE_GRADE §1](../renewal/ONE_GRADE.md).
In particular $z\le X/c_*$ since a strict word has slope
at most one.

For fixed z the last piece and the target are determined,
since the first visit from z must be the specified one.
So imposing a date of arrival imposes a single duration
for the first piece. Put $L=\log_2 X$. Uniformly for $z\in I_k$
with $z\le X/c_*$, the following are bounds for the probability
of a simple strict path to z, allowing length zero,
$$
 \begin{split}
       &O(1/z) &&\text{over all durations},\\
       &O\left(1/(z\sqrt{1+(L-k)_+})\right)
                                      &&\text{at any fixed duration}.
 \end{split}                                                       \tag{3}
$$
To check them, use $L^*(m,g;z)$ of VARIATION §2, the
sum of $\lambda_w$ over all strict words of duration m
and grade g legal at z. Legality means a single congruence
on z modulo $3^g$, and the starting integer is unique for
each word. By VARIATION (5),
$$
 L^*(m,g;z)\ll_D(1+m)^{-1/2}
      \left(1+\frac{|g-m/2|}{\sqrt{1+m}}\right)^{-D}
$$
for every D. Indeed iteration convolves the initial atom
and errors of sum norm $O_N((1+j)^{-N})$ at time j with
binomials. For $j\le m/2$ apply the binomial point bound
with Gaussian tails, allowing a factor $O_D((1+j)^D)$
for a center change of at most $j+1$. For the other j
take N arbitrarily large. This is also the strict-row bound
of [MOMENTS (4)](../renewal/MOMENTS.md).

Write $H=\log_2(X/z),\ \gamma=\log_2 3,\ \mu=1-\gamma/2$.
For fixed m the probability in (3) is at most
$$
    \frac1z\sum_{g:\, m-\gamma g\le H+C}
                  2^{m-\gamma g-H}L^*(m,g;z),\qquad
                         C=\log_2(1/c_*).
$$
Indeed $x'\le X$ forces this truncation on the strict word
from the original start. The weights are geometric away
from the upper cutoff of $m-\gamma g$. By the preceding
bound this is at most
$$
  \frac{O_D(1)}{z\sqrt{1+m}}
          \left(1+\frac{|\mu m-H|}{\sqrt{1+m}}\right)^{-D}.
$$
To see the polynomial decay, the difference $\mu m-H$
is the sum of $\gamma(g-m/2)$ and $m-\gamma g-H$.
Absorb powers of the latter in the geometric weights.
Taking the supremum or summing over m yields (3) since
$H\ge-C$ and $H=L-k+O(1)$. For summation with large H,
on $m\asymp H$ use the width $O(\sqrt H)$ about $H/\mu$,
and outside a sufficiently large such range use the
polynomial decay with $D>4$.

## 2. Charging the last piece

First consider (1). For $z\in I_k$ and $|v|\ge k/4$
the initial $\lfloor k/4\rfloor$ departures from z have
odd count at least $11\lfloor k/4\rfloor/20$. On this octave
the parity period and the binomial tail bound give
$O(2^k e^{-c_1 k})$ possible z. By (3) these cost
$O(M^{-c})$ in total.

If $|v|<k/4$ and y is the landing in $I_i$, then
$i\ge k-|v|$ and $|v|\le i/3$ since each step retains at
least half the input. For each y and word v ending at y
there is at most one z, and $1/z\le\lambda_v/(c_* y)$.
Hence the cost of this case on target octave i is at most
$$
 O(2^{-i}) \sum_{y\in A\cap I_i} J_{\lfloor i/3\rfloor}(y),
 \qquad J_r(y)=
       \sum_{\substack{v\ {\rm legal\ root\ at}\ y\\ |v|\le r}}
                                     \lambda_v.                  \tag{4}
$$
By [VARIATION (8),(11)](../harmonic/VARIATION.md) on
the ternary units $J_r\ll D$, the limiting density there.
On nonunits only the empty root occurs. Thus for ternary
Haar probability m, [TAIL (1)](../harmonic/TAIL.md) gives
$$
                 m\{J_r>u\}\ll u^{-2}\qquad(u>0)
$$
uniformly in r. The row in (4) has period at most
$3^{\lfloor i/3\rfloor}\le 2^i$ and the same tail bound on
the ordinary octave with a factor of at most two.
Integrating the lesser of $e_i(A)$ and $O(u^{-2})$ over
$u>0$ proves that (4) is $O(a_i)$. This proves (1).

## 3. Keeping a single date per target

Choose the date separately for each y. By (3) we must now
sum the costs for z with the extra factor
$$
        w_L(k)=\sqrt{(1+L)/(1+(L-k)_+)},\qquad k\le L+C.
$$
This is at most $\sqrt{1+k}$. Discard $|v|>D\log(2+k)$
for sufficiently large D, at total cost tending to zero
with M uniformly in L. Indeed repeat the long-piece bound
of §2 at prefix length $\lfloor D\log(2+k)\rfloor$ for
large k, making its cost before the extra factor at most
$O((1+k)^{-4})$.

Otherwise $|i-k|\le D'\log(2+i)$ for an absolute $D'$,
since a step changes the octave by at most one. The charge
(4) is still valid before the extra factor. We need only
sum over $i\ge\lfloor\log_2 M\rfloor$. For $i\le L/2$
the extra factor is bounded, giving a tail of $\sum_i d_i$.
For the remaining i write
$$
 W(i)=\max\{w_L(k): |i-k|\le D'\log(2+i),\ k\le L+C\},
$$
using zero for the empty maximum. Here $i\le L+O(\log(2+L))$
when $W(i)>0$, and
$$
                 \sum_{i>L/2} W(i)\ll 1+L.
$$
Indeed within $O(\log(2+L))$ of L use $\sqrt{1+L}$.
Farther below L use $O(\sqrt{(1+L)/(1+L-i)})$ and sum.
Thus the second cost is $O((1+L)d_{\lfloor L/2\rfloor})$,
tending to zero as $L\to\infty$ by monotonicity and
summability. Here L tends to infinity necessarily on a
nonempty event since $z>M$ and $z\le X/c_*$. This proves (2).
