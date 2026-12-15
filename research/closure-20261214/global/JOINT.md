# Fourier decay and additive smoothing on the simultaneous real and trit space

**Proposed theorem.** Use both limits of the inverse shortcut
intercept series, with iid Bernoulli-p inverse bits, where
$0<p<1/\gamma$ and $\gamma=\log_2 3$. With independent geometric
gaps $G_j$ of success parameter p, the law $\mu$ is that of
the same series read in the two completions,
$$
      (B,Z)=\sum_{j\ge1}3^{j-1}2^{-G_1-\cdots-G_j}
                                 \quad\text{in }\mathbb R\times\mathbb Z_3.
$$
The two series converge almost surely by the strong law.
Use $\xi\in\mathbb Z[1/3]/\mathbb Z$ for a trit character and
$s\in\mathbb R$. Write $e(t)=\exp(2\pi i t)$ and
$$
              \chi(s,\xi)=\mathbb E e(sB+\xi Z).
$$
Here and below trit character evaluations are taken modulo one.

For some $\delta=\delta(p)>0$,
$$
     \boxed{\displaystyle
     |\chi(s,\xi)|\ll_p
        \big(1+\log(1+|s|)+\log\operatorname{ord}(\xi)\big)^{-\delta}.}
                                                                    \tag{1}
$$
Moreover for every $A\ge0$, for sufficiently large d,
$$
  \boxed{\displaystyle
      \sum_\xi\int_{\mathbb R}
        (1+\log(1+|s|)+\log\operatorname{ord}(\xi))^A
                                  |\chi(s,\xi)|^d\,ds<\infty.}      \tag{2}
$$
In particular every sufficiently high additive convolution
power of the joint law has a bounded continuous density tending
to zero at infinity, with respect to Lebesgue times probability
Haar. The original joint law need not have such a density.
The estimate is simultaneous even where the two frequency
components are chosen to nearly cancel one another in a
finite affine prefix.

For comparison, at the **fair** parameter $p=1/2$ there
are substantially sharper estimates in
[PR 237, JOINT][j] and [INVERSE][i] on mixed characters and
[PR 238, TWO_COPIES][t] on joint sums. Here we treat biased
parameters including $p=1/3$, and seek finite exponents
without computing the optimal ones.

The decay proof is elementary. It strengthens the carry argument
of [ARCS](ARCS.md) by leaving **two windows of bits hidden**
and testing whether two different counts in those windows
can both give a sparse path. The argument for (2) additionally
uses the dyadic moment theorem [DYADIC (1)](../weights/DYADIC.md).
The use of integer carries in §2 is inspired by §2C of that
note. All bounds below through (1) are uniform on compact
subintervals of the displayed range for p.

## 1. A quantitative estimate for fixed-grade masks

Use precisely the notation of ARCS. Conditional on $k$ ones
among n bits, in forward order, let
$$
 \phi_{n,k}(x)=\mathbb E e(D_w x),\qquad
 D_w=\sum_{j<n} w_j 2^j 3^{k-q_{j+1}},\qquad q_i=\sum_{j<i}w_j,
$$
and
$$
 2^i3^{k-q_i}x=m_i+z_i,\qquad -1/2<z_i\le1/2,\qquad
                   3^{w_i} z_{i+1}=2z_i+a_i.
$$
Again $m_i$ and the labels $a_i$ are integers. Write J for
the number of jumps $a_i\ne0$. Assume $k/n$ stays in the fixed
compact interval and fix $0<\eta<1/4$. Put $H=\lfloor\eta n\rfloor$.
If x is outside the arcs
$$
      \left\|x-\frac{a}{2^b3^c}\right\|
                       \le 2^{-n+2H},\qquad b,c\le H,             \tag{3}
$$
then
$$
                       |\phi_{n,k}(x)|\ll_\eta n^{-\delta}.       \tag{4}
$$
Here the denominators have nonnegative integer exponents, a
is integral, and $\|\cdot\|$ denotes distance to the integers.
The implicit constants and exponent can also depend on the
compact interval.

Every path must have a jump in $[H,n-H)$, by the last argument
of ARCS §3. Also for any fixed $\epsilon>0$ we have
$$
 |\phi_{n,k}(x)|\le
             \Pr(J\le\epsilon\log n)+O_\epsilon(n^{-c_\epsilon}). \tag{5}
$$
For clarity, bound the absolute coefficient by the expectation
of the product of the absolute mixed-pair cosines in ARCS §2.
If there are more than $\epsilon\log n$ jumps then at least
$c\epsilon\log n$ pair-boundary phases have absolute value
at least $1/20$ for large n. Either many are left boundaries
in the first half or many are right boundaries in the second
half. In the first case expose pairs forward, in the second
backward. With exponentially small exceptions, conditional
mixed-pair probability at each selected trial is bounded
below. Thus except with probability $O_\epsilon(n^{-c_\epsilon})$
a fixed positive fraction among the first $c'\epsilon\log n$
selected trials are mixed, by binomial domination as in ARCS.
The product then pays a fixed loss on each such trial. This
proves (5).

## 2. Two scaled phases on the same string

Here is the deterministic observation for controlling the
probability in (5). On a common bit string suppose z and y
are two paths with the displayed phase equations, with
respective labels $a_i,b_i$. At some first date t on that
string with either label nonzero, suppose
$$
                     y_t=3^d z_t,\qquad d\ge n^{1/8}.             \tag{6}
$$
Use $T=\lfloor n^{1/8}/10\rfloor$ and suppose at least T
steps of the string remain starting at t. Also assume
$3^d z_{t+h}-y_{t+h}$ is integral for $0\le h\le T$. In our
application the uncentered phases are exact multiples throughout.
Assume every subinterval of length $l\ge C\log n$ there satisfies
$$
                 q\ge c l,\qquad 2^l3^{-q}\ge 2^{c l},            \tag{7}
$$
where q is its odd count and $c>0$ is fixed. Then one of
the two paths has $\gg_{c,C}\log n$ jumps on these T dates.

Write $Q_h$ for the count in the first h steps from t. The
integers $A_h$ in
$$
     3^{Q_h}z_{t+h}=2^h z_t+A_h
$$
satisfy $A_{h+1}=2A_h+3^{Q_h}a_{t+h}$. If $a_t\ne0$, then
$|z_t|\le 3^{-d}/2$ forces $w_t=1,\ a_t=\pm1$. Consequently
$A_h$ is a nonzero integer modulo three for all $h\ge1$.
Also $|A_h|\le3^{Q_h}$ for $h\le T$ by (6). A run of l
zero labels on z starting at $t+h$, $h\ge1$, therefore has
$$
                   2^l\le |A_{h+l}|\le 3^{Q_{h+l}} .
$$
If $l\ge C\log n$, (7) gives $2^{c l}\le3^h$, so $l=O(h)$.

Otherwise $b_t\ne0$. Apply the integrality hypothesis. It implies
$3^{w_t}\mid b_t$ by the first step. Thus $w_t=0$ and
$|y_t|\ge1/4$. Define
$$
                L_h=2^h3^{-Q_h}y_t-y_{t+h}.
$$
These are integers for $0\le h\le T$, since by (6)
$L_h=3^d z_{t+h}-y_{t+h}-3^{d-Q_h}A_h$.
One has $|L_h|\le2^h$ and $L_h\ne0$ for $C\log n\le h\le T$
by (7), for large n. If l zero labels of y follow date
$t+h$ starting there, $3^{Q_{h+l}-Q_h}$ divides $L_h$,
since $L_{h+l}=2^l3^{Q_h-Q_{h+l}}L_h$. Thus again
$l=O(h)$ for $h,l\ge C\log n$.

In both cases, from position $\lceil C\log n\rceil$ to T
each successive run of zeros and one jump can multiply
the position by at most a fixed constant. The same bound
holds for the last unfinished run. This proves the claimed
jump lower bound.

## 3. Hiding two windows

Choose two independent uniform starts for windows of length
$J_0=\lfloor n^{1/2}\rfloor$, one contained in the first
$\lfloor H/2\rfloor$ dates and one in the last that many
dates. For a fixed word with $J\le\epsilon\log n$, neither
window contains a jump with probability $1-o(1)$ over these
choices, since any date lies in its window with probability
$O_\eta(J_0/n)$. Hence it suffices to bound uniformly in the
window positions the probability of having so few jumps
and having none inside the windows.

Fix the windows and expose all bits **outside** them. The
two windows' total count is thus known. Except with probability
$O(n^{-2})$, this total proportion is bounded away from zero
and one and the exposed corridor between the windows obeys
(7). This follows from the sampling tails of ARCS §3 and a
union bound, taking C sufficiently large and c small. No
condition on the inner bits has yet been imposed. The possible
first-window counts have conditional maximum probability
$O(J_0^{-1/2})$ by the hypergeometric atom bound.

Call a first-window count admissible if some completion has
$J\le\epsilon\log n$ and no jumps on either window. Suppose
two such counts differ by $d\ge n^{1/8}$. On the corridor
the words are identical. At its beginning, the phases satisfy
the equality in (6) since the first window has zero labels
on both paths and the entering phase was the same. The larger
phase in absolute value corresponds to the smaller count.
At **all** dates of the corridor the uncentered real numbers
$2^i3^{k-q_i}x$ on the two paths have ratio $3^d$, in the
sense that one equals that multiple of the other. Up to the
first jump of either path the exact equality of centered
phases with this multiplier persists. That first jump occurs
by date $n-H$, as both paths have an interior jump. There
are at least T common steps remaining from it. Section 2
contradicts the chosen jump bound when $\epsilon$ is fixed
sufficiently small.

Thus the diameter of the admissible count set is less than
$n^{1/8}$. The probability in question is
$O(n^{1/8}J_0^{-1/2})+O(n^{-2})=O(n^{-1/8})$.
Averaging over positions and applying (5) proves (4).


## 4. The joint transform

For every n the affine prefix formula gives
$$
  |\chi(s,\xi)|\le\sum_{k=0}^n \pi_{n,k}
      \left|\phi_{n,k}\big(s2^{-n}+2^{-n}\xi\big)\right|,
      \qquad \pi_{n,k}=\binom nk p^k(1-p)^{n-k}.                  \tag{8}
$$
Here $2^{-n}\xi$ means division in the trit character group.
Indeed the remaining transform depends only on k after
the prefix is drawn, and has modulus at most one.

Let $\operatorname{ord}(\xi)=3^m$ and take
$n=\lceil 8(\log_2(2+|s|)+\gamma m)\rceil$. For n large
the argument in (8) is outside (3), say with $\eta=1/100$.
To check this, two distinct rational residues
$2^{-n}\xi$ and $a/(2^b3^c)$ with the indicated bounds have
distance at least $2^{-H}3^{-H-m}$ on the circle. Both the
perturbation $|s|2^{-n}$ and the arc radius are exponentially
smaller. Equality of the rational residues and membership
in the arc would force $m\le H$ and $|s|\le 2^{2H}$, contradicting
the choice of n for large n. Apply (4) on a slightly enlarged
compact interval of grades and use the exponential binomial
tail on the rest. This proves (1).

## 5. A dyadic bound for the joint frequency integral

Let d be any sufficiently large even integer for
[DYADIC (1)](../weights/DYADIC.md). We have
$$
            \pi_{n,k}^d\int_0^1|\phi_{n,k}(x)|^d\,dx
                                             \ll_p 2^{-n}.       \tag{9}
$$
In fact the left side counts the probability for d independent
Bernoulli-p words that all have grade k and their signed sum
of numerators D vanishes, with signs positive on the first
half and negative on the second. Modulo $2^n$ each D is
$-3^k$ times its source residue. Hence the event requires
equal sums of the dyadic sources modulo $2^n$. Dropping the
grade condition, these sources are independent with law
$\eta_p\bmod 2^n$ in DYADIC. Their required probability
is bounded by $C_p2^{-n}$ by orthogonality and that estimate.

Now for any integers $N,m\ge0$ use the rectangle
$|s|\le2^N,\ \operatorname{ord}(\xi)\le3^m$. Take
$n=1+N+\lceil\gamma m\rceil$. The intervals
$s2^{-n}+2^{-n}\xi$ on the circle for these characters
have disjoint interiors, by their spacing $3^{-m}$. Therefore
(8), the triangle inequality in $L^d$ and (9) give
$$
 \left(\sum_{\operatorname{ord}(\xi)\le3^m}
       \int_{|s|\le2^N}|\chi(s,\xi)|^d\,ds\right)^{1/d}
        \ \le\ \sum_{k=0}^n \pi_{n,k}
              \left(2^n\int_0^1|\phi_{n,k}|^d\right)^{1/d}
                                    \ll_p 1+n .                  \tag{10}
$$
Sum over dyadic real shells and exact trit orders. On each,
use (1) on sufficiently many additional powers to dominate
$(1+N+m)^{A+d+3}$ in the denominator. This proves (2) at
a finite exponent and all larger exponents by $|\chi|\le1$.

Finally the Fourier transform of an integer convolution power
is the corresponding power of $\chi$. Absolute inversion
gives the asserted continuous density. One can also invert
first on each finite trit quotient using ordinary real Fourier
inversion, then pass uniformly to the limit by absolute
summability. This argument involves genuine additive
convolutions of independent copies of the simultaneous law.
[check_joint.py](check_joint.py) checks both scaled carry
cases and the signed-energy comparison in (9) at small sizes.
It does not test the asymptotic bounds.
No pointwise estimate at an individual trit address, or
convergence of the critical tree series of [ATOMS](ATOMS.md),
is deduced here.


[j]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/JOINT.md
[i]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/INVERSE.md
[t]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TWO_COPIES.md
