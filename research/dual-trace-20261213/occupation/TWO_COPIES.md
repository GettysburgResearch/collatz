# Two independent copies of the physical Collatz law

**Proposed written theorem.** Drive the same two affine maps simultaneously
on the real line and the ternary integers. With $b$ a fair bit and
$(R',W')$ an independent copy, take the stationary law $\mu$ of
$$
 (R,W)\ \overset d=\ \left((3^bR'+b)/2,(3^b W'+b)/2\right)
                       \quad\text{on } G=\mathbb R\times\mathbb Z_3 .
$$
This is the forward law in [DUAL_CROSSING](DUAL_CROSSING.md) with the
ternary coordinate retained. The same series converges in both places
by the strong law of large numbers. For the real coordinate, we have
$\mathbb E R^{1/2}<\infty$ by subadditivity and
$\mathbb E(3^b/2)^{1/2}<1$.

Use characters
$\chi_{\xi,\eta}(x,z)=e(\xi x-\{\eta z\}_3)$,
$e(t)=\exp(2\pi i t)$, where braces denote the ternary fractional
part modulo one and $\eta\in\mathbb Z[1/3]/\mathbb Z$. Set
$$
 m=\log_3\operatorname{ord}(\eta),\qquad
 H=\log_2\big((2+|\xi|)3^m\big),\qquad
 F(\xi,\eta)=\mathbb E\,\chi_{\xi,\eta}(R,W).
$$
We claim that for some absolute $\delta>0$,
$$
 \boxed{\quad |F(\xi,\eta)|\ll H^{-1/4-\delta},\qquad
 \sum_\eta \int_\mathbb R |F(\xi,\eta)|^{4-\delta}\,d\xi <\infty .\quad}     \tag{1}
$$
In particular **two independent copies**, added or subtracted, have
a square-integrable joint density with respect to Lebesgue measure
times Haar probability. Independent additive automorphisms of the
two copies, scaling the real variables by nonzero reals and the
ternary variables by units, are allowed. This follows by
Cauchy–Schwarz on the dual group and Plancherel, using $|F|\le1$.
Four copies give a continuous density vanishing at infinity by
the same argument with Fourier inversion.

The endpoints use the **same** bits in both coordinates within
one copy. The two copies use independent bits. A test comparing
an individual trajectory with itself does not permit this change.
In particular the estimate does not evaluate the trace at any
fixed positive integer in DUAL_CROSSING.

The argument combines a coarse density estimate, lacunary frequencies
over the possible counts of odd steps, and a further power saving
from binary division. The last calculation is inspired by the
[division buffer in the earlier jets proof](https://github.com/GettysburgResearch/collatz/blob/50af3ef79bc1843d02a494f2842566f43ad48fb0/research/ordinary-rigidity-20261212/jets/DYADIC.md)
and its [reverse-direction variant](https://github.com/GettysburgResearch/collatz/blob/50af3ef79bc1843d02a494f2842566f43ad48fb0/research/ordinary-rigidity-20261212/jets/FULL.md).
We give the details for a joint character, including the treatment
of a zero rational part and the choice of a horizon just above H.

## 1. Energy up to a given height

For $L\ge2$ consider rectangles with real side $2^{-L}$ and ternary
side a class modulo $3^{\lceil L\rceil}$. Normalize masses on the
rectangles of a product partition by their volumes to obtain a
step density $D_L$. Uniformly in the real translation of the partition,
$$
              \|D_L\|_\infty\ll L,\qquad \|D_L\|_2^2\ll\sqrt L.       \tag{2}
$$
The first bound holds for any individual rectangle as well.

To see this, take the first $n=\lceil C L\rceil$ letters of the
affine series, outermost first. Conditional on the tail $(x,z)$,
the outputs at a fixed count q of ones are
$$
             2^{-n}(3^q x+c_w,\ 3^q z+c_w),\qquad
 c_w=\sum_{i=0}^{n-1} b_i 2^{n-1-i}3^{\sum_{j<i} b_j}.
$$
The $c_w$ at a given q are distinct even modulo $2^n$.
Indeed the low bit determines the innermost bit, whose term
if nonzero is $3^{q-1}$. Remove it, divide by two, and repeat.
Thus at most $1+2^{n-L}/3^{\lceil L\rceil}$ words at that q land
in a prescribed rectangle, by the real interval and the congruence
on $c_w$. Take C large enough that the second term is at least one.
Each word has probability $2^{-n}$. The q portion of $D_L$ has
supremum at most two and integral $p_q=2^{-n}\binom nq$.
Now sum the suprema and use the triangle inequality in $L^2$ with
$\sum_q\sqrt{p_q}\ll n^{1/4}$. The last estimate follows, for
example, by Cauchy–Schwarz with weights
$1+(q-n/2)^2/n$ and the variance formula.

Convolve $\mu$ with the normalized rectangle at level $L+3$,
giving density $D$. Its squared norm is bounded as in (2), by
integrating over the offsets of translated partitions. The transform
of the rectangle has magnitude bounded below on $H\le L$ by
the elementary interval transform and the ternary conductor bound.
Consequently
$$
              \sum_\eta\int_{H\le L}|F|^2\,d\xi\ll\sqrt L.            \tag{3}
$$
No absolute continuity of the original law has been used.

## 2. Lacunarity across possible counts

When $\lambda=(s,u)$ is a joint frequency, write
$3^j\lambda=(3^j s,3^j u)$, with u calculated modulo one.
For large H and the even integer
$$
           t=2\left\lceil (H+H^{1/8})/2\right\rceil,\qquad
           \lambda=(2^{-t}\xi,\ 2^{-t}\eta),
$$
use the inverse of two on the ternary character group.

Fix $\epsilon>0$. Allow counts $0\le q\le t$ for which either
$$
             |3^q 2^{-t}\xi|\ge1
         \qquad\text{or}\qquad m-q\ge C_\epsilon                  \tag{4}
$$
with a sufficiently large fixed integer $C_\epsilon$. For this set J
we have
$$
              \sum_{q\in J}|F(3^q\lambda)|^2\ll_\epsilon H^\epsilon. \tag{5}
$$

Here is the moment argument in full. Put
$P=\sum_{q\in J} a_q\chi_{3^q\lambda}$ with $\sum |a_q|^2=1$.
On any real interval of length one times $\mathbb Z_3$, for
each fixed positive integer k we have
$\int |P|^{2k}\ll_k 1$ provided $3^{C_\epsilon}>2k$.
Split the q's between the two alternatives of (4), and in each
set split into classes modulo a fixed d with $3^d>4k$.
For the real alternative, any nondiagonal signed sum of k frequencies
minus k others has absolute real value at least $1/2$ by its
largest uncancelled term. Integrate against a translated
nonnegative majorant of the unit interval with Fourier support
inside $(-1/2,1/2)$, for example a scaled squared sinc.
For the ternary alternative the least uncancelled q makes the
sum nontrivial as a ternary character, by factoring out $3^q$
and using that its coefficient has magnitude between 1 and $2k$.
Only diagonal multisets survive in either case. Their sum of
absolute coefficient products is at most
$k!(\sum|a_q|^2)^k$, and the number of classes is fixed.

To transfer this bound to $\mu$, use the individual rectangle
bound of §1 at $L=10H$. The polynomial P varies by $O(2^{-H})$
within each cell. Indeed all real frequencies are at most
$2^{4H}$, all ternary conductors divide $3^{\lceil10H\rceil}$,
and $\sum|a_q|\le\sqrt{t+1}$. On $0\le x\le H^6$ the
cell comparison gives
$$
                 \int_{0\le x\le H^6}|P|^{2k}d\mu\ll_k H^7
$$
by covering with whole cells and extending the real interval by
one unit on each side. On $x>H^6$ the first absolute moment
of P against $\mu$ contributes $O(\sqrt{H}\,H^{-3})$ by the
half moment of R. Taking $k>7/\epsilon$ proves (5) by duality.

The sum of the binomial probabilities for counts outside J is
$O_\epsilon(H^{-3/8})$. If $|\xi|\ge1$, such a q satisfies
$$
         m-C_\epsilon < q
               < m+(H^{1/8}+O(1))/\log_2 3 ,
$$
so use the maximum binomial atom. If $|\xi|<1$ then
$m=H/\log_2 3+O(1)$ and $q>m-C_\epsilon$ is exponentially rare.

## 3. Saving on the total prefix amplitude

Split the affine series after t letters. This gives
$$
 F(\xi,\eta)=\sum_{q=0}^t A_q F(3^q\lambda),\qquad
 A_q=2^{-t}\sum_{w:\ |w|_1=q}\chi_{\xi,\eta}(c_w/2^t,c_w/2^t).
                                                                    \tag{6}
$$
In particular $|A_q|\le 2^{-t}\binom tq\ll H^{-1/2}$. We claim
that for some absolute $c>0$,
$$
                         \sum_{q\in J}|A_q|\ll H^{-c}.              \tag{7}
$$
This extra power beyond the maximum-atom estimate will matter.

Read the $M=t/2$ pairs from the outside in. Their counts
$l_i$ are independent $\mathrm{Bin}(2,1/2)$, indexed from zero.
Put $S_i=\sum_{j<i}l_j$. The order of the bits within a mixed
pair changes its intercept by $1/4$ up to sign. Conditional on
the counts the choices of order are independent. With
$$
 X_i=\frac{3^{S_i}\xi}{4^{i+1}},\qquad
 U_i=\frac{3^{S_i}\eta}{4^{i+1}}\in\mathbb Z[1/3]/\mathbb Z,\qquad
 r_i=\langle X_i-U_i\rangle\in[-1/2,1/2)
$$
(where the last operation takes a centered representative), we obtain
$$
 \sum_{q\in J}|A_q|
       \le \mathbb E\!\left[{\bf1}_{S_M\in J}\prod_{i<M} f_i\right],
 \qquad
 f_i=\begin{cases}|\cos(\pi r_i)|&l_i=1,\\1&l_i\ne1.\end{cases}
                                                                    \tag{8}
$$
Call a site hot at $|r_i|\ge\rho=1/32$. Let B count hot
sources $i<M$. For some $\kappa>0$ one has
$\mathbb E[e^{\kappa B}\prod f_i]\le1$ by conditioning a pair at
a time. It remains to bound the probability that $S_M\in J$ and
$B\le c_1\log H$ for sufficiently small fixed $c_1>0$.

Put $I_i=X_i-r_i\in\mathbb Z[1/3]$. Its class modulo one is $U_i$,
and
$$
      4r_{i+1}=3^{l_i}r_i+w_i,\qquad
      4I_{i+1}=3^{l_i}I_i-w_i,\qquad w_i\in\mathbb Z,\ |w_i|\le7.   \tag{9}
$$
A cold-to-cold edge has $w_i=0$, since $13\rho<1$.

There must be at least one run of $\lceil H^{1/32}\rceil$
consecutive cold sources beginning at a date $j\le H^{1/16}$.
Indeed split the initial segment into runs separated by the hot
sites. We consider only actual beginnings of cold runs, including
zero if cold. The first $\lfloor c_1\log H\rfloor+1$ such
beginnings suffice. Each is a stopping time for the labels already
read, so bounds uniform in the state at such a beginning cost only
a logarithmic factor. The following argument is conditional on
the state at one such j.

## 4. The first long cold run

Reset the local date to zero at j, and denote the relative count
by $s_i=S_{j+i}-S_j$. Use the two lifts
$$
               x_i=3^{s_i}4^{-i}r_j,\qquad
               y_i=3^{s_i}4^{-i}I_j .
$$
As long as $y_i$ has odd denominator, it represents $U_{j+i}$
modulo one, since it is obtained by the indicated multiplications
and the unique divisions by four on the ternary character group.
Thus $r_{j+i}=\langle x_i\rangle$. Except on an event of probability
$O(\exp(-c_2 H^{1/32}))$,
$$
          |x_i|<\rho\qquad\text{for every }i\ge
                              \lceil H^{1/32}\rceil-1 .             \tag{10}
$$
Indeed $|r_j|<\rho$, and $s_i$ has law $\mathrm{Bin}(2i,1/2)$,
so $3^{s_i}\ge4^i$ has exponentially small probability since
$\log_3 4>1$. Sum this over the indicated dates.

If $I_j=0$ then $U_M=0$ and $|X_M|<\rho$ by (10). Hence
$3^{S_M}2^{-t}\eta=0$ as a ternary character and
$|3^{S_M}2^{-t}\xi|<4\rho$. This is outside J.

Otherwise put
$$
             D=\lfloor v_2(I_j)/2\rfloor,\quad
             v=I_j/4^D,\quad v_2(v)\in\{0,1\}.
$$
These are fixed by the past. The long cold run implies
$D\ge\lceil H^{1/32}\rceil-1$ by (9). There is also a decisive
**upper** bound. The denominator of $I_j$ divides $3^m$, and
$|I_j|\le 3^{2j}|\xi|+1$. Hence
$$
         2D\le\log_2 |3^m I_j|\le H+O(H^{1/16}).
$$
Thus $j+D+K<M$ for $K=\lceil\log_2 H\rceil$ and large H.
This is why the number of bits in §2 exceeds H. At date $j+D$
the lift is still valid, so by (10)
$$
                       I_{j+D}=3^{s_D}v .
$$

Take the K edges starting at this last date. The labels of this
block are independent of $s_D$ given the history through j. Fix
them, writing a for their sum. For each string of wraps in this
block, (9) determines an integer W with
$$
                 4^K I_{j+D+K}=3^{a+s_D}v-W.                       \tag{11}
$$
Hence $3^{a+s_D}v\equiv W\bmod 4^K$ in rationals of odd
denominator. This confines $s_D$ to at most one residue class
modulo a period at least $2^{2K-3}$. Indeed divide by
$2^{v_2(v)}$ and use $\operatorname{ord}_{2^r}(3)=2^{r-2}$
for $r\ge3$, which follows by successively squaring starting
at $3^2=9$. This period exceeds $2D$, so for each string there
is at most one value of $s_D$. Its probability is $O(D^{-1/2})$.

If $B\le c_1\log H$, at most $2c_1\log H$ wraps in the block
are nonzero by (9), since both endpoints are counted as sources.
The number of possible strings is bounded by
$\sum_{i\le2c_1\log H}\binom Ki14^i\le H^{1/128}$ for small
enough $c_1$, by the elementary binomial bound. Multiplying by
$O(D^{-1/2})$ gives $O(H^{-1/128})$. The argument takes an
unconditional union bound given the initial state at j and the
K labels. In particular it does not condition the binomial atom
estimate on a long cold run, or on the event (10).

This proves a power bound after summing over the logarithmically
many possible run beginnings. For the complement $B>c_1\log H$
use the exponential estimate after (8). This proves (7).

## 5. The gain in the fourth moment

By (5)–(7),
$$
 |F(\xi,\eta)|\ll_\epsilon H^{-3/8}
     +H^{\epsilon/2}\left(\max_q |A_q|\sum_{q\in J}|A_q|\right)^{1/2}
 \ll_\epsilon H^{-3/8}+ H^{-1/4-c/2+\epsilon/2}.
$$
Thus $|F|\ll H^{-1/4-\delta_0}$ for an absolute $\delta_0>0$.
Choose $0<\delta\le\delta_0$ sufficiently small that
$(2-\delta)(1/4+\delta_0)>1/2$. On $L\le H<2L$ the integral
and sum in (1) cost at most
$O(L^{1/2-(2-\delta)(1/4+\delta_0)})$ by (3). Sum over dyadic L.
The power in (7) is essential to get past the fourth moment in
this argument.
