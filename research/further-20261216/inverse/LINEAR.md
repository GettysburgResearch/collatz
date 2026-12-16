# A single random position per row with a linear clock

**Proposed theorem using an earlier Fourier bound.** We give a short
way of getting logarithmic cost on the modulus in [Routing](ROUTING.md).
This cost was already obtained in [PR 215][p] and [PR 231][l].
The point here is that a box with one independent exponent in each
of a sequence of disjoint constant-length intervals suffices. We can
hold the intervals fixed after choosing them. To compare, the
elementary argument of [Fixed](FIXED.md) prescribes consecutive
intervals in advance and gives a weaker range without the irrationality
measure in [PR 231, Lifts][f].

There is an absolute integer $L$ such that for every $A>0$ we can
choose $c>0$ as follows. For every sufficiently large $n$, every
positive odd $d\le e^{cn}$, and every $b_*\ge0$, there are integers
$$
 b_1=b_*,\qquad b_{j+1}-b_j\in\{L,L+1\}
$$
whose consecutive differences can be chosen independently of $b_*$.
One can prescribe the number of increments of size $L+1$ to be
$\lfloor(n-1)/2\rfloor$. With independent uniform $r_j$ in
$\{0,\ldots,L-1\}$, put
$$
                Y=\sum_{j=1}^n 3^{n-j}2^{b_j+r_j},\qquad M=3^n d .
$$
Simultaneously for every $a$ prime to three,
$$
      \Pr(Y\equiv a\bmod M)=\frac3{2M}\big(1+O_A(n^{-A})\big).
                                                                    \tag{1}
$$
In fact all but $O_A(n^{-A})$ of the balanced clock strings work,
where the fraction is for each specified $d$. The estimate is
relative even when $M$ is exponential in $n$.

## 1. A comparison for lift weights

Use [Fixed §2](FIXED.md) at $\delta=1/2$ to choose $L$.
That section uses no restrictions on shifts. For a prescribed
starting prefix $h\bmod 3d$ and any clocks, the total of
$e^{-W/2}$ over its lifts through n rows is thus bounded by a
constant. Here $x_j,\phi,w_j,W$ are as in Fixed §1 with the new
$b_j$. Increments $\ell_j=b_{j+1}-b_j$ are now initially independent
fair choices of $L,L+1$. Given $x_j$ and $\ell_j$, passing to
the three extensions of the frequency is equivalent to passing
to the three distinct solutions of
$$
                      3x_{j+1}=2^{\ell_j}x_j\bmod1 .
$$
Indeed the frequencies in the next row differ by unit multiples
of a third after scaling. These phases lie in $[-1/2,1/2)$ and
never equal a half-integer, since the denominators are odd.

For the reference probability on lifts take $0<\epsilon<
1/(4(2^{L+1}+3))$. Use uniform lifts for $|x_j|>\epsilon$.
At $|x_j|\le\epsilon$ use probability $1-x_j^2$ for the
zero-carry lift and $x_j^2/2$ for each other lift. Let $p$ be
the product of the probabilities through the lift into row
$n-1$, multiplied by $1/3$ for the last lift. This change of
the final factor is harmless for the count
$G=\#\{j\le n:|x_j|>\epsilon\}$ in the following sense. Under
the reference law through **all** rows the count would differ
by at most one in a coupling agreeing through row $n-1$.
For a nonzero initial prefix all phases are nonzero since $d$
is odd. Uniformly in those paths,
$$
                   -\log p+G\le C_L(1+W).                       \tag{2}
$$

In fact $w(x)=-\log\phi(x)\gg_L |x|^2$ by the first two
summands of the phase average, so the uniform choices, good
vertices and zero-carry costs satisfy (2). If $j\le n-2$,
$|x_j|\le\epsilon$ and the lift has nonzero carry, then
$x_{j+2}$ lies within $O_L(|x_j|)$ on the circle of a
primitive ninth root phase $a/9$, $3\nmid a$. This follows by
substituting the two transitions, since the first carry is
$\pm1$. At that phase $\phi=0$ because the powers of two are
uniform among the units modulo nine. Lipschitz continuity gives
$-\log |x_j|\le w_{j+2}+O_L(1)$. The number of such jumps
is at most $G$ since each next phase is outside the small
interval. This proves (2), with the last lift costing a constant.

## 2. Interpolation

For fixed starting prefix and clocks, Hölder and (2) give
$$
       \sum_{\rm lifts} e^{-W}
        \ll_L\left(\sum_{\rm lifts}p\, e^{-G}\right)^\sigma ,
                  \qquad 0<\sigma<1                                 \tag{3}
$$
for a small fixed $\sigma$. Indeed dominate the summand by
a constant times $(p\,e^{-G})^\sigma(e^{-W/2})^{1-\sigma}$,
using $\sigma C_L+(1-\sigma)/2\le1$, then use Fixed §2.
We need a stronger conclusion than applying (3) separately
to exponentially many starting numerators.

For this purpose use the **run cost** in [Lifts §§3–4][f].
We spell out precisely what is used to avoid a power loss
in the modulus. For a path put
$$
      V=G+\sum_B\log(1+|B|),
$$
where $B$ runs over the maximal runs of vertices with
$|x_i|\le\epsilon$ in $I=[1,\lfloor n/2\rfloor]$.
This is the quantity called $W$ in Lifts. The estimate (6) there gives, uniformly at
each nonzero starting fraction $b/(3d)$,
$$
                \mathbb E_p\exp(\tau V-G)\ll n^C                 \tag{4}
$$
for some fixed $\tau>0,C$. The expectation includes the
independent clocks. The assumed lift probability bound at black
vertices holds by construction, and clocks and lifts are sampled
in the required order. The change on the very last lift costs at
most a factor $e$ since the test interval ends before row n.
The arithmetic input to this estimate is the finite irrationality
type of $\log_2 3$.

Take (3) with the extra factor $\exp(\sigma\tau V)$ inside
the left sum and $\exp(\tau V)$ inside the right sum. Its proof
is identical. Average over the clocks and use concavity and (4).
Thus at each initial numerator,
$$
             \mathbb E_{\rm clocks}\sum_{\rm lifts}
                       e^{\sigma\tau V-W}\ll n^{C\sigma}.        \tag{5}
$$

Here are the details of summing (5). Choose a large fixed J.
Inside the test interval take J disjoint consecutive windows
$[i,j]$ of length $\gg_J n$ with
$$
               (2^L/3)^{j-i}> 2(3d)3^{i-1}.
$$
Start at a sufficiently small fixed fraction of n and increase
the endpoints geometrically, ending by $\lfloor n/2\rfloor$,
as in Lifts §4. This works on decreasing $c=c(J)>0$.
The phase mesh at $i$ is $1/(3^i d)$. The clock sum through
$i-1$, the lengths and internal clock sums of the black runs,
and the clocks and carries of all edges outside the interiors
of those runs determine the starting numerator. In fact the
phase difference expands by at least $2^L/3$ per step for two
paths with that description, comparing at run boundaries.
Consequently the phases at i must agree. The initial clock sum
then recovers the numerator at row one, since two is a unit.
A window cannot consist entirely of black vertices by expansion
and nonvanishing at i.

The number of such descriptions of local cost at most $u$
is $O_L(n\exp(C_L u))$, uniformly over the windows. Encode the
initial clock sum in $O_L(n)$ choices, each good site at
constant cost and each length and internal clock sum with
$O_L(\log(1+l))$ bits by self-delimiting binary codes. A run
meets at most two windows and each window costs at least
$\log(1+c_J n)$ for some $c_J>0$. Hence
$V\ge (J/2)\log(1+c_J n)$ and if $m\le V<m+1$, some window
has cost at most $2(m+1)/J$. Across **all** clock and lift
paths in this shell there are at most
$O_L(J n \exp(2C_L(m+1)/J))$ possible initial numerators.
Use (5) for each and sum over m. Taking J large depending on
$A$ proves
$$
      \mathbb E_{\rm clocks}
           \sum_{h\not\equiv0\bmod 3d} e^{-W(h)}\ll_A n^{-2A-2}.
$$
Conditioning the clock count at its central value costs
$O(\sqrt n)$ by the binomial formula. Markov gives the claimed
exceptional fraction. The omitted frequencies are treated as
in Fixed §1, proving (1) by Fourier inversion. A common additive
shift in the $b_j$ permutes frequencies since $M$ is odd.

## 3. Exact arbitrary halving budget

In [Routing §5](ROUTING.md), choose $b=\max(1,v_2(D))$ and
$d=3^b D/2^{v_2(D)}$. Use $b_*=2b$, $n\asymp 1+\log D$
sufficiently large for (1), $q=n+b$ and $H_0=2b+n(L+1)$.
Its low-bit construction and inverse congruence give the
stated steering conclusion for all $H\ge H_0$, with
$q,H_0\ll1+\log D$. The upper exponent intervals need only be
disjoint and ordered. All starts are ordinary positive integers,
and the target, residue and surplus clock can be selected
after the box. Large surplus can be placed in the first
inverse gap. The lower bound by counting in Fixed §5 matches
the order in $\log D$.

[p]: https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md
[l]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LOGARITHMIC.md
[f]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LIFTS.md
