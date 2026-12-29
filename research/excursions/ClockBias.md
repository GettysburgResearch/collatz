# A square-sum bound for the error at individual denominators

**Explore · PROPOSED, SOURCE-QUALIFIED.** Use the notation,
continuous density input and exact flow of [Grid §1](Grid.md).
In particular $F$ is the real stationary density, $G$ the
density just after an odd update and $\pi_0(n)=G(n)$ the
probability mass on positive integers. The special initial
density $F$ of [Scan §4](Scan.md) allows a stronger conclusion
than the Cesàro theorem for general input laws.

## 1. Result

For $h\ge1$ write $\mu_h=\mathcal K_h F$. In other words, give
the rational $n/3^h$ mass $3^{-h}F(n/3^h)$ and run the deterministic
shortcut through $h$ odd departures. Retain the resulting integer.
Use the sum of absolute masses as the norm, allowing the input
measure to have mass slightly different from one. Then
$$
       \boxed{\displaystyle\sup_{H\ge1}
        \sum_{H\le h\le2H}\|\mu_h-\pi_0\|_1^2<\infty.}             \tag{1}
$$
Consequently in **any** interval of $l$ consecutive positive
indices, the mean of the norms is $O(l^{-1/2})$. Indeed, above
$l$ at most two dyadic ranges are needed for such an interval.
Below $l$ use Cauchy–Schwarz in each range and sum the geometric
series of square roots. The bound in (1) allows only $O(\eta^{-2})$
indices of error at least $\eta$ per dyadic range. It does not
alone imply convergence along every sparse sequence.

## 2. The error is the information in one waiting time

Draw a state with law $\pi_D$ and run through $D$ odd departures.
Label each step of this induced map by the remaining nominal grid
level, decreasing from $D$ to 1. Let $W_h$ count the shortcut
steps, including the odd one, for the step at level $h$. Write
$A$ for the terminal integer, of distribution $\pi_0$.

For every $1\le h\le D$ and bounded function $f$ on the positive
integers we have the exact identity
$$
          2(\mu_h-\pi_0)(f)=\mathbb E[(W_h-2)f(A)].               \tag{2}
$$
Indeed the state entering level $h$ has law $\pi_h$. For a
numerator $n$, $W_h=1+v_2(n)$ is the number of representations
$n=2^r m$ with $r\ge0$ and $m$ integral. All have the same
eventual output after $h$ odd departures when started from
$m/3^h$, since the first $r$ steps from $n/3^h$ are halvings.
Interchange sums over $m$ and $r$ and use
$$
                        \sum_{r\ge0}G(2^r x)=2F(x).
$$
This proves (2), including its factor two.

## 3. One entropy bound for many waiting times

Consider the first $b\le D/4$ induced steps. For arbitrary
real coefficients $c_h$ on these levels let $V^2=\sum c_h^2$.
For any choice of functions $|f_h|\le1$, we claim
$$
         \left|\mathbb E\sum_h c_h(W_h-2) f_h(A)\right|\le C V .
                                                                    \tag{3}
$$
There is no independence hypothesis on $A$ and the clock.
By homogeneity take $V=1$. Write $\mathcal G$ for the event
$\sum_h W_h\le D$. As in [Scan §5](Scan.md), under the marginal
law the tuples of waits on $\mathcal G$ have probabilities at
most a constant times the product geometric probabilities,
and $\Pr(\mathcal G^c)\ll e^{-cD}$. The first assertion uses
one residue class for each word of total length at most $D$.
The second sums the same bound over length-$D$ words with
fewer than $b$ odd letters. Each $W_h$ has uniformly bounded
second moment by [Grid §3](Grid.md). Hence the contribution
from $\mathcal G^c$ is $O(\sqrt D e^{-cD/2})$ by Cauchy–Schwarz.

For fixed integer $n$ put $Z_n=\sum c_h(W_h-2) f_h(n)$.
For a sufficiently small absolute $t>0$ we have
$$
                  \mathbb E \exp(\pm t\mathbf1_{\mathcal G} Z_n)
                         \le C_0
$$
uniformly in $n$. Indeed on $\mathcal G$ use domination by
independent geometrical waits $W$, for which
$\log\mathbb E e^{u(W-2)}\le C u^2$ for $|u|\le t$, and sum
the squared coefficients. On its complement the exponential
equals one. Jensen on $A=n$ gives
$$
     |\mathbb E[\mathbf1_{\mathcal G} Z_n\mid A=n]|
              \le t^{-1}\log(C_0/\pi_0(n)).
$$
Average against $\pi_0$, which has finite entropy by the
quadratic tail for its point masses. This proves (3).

For every $h$ take the sign of the signed measure
$\mu_h-\pi_0$ as $f_h$ and $c_h=\|\mu_h-\pi_0\|_1$.
Combining (2) with (3) bounds the sum of the squared norms
by a constant on this block. Cover $[H,2H]$ by a bounded
number of such descending blocks, starting each new experiment
at its own top index $D$. Handle bounded $H$ separately. This
proves (1).

## 4. A conditional strengthening of the transition

For the rational side of [Scan (1)–(2)](Scan.md) we may now
retain the **whole exact count $J$**, in total variation. More
precisely, on $q-J\ge\epsilon\sqrt k$, $|J-k/2|\le C\sqrt k$
as a subprobability measure, the law of $(J,A)$ differs by
$o(1)$ from that of the same count with an independent draw
from $\pi_0$. Indeed the rounding and conditional approximation
of Scan §4 already work uniformly for these grades. The
remaining error is bounded by the maximum binomial atom times
the sum of the norms over an interval of length $O_C(\sqrt k)$.
By §1 this part is $O_C(k^{-1/4})$. The preceding approximation
has no such claimed rate. In particular the conclusion survives
a further arbitrary selection of grades of probability bounded
below on that side.

The proof treats the information borne by a finite-entropy
endpoint. It permits that endpoint to fall in a nontrivial
basin with fixed positive probability. Excluding such mass
is exactly what the convergence problem still requires.
