# An expansion of every high-divisibility projection

**PROPOSED written theorem.** Use the shortcut T, odd-positive
sign $E_n$, period $P=2^{n+1}$, and Fourier conventions in
[SPLIT](SPLIT.md). Here the starting interval is $1\le x\le X$
with X a positive integer. Write
$$
 \begin{split}
 F_k&=\sum_{3^k\mid h}\widehat E_n(h) K(h),\qquad
      -P/2\le h<P/2,\qquad K(h)=\frac1X\sum_{x=1}^X e(hx/P),\\
 Y_{j,r}&=2^{j-n}3^r X,\qquad M=Y_{0,k},\qquad M_j=2^j M .
 \end{split}
$$
Our inputs are [GRIDS](GRIDS.md) with its stated assumptions
and the elementary rounding lemma SPLIT (2). We give two
expressions for $F_k$ with a common leading term. One uses
a real series with its grade retained. The other separates
binomial coefficients from kernels independent of n and k
and is uniform down to individual differences $F_k-F_{k+1}$.

## 1. Translate by the real series before reading the first k odd steps

Let $f_{s,q}$ be the joint densities of GRIDS (1), with the
assigned versions there, and put
$$
 \begin{split}
 U_d(g,V)&=3^{-d}\sum_{z\ge1} E_0(z)
                \int_0^1 g((z-Vu)/3^d)\,du,\\
 V_j(g,Y)&=\sum_{\substack{x\ge1\\x\ {\rm odd}}}
                E_j(x)\int_0^1 g(x-Yu)\,du\qquad(j\ge1).
 \end{split}
$$
All the densities g used below vanish on the nonpositive axis.
For $0\le k\le n$ we have
$$
 \boxed{\begin{split}
 F_k={}&\sum_{d=0}^k U_d(f_{n,k-d},M)
   +\sum_{j=1}^{n-k} V_j(f_{n-j,k},M_j)\\
 &\quad+O(X^{-1/2}+(n+1)/X).
 \end{split}}                                                      \tag{1}
$$
This is an exact disintegration after a bounded-error change
of initial measure. Compare the negative-index identity in
[SIGNED (4)](../trace/SIGNED.md) for a related infinite series.
Here we keep the finite date n, the exact grade in the real
density, and an arbitrary ternary divisor in the interval sum.

Let $D=3^k$. Start from the mesh of step $1/D$ in $(0,X]$,
as in SPLIT (2). Translate the entire real interval by an
independent sample R of density f, taking the same mesh in
$(R,R+X]$. The change in any bounded mean is
$$
 O\left(\mathbb E\min(1,(1+R)/X)\right)=O(X^{-1/2})
$$
by the square-root moment. This single translation supplies
the infinite independent tail on every finite prefix, with
no division of the error by a tiny terminal width.

First consider a point $z/D$ whose grade through n is
$q\le k$. For a fixed word w of length n and grade q, its
state at date n is $y/3^d$, $d=k-q$, where
$$
       y=2^{-n}(z+3^d B_w) .
$$
As in GRIDS, w is written outermost first, the reverse of
the chronological order, and $B_w/2^n$ is its affine intercept.
For **every** integer y the inverse
$z=2^n y-3^d B_w$ has that word. Indeed the prefix parity
bijection puts w on one residue of z modulo $2^n$, and
the formula gives exactly that residue. The source condition is
$$
       0< y-3^d\left(B_w/2^n+3^q R/2^n\right)\le M .
$$
The sign at y is $E_0(y)$. Dividing the count by $DX=2^n M$
and summing over words gives exactly the first term of (1)
by the grade density formula.

When the grade exceeds k, stop just **before** odd departure
number $k+1$, say at time $n-j$. The current state is an odd
integer x, there were k odd departures on this prefix, and
the sign is $E_j(x)$. Conversely any prefix of length $n-j$
and grade k followed by an odd x fits this description.
The same inverse calculation now uses $d=0$ and $M_j$.
This gives the second term of (1). All count identities for
this argument before translation and the prefix disjunction
are tested in [check_filter.py](check_filter.py).

## 2. Isolating the ordinary correction at each scale

For real $Y>0$ put
$$
 \begin{split}
 A_j(Y)&=\frac1Y\sum_{1\le x\le Y} E_j(x),\\
 B_j(Y)&=\frac1Y\sum_{\substack{1\le x\le Y\\x\ {\rm odd}}}E_j(x),\\
 D_j(Y)&=\frac{3}{2Y}
      \sum_{\substack{x\ge1,\ x\equiv2\ (3)\\x-1/2\le Y}}E_j(x)
                       -\tfrac12 A_j(Y),\\
 R_j(g,Y)&=V_j(g,Y)-B_j(Y)\int g \qquad(j\ge1).
 \end{split}
$$
The notation $B_j(Y)$ here is a mean on odd integers, distinct
from the word offsets $B_w$. Define
$$
 H_k=\sum_{r\ge k+1}\left(\pi_n(r)A_0(Y_{0,r})+
          \sum_{j=0}^{n-1}\pi_{n-j-1}(r-1)D_j(Y_{j,r})\right).
                                                                    \tag{2}
$$
All binomial laws are extended by zero. We claim
$$
       \sum_{j=1}^{n-k}\pi_{n-j}(k) B_j(M_j)=H_k .                \tag{3}
$$
In particular the original ordinary transport terms at **all**
forcing grades above k occur with their original weights.

The two predecessor formulas are
$$
   B_j(Y)=\tfrac12 A_{j-1}(3Y/2)+D_{j-1}(3Y/2),
 \qquad
   A_j(Y)=\tfrac12 A_{j-1}(Y/2)+ B_j(Y).
$$
Equivalently, before the first true odd branch there is a fair
prefix of grade k. At each further odd branch split into its
fair part and the displayed correction, stopping on a correction.
Every fair word of final grade $r\ge k+1$ has a unique location
of its $(k+1)$st odd choice. Its prefix weight summed over
words of the corresponding length with k ones is precisely
$\pi_{n-j}(k)$ in (3). If there is no correction the result is
the $A_0$ summand in (2). If it occurs with j dates left,
the $n-j-1$ earlier choices have $r-1$ ones, and there is no
factor $1/2$ on the final correction. This gives the other
summand of (2), including $r=k+1$ where the correction occurs
immediately at the first designated odd choice. This proves (3).

We also record the uniform estimate
$$
 D_j(Y)=0\quad(Y<1),\qquad
      |D_j(Y)|\ll_A (1+\log Y)^{-A}\quad(Y\ge1).                  \tag{4}
$$
This step uses [TAO (1)](../harmonic/TAO.md) via
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The shift of the last endpoint costs $O(1/Y)$, leaving the
mean of $(3\mathbf1_{x\equiv 2\ (3)}-1)E_j(x)/2$.
For $j\ge\log_2Y/4$ apply the indicated estimate. Otherwise
the product has mean zero over each period $3\cdot2^{j+1}$
by coprimality and the incomplete period costs $O(Y^{-3/4})$.
This is the one-bit case of the estimate used in SIGNED §4.

## 3. The expansion

Keep $0<\epsilon\le k/n\le1$. For any fixed integer $J\ge0$,
with the $c_m$ of GRIDS, we have
$$
 \boxed{\begin{split}
 F_k=H_k
 &+\sum_{m=0}^J\sum_{j=1}^{n-k}
           \nabla^m\pi_{n-j}(k) R_j(c_m,M_j)\\
 &+\sum_{m=0}^J\sum_{d=0}^k
           \nabla^m\pi_n(k-d) U_d(c_m,M)\\
 &+O_{\epsilon,J}(n^{-J/2}+X^{-1/2}+(n+1)/X).
 \end{split}}                                                     \tag{5}
$$
In fact (1) and (3) give the exact version of the main sum
with the grade densities. For $Y\le2$ or $M\le2$ the
respective operators $R_j,U_d$ are bounded by the seminorm
of GRIDS and the integral norm of their inputs. At larger
widths use the integral norm alone by counting overlaps.
Every $n-j\ge k$ in this range, so the individual errors
in GRIDS (2) and MARKS (1) are $O_{\epsilon,J}(n^{-1-J/2})$
per term. Their sum proves (5).

## 4. Bounds for the resulting kernels

For every fixed m and A the following estimates hold uniformly
over the positive integer j and nonnegative d where they occur.
$$
 \begin{split}
   |U_d(c_m,Y)|&\ll_{m,A}(1+d)^{-A}\min(1,Y^{-1/2}),\\
   |R_j(c_m,Y)|&\ll_m\min(1,Y^{-1/2}),\\
   |R_j(c_m,Y)-R_j(c_m,3Y)|&\ll_{m,A}(1+|\log Y|)^{-A},\\
   \sum_{d\ge0}|U_d(c_m,Y)-U_d(c_m,3Y)|
           &\ll_{m,A}(1+|\log Y|)^{-A}.
 \end{split}                                                       \tag{6}
$$
Here is a verification. The integral of
$(1+|x|)^{1/2}|c_m(x)|$ is finite. Indeed the defining
series in MARKS §3 uses polynomial factors times signed
increments whose integrated sum norm decays faster than every
inverse power. Their pointwise sum norm is bounded by $2f$.
Use Hölder with the finite three-quarter moment of f.

The same series allows passage of the translation and grid
estimates for the $f_{s,q}$ to each $c_m$. More explicitly,
at a desired precision parameter l, truncate the series at
$s\le l$. Each retained order-m Taylor coefficient uses
polynomially bounded linear combinations of $f_{s+1,q}$ and
$f_{s,q}$, with total absolute coefficient sum bounded by a
polynomial in l. The tail costs $O_{m,A}(l^{-A})$ in each
seminorm of GRIDS by its (8), and also in integral norm by
MARKS (4). For a translate in a grid mean with $Y>2$ the
integral norm still suffices. Thus the alternating sum bound
of GRIDS (3) with $l=d$ gives $|U_d|\ll_{m,A}(1+d)^{-A}$,
uniformly for all Y. For $Y>2$, apply (6) of GRIDS separately
at every translate $v=Yu$ on the retained terms. The tail
uses the just noted integral bound after averaging over u.
Also $|U_d|\ll_m Y^{-1}$ for every d by pairing alternating
signs in the integer interval of length Y against each
real starting value. A geometric mean gives the first bound
of (6).

For large Y in $R_j$, compare the two shifted windows
$(v,v+Y]$ and $(0,Y]$ on the positive odd integers, integrating
against $c_m(v)$. The normalized cost is
$O(\min(1,(1+v)/Y))$ on its support. Use the square-root
moment. Bounded widths use the grid seminorm or a bounded
overlap estimate, proving the second bound.

For small Y put $l=\lfloor|\log_2 Y|\rfloor$. For each
$d\le l^{1/4}$, the second estimate of GRIDS (3) works also
in normalized sum norm at $D=3^d$, with $Y$ or $3Y$ as the
amount of left shift. Indeed use GRIDS (7) with $N=l$
and $I=\lfloor l/2\rfloor$, followed by its Lipschitz
argument on a polynomial range. It works with the whole
grade vector. The above Taylor truncation at l therefore
shows that both $U_d$ at $Y,3Y$ can be replaced by their
values at zero with errors $O_{m,A}(l^{-A})$ in this range.
Larger d use the first bound of (6) and summation, taking
a larger exponent. The same reasoning at $D=1$ on odd labels
gives
$$
 R_j(c_m,Y)=\sum_{x\ge1,\ x\ {\rm odd}}c_m(x) E_j(x)
             +O_{m,A}((1+|\log Y|)^{-A})\quad(0<Y<1).            \tag{7}
$$
Here $B_j(Y)=0$. This finishes the two difference estimates
of (6). Only (4) requires the one-trit comparison in this
note in addition to the inputs of GRIDS.
