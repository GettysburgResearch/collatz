# A hereditary count using all vertices of a cube

**PROPOSED written theorem with integer certificate.**
We improve the factor $4/5$ in
[FREQUENCIES (6)](../cycles/FREQUENCIES.md#2-a-counting-inequality-for-common-calendars)
to **0.7877** for arbitrary block alphabets. In particular, the
exponent for having any near-rational partner in
[WEDGE](../cycles/WEDGE.md) drops from $0.528/\log_2 3$ to
**below 0.3281**. The new input is a cube estimate on finite
cyclic groups, together with [PROJECTED](PROJECTED.md) and
its classical Subspace Theorem input.

## 1. Statements

Use binary logs, $N=\lfloor\log_3 s\rfloor$,
$\gamma=\log 3$. A family has M paths on $LN$ dates, with
states $X_i$ distinct across paths at every date including
the last endpoint, integers of absolute value $O(s)$. Each
path has a bit $w_i$ on each departure and every two satisfy
$$
       2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y).
$$
Here the $b_i$ are positive integers common to all paths, with
sums $\gamma l+O(1)$ on all intervals of l dates. Partition the
dates into consecutive blocks of maximum length $o(N)$, with
a common nonempty alphabet $B\subseteq\{0,1\}^h$ on every
block of length h. Different blocks may have different alphabets.
For each $\epsilon>0$ and all sufficiently large **fixed**
integers L, uniformly as $s\to\infty$ with these bounds,
$$
    \boxed{\displaystyle \frac{\log M}N
       \le 0.7877\,\frac{\sum_B\log|B|}{LN}+\epsilon+o(1).}       \tag{1}
$$
The sum counts blocks with multiplicity. The argument permits
any number of singleton blocks and any fixed discrepancy bound.

**Application.** Use the admissibility and slope conventions of
[WEDGE](../cycles/WEDGE.md). For every $\eta>0$, some fixed L and
$\kappa>0$ and all sufficiently large s, the number of odd starts
$x\in[s,4s)$ with a partner y satisfying
$$
 \begin{gathered}
   x,y\ \text{admissible through }LN,\qquad
   |y-qx|\le s^\kappa,\qquad q=A/B>0,\\
      1\le A,B\le s^\kappa,\qquad q\notin\langle 2,3\rangle
 \end{gathered}
$$
is $\le s^{0.3281+\eta}$. Admissibility for either start means
starting in $[s,4s)$, staying at or above s, with at most
$\kappa N$ visits at or above $4s$. Indeed WEDGE §§1–3 reduce
the problem to (1) with $\sum \log|B|\le(0.660+o(1))LN$ and
maximum block length $o(N)$. That reduction uses the integer
test of [RATIO_TRANSFER](../cycles/RATIO_TRANSFER.md). Apply
(1) in the contradiction sequence of WEDGE with the new
coefficient and use $0.7877\cdot0.660/\gamma<0.3281$.

## 2. The cube weight

On a block of h dates embed B into $G=\mathbb Z/3^h$ by
$$
              C(x)=\sum_{i=0}^{h-1}3^{h-1-i}2^{b_0+\cdots+b_{i-1}}x_i .
$$
Write $S=C(B)$. On signed bit strings the residue determines
the string, by reduction starting at the last bit. For
$z=(z_1,\ldots,z_j)\in G^j$ define
$$
    n_{j,B}(z)=
         \sum_{x\in G}\prod_{\omega\in\{0,1\}^j}
                     1_S(x-\omega\cdot z).                       \tag{2}
$$
In particular $n_{0,B}=|B|$. In every cube counted in (2), all
edges of a given direction r have identical signed bit differences,
since they have the same residue $z_r$. Thus at each bit at most
one direction is active. Indeed two changing directions would
give four bit values $u,u-d,u-d',u-d-d'$ for $d,d'=\pm1$,
which cannot all be binary. A nonzero direction fixes the
entire bit column across vertices. When all directions vanish
the bit is common to the vertices. Allowing $z_r=0$ and
repeated vertices in the cube is essential.

Fix $K=4$. On any finite abelian group define for nonnegative f
$$
 \mathcal N(f)^{2K}
       =\sum_d\left(\sum_z f(z)f(z+d)\right)^K .
$$
The main finite group bound will be
$$
          \mathcal N(n_{j,B})^{2K}\le |B|^{R_j}
                           \quad (j\ge1),                         \tag{3}
$$
with $R_j$ given in §4. The group in (3) is $G^j$.

### Two Cauchy inequalities

For all nonnegative f and g,
$$
       \left\|\sum_z f(z)g(z+d)\right\|_{\ell^K(d)}
                         \le\mathcal N(f)\mathcal N(g).           \tag{4}
$$
Raise to K and expand with shifts $v_i=z_i-z_1$, $1\le i\le K$.
The sum is the inner product over these lists of shifts of
$\sum_z\prod_i f(z+v_i)$ with the corresponding expression
for g. Apply Cauchy. This also gives the triangle inequality
for $\mathcal N$ by expanding the autocorrelation of a sum
and using the triangle inequality in $\ell^K$.

For a partition of the last bits we need a second inequality.
Given D and E two alphabets on the **same** h dates, use
D on the cube face $\omega_r=0$ and E on $\omega_r=1$, in
place of B in (2). Call the result $n_{j;D,E}$. We claim
$$
     \mathcal N(n_{j;D,E})
         \le \sqrt{\mathcal N(n_{j,D})\mathcal N(n_{j,E})}.        \tag{5}
$$
Write the arguments of $n_{j;D,E}$ as $(v,t)$, with $t=z_r$,
$v\in G^{j-1}$. For fixed v the function is
$$
  f(v,t)=\sum_x g_D(v,x)g_E(v,x-t),\qquad
    g_D(v,x)=\prod_{\omega\in\{0,1\}^{j-1}}
                            1_{C(D)}(x-\omega\cdot v),
$$
and similarly for E. With unnormalized Fourier transforms in
the last coordinate,
$$
     \widehat f(v,\xi)=\widehat g_D(v,\xi)
                         \overline{\widehat g_E(v,\xi)} .
$$
For the K-th power of the autocorrelation in the definition of
$\mathcal N$, expand by Fourier inversion in that coordinate
and sum over its shift. This gives
$$
 \mathcal N(f)^{2K}=|G|^{1-K}
    \sum_{\substack{u,v_1,\ldots,v_K\in G^{j-1}\\
                     \xi_1+\cdots+\xi_K=0}}
      \prod_{i=1}^K
       \widehat f(v_i,\xi_i)\,
             \overline{\widehat f(v_i+u,\xi_i)} .
$$
After substitution the product is the D factor times the
conjugate of the same E factor. Cauchy gives (5), since using
D on both faces makes the transform $|\widehat g_D|^2$.
This includes $j=1$, with $G^0$ the trivial group.

## 3. Removing one bit

Split B by its last bit into prefix alphabets D and E, allowing
either to be empty. On the shorter group put
$a=\mathcal N(n_{j,D})$, $b=\mathcal N(n_{j,E})$.
On reducing the vector argument in (2) modulo three, each of
the following residue classes has a function on that shorter
group after subtracting the last-bit contribution and dividing
by three.

* At zero the function is the sum of $n_{j,D}$ and $n_{j,E}$,
  with norm at most $u=a+b$.
* At $\pm e_r$ it is a mixed face count, with norm at most
  $v=\sqrt{ab}$ by (5). The sign may be exchanged because
  the last-bit coefficient in C is a power of two.
* All other classes are empty by the bit column property.

For a prescribed shift residue in $(\mathbb Z/3)^j$, the
autocorrelation is a sum of cross correlations of these
functions, each translated by a fixed shift on the shorter
group. The translations account for carries when adding the
prescribed residue. By (4) and the triangle inequality, the
$\ell^K$ norm over the remaining shift is at most the cyclic
correlation of the displayed scalar bounds at that residue.
This scalar correlation is $u^2+2jv^2$ at zero,
$2uv+v^2$ at each of $2j$ single-axis shifts and $2v^2$ at
each of $2j(j-1)$ shifts on two axes. Hence
$$
 \mathcal N(n_{j,B})^{2K}\le
       (u^2+2jv^2)^K+2j(2uv+v^2)^K+2j(j-1)(2v^2)^K.               \tag{6}
$$
This use of a mixed cube bound lets us average all vertices of
a cube even for an arbitrary correlated alphabet B.

## 4. The powers

For $1\le j\le17$, let $T_j(y)$ be the right side of (6)
at $u=1+y^2,v=y$. It has degree $d=4K=16$. Use q in row j
of DENOMINATORS in [check_cubes.py](check_cubes.py), and
set $R_j=p/q$ where p is the bit length of $T_j(1)^q$.
For $0\le t\le1$ the certificate proves
$$
                T_j(t^{R_j/d})\le(1+t)^{R_j}.                    \tag{7}
$$
Consequently (3) follows by induction on h. Assume
$|D|\ge|E|$, the other case being symmetric. Substitute
$a\le |D|^{R_j/(2K)}, b\le|E|^{R_j/(2K)}$ into (6) and
divide by $|D|^{R_j}$. This leaves (7) at $t=|E|/|D|$.
Empty alphabets and the length-zero case are immediate.

For $j>17$ take $R_j=2K(j+1)$ in (3). Indeed
$\mathcal N(n_{j,B})\le\sum_z n_{j,B}(z)$ by the
$\ell^1$ bound on the autocorrelation, and a cube is specified
by its base and the j adjacent vertices.

For the exact check of (7), write $T_j(y)=\sum_i c_i y^i$ and
substitute $t=z^{dq}$. The log derivative with respect to z
of the ratio of the two sides has the same sign on $(0,1)$ as
$$
        D(z)=\sum_i c_i\big(i z^{ip}-(d-i)z^{ip+dq}\big).
$$
The coefficients of $(1+x)^{d(p+q)}D(1/(1+x))$, in increasing
order omitting zeros, are first positive and then negative.
This is checked by binomial expansion. Thus the transformed
polynomial changes sign just once for positive x by Descartes'
rule and the signs at the two ends. The derivative in z is
negative first and then positive. It suffices to check the
ratio at zero and one, where (7) holds by construction.

## 5. From the finite group to the calendar

Set $\lambda=\sigma=8/13$ so that $\sigma=2K(1-\lambda)/(K+1)$.
As in [RISES §3](RISES.md#3-entropy-iteration), form a tuple
$A_j$ of j differences at fixed anchors. Each difference comes
from a pair of paths agreeing on the following
$\lfloor\lambda N\rfloor$ bits. The tuple specifies every past
signed bit difference. On a common past I of $L_j N$ dates let
$z_B(A_j)$ be its vector of signed carry residues on a complete
block B. At every stage we will have $n_{j,B}(z_B)>0$.
Write $\langle u\rangle_I$ for the sum of a charge on complete
blocks divided by $|I|$, and $\mathsf H$ for entropy in bits.
We have
$$
 \frac{\mathsf H(A_j)}N+
        \sigma\,\mathbb E\langle\log n_{j,B}(z_B)\rangle_I
       \le \frac{\sigma R_j}{2K}\langle\log|B|\rangle_I
                          +O(1/L_j)+o(1).                         \tag{8}
$$

Here are the details of the substitution in
[PROJECTED §1](PROJECTED.md#1-a-projection-bound-for-weighted-differences).
On each block and for each vector of signed strings use the
weight in (2), allowing the string if this weight is positive.
The signed strings are uniquely determined by their residues.
Thus the two-copy carry difference histogram modulo $3^h$ is
exactly the autocorrelation of $n_{j,B}$. By (3) its K-th
moment is at most $|B|^{R_j}$. The proof of PROJECTED uses
only this moment, including its bound on translated arguments
by Hölder. For a concatenation, the translated moment is at
most the product of these bounds with **no factor per block**.
This follows by reading from the newest block, subtracting
the actual carries chosen and then dividing by the modulus.
The same bound holds for the integer moment by positivity.
The list argument there is unchanged, since the individual
errors are signed bits, the windings have bounded discrepancy,
and the same prefix length applies at every anchor.

On each of the $2K$ pieces in a window of length $2K\ell$
with $\ell=\lfloor(1-\lambda)N/(K+1)\rfloor$, use this
product of moment bounds. The Cauchy step between the two
groups and Hölder over each set of K pieces cost a power
$1/(2K)$ of the product over the whole window. A bounded
number of cut blocks can use unrestricted signed strings
at cost $2^{o(N)}$, since their lengths are $o(N)$ and
j is fixed. Use geometric averaging over windows with a gap
of at least N dates to each anchor. The logarithms of all
weights on the support are bounded by the block lengths.
A complete interior block is covered in $\sigma N+o(N)$
windows out of $L_j N-O(N)$, with only $O(N)$ dates near
the ends. This yields the stated errors for the averages
of both weights and log moments. Finally apply
$\mathsf H(A)+\mathbb E\log f(A)\le\log\sum_a f(a)$ to
the geometric mean f of the window weights. This proves (8).

## 6. Iterating the estimate

Initially take X uniform among the M paths, with $A_0$ empty.
At stage j use a law of $(A_j,X)$ on an interval $I_j$ as above.
The invariant is that the word of X on every complete block
starts a cube in (2) with the specified vector $z_B(A_j)$.
Indeed at stage zero there is just the word itself. To pass
to stage $j+1$, take a fixed date t in $I_j$ with $L_{j+1}N$
preceding dates and the required prefix following it.
Write P for the prefix of X, beginning at t, and independently
resample Y from the law of X conditional on $A_j,P$.
Add $X_t-Y_t$ to the tuple and use the preceding interval
as $I_{j+1}$. On every complete block there, the two old
cubes of X and Y form the two faces of the new cube, since
the old vector is common and the bases differ by the signed
carry of the new axis. This proves the invariant.

Distinctness at t gives the entropy identity
$$
   2\mathsf H(A_j,X)=\mathsf H(A_j)+\mathsf H(P\mid A_j)
                                      +\mathsf H(A_{j+1},X).
$$
In fact $(A_j,X,Y)$ and $(A_{j+1},X)$ determine each other,
and P is common to the conditionally independent draws.
At each complete block of P, X has at most
$n_{j,B}(z_B)$ choices given $A_j$, by the invariant.
Averaging the prefix entropy over t thus gives
$$
   \mathbb E_t\,\mathsf H(P\mid A_j)/N
       \le\lambda\,\mathbb E\langle\log n_{j,B}(z_B)\rangle_{I_j}
           +O(1/L_j+L_{j+1}/L_j)+o(1).
$$
Cut blocks cost $o(N)$ in log counts and the end errors come
from the admissible dates t. We average separate identities
for fixed t, so the anchors remain fixed when using (8).

Use a fixed depth m. Put $B_j'=\mathsf H(A_j,X)/N$. At the
root we get $2B_0'\le\lambda\langle\log|B|\rangle_{I_0}
+\mathbb E_t B_1'$ up to the stated errors. For $1\le j<m$,
use (8) with $\lambda=\sigma$ to obtain, up to such errors,
$$
       2 B_j'\le \frac{\sigma R_j}{2K}\langle\log|B|\rangle_{I_j}
                                      +\mathbb E_t B_{j+1}' .
$$
The expected block averages on the next interval equal the
current average up to $O(L_{j+1}/L_j)+o(1)$ by the same
end count. At depth m, $B_m'\le(m+1)\gamma+o(1)$ by the
integer sizes of the differences and states. This residual
will be multiplied by $2^{-m}$.

Thus the coefficient of the original block log average is at
most
$$
 \frac4{13}+\sum_{j\ge1}\frac{R_j}{13\cdot2^{j+1}}
 \le\frac{4609431295583}{5851895562240}<0.7877.
$$
The sum after $j=17$ uses
$\sum_{j>l}(j+1)2^{-j}=(l+3)2^{-l}$.
First take m large so that the residual is as small as
desired. Then choose the fixed lengths from the innermost
outwards with successively larger ratios to absorb the
remaining errors, as in RISES. This proves (1).

## 7. Verification

Run with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B check_cubes.py
~~~

The script uses exact integers and fractions, verifies the
coefficient signs for (7) and checks the final rational
comparisons. It also reconstructs each polynomial by direct
correlation of the nonzero classes and the two contributions
at zero in $(\mathbb Z/3)^j$. The mixed-face estimate and the
calendar argument are written proofs. No nontrivial cycle is
excluded by this alone.
