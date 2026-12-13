# Reading scattered trits and parity words on the same trajectory

**PROPOSED, written theorem.** Use the positive shortcut map
$T(x)=(3^b x+b)/2$ with $b=x\bmod2$. Write $q_t(x)$ for its count
of odd departures before t. All logarithms are binary and
$\gamma=\log 3$.

Let $N\to\infty$. Consider any family of positive starts x with
$$
                \max_{t\le N}|\gamma q_t(x)-t|=o(N)                 \tag{1}
$$
uniformly. The starting integers can have arbitrary common translation
and any fixed number of free bands of ternary digits. More precisely,
let
$$
 x=x_*+\sum_{i=1}^b 3^{a_i}u_i,\quad
 0\le u_i<M_i,\quad M_i\le3^{a_{i+1}-a_i}\ (i<b),\qquad
 L=\sum_i\log M_i.
$$
Here $a_i\ge0$ are increasing integers of size $O(N)$, $M_i$ are
positive integers, b is bounded and $x_*$ is integral. Allow
truncation of each free band. In addition, prescribe the parities
on any bounded number of disjoint time intervals of total length R
in $[0,N)$. Put $K=(L-R)_+$. If $N\ge R+20K/11$ then
$$
      \boxed{\quad\#\{x\text{ satisfying all tests}\}
                           \le 2^{0.910709 K+o(N)}.\quad}          \tag{2}
$$
In particular $N\ge2L$ suffices. Uniform sublinear terms are
understood along any sequence with the stated bounds. This
includes zero or one free band and $R=0$. The onset is ineffective.

For example, given all but L bits' worth of trits in the allowed
bands, any R bits of future parity in the allowed intervals reduce
the effective width from L to $(L-R)_+$. The times need not be
initial or consecutive. In particular when $R\ge L$ the entire
family has subexponential size, still possibly nonempty. For a
family of size $2^{sL+o(L)}$ with $N\asymp L$, the result gives a
lower bound
$$
          sL-0.910709(L-h)_+-o(L)                                 \tag{3}
$$
on the min-entropy of a joint reading of h bits' worth of trits and
parities, under uniform sampling from that family. Here the
original bands have full ternary lengths, the trits are read in
a bounded number of subbands, and $N\ge2L$. Min-entropy is minus
the logarithm of the largest atom probability. Formula (3)
follows by applying (2) to each fibre.

The argument extends [PR 237, GAPS](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/tensor/GAPS.md).
The differences of the launch coordinates enter the same
Subspace Theorem calculation as the parity intercepts, but at
nonnegative powers of three. We keep fixed observations out of the
collision counts altogether. The new numerical exponent uses
[the exact modular moment](MOMENT.md).

## 1. Separation with free trit bands

We use the S-unit inequality in
[PR 237, SEPARATED (4)](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/slopes/SEPARATED.md),
a written consequence there of the classical rational Subspace
Theorem. More precisely, take a bounded number of nonzero rationals
$w_i$ with denominators supported at 2 and 3 and logarithmic
heights $O(N)$, without a nonempty vanishing subsum. At $p=2,3$,
$$
 \left|\sum_i w_i\right|_p\ge
 2^{-o(N)}\max_i |w_i|_p\,\prod_i R_0(w_i)^{-1},\qquad
 R_0(w)=\prod_{\ell>3\ {\rm prime}}\ell^{v_\ell(w)}.                \tag{4}
$$
We use this statement as an input, including its subspace
qualification and not an effective or moving-dimension version.

Partition the time axis into a bounded number of intervals, fixing
their grades. On an interval j of length $l_j$ starting at $s_j$,
put $r_j=q_{s_j+l_j}$. Write $c_j=-2^{s_j}3^{-r_j}$, reduced
modulo $2^N$ when needed. By (1),
$\gamma r_j=s_j+l_j+o(N)$. For any subset J of intervals with
$$
                        L+\sum_{j\in J}l_j\le N+o(N),
$$
a given residue
$$
         \sum_i 3^{a_i}v_i+\sum_{j\in J} c_j t_j\bmod 2^N           \tag{5}
$$
has at most $2^{o(N)}$ representations with integers
$|v_i|\ll M_i$ and $|t_j|\le2^{l_j+o(N)}$.

To prove this, fix a small $\zeta>0$. Bin each coordinate
of log-width h (either $\log M_i$ or $l_j$) into consecutive
groups of at most $\lfloor2^{(h-\zeta N)_+}\rfloor$ integers.
The number of products of bins is $2^{O(\zeta N)+o(N)}$, where
the constant may depend on the bounded numbers of intervals and
bands. Compare two representations in the same product, writing
$z_i,w_j$ for their differences. The nonzero terms $3^{a_i}z_i$
have distinct 3-orders because $|z_i|<M_i$. They have no zero
subsum. The nonzero terms $c_jw_j$ have distinct 2-orders in
$[s_j,s_j+l_j)$, so the same holds for them.

If a nonempty subset of changed time intervals ends at j, (4) at
three gives for its sum a 3-adic norm at least
$$
    2^{-o(N)}\frac{3^{r_j}}{\prod |w_h|}
            \ge 2^{\zeta N-o(N)} .
$$
Indeed $R_0(w_j)\le |w_j|\,|w_j|_3$ cancels the possible loss
from the last term. The sum of the log-widths of this subset is
at most $s_j+l_j$, and the last changed interval saves $\zeta N$.
The norm exceeds one, so no sum of launch terms can cancel it.
Consequently there is no nonempty zero subsum in the combined
list. If no launch coordinate changes, distinct 2-orders already
rule out a change in (5). Otherwise apply (4) at two, using a
changed launch coordinate for the lower bound on the maximum.
The loss from its 2-order cancels against its outside factor,
and we obtain
$$
        \left|\sum_i 3^{a_i}z_i+\sum_{j\in J} c_j w_j\right|_2
               \ge 2^{-o(N)}/\Big(\prod |z_i|\prod |w_j|\Big)
               \ge 2^{-N+\zeta N-o(N)} .
$$
Products here omit zeros. This contradicts equality of (5).
Thus each bin contributes at most once for large N. Letting
$\zeta$ decrease proves the claim. With excess log-width $E\ge0$
the same bound is $2^{E+o(N)}$, by shortening the bins by an
additional total of E bits spread arbitrarily over their widths.

## 2. Fixed and omitted dates

Fix small $\delta>0$. The prescribed intervals form one part
of the partition. Divide the other dates into pieces of length
at most $\delta N$, with $O(1+1/\delta)$ pieces, and freeze
their grades. There are polynomially many classes at fixed
$\delta$. For each such piece j, let $D_j$ be its affine
intercept, so $2^{l_j}T^{l_j}y=3^{q_{l_j}(y)}y+D_j$ on the
specified local word. From (1) every suffix has log multiplier
$o(N)$, whence
$$
                         0\le D_j\le 2^{l_j+o(N)} .
$$
Indeed the additive term at each odd step is $1/2$ multiplied
by the remaining suffix multiplier. We may take local lists of
words satisfying this height test and having the prescribed
grade, dropping other dependencies. Different words in each
list give distinct intercepts by the parity bijection.
The launch congruence is
$$
                 \sum_j c_jD_j-\sum_i3^{a_i}u_i=x_*\bmod2^N.
                                                                    \tag{6}
$$
Terms on prescribed dates are fixed and moved to the right.
If $K=0$, the total unknown log-width is $N-R+L\le N$.
The separation assertion proves (2) in this case.

Assume $K>0$. From unprescribed dates retain pieces of total
length $20K/11+O(\delta N)$ grouped into twenty parts of length
$K/11+O(\delta N)$ each. This is possible by cutting the free list
at the nearest piece boundaries to those multiples of $K/11$.
Empty parts are permitted. Write A and B for the two groups
of ten parts, G for the remaining free pieces, and write $l(J)$
for the total length in a collection J. The number of parts is
constant independently of $\delta$.

For $J=A,B$ form the counting measure $\rho_J$ on $\mathbb Z/2^N$
of
$$
        \sum_{j\in J}c_jD_j+
        \sum_{j\in G}c_j v_j-\sum_i3^{a_i}u'_i ,
$$
over the J lists and independent integer intervals for the extra
variables. Use $0\le u'_i<2M_i$, and for each omitted piece j
use $0\le v_j<2H_j$ with an integer $H_j=2^{l_j+o(N)}$ exceeding
all its intercepts. Reflect just the extra terms of $\rho_B$,
which translates the counting measure and preserves its second
norm. Every actual start contributes at least $2^{L+l(G)+o(N)}$
tuples to the convolution at the residue on the right of (6),
since each extra difference can equal its actual value in at least
$M_i$ or $H_j$ ways. Contributions are disjoint because the launch
differences determine x. Consequently the count in the class is
at most
$$
        2^{-L-l(G)+o(N)}\sqrt{E_A E_B},\qquad
                  E_J=\sum_z\rho_J(z)^2 .                          \tag{7}
$$

## 3. Summing collisions

A collision fixes one homogeneous congruence of the type (5)
on the differences of the extra variables and the J intercepts.
Fix all intercept differences on one of the ten parts F of J.
The remaining unknown log-width is
$$
             L+l(G)+l(J\setminus F)=N+O(\delta N).
$$
This uses $K=L-R$. Hence there are at most
$2^{O(\delta N)+o(N)}$ choices of the remaining differences by
§1. The implicit constant on the $\delta N$ term is absolute
since it comes from at most twenty boundary roundings.
Once all differences are fixed, extra variable pairs cost at
most $2^{L+l(G)+o(N)}$ choices.

Put $P_j(t)=\#\{(D,D'):D-D'=t\}$ on the jth local list.
Apply Hölder with exponent ten to the sum over difference tuples
of the product of the ten functions
$\prod_{j\in F}P_j(t_j)$, one per part F. Each tenth power sums
to at most $2^{O(\delta N)+o(N)}\prod_{j\in F}\sum_tP_j(t)^{10}$
by the separation just proved. By [MOMENT (4)](MOMENT.md),
using $\gamma q_{l_j}-l_j=o(N)$ locally, we get
$$
 \log E_J\le L+l(G)+(-9/10+2B_0)l(J)+O(\delta N)+o(N),
                  \qquad B_0<0.95088985 ,
$$
where $B_0$ is the scalar B of that note. Substituting in (7)
leaves
$$
    \left(1-\frac{20}{11}(1-B_0)\right)K+O(\delta N)+o(N).
$$
Sum over the polynomially many frozen classes, then let $\delta$
decrease. This proves (2).

**Scope.** A long stay among states with
$\max\log x_j-\min\log x_j=o(N)$ and distinct states implies (1)
by telescoping and the harmonic sum. The estimates do not
require this sufficient condition. They do require the indicated
heterogeneous digit bands to be bounded in number before the
limit. No extrapolation to all parity constraints or to arbitrary
rapid growth is used. A positive count of one survives every
bound here.
