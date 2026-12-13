# Localization by date on frequencies prime to six

**PROPOSED written theorem.** For the joint character constants
$B_s(c)$ of [SIGNED §1](../trace/SIGNED.md), and arbitrary
complex weights $|b_r|\le1$ indexed by integers, put
$$
 \mathcal B_b(c)=\sum_{r\in\mathbb Z} b_r B_{-r}(c),\qquad
 \mathcal H_m=\{c\in\mathbb Z: (c,6)=1,\ 2^m\le|c|<2^{m+1}\}.
$$
The defining series is absolutely convergent by SIGNED.
All weights one give $G_c$ of Wren and Weaver, Paper 95.
Uniformly in the weights, for each $\epsilon>0$,
$$
       \boxed{\displaystyle
        \sum_{c\in\mathcal H_m}|\mathcal B_b(c)|^2
                   \ll_\epsilon (1+m)^{-1/2+\epsilon}.}           \tag{1}
$$
This gives a local upper bound on every dyadic octave,
complementary to [PROFILE_ENERGY](../trace/PROFILE_ENERGY.md)
which gives the exact cumulative asymptotic for $G_c$.
In [GLOBAL](GLOBAL.md) the localization used here also
controls phases of the finite Fourier coefficients.

Use [MISMATCH](MISMATCH.md), the density and translation
estimates of [GRIDS](GRIDS.md), the joint characters of SIGNED,
and [TAO (1)](../harmonic/TAO.md) with their inputs. All
Fourier coefficients below use normalized Lebesgue measure
$du/2$ on the period-two circle and negative exponents
$e(-cu/2)$, with $e(t)=\exp(2\pi i t)$.

## 1. A band estimate uniform in the mark

For $j\ge1$ and an integrable input g let
$$
       H_j^b(g)(u)=
          \sum_{x\ {\rm odd}} b_{Q_j(x)} E_j(x)\,g(x-2^ju),
$$
where both signs of x are allowed. For the inputs
$g=f,\ f_{s,q},\ a_{s,q}$ of GRIDS, denote by
$\|\cdot\|_{[m]}$ the norm of the Fourier coefficients
restricted to $\mathcal H_m$ in squared-summable sequence
space. For every A,
$$
 \boxed{\begin{aligned}
   \|H_j^b(g)\|_{[m]}&\ll_A(1+|m-j|)^{-A},\\
   \|H_j^b(a_{s,q})\|_{[m]}&\ll_A
                       (1+s)^{-A}(1+|m-j|)^{-A}.
 \end{aligned}}                                                   \tag{2}
$$
All these functions are uniformly bounded by periodization
of the inverse-square envelope. Their integral norm is
at most a constant times $\|g\|_1$, by integration across
each period and counting overlaps. For $m>j$, apply the
same observation to the change on shifting u by
$2^{-m-1}$. The argument shift on g is $2^{j-m-1}$,
so GRIDS (4) bounds the integral norm by every inverse
power of $1+m-j$. By boundedness the same holds in
quadratic mean with a larger exponent on input. The
Fourier multiplier of this difference is bounded below
in modulus on the octave.

For $j>m$ average on $[u,u+2^{-m-3}]$. This multiplier is
also bounded below on the octave. The average changes by
$O_A((1+j-m)^{-A})$ under **translation of u by $2/3$**.
Indeed integrate first against g. For each real argument
the inner sum runs over odd x in a translated interval of
length $2^{j-m-3}$. Write $y=(3x+1)/2$. The new interval
has length $3/2$ times as large, and
$y\equiv2\bmod3$. Its mark is
$b_{1+Q_{j-1}(y)}E_{j-1}(y)$. Translation by $2/3$
shifts the y interval by $2^j$, an exact period of the
mark. In both intervals replace the residue by density
one third using TAO (1). When necessary translate by a
positive multiple of $3\cdot 2^j$ first. Endpoint rounding
is harmless after division by the length, and bounded
$j-m$ uses the trivial estimate. Integrate using
$\|g\|_1\ll1$. Since $3\nmid c$, the multiplier of the
translation difference has modulus $\sqrt3$. This proves
the first bound. Finally MARKS (4), the integral estimate
above and boundedness give arbitrary inverse powers of
$1+s$ in the full quadratic norm for the increment input.
Taking the geometric mean proves the second bound.

The remaining functions are
$$
     U_s(g)(u)=3^{-s}\sum_{x\in\mathbb Z}
                           E_0(x)g((x-u)/3^s),\qquad s\ge0.
$$
We have
$$
         \|U_s(f)\|_{[m]}\ll_A(1+s)^{-A}(1+m)^{-A}.              \tag{3}
$$
Use the uniform alternating sum estimate of GRIDS §2
for s, and the same translation argument as above for m
with argument shift $2^{-m-1}/3^s$. For the latter the
integral norm estimate is uniform in s by counting
overlaps over a period.

## 2. The profile on one band

On every $\mathcal H_m$ we have
$$
      -\mathcal B_b(c)=
        \sum_{s\ge0}b_{-s}\widehat{U_s(f)}(c)
                        +\sum_{j\ge1}\widehat{H_j^b(f)}(c).       \tag{4}
$$
The first coefficient is
$-\mathbb E e(3^s cR/2)=-B_s(c)$ at odd c by substitution.

For $r\ge1$ there is a direct calculation, equivalent to
the lift computation of SIGNED (4). With a common fair
bit stream write $(R,Z)$ for the joint stationary real
and ternary affine point, so
$$
     B_{-r}(c)=\mathbb E\, e\big(cR/(2\cdot3^r)
                                  -\{cZ/(2\cdot3^r)\}_3\big).
$$
Partition by the outer position j of the r-th one.
Each such prefix w has probability $2^{-j}$, grade r,
innermost bit one and integral offset $B_w$. Its conditional
contribution, before that probability, is
$$
        e\left(\frac{[c3^{-r}B_w]_{2^{j+1}}}{2^{j+1}}\right)
                                      \psi(c/2^{j+1}),\qquad
         \psi(t)=\mathbb E e(tR).
$$
Indeed the fresh ternary tail after division by $3^r$
is integral, the real tail gives $\psi$, and the dyadic
offset uses the indicated inverse of three modulo $2^{j+1}$
as in [TERMINAL §2](../trace/TERMINAL.md). On the other hand the c-th coefficient of
$H_j^{\mathbf1_{\{r\}}}(f)$ is
$$
    \psi(c/2^{j+1})\,2^{-j-1}
      \sum_{\substack{x\bmod 2^{j+1},\ x\ {\rm odd}\\Q_j(x)=r}}
                         E_j(x)e(-cx/2^{j+1}).
$$
Each word w above is read in chronological reverse order
and realized by two x here. Since $3^r x+B_w=2^j T^j x$
and c is odd, both summands equal the **negative** of
the offset character just displayed. This proves
$$
      -B_{-r}(c)=\sum_{j\ge1}
                    \widehat{H_j^{\mathbf1_{\{r\}}}(f)}(c).
$$
Summation in r
after Fourier transformation is legitimate even jointly
with j: at time j at most j different positive r occur,
and (2) applies to each separate one. This proves (4).

## 3. The small energy inside the band

Take m large, $r=\lfloor m^\eta\rfloor$ with $\eta>0$
small and $l=m-r$. By (2) and (3) discard everything
in (4) except $l\le j\le m+r$ with error smaller than
any inverse power of m in the band norm.

Use $x_j(u)=\lfloor2^ju\rfloor$ as in MISMATCH and put
$Y_j(u)=b_{Q_j(x_j(u))}E_j(x_j(u))$. The proof of
MISMATCH (3) with the same indicators gives
$$
  \|H_j^b(f)-H(2^{j-1}\,\cdot)\,Y_j\|_2+
  \|Y_{j+1}-Y_j\|_2\ll j^{-1/4},\qquad
     H(t)=\sum_{x\ {\rm odd}} f(x-2t).
$$
In fact fusion makes the grades agree as well as the signs.
In the second difference, if $x_{j+1}=2x_j+1$, the initial
grade one on the arm $3x_j+2$ is exactly the extra count.
The absolute errors are bounded by a constant times
$d_j$ of MISMATCH, with bounded supremum and integral
$O(j^{-1/2})$ by its (4). Replacing all $Y_j$ by $Y_l$
therefore costs $O(r^2 m^{-1/4})$ in quadratic mean.
By the bounded doubling coboundary MISMATCH (2) the sum
that remains is
$$
        Y_l(u)\left((2r+1)/2+
                \Theta(2^{m+r}u)-\Theta(2^{l-1}u)\right).
$$
Its band norm is smaller than every inverse power of r.
Here are details. The integral norm of a translate difference
of $Y_l$ at shift $|h|\le2^{-l}$ is $O(2^l|h|)$ by the
step-function definition. Also
$\|\Theta(\cdot+h)-\Theta\|_1\ll_A(1+i)^{-A}$ for
$|h|\le2^{-i}$. In its series in MISMATCH (2) use GRIDS (4)
on f at argument shift $h/3^s$ in each term, with increased
exponent to sum over s. Thus the constant and the term
involving $2^{l-1}$ have negligible band norm by the
translation argument of §1.

For the upper endpoint truncate $Y_l$ to frequencies
$|c|\le2^{m-1}$. The discarded quadratic norm is
$O(2^{-r/2})$ by summing the squared translate bounds
over dyadic octaves, with the same shift test now on
each whole octave. Multiplication by bounded $\Theta$
preserves this error bound up to a constant. The retained
product has no frequencies in $\mathcal H_m$, since
the nonconstant frequencies of $\Theta(2^{m+r}u)$
have magnitude at least $2^{m+r+1}$. This proves the
claim. Squaring the replacement error and choosing
$\eta<\epsilon/4$ proves (1).
