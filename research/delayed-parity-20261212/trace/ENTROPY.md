# Square-root Fourier entropy of Collatz parity

**PROPOSED written theorem.** Use the shortcut $T(2x)=x$,
$T(2x+1)=3x+2$ and the number $Q_j$ of odd departures before
date j. For **arbitrary** complex phases $|b_q|=1$, put
$$
       f_{j,b}(x)=b_{Q_j(x)}(-1)^{T^j x},\qquad
       p_{j,b}(h)=|\widehat f_{j,b}(h)|^2,\quad
           h\bmod 2^{j+1}
$$
with the uniform Fourier normalization of [TERMINAL](TERMINAL.md).
This is a probability by Parseval. Write $\mathsf H$ for Shannon
entropy in bits. Uniformly over b,
$$
           \boxed{\displaystyle
                      \mathsf H(p_{n,b})\asymp\sqrt n .}          \tag{1}
$$
The conclusion includes the ordinary parity sign and holds
also for the probabilities
$$
 \rho_n(h)=\sum_q |M_{n,q}(h)|^2,\qquad
 \omega_n(h,q)=|M_{n,q}(h)|^2,\qquad
 \nu_n(r)=\sum_q |M_{n,q}(3^q r)|^2                              \tag{2}
$$
of [MASS](MASS.md). In particular the consistent measures
$\nu_n$ determine a probability on $\mathbb Z_2^\times$
of Hausdorff dimension zero.

There is one list, independent of b, of at most
$2^{O(\epsilon^{-1}\sqrt n)}$ frequencies carrying at least
$1-\epsilon$ of every $p_{n,b}$ and of $\rho_n$.
Thus the sign can be approximated to root mean square error
$\sqrt\epsilon$ on its full period by retaining only frequencies
on this list. Even a small fixed error in this norm does not
control the average on a particular very short interval.
Also the entropy estimate by itself gives no matching lower
bound on the length of a list for a given error.

**Inputs.** We use the translated-pair estimates in
[FUSION (1)–(2)](../probe/FUSION.md), including its stated
dependencies, and the divergence of displacement capacity in
[PR 230, LOGCAPACITY (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/LOGCAPACITY.md).
Compare [PR 232, DYADIC_SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/DYADIC_SPECTRUM.md)
for a dimension-zero conclusion on the circle for the
limiting displacement spectrum. Here we estimate the finite
Fourier probability of each terminal sign. Neither
[SEPARATION](SEPARATION.md) nor the moment estimates of
[MOMENTS](MOMENTS.md) are needed in the proof of (1).

## 1. Two translation estimates

Write $a_j(h)=h/2^{j+1}\bmod1$. For p equal to $p_{j,b}$ or
$\rho_j$, define
$$
       D_j(c;p)=\sum_h p(h)(1-\cos(2\pi c a_j(h))).
$$
This is one minus the real part of the autocorrelation at
translation c, averaged over independent uniform phases b
when using $\rho_j$. Let
$$
        H(c)=\lim_j\mathbb E_X|Q_j(X+c)-Q_j(X)|
$$
for binary Haar X. We need
$$
 \begin{split}
       D_j(c;p)&\ll\sqrt{(1+\log(1+|c|))/(j+1)},\\
       \sqrt j\,D_j(c;p)&\longrightarrow 2H(c)/\sqrt\pi
                               \qquad(c\text{ fixed}).           \tag{3}
 \end{split}
$$
Both estimates are uniform in the phases. Indeed once the
grades and states have fused the translated product equals
one. For the first assertion bound the loss by twice the
probability of no fusion. Use FUSION (2) and
$H(c)\ll\sqrt{1+\log(1+|c|)}$ for sufficiently small log
height relative to j, and otherwise the trivial bound.
For the second assertion, on no fusion use FUSION (1)
with one next bit. Its comparison law makes the two bits
independent fair conditional on the grades, so even with
the phases the signed product contributes $o(j^{-1/2})$.
Together with the survival probability this proves (3).
The zero displacement is immediate.

For each integer $s\ge1$ we therefore have
$$
       \Pr_{h\sim p}\{\|a_j(h)\|\ge 2^{-s}\}
                          \ll\sqrt{(1+s)/(j+1)} .                \tag{4}
$$
Indeed average (3) over $1\le c\le 2^{s+1}$. On the event
in question the geometric average of the exponentials has
magnitude at most $1/4$, and the integrand is nonnegative
everywhere. Here $\|\cdot\|$ denotes distance to an integer.

## 2. The frequency under projection

Use $b^+_q=b_{q+1}$ and let $\tau$ multiply the frequency by
three. With reduction from modulus $2^{j+2}$ to $2^{j+1}$,
$$
       \operatorname{proj} p_{j+1,b}
                 =\tfrac12(p_{j,b}+\tau_*p_{j,b^+}),\qquad
       \operatorname{proj}\rho_{j+1}
                 =\tfrac12(\rho_j+\tau_*\rho_j).                 \tag{5}
$$
For the first formula split the transform between even and
odd inputs $2x,2x+1$. The respective functions of x are
$f_{j,b}(x)$ and $f_{j,b^+}(3x+2)$. The odd input phase
changes sign between the two lifts, so that the cross terms
cancel in the sum of squares. The odd substitution multiplies
the frequency by three. Average in independent uniform
phases for the second formula.

In particular we may couple centered integer frequencies
$h_0,\ldots,h_n$ with
$$
            h_{j+1}\equiv 3^{e_j}h_j\pmod{2^{j+1}},
                         \qquad e_j\in\{0,1\}.                    \tag{6}
$$
The final law can be either $p_{n,b}$ or $\rho_n$, and at
each j the marginal is a mixture of laws of the same type,
so (4) holds throughout. To construct the coupling for
$p_{j+1,b}$, choose a fair e, recursively generate frequencies
through j with phase vector shifted by e entries, reduce
$3^e h_j$ and use the conditional lift of $p_{j+1,b}$ over
that residue. Equation (5) ensures the stated law. The same
construction works for $\rho$. We make no independence
assumption on the e's given the observed frequencies.

## 3. A code on intervals of dates

For $0\le i<i+l\le n$ call the interval good if for some
integer $0\le d\le l$,
$$
                          h_{i+l}=3^d h_i                         \tag{7}
$$
as centered integers. We claim
$$
            \Pr\{\text{interval is bad}\}
                         \ll\min(1,\sqrt{l/(i+1)}).               \tag{8}
$$
By (6) the congruence modulo $2^{i+1}$ holds with
$d=\sum_{i\le j<i+l}e_j$. If
$\|a_i(h_i)\|<2^{-2l-2}$ and
$\|a_{i+l}(h_{i+l})\|<2^{-l-2}$ then each integer
in (7) has magnitude strictly less than $2^{i+1}/4$,
so the congruence implies equality. Apply (4) at the
two endpoints. We need no assertion at intermediate dates.

Cover the n steps in order by intervals of decreasing
power-of-two lengths given by the binary expansion of n.
On each interval use the following code, starting with
$h_0$ known since it is odd modulo two.

* Write one bit to indicate good or bad. If good, write d
  in $\lceil\log_2(l+1)\rceil$ bits.
* For a bad nonsingleton encode the two halves successively.
  For a bad singleton give $e_i$ and the lift bit in (6).

This is a prefix-free code for the descriptions at fixed n.
The decoder knows the lengths and the initial frequency of
each new interval. It recovers $h_n$, even if many
descriptions give the same result. The decoding list uses
no phases.

At any dyadic length l there is at most one top interval
of that length. Other intervals visited must have a bad
parent of length $2l$. All possible parents of that length
are disjoint and aligned to multiples of $2l$. Summing (8)
over these possible parents gives
$$
                  O\left(\sum_{0\le k\le n/(2l)}(1+k)^{-1/2}
                     \right)=O(\sqrt{n/l}).
$$
Therefore the expected description length is at most
$$
        O\left(\sum_{a\ge0:\ 2^a\le n}
                     (1+a)\sqrt{n/2^a}\right)=O(\sqrt n).
$$
By the source coding inequality this bounds the entropy of
$h_n$. All descriptions through a constant times
$\sqrt n/\epsilon$ bits give the claimed common list by
Markov's inequality. This multiscale step removes the
logarithmic loss from listing individual bad dates.

## 4. A matching entropy increment

By PR 230 cited above, $H(3^k)$ is unbounded as $k\to\infty$.
Fix an integer c with $H(3c)\ne H(c)$ by considering consecutive
powers. For $p=p_{j,b}$, $p'=\tau_*p_{j,b^+}$, compare the
two distributions by the randomized binary test with success
probability $(1-\cos(2\pi c a_j(h)))/2$ at h. The two success
probabilities are, by (3),
$$
               \frac{H(c)+o(1)}{\sqrt{\pi j}},\qquad
               \frac{H(3c)+o(1)}{\sqrt{\pi j}} .
$$
The same conclusion holds for $p=\rho_j$, $p'=\tau_*\rho_j$.
The entropy gain
$$
      \mathsf H((p+p')/2)
           -\tfrac12(\mathsf H(p)+\mathsf H(p'))
$$
is the mutual information of a fair choice of distribution
and the sampled frequency. It can only decrease on performing
the binary test. Its value on the two binary laws is
$\gg j^{-1/2}$ uniformly. Indeed binary entropy at u is
$-u\log_2 u+u/\log 2+O(u^2)$ near zero, with a natural log
in the denominator. The linear terms cancel exactly and
strict convexity of $x\log_2 x$ gives a positive limiting
coefficient at scale $j^{-1/2}$ since the two constants
differ.

Projection cannot raise entropy and $\tau$ is a permutation.
Thus (5) gives, for all sufficiently large j,
$$
   \inf_b\mathsf H(p_{j+1,b})\ \ge\
               \inf_b\mathsf H(p_{j,b})+c_0/\sqrt j
$$
with $c_0>0$, and the analogous inequality for $\rho$.
Summing proves (1) and the same order for $\rho_n$.
Adjoining q changes the entropy by at most $\log_2(n+1)$.
The change $(h,q)\mapsto(3^{-q}h,q)$ is bijective, and
forgetting q again costs at most $\log_2(n+1)$. This proves
the remaining estimates in (2).

Finally take the measure on binary units given by
[MASS (3)](MASS.md). At $n=2^k$, its mass on cylinders of
probability less than $2^{-n^{3/4}}$ is $O(n^{-1/4})$ by
the entropy bound. This is summable in k. Almost every
point is thus eventually in the union of at most
$2^{n^{3/4}}$ cylinders of diameter $2^{-(n+1)}$ at these
levels. Their liminf has Hausdorff dimension zero, proving
the last assertion.
