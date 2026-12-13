# The factor of three and the size of a Fourier frequency

**PROPOSED written theorem.** Use the shortcut T,
$E_n(x)=2(T^nx\bmod2)-1$, and grade $Q_n(x)$ counting
odd departures in n steps. For $P=2^{n+1}$ write
$\widehat f(h)=P^{-1}\sum_{x\bmod P}f(x)e(-hx/P)$.
Consider either probability law
$$
 \begin{array}{ll}
   \text{ordinary}&\Pr(h)=|\widehat E_n(h)|^2,\\
   \text{grade retained}&
     \Pr(q,h)=|\widehat{\mathbf1_{Q_n=q}E_n}(h)|^2 .
 \end{array}
$$
Only odd h occur, and we take **centered integer representatives**
$-P/2\le h<P/2$ before factoring h. Put
$\gamma=\log_2 3$, $\mu=1-\gamma/2$, $\lambda=\gamma/\mu$,
$$
  U=\frac{-\log_2(|h|/P)}{\mu n},\qquad V=\frac{2v_3(h)}n .
$$

**Bulk law.** For either measure,
$$
       \boxed{\displaystyle
             (U,V)\Longrightarrow (L,L),\qquad
      \Pr(L\ge t)=\frac2\pi\arccos\sqrt t\quad(0\le t\le1).}       \tag{1}
$$
In fact for some $\delta>0$,
$\Pr(|U-V|>n^{-\delta})\ll n^{-\delta}$.
In particular the cofactor $h/3^{v_3(h)}$ has binary
logarithmic size $n-2v_3(h)+O(n^{1-\delta})$ in absolute
value outside a set of probability $O(n^{-\delta})$.

**Joint transition at the end of the arcsine range.** Write
$$
       A=\frac{n/2-v_3(h)}{\sqrt n},\qquad
       W=\frac{\log_3|h|-n/2}{\sqrt n},\qquad
       Z=\frac{q-n/2}{\sqrt n}
$$
with Z used only in the second law. For each fixed pair of
real numbers $a,w$ we have
$$
 \boxed{\displaystyle
  n^{1/4}\mathbb E\big[g(Z)\mathbf1_{A\le a,\ W\le w}\big]
       \longrightarrow
    \frac4{\pi^{3/2}}\int_{-a}^w
      g(z)e^{-4z^2}\sqrt{\min(2(a+z),\,\lambda(w-z))}\,dz .}      \tag{2}
$$
Take zero when $w\le-a$. In the grade-retaining law one
may use any bounded continuous g. In the ordinary law take
$g=1$ and omit Z. One may also take $w=+\infty$ by omitting
the second expression in the minimum.

Equivalently the limiting measure at this scale is obtained
from
$$
       \frac4{\pi^{3/2}} e^{-4z^2}\,dz\,d\sqrt l,\qquad
        z\in\mathbb R,\quad l\ge0,\qquad
           (A,W,Z)=(l/2-z,\,l/\lambda+z,\,z).
$$
This is locally finite on the displayed lower rectangles.
In particular, in the grade-retaining experiment **the
frequency predicts the grade to smaller than its fluctuation
scale**. Conditionally on either fixed rectangle with
$a+w>0$, including $w=+\infty$,
$$
       q=\frac{\log_2 |h|+(2-\gamma)v_3(h)}2
                                      +o_{\Pr}(\sqrt n).          \tag{3}
$$
This follows by eliminating l. To justify the conditioning,
the right side of (2) is positive at $g=1$ and the
rectangle boundaries have zero limiting mass. Tightness
under an upper bound on A follows from (2) at $w=\infty$,
then letting a lower cutoff on A tend to $-\infty$ and
letting w tend to infinity. Also $W\ge-A$. The same
formula with bounded continuous g gives tightness in Z.
Convergence on subrectangles proves the joint statement.

**Inputs and comparison.** The marginal law of U is
[PR 232, TERMINAL_ARCSINE](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_ARCSINE.md).
Taking $a\to+\infty$ on the right of (2) recovers
the constant in [EDGE](../local/EDGE.md) for a cutoff on
W alone. We use [TRANSFER](TRANSFER.md), [SPLIT](SPLIT.md),
[FUSION](../probe/FUSION.md) and the correlation bounds and
limits of [PROFILE_ENERGY](../trace/PROFILE_ENERGY.md),
including all their inputs. The new variable is the ternary
valuation of the actual centered frequency. The estimates
in this note concern **squared** mass. The signed sum at
one specific phase remains a separate problem.

## 1. Passage to the ternary projection

Use the step function $Z_n(u)=E_n(1+\lfloor 2^n u\rfloor)$
on the circle of length two with normalized Lebesgue measure,
and use the same definition for a vector with components
$\mathbf1_{Q_n=q}E_n$ at the indicated integer argument.
The symbol $Z_n(u)$ here follows TRANSFER and is distinct
from the standardized grade Z. The c-th Fourier coefficient
of this step function has squared norm
$$
       \operatorname{sinc}^2(\pi c/P)\,
                            |\widehat E_n(c)|^2,
                  \qquad\operatorname{sinc}(x)=\sin(x)/x ,
$$
or the analogous grade-by-grade formula. This follows by
integrating on each step, taking $\operatorname{sinc}(0)=1$.
The squared energy at all aliases outside the centered
representatives, and the loss inside from this factor,
are each $O(n^{-1/2})$. In fact
$1-\operatorname{sinc}^2(\pi c/P)\ll|e(c/P)-1|^2$ on the
centered range. By Parseval this latter weighted energy
is bounded by four times the probability of no fusion
of $x,x+1$ by date n. At fusion both grade and sign agree.
Use FUSION (3), then Parseval for the full step function
to bound the aliases. The same bounds hold with arbitrary
grade weights of modulus at most one in the squared sums.

Let L be the ternary averaging operator on the period-two
circle in TRANSFER. Then $L^d$ reads the Fourier coefficients
at $3^d c$ for every integer c. Thus for the valuation
cutoff $v_3(h)\ge d$ we can compute the squared norm
of $L^d Z_n$ instead, with these same errors. To impose
a simultaneous frequency cutoff we first average this
function on $(u,u+v]$ and use the squared norm again,
inserting the multiplier
$\operatorname{sinc}^2(\pi c v/2)$. Use $v=0$ for
no averaging.

Write
$$
    G_{j,v}(u)=
       \int_0^1\sum_{x\ {\rm odd}} E_j(x)
                  f(x-2^j(u+v r))\,dr .
$$
For the vector version put the summand at component
$d+Q_j(x)$. Uniformly for $d\ge1$ the function whose norm
is taken differs, in pointwise absolute value or in the
pointwise sum norm of the vector, by $O(d^{-1/2})$ from
$$
                 \sum_{j=1}^{n-d}\pi_{n-j}(d) G_{j,v}(u).         \tag{4}
$$
This is TRANSFER (1) before averaging, then integrated.
In its proof the terms after the first d odds have exactly
the indicated output grade. The error in replacing their
densities was in absolute sum over all times and labels
by TRANSFER (4). The terminal alternating terms were
bounded in absolute value separately at each grade.
Thus the same proof gives the vector assertion.
All functions in (4) are uniformly bounded in sum norm
after weighting and summing, since f has bounded periodization
and $\sum_{t\ge0}\pi_t(d)=2$. The error in the squared norms
or bounded weighted sums is therefore $O(d^{-1/2})$.

## 2. The unsmoothed correlations in the bulk

Put $m=n-2d$ and first suppose $d\ge n^{3/4}$,
$m\ge n^{3/4}$. For $i<j$ with
$|i-m|,|j-m|\le\sqrt d\log n$ and $k=j-i\ge n^{1/8}$,
the inner product of $G_{i,0},G_{j,0}$ in either version
is
$$
            \tfrac14\operatorname{erfc}\big(k/(2\sqrt m)\big)
                                          +O(n^{-\delta_0})      \tag{5}
$$
for some $\delta_0>0$. In the vector version take the
ordinary sum of the component inner products.

Here and in §4 below these are the signed correlations of
PROFILE_ENERGY with its time index $s=i+1$ and argument
$u/2$. For clarity in (5), by its (3) with no smoothing,
one uses X binary Haar conditioned odd and odd offsets b,
with weight $\tfrac12\int f(t)f(2^k t+b)\,dt$. Their
total weight is $1/4+O_K(k^{-K})$ for every K by its
proof of (4) and the translation bound GRIDS (4).
The two signs are those at date i on the pair
$$
          X,\qquad T^k(2^kX+b)=3^{Q_k(b)}X+T^k b .
$$
The vector version keeps only equal final counts, with
the second increased by $Q_k(b)$. We may discard
$|b|>2^{2k}$ and $|Q_k(b)-k/2|>\sqrt k\log n$ at a cost
smaller than every power of n by the density tail and
the residue bound preceding PROFILE_ENERGY (4). Expose
the first bits of the pair to remove conditioning on X.
The absolute grade gap h at that time differs by at most
one from $Q_k(b)$, and the normalized intercept has
$\log(2+U')=O(k)$, by the affine formulas. The remaining
input is binary Haar and the pair is in the form of
FUSION (6) after ordering by grade. Its error is
$O(i^{-\delta}+(k/i)^{1/3})$, a fixed power saving.
The reference law on unequal grades gives independent
fair signs, and on the diagonal gives identical signs.
Thus in **both** versions the main contribution is the
independent-walk probability of having hit by that date.
It is $\operatorname{erfc}(h/\sqrt{i-1})+O(i^{-1/2})$
by reflection and the ordinary binomial normal approximation.
Replace h by $k/2$ and i by m, with power-saving errors
in the given ranges. This proves (5).

Before discarding $j\le0$, the weights in (4) are twice a
probability law in which $n-j$ is the time just before fair
odd departure $d+1$. Its mean is $2d+1$ and its variance
$2(d+1)$. The tails outside the range in (5) cost
$O_K(n^{-K})$ by the fair binomial tails. Pairs with
$|i-j|<n^{1/8}$ cost $O(n^{1/8}/\sqrt d)$ by the
maximum of the time probabilities. Using (5), the resulting
squared norm is, up to a fixed inverse power of n,
$$
  \mathbb E\operatorname{erfc}(\sqrt{d/m}\,|Z_0|)
   =\frac2\pi\arctan\sqrt{m/(2d)}
   =\frac2\pi\arccos\sqrt{2d/n},
$$
where $Z_0$ is standard normal. Indeed the difference of
two independent copies of this negative binomial time
divided by $2\sqrt{d+1}$ is within $O(1/\sqrt d)$ of
normal in distribution function by Berry–Esseen for
sums of geometric variables. Apply the estimate to the
bounded-variation test above, with the harmless replacement
of $d+1$ by d. The Gaussian integral follows by the angle
of two independent standard normals. This proves the
arcsine survival law for V with a uniform power error,
including the omitted end ranges by monotonicity and the
square-root continuity of the limiting distribution.

## 3. Locking the two bulk parameters together

The same marginal survival law for U with uniform power
error is TERMINAL_ARCSINE (2), also for the grade-retaining
law by averaging its phase $\alpha$ on a full period.
For any $n^{-1/8}\le t\le1-n^{-1/8}$ take
$d=\lfloor(t-n^{-1/8}/2)n/2\rfloor$ and a sample width
$X=\lfloor2^{\mu nt}/8\rfloor$. The interval kernel
$K(h)$ of SPLIT has modulus bounded below for $U\ge t$.
The two margins in SPLIT (1) are $\gg n^{7/8}$. Average
the squared estimate over a full period of translates and
use finite Parseval. In the grade-retaining case use
$\sum|a_q|^2\le(\sum|a_q|)^2$ on the separate grade errors.
Thus for every K
$$
          \Pr(U\ge t,\ V<t-n^{-1/8})\ll_K n^{-K}.
$$
Together with the two marginal estimates and square-root
continuity this bounds both tails of a mismatch at each
fixed threshold t, with a uniform power error. A union
bound on a mesh of spacing $n^{-\delta}$ for sufficiently
small $\delta>0$, using the marginal tails at the ends,
proves the quantitative assertion in (1).

## 4. Correlations at the edge

Take $d=\lceil n/2-a\sqrt n\rceil$. For finite w and
$b=\gamma(a+w)>0$ first use the smoothed sum with
$v=2^{-b\sqrt n+O(1)}$. Without a size cutoff take $v=0$
and write $b=\infty$. Put $M=\sqrt n$. Consider the
correlations of $G_{i,v},G_{i+k,v}$ as
$i/M\to t>0,\ k/\sqrt M\to x>0$.
Write $\tau=(t-b)_+/\mu$, zero for $b=\infty$. Away from
$t=b$ and $\tau=t$, their limit is
$$
       C(t,x)=\begin{cases}
    \tfrac14\mathbb E\operatorname{erfc}
       \left(\dfrac{|x/2+\sqrt{\tau/2}\, Z_0|}
                            {\sqrt{t-\tau}}\right)&\tau<t,\\
       0&\tau>t .
       \end{cases}                                                \tag{6}
$$
For the scalar case this is PROFILE_ENERGY (7), rescaling
its N to $\log_2(2/v)$ and its s to $i+1$. The proof allows
real smoothing width by the same interval bounds. With
$v=0$ use its case before smoothing matters, as in §2 here.

For the vector version equality of the **effective**
grades is placed in that same calculation, adding the
first k departures of the later arm to its remaining
count. When $\tau<t$ the comparison by FUSION (6)
gives the same main term, since it comes entirely from
the diagonal in the reference law, as in §2. For
$\tau>t$ the later grade given the earlier input is
within $o(1)$ in sum norm of an independent shifted fair
binomial by the interval argument PROFILE_ENERGY §3
applied to the triangular offset law there. Thus equality
costs $o(1)$ by the binomial maximum. This proves (6)
for vectors too. Inserting a bounded continuous weight
$g(Z)$ in the diagonal multiplies this limit by
$g(t/2-a)$ since either grade has the fair marginal up to
a bounded density, using the periodization or residue
bound of PROFILE_ENERGY §2. Its deviations from half
its date are $O_{\Pr}(\sqrt M)=o_{\Pr}(\sqrt n)$.
Use boundedness and continuity at the indicated point.

Here are the domination details. For the absolute value
of either correlation, including a bounded grade weight
in the vector case, we can use for $i\ge1,k\ge1$
$$
       C_K\left(\exp(-c k^2/(i+k))+(1+i+k)^{-K}\right).           \tag{7}
$$
For vectors use the probability of equal grades, bounded
by the two marginal binomial tails since the centers
differ by $k/2$. For scalars use PROFILE_ENERGY (5)
at **local** size $i+k+1$. In detail, for $i\ge3k$
its proof by a last block used only the bounded
periodizations and the uniform residue bound on offsets,
which hold for all widths. For smaller i it used smoothing
the offset by even translates up to $2^{.95k}$. The input
translation estimate still holds since the densities in
question are averages of translates of f. The resulting
interval estimate uses a total time at most $4k+O(1)$,
so $4\mu<.95$ suffices for all the widths as well.
When $k<\sqrt{i+k}$ use the boundedness alone.

The weights $w_j=\pi_{n-j}(d)$ in (4) vanish for
$j>n-d$, and satisfy
$$
       w_j\ll_a M^{-1}e^{-c(j/M)^2},\qquad
       M w_j\to2\phi(t-2a)\quad(j/M\to t).
$$
Use Stirling, with $\phi$ the standard normal density.
By (7) the sum over k of the correlation bound is
$O(1+\sqrt i)$, and its part beyond $C\sqrt i$ is
$O(\sqrt i\,e^{-c'C^2})+O_K((1+i)^{-K})$ for $i\ge C^2$.
Hence after multiplication by $\sqrt M$ the tails
$i/M$ near zero or infinity and $k/\sqrt M$ large can
be discarded in the successive compact truncations.
For example the full contribution from $i\le\eta M$
is $O_a(\eta^{3/2}+M^{-1/2})$, and the diagonal $k=0$
costs $O(M^{-1/2})$. This justifies Riemann summation of
(6) and its reflected copy. The pointwise limits hold
for every approaching sequence away from the indicated
boundaries. The exceptional boundary lines can be removed
by bounded domination on each compact set.

## 5. Integrating out the separation

For $t>\tau$,
$$
           \int_\mathbb R C(t,|x|)\,dx
                         =\frac{\sqrt{t-\tau}}{\sqrt\pi}.
$$
Indeed the centered normal shift disappears after translation
and $\int_0^\infty\operatorname{erfc}(y)\,dy=1/\sqrt\pi$.
The normalized limit of the smoothed squared sum is thus
$$
    \frac4{\sqrt\pi}\int_0^\infty
                \phi(t-2a)^2\,g(t/2-a)\sqrt{(t-\tau)_+}\,dt .
$$
Set $z=t/2-a$. Then
$(t-\tau)_+=\min(2(a+z),\lambda(w-z))_+$, interpreted with
the single first term when $b=\infty$. This gives exactly
(2) on the smoothed band.

For the sharp cutoff use positivity, first with $g\ge0$.
At a fixed finite $w>-a$, take the two box smoothings
with cutoff parameters $w-\epsilon,w+\epsilon$, using
small fixed $\epsilon>0$. Inside the target the wider
frequency multiplier is $1+O(3^{-2\epsilon\sqrt n})$.
Outside the target the narrower multiplier is
$O(3^{-2\epsilon\sqrt n})$. Use the total mass bound
and the alias errors of §1. Sandwich and take
$\epsilon\downarrow0$ using continuity of the integral.
At $w\le-a$ use monotonicity and the same upper bound at
$-a+\epsilon$. Bounded continuous g of either sign follow
by subtraction. This proves (2).
