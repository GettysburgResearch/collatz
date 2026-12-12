# Two choices of cuts in a translated interval

**PROPOSED written theorem with a rational scalar certificate.**
Logs are binary except for $\ln$. Set
$\gamma=\log 3,\ \alpha=1/\gamma,\ \epsilon=10^{-7}$.
Let T be the shortcut map and $q_i(x)$ count odd departures
through i steps. For every interval I of $2^L$ consecutive
positive integers,
$$
 \boxed{\displaystyle
   \#\{x\in I:\gamma q_i(x)\ge i-\epsilon L
             \text{ for }0\le i\le\lceil 1.8L\rceil\}
       \ll 2^{(1-g)L},\qquad g=.06538 .}                         \tag{1}
$$
The bound is uniform in the translation and ineffective.
It improves the exponent .065052 in
[PR 236, SMOOTHING](https://github.com/GettysburgResearch/collatz/blob/aadf648f894c52cb00cfc11c571a2c4428c708a7/research/dec12_integral_orbits/independent/SMOOTHING.md).
Under the remaining inputs of [FLOOR](FLOOR.md) the same
g works throughout that note. In particular, with
$M(x)=\min_{j\ge0}T^j x$ we obtain
$$
              \#\{1\le x\le X:M(x)\ge m\}\ll X m^{-g}.
$$
Every simple path has $O(Y^{1-g})$ states in any interval
of length Y. These estimates allow exceptional starts.

We use [SEPARATED](SEPARATED.md), which relies on the classical
S-adic Subspace Theorem, and the signed estimates of
[BIAS §§1–2](BIAS.md) and
[PR 234, CARRY_MARGIN §§1–4](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md).
The first cut is the one in
[PR 236, TRANSFERS §3](https://github.com/GettysburgResearch/collatz/blob/aadf648f894c52cb00cfc11c571a2c4428c708a7/research/dec12_integral_orbits/independent/TRANSFERS.md)
up to clipping the barrier. The new step is to choose a
middle interval against the **union** of the two outer
intervals. A rise followed by a fall inside one piece need
not increase the number of bits required to recover it.

## 1. Rate for two groups of pieces

If (1) fails, choose a sequence with limiting log count per
L at least $1-g$. Freeze all prefix grades up to $\lceil1.8L\rceil$
on a mesh of spacing $\lceil\sqrt L\rceil$, retaining the
largest class at cost $2^{o(L)}$. By linear interpolation and
subsequence selection $q_{\lfloor Lt\rfloor}(x)/L$ now tends
uniformly to a common 1-Lipschitz nondecreasing function q
on $[0,1.8]$. Write
$$
  r=q',\qquad \Delta(t)=\gamma q(t)-t\ge-\epsilon,\qquad
  f(t)=\max(0,\Delta(t)),\qquad d=f(1).
$$
Use the weight of an interval
$$
         W(a,b)=b-a+f(b)-\min_{a\le t\le b}f(t).
$$
It is between $b-a$ and $\gamma(b-a)$, continuous,
nondecreasing in b and decreasing in a. For monotonicity
in b use $f'\ge-1$ almost everywhere.

Divide the first unit interval into at most three consecutive
pieces, and group them into two classes each of total
weight $m$ (sum of W). We will use either the two pieces
of a single cut, or the middle piece against the two outer
pieces. Then $1/2\le m\le\gamma/2<.8$. Round dates down
after multiplying by L and freeze the grades and the integer
k of [SEPARATED (1)](SEPARATED.md), at logarithmic cost.
For any piece $[a,b]$ the log of its numerator, if nonzero,
is at most
$$
   \big(b-a+\Delta(b)-\min_{[a,b]}\Delta\big)L+o(L)
                     \le (W(a,b)+\epsilon)L+o(L).
$$
Indeed this bounds every summand in the numerator, and
clipping changes the rise by at most $\epsilon$.
Use $d_W=(W(a,b)+\epsilon)L$ for that piece.
For the first selected endpoint in a group we have
$W(a,b)\le b+\Delta(b)+\epsilon$ since $f\ge0$.
The only possible second selected endpoint is at 1, and
the cumulative weight m is below $.8<\gamma q(1)$.
Thus the partial sums hypothesis in SEPARATED holds with
$2\epsilon$. At depth $M=\lfloor mL\rfloor$ the two
multiplicity losses in log, **added**, are at most
$9\epsilon L+o(L)$ by SEPARATED (2).

For either parameter pair
$$
        (\beta,\lambda)=(.18795,.85745)\ \text{or}\ (.159,.875)
$$
put
$$
   D=\alpha\log\frac{1+\beta}{1-\beta},\qquad
   K=2-2\lambda-\log(1-\beta)-D .
$$
The limiting log count per L is at most
$$
                \lambda\int_0^1 h(r(t))\,dt+Km+Dd+2\epsilon,       \tag{2}
$$
where h is binary entropy. We can also average this inequality
using the same weights for $\lambda,K,D$.

To see (2), by (1) in SEPARATED the next M bits are the
triangular parity transform of a sum modulo $2^M$ of the two
group contributions and a fixed offset. The number of ones
there is at least $\alpha(m-d-\epsilon)L-o(L)$ by the barrier.
Use the function estimate CARRY_MARGIN (2), at the first pair
via BIAS. Its two input functions count tuples in their
residue bins. A function of mass N and maximum Z has
$1/\lambda$-norm at most $N^\lambda Z^{1-\lambda}$ in
counting measure. Each pair of tuples specifies at most
one x by the initial L bits. Hence clearing the factors
of two in the function estimate costs
$Km+D(d+\epsilon)$ per L in addition to the two log norms
divided by L. The error
$(D+9(1-\lambda))\epsilon$ is below $2\epsilon$.
Finally the log masses added and divided by L are bounded
above in the limit by $\int h(r)$. Indeed further subdivide
at any fixed finite mesh and use binomial counts on each
subpiece with the prescribed limiting grade fraction. The
number of choices of rounded grades costs $2^{o(L)}$ for
each fixed mesh. Refine the mesh, applying differentiation
and bounded convergence. This proves (2).

## 2. Balancing the middle against the outside

First choose s with $W(0,s)=W(s,1)$. For each $a\in[0,s]$
there is a unique $b\in[s,1]$ with
$$
                W(a,b)=W(0,a)+W(b,1).                            \tag{3}
$$
At $b=s$ the left side is at most the right side, and at
$b=1$ it is at least the right side. The difference increases
strictly in b. Thus $b=b(a)$ is continuous, from s to 1.
At some a,
$$
         \min_{[a,s]} f=\min_{[s,b]} f=:H,
$$
since initially the left minimum is 0 and finally the left
minimum is $f(s)$. Allow a piece of length zero by deleting
it. Put
$$
    u=f(a)-H,\quad v=f(b)-H,\quad w=f(s)-H,\quad
    M_0=\min_{[b,1]}f.
$$
The two choices of grouping have values of $2m-1-d$ given by
$$
  t_1=H+w-\min(H,M_0),\qquad
  t_2=H+u+v-M_0 .
$$
Use the smaller $t=\min(t_1,t_2)$ in (2), so $m=(1+d+t)/2$.
Both values are nonnegative.

Write $V_i,V_o$ for the total variation of f inside and
outside $[a,b]$ respectively, using the sum over two pieces
outside. The minima at the two sides of s give
$$
          V_i\ge u+v+2w,\qquad
          V_o\ge 2H+u+v+d-2M_0.                                  \tag{4}
$$
There are two useful cases.

* **$M_0\le H$.** Here $t=H-M_0+\min(w,u+v)$. From (4),
  $2t+d\le V_o+V_i/3$, since
  $2\min(w,u+v)\le(u+v)+(u+v+2w)/3$.
  Also (3) gives $2(b-a)=1+H+u+d-M_0-v\ge1-v$.
  The outside length is therefore at most $(1+V_i)/2$.
* **$M_0>H$.** Putting $X=M_0-H$ we have $t\le w$ and
  $t\le u+v-X$. Thus $4t+d\le V_i+V_o$ directly by (4).

The exact balance in (3) keeps the same depth for both
groups. Arbitrary breaks into three pieces would not give
the variation saving in the first case.

## 3. Scalar comparison

Define
$$
   B_\alpha=\log(\alpha/(1-\alpha)),\quad
   c=K/4,\quad b_0=K/2+D-\lambda\alpha B_\alpha,\quad
   F=\lambda h(\alpha)+K/2,\qquad A=1.03.
$$
Here $c,b_0$ are coefficients, independent of the cut dates.
For $0\le z\le .06$, $0\le r\le1$, and either parameter
choice below, use
$$
    \lambda[h(r)-h(\alpha)+B_\alpha(r-\alpha)]
                    + z|\gamma r-1|\le z^2/(4A).                \tag{5}
$$
On $r\ge .608$ this follows by the second derivative of
entropy since $\lambda\alpha^2/(2\ln(2)\cdot .608\cdot .392)>A$.
On $r<.608$ the left side is increasing by
$\lambda(B_\alpha-B_{.608})>.06\gamma$.

We have $|f'|\le|\gamma r-1|$ almost everywhere. By
$\int_0^1(r-\alpha)=\alpha\Delta(1)$ and
$d-\epsilon\le\Delta(1)\le d$, the right side of (2) is at most
$$
    F+3\epsilon + 2ct+b_0 d
        +\lambda\int_0^1 [h(r)-h(\alpha)+B_\alpha(r-\alpha)].
                                                                    \tag{6}
$$

For $M_0\le H$ use $(.18795,.85745)$ alone. We have
$0<b_0<c<.06$, so $2ct+b_0 d\le cV_o+(c/3)V_i$.
Set $z=c/3+.0005$. By (5) with coefficient c outside
and z inside, (6) is at most
$$
 F+3\epsilon+\frac{c^2+z^2}{8A}
       +\left(\frac{c^2-z^2}{8A}-.0005\right)V_i
                   <.93462.                                      \tag{7}
$$
We used the length bound in §2, and the last coefficient
is negative.

For $M_0>H$ average (2) giving the first parameter pair
weight $4/5$ and the second $1/5$. Now $c/2<b_0<.06$, so
$2ct+b_0 d\le b_0(V_i+V_o)$. Thus the upper bound is
$$
             F+3\epsilon+b_0^2/(4A)<.93462.                      \tag{8}
$$
[The rational checks](check_fold.py) verify the scalar
inequalities. Both cases contradict the putative limiting
rate. This proves (1), and the all-date consequences use
[FLOOR §1](FLOOR.md) with (1) in place of BIAS (1), since
the available $2L$ dates there include the required test.
