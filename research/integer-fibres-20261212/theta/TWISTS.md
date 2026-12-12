# A determinant with several multipliers for unequal growing runs

**PROPOSED.** Consider positive rational inputs of odd denominator
under the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. Fix a binary tape
made of stages $n=0,1,\ldots$ of the form
$$
                  V_1^n G_1\cdots V_h^n G_h .                    \tag{1}
$$
Each $V_i$ is nonempty and each $G_i$ is any fixed word. In
particular, fixed multiples of n in exponents can be included
by replacing a word by a power. There is **no equal density
hypothesis**. Write $\lambda_i=3^{H_i}/2^{L_i}$ from the grade
and length of $V_i$, and
$$
 q=\prod_i\lambda_i=P/D>1,\qquad
 P=3^{\sum H_i},\quad D=2^{\sum L_i},\qquad \rho=\log_P D .
$$
We treat the expanding case. Define a set of suffix slopes
$\mathcal V=\{\prod_{i>t}\lambda_i:1\le t\le h\}$. One can omit
zero-coefficient modes as specified below.

Take any m positive rational numbers $w_b$ supported on 2 and 3,
in distinct cosets modulo $q^\mathbb Z$. Let r be the number of
cosets meeting the product set $\{w_b v:b\le m,v\in\mathcal V\}$.
Set
$$
 B=1+1/m,\quad C_2=B/r+1/r^2,\quad
 C_3=B/r-1/r^2+\frac{m}{r^2(r+1)(r+m)}.
$$
If
$$
                     (1-\rho) B^2<\rho C_2+C_3,                 \tag{2}
$$
then any positive reduced $x=a/b$ following N bits of (1) satisfies
$$
                       N\ll 1+\log\max(a,b).                     \tag{3}
$$
The implied constant may depend on the fixed tape and multipliers.
For $m=1$ condition (2) is exactly the noncyclotomic two-prime
inequality of
[TWO_PRIME_HANKEL](https://github.com/GettysburgResearch/collatz/blob/dd245a712f985909f541590e3f6c179b7ba011e4/research/pointwise-run-defects/TWO_PRIME_HANKEL.md).
We use its backward-shift method below. The new ingredients
are several multipliers on one determinant, recovery of the
finite length bound, and uniform real nonvanishing by a
diagonally scaled Vandermonde inverse. The alternative method of
[SEPARATE](SEPARATE.md) can do much better at equal densities.

## 1. A case with an unequal last run

Take h equal to 25. Alternate $111100$ and $110011$ in the first
24 positions, then use $1100$. Take all intervening words empty.
The first slope is $\lambda=81/64$, the last is $\mu=9/16$.
Here $P=3^{98}, D=2^{148}$. None of the cyclic differences of
fixed points vanishes. Indeed the first two fixed points are
distinct and negative and the last is positive. The suffix slopes
modulo $q^\mathbb Z$ are $\lambda^{-j}$ for $0\le j<25$.
Since $\lambda,\mu$ are multiplicatively independent, the five
multipliers $\lambda^{-j}$ for $0\le j<5$ give $r=29$. The
threshold in (2) is
$$
         \rho>6003899/6358884,\qquad 0.952<\rho<0.953 .
$$
In contrast, the earlier single determinant needs $\rho>0.960$
even with its displayed cyclotomic saving, since
$\Gamma_{25}\le 1/(3\cdot26^2)$ by comparison with
$\sum j^{-2}=\pi^2/6$.

More generally let $h-1$ runs have a common slope and let the
last have an independent slope. The same choice gives
$r=h+m-1$. Taking $m\sim\sqrt h$, the right side of the
equivalent drift bound
$$
               1-\rho<\frac{C_2+C_3}{B^2+C_2}
$$
is $(2+o(1))/h$, against $(1+o(1))/h$ at $m=1$.

## 2. The stage recurrence and the determinant

Use the affine map of every word even if the tape eventually
ceases to be legal. Let $z_n$ be the stage-start value centered
at the fixed point of $V_1$. Center at the corresponding fixed
point $\xi_i$ at each intermediate boundary. The i-th transition
in the stage has multiplier $\gamma_i\lambda_i^n$, with
$\gamma_i$ the slope of $G_i$, and offset
$G_i(\xi_i)-\xi_{i+1}$ with cyclic subscripts. Therefore
$$
         z_{n+1}=u q^n z_n+\sum_{v\in\mathcal V}c_v v^n,         \tag{4}
$$
where $u=\prod\gamma_i$ and the $c_v$ are fixed rationals.
Modes with $c_v=0$ may be omitted for the coset count, keeping
at least one mode. The fixed points have odd denominators even
for contracting run words. Multiply the whole sequence and its
$c_v$ by the input denominator and a fixed positive integer if
needed. Then $z_n$ are ordinary integers through every legal
stage, (4) is unchanged in form, and $|c_v|=O(b)$. We use this
scaled sequence henceforth.

Let k tend to infinity through multiples of m. Use a fixed
positive integer offset M, chosen in §3. The matrix is
$$
     A_{i,(t,j)}=w_t^i z_{M+i+j},\qquad 0\le i<k,\quad
                        1\le t\le m,\quad 0\le j< k/m .
$$
Assume at least $M+12k$ stages are legal. The determinant lies in
$\mathbb Z[1/6]$. We show it is nonzero and estimate it at the
three places. All constants below are independent of the input
and k.

## 3. A uniform inverse at the real place

Let $Q_n=u^n q^{n(n-1)/2}$. Equation (4) gives
$$
        z_n/Q_n=\kappa+O(b\,C^n q^{-n^2/2}),\qquad
                 b\ll\kappa\ll a+b
$$
for a fixed $C>1$. Indeed the differences of the ratios are
bounded by a fixed exponential times $bq^{-n^2/2}$ and summable.
For the lower bound use the **uncentered** affine stage maps.
All offsets are nonnegative and one fixed stage has a positive
offset since the total growing grade is positive. Thus after
division by $Q_n$, the uncentered quantity before scaling is
bounded below by a fixed positive constant eventually, and
the subtracted center divided by $Q_n$ tends to zero. This uses
the entire prescribed affine tape only as real affine maps.

Replace each $w_t$ by a representative in $[1,q)$ and order the
columns by $\lambda_j'=w_t q^j$, retaining a separate column index
s for this pair. Denote its node by $y_s$. Successive ratios of
the nodes are at least a fixed $R>1$ since the fractional logarithms
are finitely many and distinct. Divide out row and column factors
using $Q_{M+i+j}=Q_{M+i}Q_{M+j}q^{ij}/Q_M$. The remaining
matrix has entries
$$
    y_s^i(1+e_{is}),\qquad
   |e_{is}|\le C_1 C^{M+i+j} q^{-(M+i+j)^2/2}.
$$
Write it as $V+E$. The rows of $V^{-1}$ are the coefficients
of the Lagrange basis polynomials. For $p_s=\prod_l(y_s+y_l)$
we have
$$
 \begin{aligned}
 \sum_i |(V^{-1})_{si}|y_t^i
 &=\prod_{l\ne s}\frac{y_t+y_l}{|y_s-y_l|}\\
 &=\frac{p_t}{p_s}\frac{2y_s}{y_t+y_s}
       \prod_{l\ne s}\frac{y_s+y_l}{|y_s-y_l|}
 \ \le\ C_R\,p_t/p_s .
 \end{aligned}
$$
The product is bounded by
$\prod_{l\ge1}[(1+R^{-l})/(1-R^{-l})]^2<\infty$.
Thus conjugating $V^{-1}E$ by the diagonal of the $p_s$
gives maximum row sum at most
$C_R\sum_t\sup_i|e_{it}|$. Each j occurs m times. The last
quantity tends to zero as M grows, uniformly in k. Fix M so it
is less than one. This proves real nonvanishing.

By the permutation expansion and increasing rearrangement
of i against the repeated j values,
$$
  \log_P|\det A|\le (1-\rho) B^2 k^3/6
                    +k\log_P(a+b)+O(k^2).                       \tag{5}
$$
Indeed the maximum of $\sum (i+j)^2/2$ pairs $j=\lfloor i/m\rfloor$
with i, and the remaining logarithms are at most linear per entry.

## 4. Finite dyadic expansion

Write $w(x)=v_2(x)/\log_2D$. Solve (4) backward for T steps,
where $T=10k$. At any argument $n=M+i+j$ in the matrix,
$$
 z_n=\sum_{v,1\le l\le T} b_{v,l}(vq^{-l})^n
       +u^{-T} q^{-Tn-T(T-1)/2} z_{n+T},\quad
 b_{v,l}=-c_v v^{l-1} u^{-l}q^{-l(l-1)/2}.
$$
The last index is covered by the finite legality assumption.
The notation $v$ in the sum denotes a suffix slope. We have
$w(b_{v,l})\ge l^2/2-O(l+1)$, uniformly even after input scaling.
For the determinant, expand each column as a sum of pure
exponentials and an error vector. Each error entry has
$w\ge 50k^2-O(k)$ by integrality of the terminal value.

In a term with s pure columns the corresponding nodes
$y=w_t v q^{-l}$ must all be distinct, or the determinant vanishes.
Choose a coset representative for every one of the r product cosets.
After changing each level by $O(1)$, the nodes are representatives
times $q^{-l'}$, at most r per integral level. Thus in increasing
order of $w(y)$, the p-th valuation is at least $p/r-O(1)$ for
$1\le p\le s$. For the corresponding l the same lower bound holds.

The determinant cost from the pure columns, in any permutation,
is at least
$$
 \sum_{p=1}^s\left[\frac{p^2}{2r^2}
          +\frac{p}{r}\left((s-p)+\frac{s-p}{m}\right)\right]
             -O(k^2)=C_2 s^3/6-O(k^2).
$$
For this inequality the exponents i are distinct nonnegative
integers, and j has multiplicity at most m. Pair each of those
lists separately in reverse order with the increasing lower bounds
$p/r$. The fixed M, valuation offsets, rounding and the terms
$O(l+1)$ cost $O(k^2)$ in total. The argument applies after
grouping each pure-column choice as a whole determinant, since
repeated nodes must first be discarded. Each remaining error
column contributes at least $50k^2-O(k)$, more than the loss
from replacing $k^3$ by $s^3$ since $C_2\le3$. Consequently
$$
                      w(\det A)\ge C_2 k^3/6-O(k^2).            \tag{6}
$$

## 5. Forward differences at 3

Use $w(x)=v_3(x)/\log_3 P$ in this section. Extend (4)
algebraically to negative indices. At all indices used below,
$w(z_n)\ge-O(1+|n|)$. At nonnegative legal indices this follows
from integrality. In passing back to $n=-j<0$ the multiplier is
$u^{-1}q^j$ of valuation $j-O(1)$ and the subtracted terms have
valuation at least $-O(j+1)$. Induction gives the assertion.

Let N denote backward shift of the row index. Take r representatives
$\beta$ of the product cosets, so $w_t v=\beta q^a$ with
$|a|\le C$ for some fixed nonnegative integer C. For $l>0$ use
$$
       A_l(N)=\prod_\beta\prod_{a=-C}^{l-1+C}(1-\beta q^a N),
                   \qquad A_0=1 .
$$
The coefficient of $N^e$ has valuation at least
$e^2/(2r)-O(e+1)$, since at most r factors occur per level.
At each column $(t,j)$ the sequence in i is $w_t^i z_{M+i+j}$.
Iterate (4) forward l times. All inhomogeneous parts as functions
of i are sums of exponentials with bases $w_t v q^a$ for
$0\le a<l$, so are killed by $A_l$. The remaining term is
$$
        w_t^i u^l q^{l(M+i+j)-l(l+1)/2}z_{M+i+j-l}.
$$
An e-fold backward shift of this term loses $le$ in the displayed
q power. Using $e^2/(2r)-le\ge-rl^2/2$ and the linear valuation
bound gives for the transformed entry
$$
            w((A_l A)_{i,(t,j)})
             \ge l(i+j)-(r+1)l^2/2-O(k),                       \tag{7}
$$
where $A_l$ acts on the column sequence. This also holds for
$l=0$. Negative indices are used only in this decomposition.

For $0\le x\le1$ define
$$
 X(x)=x+(1-x)/m,\qquad R(x)=\min(x/r,X(x)/(r+1)).
$$
Use $l_i=\max(0,\lfloor kR(i/k)\rfloor-2C)$, ensuring
$\deg A_{l_i}\le i$. Apply these row operations in descending
order. They are unit triangular. Since $l_i$ is nondecreasing,
the smallest permutation sum in (7) pairs j in descending order
with i in ascending order. Hence
$$
  w(\det A)\ \ge\
    k^3\int_0^1(RX-(r+1)R^2/2)\,dx-O(k^2)
       =C_3 k^3/6-O(k^2).                                      \tag{8}
$$
For the integral, using $R=x/r$ everywhere gives
$(B/r-1/r^2)/6$. On $x>r/(r+m)$ replace it by $X/(r+1)$,
adding the integral of
$[(r+m)x-r]^2/[2m^2r^2(r+1)]$ there. This yields exactly the
last summand in $C_3/6$.

## 6. The finite conclusion

For this nonzero determinant in $\mathbb Z[1/6]$, the product
of its real, dyadic and 3-adic absolute values is at least one.
By (5), (6) and (8) its log to base P is at most
$$
     -[\rho C_2+C_3-(1-\rho)B^2] k^3/6+
                  k\log_P(a+b)+O(k^2).
$$
If (2) holds, this implies $k^2\ll 1+\log(a+b)$. Take k the
largest allowed multiple of m with $M+12k$ complete stages in
the tested prefix. The number of steps before the next such
threshold is $O(1+k^2)$ by the linear stage lengths. The bounded
case of too few stages is immediate. This proves (3).

In particular one also obtains (3) throughout the earlier
single-multiplier **cyclotomic** range by taking $m=1,w_1=1$
and invoking the linked divisibility argument. In that case
the determinant is the principal Hankel determinant translated
by the fixed M. The same polynomial divisibility applies directly
to the shifted row and column lists, since the annihilators of
each Taylor coefficient there kill its whole sequence, hence
also its M-shift. Equivalently, after the fixed shift the new
initial value and parameters are still in $\mathbb Z[1/6]$
after a fixed common scaling of the recurrence and the input
denominator clearing above. The integral cyclotomic factors
away from 6 then add $\Gamma_h k^3+o(k^3)$ to the required
base-P log product, uniformly in the initial numerator and
denominator. This final extension uses the pinned written
argument for the cyclotomic factors. The five-multiplier example
uses only (2).

**Boundary.** The coset count depends on the ordering of the
growing words through their suffix slopes. If the product set
expands quickly, several multipliers need not help. No analogous
bound has been shown for arbitrary positive trajectories.

[Separate.lean](Separate.lean) checks the identity for the capped
quadratic and the two example margins.
[check_twists.py](check_twists.py) checks the 29 product classes,
55 finite inverse expansions and 225 exact interpolation identities.
The nonvanishing and determinant estimates above are written.
