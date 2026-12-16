# A single terminal height pays for all repeated contacts

**Proposed conditional theorem.** I use the effective truncated Vojta inequality
in the [December 11 OpenAI manuscript, Theorem A][V] as an external
hypothesis. I have not verified it. The application is to a fixed ordinary
escaping Collatz orbit. It imposes a restriction on that orbit and does
not rule one out. All logarithms are natural unless otherwise specified.

Choose odd time and write
$$
2^{a_i}x_{i+1}=3x_i+1,\qquad T_i=\sum_{k<i}a_k,\qquad
z_i=\frac{2^{T_i}x_i}{3^i},\qquad
C_{ij}=\sum_{i\le k<j}3^{j-1-k}2^{T_k-T_i}.
$$
Every $x_i$ is positive and odd and $a_i\ge1$. Thus
$$
z_j-z_i=\frac{2^{T_i}C_{ij}}{3^j},\qquad
\frac{z_{i+1}}{z_i}=1+\frac1{3x_i},\qquad (C_{ij},6)=1.
$$
For $i>0$ also $(x_i,6)=1$. Fix $x_0$ throughout and assume all
the $x_i$ are distinct. These are the same brackets as in
[Windows](../../adelic/WINDOWS.md).

## 1. A finite test for any fixed number of dates

Fix $r\ge1$, and let $0<i_1<\cdots<i_r=N$. Form a graph with these
dates and two additional roots $O$ and $0$, having respective coordinates
$0$ and $z_0=x_0$. Give the edges the following positive integer labels.

| Edge | Label |
| --- | --- |
| $O,i$ | $x_i$ |
| $0,i$ | $C_{0i}$ |
| $i,j$ for selected $i<j$ | $C_{ij}$ |

There is no edge between the roots. For each $p>3$ put
$$
W_p=\max_F\sum_{e\in F}v_p(\mathrm{label}(e)),
$$
where $F$ runs over forests with two trees, each containing exactly one
root. A root alone is permitted. The maximizing forest may depend on $p$.

Given $\varepsilon>0$, there is a finite list of affine hyperplanes
$$
                  \sum_{a=1}^r b_a i_a=c,\qquad
            b\in\mathbb Z^r\setminus\{0\},\quad c\in\mathbb Z,
$$
depending only on $x_0,r,\varepsilon$, such that outside their union
$$
\boxed{\quad
 \sum_{p>3}(W_p-1)_+\log p
 \ \le\ \sum_{a=1}^r\log x_{i_a}
       -\sum_{a<r}\log\frac{z_{i_{a+1}}}{z_{i_{a+1}}-z_{i_a}}
       +\varepsilon N+O_{x_0,r,\varepsilon}(1).
 \quad}                                                     \tag{1}
$$
The archimedean subtraction is useful for steep escapes. In particular
if the selected dates are **future minima**, meaning
$x_i\le x_k$ for all $k\ge i$, the right side is at most
$$
                   \log x_N+(r-1)\log N+\varepsilon N+O(1). \tag{2}
$$
Thus in fixed-size configurations of such dates with every nonzero
integer linear combination tending to infinity in absolute value, the
entire excess on the left is at most $\log x_N+o(N)$.
The logarithm of the terminal state is paid just once.

More generally, (1) with $o(N)$ in place of $\varepsilon N+O(1)$ holds
along *any* sequence of configurations on which every fixed nonzero
polynomial in the $z_{i_a}$ over $\mathbb Q$ is eventually nonzero.
Section 4 obtains this genericity for **every pair** of subexponential
endpoints, with no restrictions on the integer relations of the dates.

## 2. Place-dependent sections of one line bundle

On $Y=(\mathbb P^1)^r$ with coordinates $y_1,\ldots,y_r$, take the
boundary given by the coordinate hyperplanes at $0,x_0,\infty$ and all
pairwise diagonals. On its open complement $U$ the vertices have distinct
coordinates $0,x_0,y_1,\ldots,y_r$. Take a projective log resolution
$\pi:X\to Y$ that is an isomorphism over $U$ and let $D$ be the reduced
inverse image of the boundary. This uses ordinary characteristic-zero
log resolution. The original diagonals need not have normal crossings.
Use $L=K_X+D$ and $A=\pi^*\mathcal O_Y(1,\ldots,1)$, which is big.

For each permitted forest orient the edges towards the roots and put
$f_e=y_{\rm child}-y_{\rm parent}$, interpreting root values as constants.
Then
$$
 s_F=\bigwedge_{e\in F}\frac{df_e}{f_e}
      =\pm\frac{dy_1\wedge\cdots\wedge dy_r}{\prod_{e\in F} f_e}
$$
is a global section of $L$. The sign formula follows by ordering children
after parents, so the derivative matrix is triangular up to permutation.
Each $f_e$ is a unit on $U$. At any point of $X$ it is a local unit
times an integral monomial, possibly with negative exponents, in the
local boundary parameters. Thus its logarithmic differential has only
logarithmic poles, proving the assertion about $s_F$.

For a rational point $y\in U$ and its lift $P$,
$$
 h_L(P)\ \ge\ \sum_v \log\max_F\left|\prod_{e\in F} f_e(y)^{-1}\right|_v
               -O(1).                                        \tag{3}
$$
Indeed the right side up to the constant is the projective height of the
values of these sections in the frame $dy_1\wedge\cdots\wedge dy_r$.
To see the direction even in the presence of base points outside $U$,
tensor $L$ with a sufficiently positive globally generated bundle $B$
so $L\otimes B$ is globally generated, include the products of the
$s_F$ with a generating list for $B$ in a generating list for
$L\otimes B$, then subtract $h_B$. No subtraction of two upper bounds
is involved.

At $y=(z_{i_1},\ldots,z_{i_r})$ the summand at $p>3$ is exactly
$W_p\log p$ by the bracket identities. At 2 and 3 use the star rooted
at $O$. Together they give at least
$$
 \sum_a(T_{i_a}\log2-i_a\log3)
                 =\sum_a(\log z_{i_a}-\log x_{i_a}).
$$
At infinity use the path from $O$ through the dates in increasing order.
Its contribution is
$$
 -\log z_{i_1}-\sum_{a<r}\log(z_{i_{a+1}}-z_{i_a})
 =-\sum_a\log z_{i_a}
  +\sum_{a<r}\log\frac{z_{i_{a+1}}}{z_{i_{a+1}}-z_{i_a}}.
$$
At almost every finite prime reduction meets $D$ exactly when reduction
downstairs meets the chosen boundary. This follows by spreading out the
fixed proper morphism and the equality of supports of the boundary
preimages. For $p>3$ contact downstairs means some edge label is
divisible by $p$, equivalently $W_p\ge1$, since every edge extends to
an allowed forest. Hence
$$
               N^{(1)}(D,P)=\sum_{p>3:W_p\ge1}\log p+O(1).
$$
All omitted places together change this truncated count by $O(1)$.

For our rational points the discriminant term in [Theorem A][V] is zero.
Also $h_A(P)=\sum_a h(z_{i_a})+O(1)=O_{r,x_0}(N)$, by
$z_i\le x_0(4/3)^i$. Choose the tolerance in that theorem sufficiently
small. Combining its upper bound with (3) gives (1) off a proper closed
exceptional locus. To obtain (2), use
$$
 \log x_i-\log\frac{z_j}{z_j-z_i}
  =\log\frac{x_i C_{ij}}{3^{j-i}x_i+C_{ij}}
  \le \log\frac{C_{ij}}{3^{j-i}}.
$$
At a future minimum $i$ we can bound the expression *before* the last
inequality more directly. Since $z_k\le z_j$ for $i\le k<j$,
$$
 x_i\frac{z_j-z_i}{z_j}
       =\sum_{k=i}^{j-1}\frac{x_i z_k}{3x_k z_j}
       \le (j-i)/3.
$$
This also applies to minima relative just to the interval $[i,j)$.

## 3. Exceptional loci and prime multiplicities

The exceptional locus on $X$ projects to a proper closed subset of $Y$.
On the affine chart take any nonzero polynomial vanishing on its image.
If it vanishes at our tuple, at least two distinct monomials $a_m y^m$
and $a_n y^n$ have equal minimum 3-order. Since $v_3(z_i)=-i$ for
$i>0$, this gives
$$
             \sum_a(m_a-n_a)i_a=v_3(a_m)-v_3(a_n).
$$
This produces the claimed finite list. It proves the assertion on
polynomially generic configurations as well, by using one tolerance
at a time.

Write $D_*$ for the product of all edge labels, and let
$K=r(r+3)/2$ be the edge count. At a prime $p>3$ with $p\nmid x_0$,
any two distinct positive-weight edges form a partial allowed forest.
Indeed the only possible failure would join a single date to both
roots, which would imply $p\mid x_0$. Consequently $W_p=1$ then means
that exactly one edge has order one and all others have order zero.
If $W_p\ge2$ then $v_p(D_*)\le K W_p\le 2K(W_p-1)$.
Primes dividing $x_0$ with $W_p=1$ contribute only $O_{x_0,r}(1)$.
In particular
$$
 \sum_{p^2\mid D_*}v_p(D_*)\log p
       \le 2K\sum_{p>3}(W_p-1)_+\log p+O_{x_0,r}(1).        \tag{4}
$$
Every label is prime to six. Thus on any generic configuration of fixed
size with $\log x_{i_a}=o(N)$ for every selected date, the total log
weight lost by retaining only primes occurring exactly once across
**all the edges together** is $o(N)$.

## 4. Every pair of subexponential endpoints

Take arbitrary $1\le i<j$, $i\to\infty$, with
$\log x_i+\log x_j=o(j)$. Under the same external hypothesis,
$$
 \boxed{\qquad
   D_*=x_i x_j C_{0i}C_{0j}C_{ij},\qquad
   \sum_{p^2\mid D_*} v_p(D_*)\log p=o(j).
 \qquad}                                                     \tag{5}
$$
For example the gcd of any two of the three intercepts has log $o(j)$,
even when $j=2i$ or $j=i+1$. The assertion concerns the scale $j$,
so it gives little information about an intercept of log size $o(j)$.

Here are the elementary ingredients needed to remove the hyperplanes.
First $z_i$ increases to a finite positive limit $z_\infty$. For
completeness take the associated shortcut orbit, with $T(y)=y/2$ on
even $y$ and $T(y)=(3y+1)/2$ on odd $y$. Its terms are distinct since
any repetition forces an odd repetition. Among its values $y\le X$ use
the next $k=\lfloor\log_2 X\rfloor$ shortcut steps and let $q$ count
the odd departures. Fix $1/2<\beta<\log_3 2$. A parity word determines
$y\bmod 2^k$, by subtracting the recursions. At most $2X^{H_2(\beta)}$
such values have $q>\beta k$, by the binary entropy bound. The others
map injectively along this orbit to
$$
              T^k(y)\le 3^q(y/2^k+1)\le 3X^{\beta\log_2 3}.
$$
Here $H_2$ is binary entropy in bits. Both exponents are below one, so
dyadic summation gives $\sum_i1/x_i<\infty$. This known summability
phenomenon is also discussed in [MathOverflow 513539][M]. It implies
the asserted convergence of $z_i$ by the product formula above.

Now suppose a fixed nonzero polynomial $F(z_i,z_j)$ vanishes on an
infinite subsequence. By the 3-order argument, after passing to a
further subsequence $i=a k+u$, $j=b k+v$ with integers $b\ge a\ge1$,
fixed $u,v$, and $k\to\infty$. Take $(a,b)=1$. Put
$$
                      R=\frac{z_i^b}{z_j^a}.
$$
Its height is $o(j)$, since the power of three in this expression is
bounded and
$$
 (bT_i-aT_j)\log2
  =(bi-aj)\log3-b\log x_i+a\log x_j+b\log z_i-a\log z_j=o(j).
$$
Group the monomials $y_1^s y_2^t$ of $F$ by weight $as+bt$. Within
each group, factoring one reference monomial leaves a fixed nonzero
Laurent polynomial in $R$. Its value either vanishes or has 3-order
$o(j)$, by the height bound. Reference monomials in distinct groups
have 3-orders differing by at least $k-O_F(1)$, with the constant
allowed to depend on the fixed progression. Hence no two surviving
groups can cancel at three. They all vanish. In particular $R$ takes
only finitely many values. Pass to a subsequence on which it is constant.
Convergence then gives $R=z_\infty^{b-a}$, so
$$
            (z_i/z_\infty)^b=(z_j/z_\infty)^a.
$$
This is impossible since $0<z_i<z_j<z_\infty$ and $b\ge a$.
This proves polynomial genericity and hence (5) by (1) and (4).

**Scope.** The theorem charges excess prime multiplicities and common
contacts. It does not constrain the supply of fresh simple primes.
The dimension is fixed before the time tends to infinity. No bound
uniform in a growing dimension or every tolerance is asserted.

[V]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L240-L293
[M]: https://mathoverflow.net/questions/513539/is-it-known-that-a-divergent-collatz-trajectory-must-have-summable-reciprocals
