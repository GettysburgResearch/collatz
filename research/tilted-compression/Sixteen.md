# A .09110 saving via a sixteen-point Euler system

**Explore · PROPOSED, written proof with an integer certificate.**
For $T(2u)=u,\ T(2u+1)=3u+2$ on nonnegative integers write
$\Delta(j)=(\log_2 3)J_j-j$, where $J_j$ counts odd departures
before date $j$. On any progression
$x=u+D z,\ 0\le z<2^k$ allowed in [Omission §1](Omission.md),
$$
 \boxed{\#\{x:\Delta(j)\ge-10^{-7}k\ (0\le j\le180k)\}
                                            \ll 2^{.90890 k}.}     \tag{1}
$$
The progression can be any nonnegative translate of an interval,
or have odd stride of size $2^{O(k)}$ supported on a fixed finite
prime set, also allowing an extra odd factor of size $2^{o(k)}$.
The single-orbit consequence is $O(m^{.90890})$ distinct states
in any interval of $m$ consecutive integers. The constants
remain ineffective and individual exceptional orbits are not
excluded.

## 1. Parameters and reduction

Use the four-letter version of [Octet §§1,3](Octet.md), with
$$
 \begin{aligned}
 (p_1,p_2,p_3,p_4)&=(.612,.626,.627,.629),& c&=.00018,\\
 d_i&=\log_3(p_i/(1-p_i)),&d&=\tfrac14\sum_i d_i,\\
 B&=\tfrac14\Big(c+\sum_i(-\log_2(1-p_i)-d_i)\Big),\\
 \lambda&=10/11,\qquad a=5/11,\qquad \rho=11/6,\\
 C&=180,\qquad g=.09110 .
 \end{aligned}
$$
With these substitutions the arbitrary-omission bound (2) and
both stopping statements of Omission hold. In particular on
any fixed linear horizon one can stop when cumulative positive
length first reaches $(11/6)k$, requiring the prefix barrier
only through that date. At the full $180k$ horizon one can
instead have smaller cumulative positive length.

The noise $\mu$ now is the law in $\mathbb Z/16$ of
$$
       V=\sum_{t=0}^3 b_t 2^t3^{-\sum_{i\le t} b_i},
 \qquad  \Pr(b_t=1)=p_{t+1}
$$
for independent bits. Set $P h(x)=\mathbb E h(x-V)$ with uniform
norms. The required norm inequality is
$$
                         \|P h\|_{22}\le 2^c\|h\|_2 .             \tag{2}
$$
Indeed the input divergence coefficient in Octet §3 becomes
$2/22=1/11$. Charge $2c$ per complete group of four, averaging
over four offsets and over the fair split. The cross entropy then
includes $c/4$ per retained letter as in the stated $B$.
There are at most six leftover letters per piece. With
$d(1-\rho/180)>5/11$ and $\rho(1-B)-2\cdot10^{-7}>.09110$,
the proof of (1) follows from (2).

## 2. Reducing the norm to symmetric stationary points

Let $M$ be the optimal norm in (2) before imposing the bound.
By compactness, positivity of the operator and taking absolute
values, there is a real nonnegative maximizer $h$ with $\|h\|_2=1$.
Put $F=P h$. The multiplier equation on the full real unit sphere
is
$$
                         P^* F^{21}=M^{22} h .                    \tag{3}
$$
Write $m_j=|\mathbb E e^{2\pi i j V/16}|$. From (3) and
nonnegativity of $F^{21}$ we have
$|\widehat h(j)|\le m_j\widehat h(0)$ with normalized Fourier
coefficients. Now change the phases of $\widehat h(j)$ so that
every Fourier coefficient of the output is nonnegative real.
This preserves reality by conjugate symmetry, and preserves
the input norm. For zero multipliers the corresponding input
coefficients vanish. The output moment of even order 22 can
only increase by the zero-frequency expansion, so it still
equals $M^{22}$. Moreover the new output is strictly positive
since
$$
         \sum_{j\ne0}m_j^2=16\sum_x \mu(x)^2-1<1 .
$$
In fact its constant term dominates the sum of the other
coefficients by the bound from (3). We may therefore take
this new maximizer, still satisfying (3), with $F>0$ real,
even and maximal at zero.

The operator $PP^*$ is convolution by the probability mass
function $C_i=\sum_j\mu(j)\mu(j-i)$. Normalize
$R_t=F(t)/F(0)$, $S=16^{-1}\sum_t R_t^{22}$, and write
$$
                    L_t=\sum_j C_{t-j}R_j^{21}.
$$
Applying $P$ to (3) gives $L_t=M^{22} F(0)^{-20}R_t$.
Since $M^{22}=F(0)^{22}S$, this entails
$$
        R_0=1,\qquad R_t=L_t/L_0,\qquad
                          M^{22}=L_0^{11}/S^{10}.                \tag{4}
$$
Also $1\ge R_t\ge\min C_i/\max C_i>.7$ by the checked
entries. By symmetry $R_{16-t}=R_t$, so only eight free
coordinates remain. We verify on all possible solutions
$$
                         L_0^{11}<1.00274\, S^{10}.
$$
The coefficient is less than $1+22c\ln 2<2^{22c}$.

## 3. Integer certificate

Run `python3 -B hexadec.py` in this directory with
assertions enabled, using Python 3.9 or later. The
[script](hexadec.py) needs only the standard library and
the rational logarithm enclosures from [check.py](check.py).
It computes $\mu$ directly from the sixteen words and folds
the two equal coordinates into each appropriate column of the
convolution matrix, using common denominator $1000^8$.

The outer box has grid denominator $G=2^{27}$ and includes
all $R$ in §2. Suppose the current box has endpoints
$l_j/G,u_j/G$. For $t\ne0$ take
$r=\lfloor(l_t+u_t)/2\rfloor$ and use
$$
                 G R_t-r=(G L_t-rL_0)/L_0 .
$$
The numerator is linear in $R_j^{21}$, so bound it by evaluating
each summand at the two endpoints and summing the respective
minima and maxima. Bound the positive denominator likewise.
Take the smaller quotient for a lower bound and the larger
for an upper bound, then round outwards and intersect.
An empty intersection discards the box. This can be iterated
in any order or stopped early.

After tightening, take upper $L_0$ and lower $S$ by evaluating
at the respective corners. Discard the box as certified if
these bounds prove the desired strict inequality. Otherwise
split a longest coordinate into two closed intervals sharing
their midpoint rounded to the grid and check both children.
An assertion prevents any unresolved grid-scale box being
accepted. The check visits 77,203 boxes, excluding 36,847
and proving the norm test on 1,755 leaves. No assumptions of
uniqueness, convergence to a particular extremum or absence
of nonsymmetric stationary points enter this check.
