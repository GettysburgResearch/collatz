# How a divisor weight can retain the full Collatz component law

**PROPOSED written theorem.** Use $T(2v)=v,\ T(2v+1)=3v+2$
on positive integers. A mark is a fixed bounded function f
with natural mean $d(f)$ and $f(Tv)=f(v)$ above a fixed
cutoff. A component means equivalence under meeting at
possibly different dates. We use the source-qualified
dynamical inputs of [PRIMES](../slopes/PRIMES.md) and
[CURVES](../slopes/CURVES.md) and the ordinary component
densities in [APPLICATIONS](../slopes/APPLICATIONS.md).
The arithmetic estimates in [BILINEAR](BILINEAR.md)
and [LOCAL](LOCAL.md) are additional inputs proved in
this folder.

## 1. A transfer test for general sparse measures

Let $I\subset(0,\infty)$ be a fixed compact interval of
positive length. Let $w_N(n)\ge0$ be supported on the
integers in $NI$. Assume the following bounds, uniform in
the indicated intervals, classes and frequencies, with
$L=\log N$.

1. For all fixed sufficiently small $\eta>0$ every interval
   of length $\lfloor N^\eta\rfloor$ has mass $O_\eta(N^\eta)$.
2. For $m=\lfloor(\log_2 N)/4\rfloor$, each class modulo $2^m$
   has mass $O(N/2^m)$.
3. For every sufficiently small fixed $\kappa>0$, every
   fixed $\epsilon>0$ and $H=N^{1-\kappa+o(1)}$, there
   is $b>0$ such that on all intervals J of length at most H
   $$
       \left|\sum_{n\in J} w_N(n)e(\beta n)\right|
                        \ll HN^{-b}
           \qquad(N^{-1+4\kappa}\le|\beta|\le N^{-\epsilon}).     \tag{1}
   $$

Use a fixed finite family of positive integer inputs
$$
    x_j(n)=a_j n+c_{j,N}\asymp N\quad(n\in NI)
$$
with fixed nonzero signed integer slopes $a_j$, and
integer translates $c_{j,N}$. Assume $a_j/a_l$ lies
outside $2^{\mathbb Z}3^{\mathbb Z}$ for $j\ne l$.
Then for fixed marks $f_j$ of means $d_j$,
$$
       \boxed{\displaystyle
         \sum_n w_N(n)\left(\prod_j f_j(x_j(n))-\prod_j d_j\right)
                            =o(N).}                               \tag{2}
$$
No lower bound on the mass of $w_N$ is needed. In the
case of component labels this is convergence in sum norm
after dividing the mass by N. Indeed the total weight is
$O(N)$ and one first retains a finite set having arbitrarily
high ordinary mass. This uses countable additivity, as cited
in APPLICATIONS.

One may also require a whole block of marks of the same
type on each arm. For any fixed $D\ge0$ the component labels
of every $x_j(n)+h,\ |h|\le D$, agree with that of $x_j(n)$
outside a set of weight $o(N)$. This is agreement on all
the indicated inputs at once.

## 2. Proof of the transfer

For a fixed shift u with $|u|\le C N^\eta$, compare
$x_j(n)$ and $x_j(n)+u$. They remain above all fixed
mark cutoffs through m steps. Their equality of both
state and odd count by m is determined by $x_j(n)\bmod 2^m$.
Each such residue of $x_j(n)$ has weight $O_{a_j}(N/2^m)$
by condition 2, since multiplication by $a_j$ has bounded
kernel. The uniform-input counted fusion bound
[PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
therefore gives a total failure weight
$$
                     \ll N\frac{1+\sqrt{\log(2+|u|)}}{\sqrt m}.
                                                                    \tag{3}
$$
For negative shifts use the shifted start and $-u$.
Taking bounded u proves the block statement. For U
independent uniform on $0,\ldots,\lfloor N^\eta\rfloor-1$,
replacing each $x_j(n)$ by $x_j(n+U)$ costs
$O(\sqrt\eta)+o(1)$ in (2) divided by N, using (3) with
$u=a_j U$. The implied constant here is independent of
small $\eta$.

For fixed $\eta$ the resulting density
$W(v)=\mathbb E_U w_N(v-U)$ is bounded by $C_\eta$ by
condition 1. Its mass outside $NI$ is $o(N)$. It still
satisfies (1) by shifting the test interval before
averaging. We specify how this gives the precise inputs of
[PRIMES §§3–4](../slopes/PRIMES.md#3-restoring-the-deleted-time).
This is needed since the density of a mark on the entire
interval would not alone justify replacing the sample.

Take a sequence $\kappa_j=\kappa_0 8^{-j}$ in the allowed
range. At each j use the dyadic H- and F-cells and averaging
operator S of [PRIME_GRIDS §3](../slopes/PRIME_GRIDS.md#3-using-many-possible-scales-only-to-pick-one),
so $H=N^{1-\kappa_j+o(1)}$, $F=N^{1-6\kappa_j+o(1)}$,
and S averages over $\lfloor N^{1-5\kappa_j}\rfloor$
consecutive translates. With $E_H$ denoting the H-cell
average, use the corrected density
$$
               W^\circ=4C_\eta+1+W-SW+E_H W
$$
on complete H-cells in $NI$. Boundedness and orthogonality
on the nested disjoint scale ranges give, on an extracted
subsequence,
$$
          \lim_{j\to\infty}\limsup_N
                       N^{-1}\|SW-E_HW\|_{\ell^1}=0 .
$$
This is exactly PRIME_GRIDS (3)–(5), whose only input for
this step is boundedness on a support of length $O(N)$.

For fixed j there is **no exceptional date** here.
Use [CURVES (4)](../slopes/CURVES.md#1-separating-frequencies-at-different-dates)
on any compact time set $K\subset(0,(1-\kappa_j)/\nu)$,
$\nu=\log 2-\tfrac12\log3$, with scalar column 1 and
denominator 1. It gives
$$
              N^{-1+\kappa_j+\rho/2}\le|\beta|
                              \le N^{-\nu\min K/2}
$$
for all the tested nonzero frequencies, with
$\rho=1-\kappa_j-\nu\max K>0$. Use the same arbitrarily
small enlargement of the frequency rows and sufficiently
small fixed total duration of disjoint short time blocks
as there. On each H-cell, the constant terms in
$W^\circ$ therefore give a power saving after dividing by H.
For $W-SW$ and $|\beta|<N^{-1+4\kappa_j}$ the averaging
difference gives $O_\eta(N^{-\kappa_j})$ plus
$O_\eta(N^{1-5\kappa_j}/H)$ from the endpoints. At the
remaining frequencies apply (1) to W and its translates
using $\epsilon=\nu\min K/2$. These savings are uniform
in the number of time blocks for fixed K. Reduce their
total duration as in [PRIME_GRIDS §4](../slopes/PRIME_GRIDS.md#4-the-grid-law-for-the-corrected-weights)
to sum these bounds in the Fejér smoothing. This supplies
its grid law (6) conditionally on each complete H-cell.
The lower bound $W^\circ\ge1$ permits normalization.

For clarity on a negative $a_j$, such as in $3N-n$,
we use the signed extension in CURVES §§3–5. At a single
prospective date the row in CURVES (7) is $3^e a_j$.
After removing $u=v_2(a_j)$ low bits its row becomes the
signed odd integer $3^{e+Q_u}a_j 2^{-u}$. No two such
rows have ratio in $3^{\mathbb Z}$, so
[PAIR_KERNEL (1)](../slopes/PAIR_KERNEL.md) applies directly.
The order, carry and tightness comparisons from PR 230
are applied to individual positive integer marginals,
where the law is dominated by a constant times the
uniform integer law, regardless of orientation.
At the landing in CURVES §5, replacing the parameter by
$z=\lfloor3^{q_0}2^{-t_{\max}}x_j(v)\rfloor$ uses
$|a_j|$ for the multiplicity bound. The resulting candidate
slopes in z are the positive $2^a3^b$ there. The final
circle density estimate uses the absolute derivative of
$\log_2 x_j(v)$, comparable to $1/N$ for either sign.
No signed version of the positive-slope statement in
PR 230 on its own is assumed.

Now the argument of PRIMES §§3–4 applies to this law with
fixed linear templates, the grid just obtained, and upper
and lower bounds for $W^\circ$ independent of j. More
explicitly, the marginal domination on integers required
for the orbit order, carry and tightness estimates follows
from the bounded density and fixed nonzero slopes. On each
fixed K the short pieces obey the same conditional grid
estimate, so the low-degree extension to the full grade maps
and the Gaussian landing comparison there have the same
inputs. No internal interval needs to be deleted. The
final squared error is dominated by a constant depending
on $\eta$ times the uniform-input error, which tends to
zero as $\kappa_j\downarrow0$ after the limit in N.
This gives [PRIMES (6)](../slopes/PRIMES.md#3-restoring-the-deleted-time)
with $G=\prod f_j(x_j)-\prod d_j$. Remove the constant
background by CURVES (3), remove the correction in $\ell^1$,
and restore omitted endpoints at cost $o(N)$ for each
fixed j. Since the W average no longer depends on j, it
is $o(N)$ on the subsequence. Every starting subsequence
admits this extraction. Finally let $\eta\downarrow0$
in (3). This proves (2).

## 3. Smooth Selberg weights meet this test

Take distinct fixed integer translates $h_1,\ldots,h_k$,
$k\ge2$, and
$$
    \nu_N(n)=
       \left(\sum_{j=1}^J c_j\prod_{i=1}^k
                           \lambda_{F_{ji}}(n+h_i)\right)^2,
       \qquad
       W_0=\prod_{p\le\log\log\log N} p ,
$$
where $c_j$ are fixed real numbers and the finitely many
$F_{ji}$ are fixed real smooth functions as in
[LOCAL](LOCAL.md). Let $s_{ji}$ be the supremum of the
support of $F_{ji}$, setting it to zero for the zero
function. Require
$$
        \sum_i s_{ji}<\theta/2,\qquad
    s_{ji}<\sigma,\qquad 2\theta+\sigma<1.                          \tag{4}
$$
Let $P(n)=\prod_i(n+h_i)$. On $NI$ take
$$
   w_N(n)= (\log N)^k \nu_N(n)\,\mathbf1_{(P(n),W_0)=1}
               \times
                   \begin{cases}
                      1,\quad\text{or}\\
                      \mathbf1_{n+h_l\ \mathrm{prime}}
                                         \quad(1\le l\le k).
                   \end{cases}
$$
Then (2) holds for each such weight. We may instead use the
last indicator multiplied by $\log(n+h_l)/\log N$. The
fixed progression restriction on n modulo $W_0$ may be
narrowed to any subset of the allowed classes.

Indeed conditions 1 and 2 follow from LOCAL (1).
For condition 3, expand the divisor sums. Each term has a
squarefree modulus d given by the lcm of the divisors and
$W_0=N^{o(1)}$. By (4) it is below $N^\theta$ for large N,
with all prime factors at most $N^\sigma$. Each d has only
$N^{o(1)}$ decompositions, including the $W_0$ classes.
For the version without a tested prime use [BILINEAR (1)](BILINEAR.md)
with the constant sequence. In the situations involving
$W_0$ we may always first split out its $N^{o(1)}$ individual
classes, since each permits just one residue at each
$p\mid W_0$.

For the log-weighted prime version write $v=n+h_l$.
On primes, $\lambda_{F_{jl}}(v)=F_{jl}(0)$ for all large N.
At every $p\mid d$ outside $W_0$ the allowed residues of v
are among $h_l-h_i$ for $i\ne l$, all nonzero modulo p
for large N. At primes of $W_0$ they are units by the
restriction. Thus BILINEAR (1) applies, with coefficient
losses $N^{o(1)}$ and only a constant phase from the
translation. This gives (1). Partial summation on subintervals
also gives it with the prime indicator, or one can use
$\log(n+h_l)/\log N=1+O(1/\log N)$ to transfer (2) directly.

Knowledge of global averages of the unmarked weights is
separate from (2). In particular (2) does not give a lower
bound for the weight with *two* specific prime indicators.

## 4. Whole intervals at once

The block assertion in §1 holds simultaneously for all offsets
$|h|\le D_N$ with $\log(2+D_N)=o(\sqrt{\log N})$.
In fact for each arm there is an event of complementary
weight
$$
            \ll N\frac{1+\log(2+D_N)}{\sqrt{\log N}}              \tag{5}
$$
on which all the starts $x_j(n)+h$ agree in both states
and odd counts by date $m=\lfloor(\log_2 N)/4\rfloor$.
Apply [PR 222, MIXED_AFFINE_FAMILIES (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
with common slope 1, offsets $-D_N,\ldots,D_N$, exponent
$1/2$ and center zero. Its initial grade range is zero and
its log weight is $O(1+\log(2+D_N))$. The event is a union
of residue classes modulo $2^m$, so condition 2 gives (5).

At the same cost, for $h_0=\lfloor\log(2+D_N)\rfloor$, also
include **all** the starts
$$
       2^a3^b x_j(n)+r,\qquad 0\le a,b\le h_0,\qquad
                                           0\le r<2^a3^b .
$$
By the proof of MIXED_AFFINE_FAMILIES (2), after a steps
from each of these starts the family has slopes powers of
three with exponents at most $2h_0$ and offsets
$\exp(O(h_0))$ in magnitude. Include them in the same
application of (1). The states now agree at the respective
dates $a+m$, taking $a=0$ for the original interval.
All these positive integer trajectories stay above any
fixed cutoff through those dates by halving alone.

In (5), taking $D_N=\lfloor\exp(c\sqrt{\log N})\rfloor$
costs $O(c)+o(1)$ after normalization by N, with a constant
independent of $0<c<1$. This suffices to retain a strictly
positive normalized lower bound on a selected event by
taking c small in terms of that bound.
