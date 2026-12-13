# Reading the one-trit profile from the ordinary integers

**PROPOSED written theorem, source-qualified.** Use [RESIDUAL](RESIDUAL.md)
and [NOMINAL](NOMINAL.md) with their inputs. Take any bounded
invariant mark F on the positive odd integers, extended to
positive rationals of power-of-three denominator as in RESIDUAL.
Write p for its ordinary natural mean and $b=\pi(F)$.
In [NOMINAL](NOMINAL.md) at $h=\infty$ replace the success mark
by this F and denote the resulting periodic function by $P_F$.
The proof there applies unchanged since only the invariant
mark case of the ordinary trit comparison is needed. The mean
of $P_F$ is $(1-\gamma/2)(p-b)$.

For $n\in\mathbb Z\setminus\{0\}$ put $z=2\pi i n/\ln2$.
Then, with the positive sign for Fourier analysis,
$$
 \boxed{\displaystyle
  \int_0^1 P_F(u)e^{2\pi i n u}\,du
   =\frac{3^z-1}{(1-z)\ln2}
      \lim_{M\to\infty}\left[
          \sum_{\substack{y\le M\\ y\ {\rm odd}>0}} F(y)J_z(y)
                         -\frac{p M^z}{2z}\right].}              \tag{1}
$$
In particular for $F=1$ this subtracted series has limit zero
at **every nonzero integer frequency**, since the one-trit
expression then has bounded numerator sum and $P_1=0$.
For an ordinary invariant label the mean and the series in
(1) give different tests. For a nonconstant invariant label [RIGID](RIGID.md)
and [INVERT](INVERT.md) force infinitely many nonzero
coefficients and give a pointwise reconstruction.

## 1. Convergence and a change of grid

For $D=3^j$ with $j\ge0$ write $X_D$ for the odd grid of
RESIDUAL. The symbol $\operatorname{Reg}$ on a normalized sum
on this grid means taking $y\le M$, subtracting $p M^z/z$
and then sending M to infinity. We claim
$$
     U_D=\operatorname{Reg}\frac2D\sum_{y\in X_D}F(y)J_z(y)
       \quad\text{exists},\qquad U_D=3^z U_{3D}.                  \tag{2}
$$

First, on the odd grid with fixed D, F has natural mean p
and its error with any fixed smooth compactly supported
weight on the scale M in $(0,\infty)$ is smaller than every
inverse power of $\log M$. Normalize by $2/(DM)$. For $D=1$
this follows from [LOCAL (2)](LOCAL.md) using all periodic
sites and joining cycle labels. Remove the even terms by
doubling, which preserves F. For fixed j apply j odd steps.
At total time $t\le(\log_2 M)/3$ each gap word takes the
sum to an odd integer sum at scale $DM/2^t$, with prefactor
$2^{-t}$ after normalization. Indeed the inverse is
$y\mapsto(2^t y-C_w)/3^j$ with $0\le C_w\ll_j 2^t$.
Dropping the bounded shift inside the rescaled integer
variable costs $O_j(2^t/M)$ per normalized comparison.
All terms in the support give positive inverses for large M.
The weights of these words sum to one up to a power-saving
error. The actual grid tail of larger clocks has a power
saving too by the initial binary periods and a binomial tail,
since the number j is fixed. This proves the smooth result
and the natural mean follows by approximation. The same
facts hold for the full grid by summing initial halvings.
For the smooth assertion on that grid one may truncate to
$l\le(\log_2 M)/2$ initial halvings by a geometric tail.

Consequently on either grid the sum with $J_z(y)$ replaced
by $\mathbf1_{y\ge1}y^{z-1}$ has a limit in this convention,
with divisor $1/D$ on the full grid. For the centered
label $F-p$ decompose the tail using a smooth dyadic
partition of unity with weight $y^{z-1}$. The smooth result
gives an absolutely summable series of octave errors.
The sharp last cutoff costs $o(1)$ by the natural mean and
partial summation on a bounded number of octaves.
For the constant label compare to the integral by summing
the $O_z(y^{-2})$ derivative bound at large y.
[RESIDUAL §2](RESIDUAL.md) gives an absolutely summable
difference for $J_z$ on the odd grid. This proves existence.

To check (2), apply RESIDUAL (2) in the finite cutoff.
The positive inverse points x run once through $X_{3D}$
with $Sx\le M$. Indeed if $x=a/(3D)$ then
$g=v_2(a+D)$ and $Sx=(a+D)/(D2^g)$. In the g class
the cutoff is $x\le(2^g M-1)/3$.
The normalized mean of F in this class, with the full
odd-grid divisor, is $2^{-g}p$ by the natural mean on
$X_D$ under this same inverse. Compared with $x\le M$
the change in the normalized sum is therefore
$$
             2^{-g}p M^z((2^g/3)^z-1)/z+o_g(1).
$$
For this calculation discard the absolutely summable
residual on $x\ge 2M/3-1$ all at once. The absolute
change for the principal power in a g class is bounded
by $O_D((g+1)2^{-g})$, by counting its progression of
spacing $2^{g+1}/(3D)$ and noting its smallest positive
member is at least $(2^g-D)/(3D)$. Thus summation is
valid. Since $(2^g)^z=1$ for every g, the total change is
$p M^z(3^{-z}-1)/z+o(1)$. This gives (2) including the
specified subtractions.

## 2. The coefficient calculation

Use $B_j(x)$ of NOMINAL with this invariant mark. For each
fixed j it tends to p at positive infinity, and it is
constant b below $\log_2 D$. Write
$$
 L_j=\lim_{V\to\infty}\left(
       \int_{-V}^V B_j(x)2^{zx}\,dx
       -\frac{p2^{zV}-b2^{-zV}}{z\ln2}\right).
$$
For any fixed translation of $B_j$ the same regularization
acts by its usual phase factor, by the two limiting values.
Changing variables to $v=2^x/D$ and integrating the
cumulative count gives
$$
 L_j=\frac{D^z}{(1-z)\ln2}\left[
       \frac{(1-z)b}{z}
       +\operatorname{Reg}\frac1D
            \sum_{a\ge1} F(a/D)\max(1,a/D)^{z-1}\right].          \tag{3}
$$
For the upper boundary, integrating through $v=M$ leaves
a term $-M^{z-1}D^{-1}\sum_{a\le DM}F(a/D)$ inside the
factor. This equals $-p M^z+o(1)$, giving precisely the
subtraction stated in §1. Thus (3) also proves existence
of $L_j$.

Separating $a=2^l a_0$ with odd $a_0$ replaces the sum in
(3) by $\operatorname{Reg}(2/D)\sum_{y\in X_D}F(y)W_z(y)$.
Indeed the cutoff on y changes to $M/2^l$. For fixed l
this changes the principal sum by $o(1)$ since $2^{lz}=1$.
For $y\ge1$ the absolute cost is $O_D((1+l)2^{-l})$.
For $y<1$ pass to the limit using the finite list at fixed
D and the converging defining series of $W_z$. Now use
[RESIDUAL (3)](RESIDUAL.md) and (2) here. The term
$b(1-1/z)$ cancels the first term inside the brackets, giving
$$
                   L_j\to\frac{U_1}{(1-z)\ln2}.                  \tag{4}
$$

Finally take the Fourier coefficient in NOMINAL (4)
through level J. The defining differences give
$\widehat E_j=(L_j-L_{j-1})/2$ for positive j and
$\widehat E_0=(1-3^{-z})L_0/2$ at zero, where hats mean
the real-line integral against $2^{zx}$.
This uses the shift rule after (2) and the rapid tails of E.
The partial sum is therefore
$(3^z L_{J-1}-L_J)/2$. Use (4) to obtain (1).
