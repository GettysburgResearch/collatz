# Uniform convergence of the quadratic harmonic series

**Proposed written theorem.** With $T,h,p$ as in
[BOUNDARY](BOUNDARY.md), including the Banach space version,
$$
 \boxed{\quad
      \sum_{x\ge1} (h(x)-p)e(\alpha x^2+\beta x)/x
       \quad\text{converges uniformly on }\mathbb R^2 .
 \quad}                                                           \tag{1}
$$
Here $e(v)=\exp(2\pi i v)$. We use the inputs of BOUNDARY.
In particular one can evaluate the solution of the disk problem
[DISK §2](DISK.md), if constructed there from a failed component,
on the whole quadratic surface, with a bound uniform in both
parameters. The theorem alone does not exclude such a solution.

The first estimate below is independent of the arithmetic mixing
inputs. It uses equality of **both** endpoint and count, and works
even when the observer knows every subsequent parity.

## 1. A bound that keeps the endpoint

Let X be large, $I\subset[X,2X)$ any interval, and put
$$
 H_X(\alpha)=\min_{q\in\mathbb Z_{>0}}\left(q+X\|q\alpha\|_{\mathbb R/\mathbb Z}\right).
$$
For the shortcut odd count $Q_t$, all $t\ge\log_2 X$, arbitrary
$\beta$ and arbitrary complex G bounded by one we have
$$
     \left|\sum_{x\in I} G(Q_t(x),T^t x)e(\alpha x^2+\beta x)\right|
                     \ll X H_X(\alpha)^{-c}                       \tag{2}
$$
for an absolute $c>0$. The proof actually requires only the first
$\lfloor(\log_2 H_X)/8\rfloor$ steps, since later data are a
function of the pair at this date. It also works for any interval
of length at most X, including at zero, with the map extended by
$T0=0$.

Write $H=H_X(\alpha)$, $l=\lfloor(\log_2 H)/8\rfloor$, $M=2^l$.
We can assume H large, and $H\ll\sqrt X$ by Dirichlet approximation.
Discard grades $r=Q_l>0.55l$ at cost $O(X M^{-c_1})$ by the
parity permutation and the binomial tail on full periods of length
M, allowing one extra full period. Fix any remaining r and set
$A=3^r\le M^{0.88}$. Over this grade, each residue $v\bmod M$
satisfies
$$
           T^l x=(Ax+c_v)/M,\qquad 0\le c_v<AM .
$$
The bound follows by adding at most $A 2^i$ for the bit at
position i. All endpoints are in a common interval containing
$O(AX/M)$ integers. Cauchy–Schwarz over them bounds the squared
sum at this grade by
$$
   O(AX/M)\sum_y
   \left|\sum_{\substack{x\in I,\ Q_l(x)=r\\T^l x=y}}
                          e(\alpha x^2+\beta x)\right|^2 .
$$
The diagonal inside costs $O(X)$. For each ordered pair of
different residues only the displacement
$d=(c_v-c_w)/A$ can give equal endpoints, and then only if d
is an integer with $0<|d|<M$ and $v+d=w\bmod M$. For every x on
that progression with $x,x+d\in I$ the endpoints then agree.
The phase difference has increment $2\alpha M d$ along the
progression, up to sign. Since $2M^2\le H/2$,
$$
                \|2\alpha M d\|\ge H/(2X).
$$
Geometric summation costs $O(X/H)$ per pair. There are at most
$M^2$ pairs, so the diagonal estimate suffices for the whole
inner second moment. Sum the resulting bounds
$O(XM^{-0.06})$ over grades. This proves (2).

For the actual mark $f=h-p$, after scaling to $|f|\le1$, use
the pair at l and replace $f(x)$ by $f(T^l x)$ on $[X,2X)$.
The error per input is $O((1+l)(X/M)^{-\kappa})$ since all visited
states are at least $X/M$. Thus (2) holds also for f, possibly
with a smaller c. For vectors one applies scalar duality.

## 2. An entire dyadic quadratic period

Let $J\ge j\ge1$, b odd and m any integer. We claim
$$
 \sum_r\left|2^{-J}\!\!\sum_{\substack{0\le x<2^J\\ Q_J(x)=r}}
                  e(bx^2/2^j+mx/2^J)\right| \ll 2^{-c_2 j}.     \tag{3}
$$
Take the supremum over arbitrary weights of modulus one at the
final grades. Repeat the proof of (2) with $X=2^J$,
$I=[0,X)$ and $l=\lfloor j/4\rfloor$, for large j. Each
off-diagonal progression would have length $2^{J-l}$ without the
restriction on $x+d$. The phase increments are nonintegral
since $1+l+v_2(d)<j$, and the sum over that length is exactly
zero. Clipping removes at most one term. Thus the second moment
still costs $O(X+M^2)=O(X)$, as required.

If $m$ is odd and $J>j$, the left side is also
$O((J-j)^{-1/2})$. Condition on the first j binary digits of x.
The quadratic phase is fixed and the remaining $J-j$ bits of
$T^j x$ are the image of the higher bits by an invertible odd
affine map. Hence the remaining phase is a primitive linear
character, to which [BOUNDARY (5)](BOUNDARY.md) applies. This
second bound also applies with $j=0$, omitting the quadratic
term. The trivial bound one always applies.

### Exact energy with the full suffix retained

Here is a stronger form and a second proof of (3).
Put $N=2^J$, $2l<j\le J$, $z=e(b/2^j)$ with b odd,
$w=e(m/N)$. On $x\bmod N$ set
$$
      L(x)=(Q_l(x),T^l x\bmod 2^{J-l}),\qquad
      F(x)=z^{x^2}w^x .
$$
The label determines the entire suffix of the length-J
parity word after l, and also the total count $Q_J$. We have
the exact identity
$$
    \boxed{\quad
       \sum_y\left|\sum_{x<N:L(x)=y} F(x)\right|^2=N.
    \quad}                                                        \tag{3a}
$$
Here and in the rest of the section a full residue sum starts
at zero. [Quadratic.lean](Quadratic.lean) proves (3a) as the
expanded pair sum, assuming the elementary unit and root
conditions on z and w. The theorem is Erasure.Quadratic.energy,
with b there denoting the **number of suffix bits**.

For clarity, translate both members of every pair in the
energy expansion by $2^l k$. Equality of their labels is
preserved in both directions since at common grade r the
endpoints increase by the same $3^r k$. The phase product
gains $z^{2^{l+1}(x-x')k}$. Its average over k modulo N
vanishes unless $2^{j-l-1}\mid x-x'$, hence $2^l\mid x-x'$.
On such a pair the higher $(J-l)$ bits of the two inputs
must also agree, since $3^r$ is invertible modulo $2^{J-l}$.
Only the diagonal survives. The proof still works if one
adjoins **any** statistic of the first l input bits to the
label, since these bits are unchanged by the translations.

For any bounded weight of modulus at most one on L, the
normalized correlation with F is thus at most
$\sqrt{(l+1)2^{-l}}$ by Cauchy–Schwarz. Taking
$l=\lfloor(j-1)/2\rfloor$ gives (3) even with arbitrary
weights on the retained suffix. The identity applies to
the complete period. The true integer endpoint beyond the
suffix bits is not part of L.

### A block of quadratic digits

For x uniform modulo N consider the top k bits Y of
$(b x^2+m x)\bmod N$, b odd, $1\le k\le J-2l$.
Adjoin to L any statistic of the first l bits with at most
D values and call the resulting label Z. In total variation,
$$
 d_{\rm TV}\big(\mathcal L(Z,Y),
          \mathcal L(Z)\otimes {\rm Unif}(\{0,\ldots,2^k-1\})\big)
                \ll (1+J)\sqrt{D(l+1)2^{k-l}} .                  \tag{3b}
$$
In particular, up to any fixed fraction strictly below one
third of all bits can be extracted with exponentially small
error when $D=1$ and l is chosen just below $(J-k)/2$.

Put $B=2^k$ and write $a_h$ for B times the normalized
Fourier coefficient at h of the first interval $[0,N/B)$
on the N-cycle. For $h\ne0$ in centered representatives,
$|a_h|\ll\min(1,B/|h|)$ by geometric summation. Also
$a_0=1$ and $a_h=0$ on all other multiples of B.
Set
$$
      u_h(y)=N^{-1}\sum_{x<N:Z(x)=y}e(h(bx^2+mx)/N).
$$
For $h$ not divisible by B, $J-v_2(h)>2l$, so (3a) gives
$\|u_h\|_2=N^{-1/2}$. By Fourier expansion the vector of
differences in joint probabilities at output bin i is
$$
        B^{-1}\sum_{r=1}^{B-1} e(-ri/B)
                         \sum_{h\equiv r\bmod B}a_h u_h.
$$
Each inner vector has norm at most $C(1+J)N^{-1/2}$ by
summing over a progression. By Parseval over i the sum of
the squared norms over bins is $O((1+J)^2/N)$.
The number of cells is at most $B D(l+1)2^{J-l}$. This
proves (3b) by Cauchy–Schwarz.

## 3. Removing a rational quadratic phase

Write a reduced rational as $a/q$, $q=s2^j$ with s odd and
$j\ge0$. Include $q=1$. For each fixed B, there exists $c_3>0$
such that whenever $u\to\infty$, $q\le u^B$ and $I$ is any
interval in $[2^u,\infty)$,
$$
 \sup_\theta\left|\sum_{x\in I} f(x)e(ax^2/q+\theta x)/x\right|
                            \ll_B q^{-c_3}.                       \tag{4}
$$
There is a short-interval version. Let $L=2^v$ tend to infinity,
$q\le v^B$, $I\subset[Y,Y+L)$ with $Y\ge L$, and let $\theta$
be arbitrary. Then
$$
    \frac1L\left|\sum_{x\in I} f(x)e(ax^2/q+\theta x)\right|
                              \ll_B q^{-c_3}.                     \tag{5}
$$
Moreover for $1\ll K\le 4v$ one has an additional bound
$O_B(K^{-c_3})$ in (5) if
$$
  \operatorname{dist}\big(\theta,(s2^{j+\lceil K^{1/8}\rceil})^{-1}
                            \mathbb Z\big)>2^{K/8}/L.             \tag{6}
$$
We can decrease $c_3$ in any of these assertions.

Split the rational quadratic into $bx^2/2^j+cx^2/s$ modulo one.
Each numerator is a unit when the denominator is nontrivial.
Expand the second factor in linear characters $e(rx/s)$,
$0\le r<s$. All coefficients have modulus $s^{-1/2}$, by
squaring the Gauss sum and summing the resulting linear characters
(the only surviving difference is zero since s is odd). Retain
the dyadic quadratic intact except when estimating errors.

Here is the approximation procedure on an octave at log size v,
or on a translated interval of length L as in (5). Use large
constants A and R and, for each r, look for a reduced
$m/2^k$, $k\ge0$, with
$$
    k\le v^{4/5},\qquad
    |\theta+r/s-m/2^k|\le 2^{-R\max(k,v^{2/5})}.                  \tag{7}
$$
If there is none, the normalized contribution of this r is
$O_{A,B,R}(v^{-A})$. Indeed expand the remaining dyadic quadratic
into linear characters (total cost at most $2^j$). Apply
[DYADIC_ARCS](DYADIC_ARCS.md) with its exponents $1/2,3/4$
and fixed R sufficiently large, taking the date a multiple of
its block length at most $v/4$ and within one block of $v/4$.
Use the estimate on each partial interval of length at least
$2^{v/2}$ after replacing f by its value at that date, at
exponentially small cost. Shorter intervals are negligible.
Any exceptional approximation yields (7) since $j=O_B(\log v)$.
Partial summation gives the harmonic version on a single octave.
Use extra powers in the estimates to pay for both expansions.

If (7) is available, choose the **least k** and put
$J=\max(j,k)$, $\beta=\theta+r/s-m/2^k$. Factor the first J
bits as in [BOUNDARY (4)](BOUNDARY.md). For the harmonic sum on
this octave, with logarithmic interval D, this gives
$$
 \sum_{l=0}^J w_l S(D-J+\gamma l,\ \beta\,2^J3^{-l})+O_A(v^{-A}),
 \qquad
 w_l=2^{-J}\!\!\sum_{\substack{0\le x<2^J\\Q_J(x)=l}}
                      e(bx^2/2^j+mx/2^k),                       \tag{8}
$$
where $S(D,\zeta)$ is the centered linear harmonic sum on D
and $\gamma=\log_2 3$. In this proof $Q_0=0$.
Use depth $\lceil\max(k,v^{2/5})\rceil$ in that estimate,
enlarging R in (7) to absorb rounding. The low phase in each
class is constant, so the derivation is unchanged. By §2,
$$
 \sum_l|w_l|\ll
  \begin{cases}
     2^{-c_2 j} & k\le j,\\
     \min(2^{-c_2 j},(k-j)^{-1/2}) & k>j.
  \end{cases}                                                     \tag{9}
$$

To sum (8) without a length loss, use integer v, allowing both
ends of D to be clipped. For each r and each reduced fraction
the octaves meeting (7) form an interval. Those on which that
fraction is selected are consecutive as well. Indeed, once
selected, it cannot be displaced by a smaller k as long as it
remains admissible, since the smaller exponents already satisfy
the size constraint and the precision test gets stricter.
Equal k admits at most one choice at any date, and the choices
for fixed k across dates are nested. Combine the main terms
over those octaves before bounding by uniform boundedness in
BOUNDARY.

Even across different r the resulting groups have summable
weights. To see this, list their distinct rational approximants
$m/2^k-r/s$ in order of increasing k. They are indeed distinct
since $0\le r<s$ and s is odd. If $k\le k'$ for two groups,
separation gives
$$
       2^{-k'}/s\le 2^{1-R\max(k,\lfloor u\rfloor^{2/5})}.
$$
We can use $v\ge\lfloor u\rfloor$ on the clipped initial octave,
adjusting B by one. Since $\log_2 s=O_B(\log u)$, for large u
the exponents after the first at least double at each step
and are much larger than j. Use the first bound $2^{-c_2 j}$
for the first group, and the geometric mean of the two bounds
in the second line of (9) thereafter. Multiplication by
$s^{-1/2}$ and summation prove (4), since A is arbitrary.

For (5) use the same separation at one v. The factorization
in (8) now uses **unweighted normalized linear sums** on
$(3^l/2^J)I$, normalized by $L_l=(3^l/2^J)L$. To justify this
directly, the image of each residue class lies on a progression
of spacing $3^l$, with a shift bounded by $3^l$. Removing the
shift costs $O(1)$ terms per class and $O(2^J|\beta|)$ in the
phase. Split into pieces of length $2^{\max(k,v^{2/5})R/3}$
with integer rounding, decreasing the R here by a fixed factor
if necessary. This length is $2^{o(v)}$. Apply the progression
input in BOUNDARY §1 to remove the spacing, freezing the
linear phase on each piece. The errors are $O_A(v^{-A})$
including end pieces, uniformly in the translation. The
remaining normalized sums are bounded absolutely. This proves
(5), including the case $J=0$ where no reduction is needed.

## 4. The extra gain for varying linear terms

First, on an interval of length at most $2^v$ with lower
endpoint at least $2^v$, for a nonzero frequency $\zeta$ with
$$
           b=\log_2(1/|\zeta|),\quad N=v-b\gg1,\quad
                                          b\ge N^{1/4},
$$
the normalized linear sum against f is $O(N^{-1/10})$.
Here normalization is by $2^v$. This is the translated version
of [BOUNDARY §4](BOUNDARY.md). For detail, remove a step as in
its (2) when $b>N^{1/4}+1$. The new interval lengths used for
normalization are multiplied by $1/2,3/2$, the frequencies by
the reciprocal factors. Restriction to one class modulo three
in the odd branch leaves coefficient $1/2$ on normalizing.
The $O(1)$ endpoint error divided by $2^v$ is harmless, and
freezing the phase on pieces of length $2^{b/3}$ gives
$O_A(b^{-A})$ error by the progression input. The parameter N
is unchanged. The same stopped walk and expected visit bound
as in BOUNDARY reduce to $b\in[N^{1/4},N^{1/4}+1]$ with total
error $O_A(N^{(1-A)/4})$. At this point use DYADIC_ARCS as
above, now with **linear** phase alone. A dyadic approximation
as in (7) has reduced exponent at least $N^{1/4}-1$, since
$v=N+O(N^{1/4})$ and the approximation is much finer than
$|\zeta|$. The unweighted version of (8) and the linear
bound in §2 prove the assertion.

For (6), in (8) any group with $k>j+\lceil K^{1/8}\rceil$
already saves $O(K^{-1/16})$ by (9). The total over groups
has a power saving by the same geometric separation, using
$K\le4v$. For the other groups, (6) implies
$|\beta|L>2^{K/8}$. The reduced frequencies $\zeta=\beta 2^J3^{-l}$
have $b\gg v^{2/5}$ by (7) and $k\le j+\lceil K^{1/8}\rceil$.
Their log number of oscillations on the new normalizing
interval is
$$
                  \log_2(L_l|\zeta|)=\log_2(L|\beta|)>K/8.
$$
This is at most v. The preceding linear estimate applies,
giving the additional bound claimed in (5).

## 5. Completing the quadratic estimate

Split the tail into octaves $X=2^u$ with integer $u\ge U$
and allow arbitrary clipping at its ends. Choose B sufficiently
large relative to c in (2). Where $H_X(\alpha)>u^B$, partial
summation and (2) give $O(u^{-2})$. Otherwise there is a
reduced rational with
$$
               q\le u^B,\qquad
               |\delta|=|\alpha-a/q|\le u^B/X .                  \tag{10}
$$
There is at most one for large u. Group all octaves satisfying
(10), using the upper bound (2) only outside these groups.
For each rational its octaves are consecutive. If different
rationals occur at $u<u'$, then $q'\ge 2^{u-1}/(q u^B)$ by
separation. Thus any fixed positive power of $1/q$ is
summable over the groups with a bound independent of U, and
the sum after the first tends uniformly to zero.

In one group let $K=\log_2(|\delta|X^2)$, taking $K=-\infty$
at zero. On the consecutive part with $K\le0$ the residual
factor $e(\delta x^2)$ has bounded total variation, so (4) and
partial summation bound that whole part by $O(q^{-c_3})$.
The same proof works through any fixed $K_0$ with constant
depending on $K_0$. For q bounded, the contribution through
$K_0$ tends uniformly to zero as $U\to\infty$, by expanding
the rational quadratic in its finitely many linear characters
and using BOUNDARY directly.

On any octave with $K\ge1$, (10) gives $K\le u+B\log_2 u$.
Partition the full octave into $P=\lceil 2^{K/2}\rceil$
equal real intervals of length $L=X/P$, so
$v=\log_2 L\ge u/3$ and $K\le4v$ for large u. On each, with
left endpoint y, the residual phase up to a constant reads
$$
             (\beta+2\delta y)x+\delta(x-y)^2 .
$$
The last factor has bounded variation. Apply (5) to arbitrary
partial intervals with B increased by one and use partial
summation, also for the reciprocal. This gives the bound
$O(q^{-c_3})$ for the octave, with $c_3$ decreased as needed.

There is a second bound $O(K^{-c_4})$ with $c_4>0$. It suffices
to consider large K and $q\le K$, by the first bound. As y
runs over the left endpoints the frequencies $\beta+2\delta y$
form a progression of spacing $\asymp1/L$ and span $O(P/L)$.
The proportion failing (6) is at most
$$
     O\left(\left(\frac1P+\frac{s2^{j+\lceil K^{1/8}\rceil}}L\right)
                                                 2^{K/8}\right).
$$
Indeed count the grid points within the expanded span and
charge $O(2^{K/8})$ positions to each. This is exponentially
small in K since $q\le K$ and $v\ge K/4$. Use the trivial
bound there and the additional power saving of §4 everywhere
else.

Take the geometric mean of the two bounds. Since K increases
by two per octave, their sum over the group is $O(q^{-c_3/2})$.
The same bound includes any transition octave. This controls
the sum over all groups after the first. For the first, a
large denominator suffices by that bound. For bounded q,
choose $K_0$ large to make the tail above $K_0$ uniformly
small, and apply the convergence through $K_0$ already proved.
This proves the uniform Cauchy condition (1).

The power saving in (2) treats polynomial oscillation visible
on pairs of equal endpoint and count. The small residual
curvatures in §5 can still be large across a full octave even
when (2) gives no saving. Their treatment is the reason for
the translated estimates and the grouping in §3.
