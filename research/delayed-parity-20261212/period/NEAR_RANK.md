# Short first moments and a logarithmic frequency test

**PROPOSED written theorems with an integer certificate.**
We get a test on the actual short intervals of
[SHORT_SECOND](SHORT_SECOND.md). In its full period range
the signed Fourier coefficients must have unusually large
mean square at **nonzero** multiples of the period in a
logarithmic variable. For $s\le p^{23/8+o(1)}$ we obtain
this also for their magnitudes. In this second test even
the **actual short first mean** is too small to supply the
required energy by the zero mode. The proof uses a six-piece
version of the projection argument, with Fourier coefficients
of a majorant grouped by residue.

## 1. Statements

Write $e(x)=\exp(2\pi i x)$ and use the alphabet and winding
calendar of [SHORT_SECOND §1](SHORT_SECOND.md#1-statements).
Thus $Q=3^n$, $B_i=\lfloor u+i\gamma'\rfloor$ for $0\le u<1$
and $\gamma'=\log_2 3$ or an exponentially small perturbation.
The alphabet has letters R of length two with winding 12
and digits $0,2,5$, and T of length one with winding 2 and
digits $0,1$. A final unpaired one may be a single bit.
Use the affine translate coming from tags $c_i=1+w_i$,
$w_i\in\{0,1\}$, with $w_i\le w_{i+1}$ at paired ones.
For a letter of length j starting at i let
$d_i=3^{n-i-j}2^{B_i-B_n}\bmod Q$. Put
$$
 F(k)=\prod_{\text{letters }i}\sum_z
    e\left(-\frac{k d_i(z+a_j)}{Q}\right),\qquad
 a_1=1,\quad a_2=5,\qquad W(k)=|F(k)|.
$$
The sum is over the letter's digits. Thus F is the Fourier
transform of the residue of the final lift with the initial
term dropped. All allowed words are used. Write $L=F(0)$.

**Short means.** On every interval J of length
$K\asymp Q^{1-\lambda}$ the following hold uniformly,
with the fixed power exponents in the table,
$$
 \frac1K\sum_{k\in J\cap\mathbb Z} W(k)\ll Q^\alpha,\qquad
 \frac1K\sum_{k\in J\cap\mathbb Z} W(k)^2\ll Q^\beta .
                                                                     \tag{1}
$$

| $\lambda$ | $1-\lambda$ | $\alpha$ | $\beta$ |
|---|---|---|---|
| $17/40$ | $23/40$ | 0.2229 | 0.5747 |
| $25/54$ | $29/54$ | 0.2304 | 0.594 |

**Logarithmic test.** Let s be the minimum of a sequence of
primitive odd cycles of period p with all states strictly
below $4s$, $s\to\infty$. Suppose
$$
      p^{5/2}\le s\le p^{3+o(1)}.
$$
The first inequality follows eventually from [PERIOD](PERIOD.md)
and the second follows under the external, unverified input
of [RISES](RISES.md). Use $\lambda=17/40$. If the stronger
$s\le p^{23/8+o(1)}$ holds we can also use $\lambda=25/54$.
For each allowed choice put
$$
 n=\lfloor\lambda^{-1}\log_3p\rfloor,\qquad
 Q=3^n,\qquad K=\lfloor Q/(100p)\rfloor,\qquad
 A=2s/Q,\qquad U=\lceil32AK/p\rceil .
$$
Thus $p\asymp Q^\lambda$, $U\asymp s/p^2$. There is a mechanical
calendar of slope $\gamma'=p^{-1}\sum_i a_i^{\rm orbit}$, the
mean halving exponent, with the following property. Put
$$
             S(t)=\sum_{1\le k<K}(1-k/K)F(k)e(t\log_2 k).
$$
Then
$$
       \boxed{\displaystyle
         \sum_{m=1}^U \int_{\mathbb R} |S(mp+v)|^2\,
                        \frac{dv}{1+v^2}\gg\frac{K^2p}{n^3}.}     \tag{2}
$$
In the expansion, all terms with equal indices k together are
$o(K^2p/n^3)$ by (1).

For $\lambda=25/54$ we also get a test without the shift v
or the phases of F. Put
$$
                      D(t)=\sum_{1\le k<K} W(k)e(t\log_2 k).
$$
For the same calendar,
$$
       \boxed{\displaystyle
              \sum_{m=1}^{2U}|D(mp)|^2\gg K^2p/n^3 .}             \tag{3}
$$
Both the total diagonal and the excluded term $D(0)^2$ are
$o(K^2p/n^3)$. In fact the zero term is $O(K^2p Q^{-0.002})$
by (1). At $\lambda=17/40$ the first mean from (1) is
insufficient for this last step. A bound contradicting (2)
or (3) remains open.

## 2. Six pieces for an absolute Fourier product

We prove the first half of (1). Up to bounded ends split the
calendar into blocks RTR and RRTR. Between successive T's lie
two or three R's, as in [RECIPROCITY §2](../cycles/RECIPROCITY.md#2-a-complete-first-moment-at-either-prime).
Assign the R after each T to its block and the remaining one
or two before the next T to the next block. By length and
letter counts the two block counts on any l dates are
$(7\gamma-11)l+O(1)$ and $(8-5\gamma)l+O(1)$ respectively,
$\gamma=\log_2 3$. As in SHORT_SECOND §4 the perturbed calendar
can be split into a bounded number of mechanical pieces.
We may drop boundedly many uncovered dates at bounded cost.

For a block of length h, index its letters locally with local
windings $B'_i$ and put $q=3^h$,
$$
 G(t)=\left|\sum_{a\in E} e(at)\right|,\qquad
 E=\left\{\sum_i 3^{h-i-j}2^{B'_i}z_i\right\}.
$$
Here j is the length of letter i and $z_i$ ranges over its
digits. The exponents are distinct by reduction from the
newest letter. A block beginning at date l in W has argument
$3^{n-l-h}2^{B_l-B_n}k/Q$, with inverse powers still taken
modulo Q.

Suppose we have a real even trigonometric polynomial $P\ge G$
with
$$
      \sum_{d\equiv r\bmod q}|\widehat P(d)|\le \rho_r,\qquad
                    \rho_{-r}=\rho_r>0.                           \tag{4}
$$
We use fixed polynomials, independent of n. Set
$\sigma=6\lambda/5$, $z=1/\sigma$. Define the block cost
$$
 E_h=\log_2\sum_{r_1+\cdots+r_6=0\bmod q}
                       \prod_{i=1}^6 \rho_{r_i}^z .
$$
In this section $E_h$ denotes a log moment, distinct from
the exponent set E. We claim that the first mean is at most
$$
       2^{\,(\lambda/5)n((7\gamma-11)E_5+(8-5\gamma)E_7)+o(n)} .
                                                                     \tag{5}
$$

Majorize the product by the product of the P's. Use the squared
sinc interval test of [SHORT_SECOND §2](SHORT_SECOND.md#2-the-small-differences-of-a-free-alphabet)
and expand, taking absolute values on the Fourier side. This
bounds the first mean up to a constant by the sum over integers
$|H|\ll Q^\lambda$ and one integer frequency d per block,
subject to
$$
                H\equiv\sum_l3^{n-l-h}2^{B_l-B_n} d_l\bmod Q ,
                                                                     \tag{6}
$$
of $\prod_l |\widehat P_l(d_l)|$. The d's are bounded by a
constant. Write
$$
                 w_l(d)=|\widehat P_l(d)|/\rho_{d\bmod q}.
$$
For each residue modulo the block modulus the w's sum to
at most one by (4).

Partition the n dates into sixths and divide each sixth into
b equal parts up to bounded rounding, where $\sigma=a/b$.
Use the b cyclic selections of a consecutive parts in every
sixth, with common starting index. Assign a block to the part
containing its first date. Each block is selected exactly a times.
Hölder on these selections reduces the bound to that for one
selection using the same congruence, with weights
$$
        w_l(d)\rho_{d\bmod q}^{\,z}\quad\text{if selected},
                 \qquad w_l(d)\quad\text{otherwise}.
$$
Indeed the geometric mean is exactly the original product.
The selected blocks in each sixth give one piece of length
$\lambda n/5+O(1)$ with a bounded number of interval components.

On any unselected interval the weight for one fixed integer
carry is at most one. For a prescribed residue of the interval
carry modulo three to the interval length, the last block
frequency is prescribed modulo q, because its corresponding
binary power is a unit. For each choice of this frequency
subtract its contribution and divide by q to continue.
Induction gives the bound even for a prescribed residue.
Treat dropped dates as zero digits.

Use the triangular measures of [SHORT_SECOND §3](SHORT_SECOND.md#3-four-selected-pieces-and-the-list-bound)
on the unselected intervals and on $-H$. We give the details
that change for this application. An interval carry is
$O(n3^{\text{length}})$ by winding balance, with a fixed
constant allowed to depend on the majorants. Use all integers
with triangular weight $(1-|D|/R)_+$ for integer radius R
twice the bound rounded up. Its contribution to the group
$\mathbb Z/Q$ from an interval $[i,j)$ is
$3^{n-j}2^{B_i-B_n}D$. Do the same for $-H$ at radius
$\asymp Q^\lambda$. These measures dominate the unselected
and H weights up to a bounded total factor. Their transforms
are nonnegative. Fourier inversion at zero and Hölder with
six equal exponents against their product reduce to six
moments. Each uses six copies of just **one** selected piece,
since its weights are symmetric, together with the triangular
measures.

In such a moment only $Q^{o(1)}$ values of H occur. As in
SHORT_SECOND §3 each contributing congruence gives an integer
trajectory with final state H, errors $O(n)$, and zero errors
on the five omitted pieces. Each block frequency d can be
put at its first date with a fixed bounded list of corrections
on other dates, by backwards division in the block. More
explicitly, for any interval carry of the indicated size use
the representation there by errors in $\{-1,0,1\}$ except
for a first error of size $O(n)$. This includes single blocks
and aggregate carries of the retained intervals. Two trajectories
with final difference between $n^3$ and $Q^{\lambda-\epsilon}$
would violate [PR 234, SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md),
since the five omitted pieces have total length
$\lambda n+O(1)$ and every intermediate difference is nonzero.
The initial difference is at most $Q^{\lambda-\epsilon/2}$
for large n. Covering the H range by $O(Q^\epsilon)$ short
intervals leaves $O(n^3)$ choices on each, proving the claim.

For fixed H, each interval carry read backwards is prescribed
modulo three to the interval length, leaving $O(n)$ integer
lifts. This is only a polynomial cost since the number of
intervals is bounded. For one retained interval read its
aggregate of six copies block by block in reverse. Each time
the sum of six frequencies is prescribed modulo q, costing
at most $2^{E_h}$ in weight by (4) and the w normalization.
The central residue maximizes the sixfold convolution by
symmetry and Cauchy on the triple sum histogram. There is
no lift cost per block, since after choosing the six actual
frequencies we subtract their exact contributions to continue
the induction. Multiplying over the retained piece proves (5).

## 3. The majorants and certificate

For a block take $M=64q$, $L_0=|E|$,
$\bar a=L_0^{-1}\sum_{a\in E}a$. Let J be the periodic
piecewise linear interpolant of $G(j/M)$ and put
$$
       d_0=5 M^{-2}\sum_{a\in E}(a-\bar a)^2,\qquad
       g_r=M^{-1}\sum_{j=0}^{M-1}G(j/M)e(jr/M).
$$
Then $G\le J+d_0$ everywhere. Interpolate the complex
polynomial centered by $e(-\bar a t)$ before taking magnitudes.
The second derivative bound is
$4\pi^2\sum(a-\bar a)^2$ and the error at most this bound
times $1/(8M^2)$. Use the triangle inequality for the
interpolated value. The centered function itself need not
be periodic.

By the triangular basis of linear interpolation,
$$
          \widehat J(d)=g_d\left(\frac{\sin(\pi d/M)}
                                           {\pi d/M}\right)^2 ,
$$
using evenness and the continuous value at zero. The squared
sinc factors sum to one over each residue modulo M. For
example use Parseval on the unit interval for the exponential
of frequency $r/M$. Thus the absolute coefficient sum of J
on a residue modulo q is exactly the sum of $|g_r|$ over
the corresponding $M/q$ residues modulo M. The Fourier
series is absolutely convergent, so truncate symmetrically
at a large enough fixed degree for uniform error below $10^{-7}$
and add $d_0+10^{-7}$ to the constant term. This gives (4)
with
$$
  \rho_r \ \ge\
     \sum_{\substack{0\le i<M\\i\equiv r\bmod q}} |g_i|
                             +1_{r=0}(d_0+10^{-7}).
$$

Run with Python 3.10 or newer and assertions enabled.

~~~sh
python3 -B check_near_rank.py
~~~

The script uses [the earlier root bounds](../cycles/check_wiener.py)
and integer complex arithmetic at scale $10^{19}$. The root
table errors are at most $10M$ units each in Euclidean norm.
Computing the magnitudes at the samples by integer square
roots costs at most $10ML_0+1$ units in total error **per
sample**. Each normalized radix-two or radix-three transform
layer adds at most $2+(L_0+1)10M$ to the maximum error by
the triangle inequality, since every previous approximate
magnitude is below $L_0+1$ in real units. The code checks
the bound by induction through $6+h$ layers and takes upper
magnitudes with these errors added. It uses the larger of
the bounds at opposite residues for both. In particular
all upper weights are positive.

For (5) the program rounds $\rho_r^z$ up to a multiple of
$10^{-10}$ by integer powering. It computes the cyclic triple
sum by cubing a packed integer. The radix exceeds the cube
of the sum of all entries, so no digit carries occur, and
the entries are then folded modulo q. The sum of squares
is the desired sixth moment. For the second half of (1) use
[SHORT_SECOND §§2–4](SHORT_SECOND.md#2-the-small-differences-of-a-free-alphabet)
with proportion $4\lambda/3$ in each quarter and nonzero
weights $a^{-3/(4\lambda)}$ on letters of alphabet size a.
The same list argument has three omitted pieces of total
length $\lambda n+O(1)$. The program rounds these weights
up in the same way and tests the two fourth moment return
bounds with cutoff 12. It uses the log upper bound of
[PERIOD §5](PERIOD.md#5-finite-checks) and checks both rates
in (1) with linear endpoint comparisons for $\gamma$. This
proves the finite inequalities with strict margins.

## 4. Passing to logarithmic frequencies

Use the rank approximation of [SHORT_SECOND §6](SHORT_SECOND.md#6-forcing-the-off-diagonal-term)
and the reference there. In increasing order the folded lifts
satisfy
$$
             |Y_r-2s\,2^{r/p}|\le4p,\quad 0\le r<p .
$$
For some n-date mechanical calendar of slope $\gamma'$ at
least $p/(n+1)$ endpoint ranks use that calendar. Its slope
differs from $\gamma$ by $O(1/s)$. The corresponding F is
the transform of the allowed endpoint list modulo Q, which
includes those actual lifts.

Let $\psi$ be a smooth nonnegative function supported in
$[-1,2]$, equal to one on $[0,1]$. Form
$$
         f(y)=\frac{2}{K}\sum_{|k|<K}(1-|k|/K) F(k)e(ky/Q).
$$
This is a sum of nonnegative Fejér kernels with a common
normalization. It is at least one at $2s\,2^{r/p}$ for
the indicated ranks, since $4pK/Q\le1/16$. Hence
$$
     \frac1p\sum_{r\in\mathbb Z}
       \psi(r/p) f(2s\,2^{r/p})\gg1/n .                           \tag{7}
$$
The $k=0$ part is $O(L/K)=o(1/n)$ since $L\ll Q^{0.5223}$
and $1-\lambda>0.5223$ in both cases.

Use Poisson summation on the other terms in (7). By
conjugation we need only positive k, with integrals
$$
        J_{k,m}=\int_{\mathbb R}\psi(u)e(Ak2^u-mp u)\,du,
                          \qquad m\in\mathbb Z.
$$
Outside $m>0$ and $|\log_2(Ak/(mp))|\le4$, the derivative
of the phase has magnitude $\gg Ak+|m|p$ on the support of
$\psi$. All higher derivatives are $O_j(Ak)$, so integration
by parts gives $J_{k,m}\ll_j(Ak+|m|p)^{-j}$ for any fixed
positive integer j. Since $A\gg Q^{1/16}$ in both ranges
and $|F(k)|\le L$, we can discard such terms with negligible
error, even summed over m and k.

More precisely take a smooth cutoff $\chi$ equal to one on
$[-4,4]$ and supported in $[-5,5]$, keeping $m>0$ with the
factor $\chi(z)$, $z=\log_2(Ak/(mp))$. This restricts
$m\le U$. Changing variables $y=u+z$, the retained integral is
$$
     e(mp z)(mp)^{-1/2}\Phi_{mp}(z),\quad
     \Phi_T(z)=\sqrt T\,\chi(z)\int\psi(y-z)e(T(2^y-y))\,dy.
$$
For $T\ge1$ these functions have uniformly bounded derivatives
of every fixed order in z. After differentiation the amplitudes
remain smooth on a fixed compact set in y. The phase has second
derivative $\gg T$ there. To obtain the $O(T^{-1/2})$ bound
for the integral, remove the interval where the first derivative
has magnitude $\le\sqrt T$, of length $O(T^{-1/2})$, and
integrate by parts once on either side using monotonicity of
the first derivative. Thus the ordinary Fourier transform
of $\Phi_T$ is $O((1+v^2)^{-1})$ uniformly.

Invert that transform. In $e((mp+v)z)$ the part depending on k
is exactly $e((mp+v)\log_2 k)$. Consequently (7) implies
$$
 \frac{K}{n}\ll
     \sum_{m=1}^U\frac1{\sqrt{mp}}
         \int_{\mathbb R}|S(mp+v)|\,\frac{dv}{1+v^2}.
$$
Cauchy and $\sum_{m=1}^U 1/m=O(n)$ prove (2).
The diagonal in (2) is $O(UK Q^\beta)$ by (1). This is
$o(K^2 p/n^3)$ since $K p/U\asymp Qp^2/s$ and
$$
   Qp^2/s\ge
   \begin{cases}
      Q^{1-\lambda-o(1)}&\lambda=17/40,\\
      Q^{1-7\lambda/8-o(1)}&\lambda=25/54,
   \end{cases}
$$
with the respective exponents greater than $\beta$.

## 5. Removing all Fourier phases in the upper period range

For every real v,
$$
 \begin{split}
   \sum_{m=1}^U|S(mp+v)|^2
      &\le 2\sum_{|m|\le2U}(1-|m|/(2U))|S(mp+v)|^2\\
      &\le 2\sum_{|m|\le2U}(1-|m|/(2U))|D(mp)|^2 .
 \end{split}
$$
For the second line expand the square and sum in m first.
The kernel between k and l is a nonnegative Fejér kernel
at $p\log_2(k/l)$, so replacing the coefficients by their
absolute values and dropping $1-k/K$ gives an upper bound.
Integrate this comparison in (2). For $\lambda=25/54$ we
have $2\alpha+0.002<\lambda$, hence the zero term can be
discarded by the short first mean in (1). This proves (3)
by symmetry. The diagonal is negligible as in §4.

One interpretation uses the phases $p\log_2 k\bmod 1$
with weights W on $1\le k<K$. If they had no excess in
the mean square of their Fourier transform over the first
$2U$ nonzero modes beyond the diagonal order, (3) would
be impossible. The estimate on the short first mean shows
that this is also a power excess over the squared total
mass as a bound for the **sum** of these energies. We have
no proof that this excess is impossible for the specified p.
