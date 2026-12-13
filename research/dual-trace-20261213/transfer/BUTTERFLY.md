# A weak square bound on the physical dual and all translated dual lattices

**PROPOSED written theorem, source-qualified.** This argument keeps
the exact number of ones, takes a supremum over all sufficiently
long words and permits either the whole physical dual or translated
lattices in it. The two main estimates are an inverse square-root
bound at each frequency and a weak $L^2$ bound over all heights.
In particular **three** independent copies of the stationary law
have a continuous density on the full real and ternary space.

The inputs for the estimates are the single-coordinate bounds
[COUNTED_PHYSICAL (3)](https://github.com/GettysburgResearch/collatz/blob/7259a9cf824552621802f4d52613d6ae72098df2/research/dual-trace-20261213/occupation/COUNTED_PHYSICAL.md)
with their listed dependencies. We do not need its lacunary
estimate. The threshold argument is related to
[CURRENT_SPECTRUM §2](https://github.com/GettysburgResearch/collatz/blob/4b5f2464916fa62d699d1c7f5156d0d512fe772f/research/dual-trace-20261213/transfer/CURRENT_SPECTRUM.md).
Here the threshold is imposed *separately at every grade*.
Compare [TWO_COPIES (1)](https://github.com/GettysburgResearch/collatz/blob/70b187066f780060c37b456901cf56ac47966f0f/research/dual-trace-20261213/occupation/TWO_COPIES.md)
and [SOLENOID (1)](https://github.com/GettysburgResearch/collatz/blob/8500515f92bc852dff0721e3a11cf37446010d84/research/dual-trace-20261213/occupation/SOLENOID.md)
for the earlier bounds and
[ALL_POWERS](https://github.com/GettysburgResearch/collatz/blob/8b281b09dcc88dd0d71347adf2863a8a6d16ee74/research/dual-trace-20261213/occupation/ALL_POWERS.md)
for finite binary inputs.

## 1. Estimates

Use $G=\mathbb R\times\mathbb Z_3$ with Lebesgue times Haar
probability. Its characters have the form
$$
  \chi_{\xi,\eta}(x,z)=E(\xi x-\{\eta z\}_3),\qquad
  E(v)=\exp(2\pi\mathrm i v),\qquad
  (\xi,\eta)\in\mathbb R\times(\mathbb Z[1/3]/\mathbb Z).
$$
Thus $\eta$ is also a real class modulo one, and $2^{-t}\eta$
uses the inverse of doubling on this torsion group.
Write $m=\log_3\operatorname{ord}\eta$, including $m=0$ at zero,
and put
$$
       H=\log_2((2+|\xi|)3^m),\qquad X=|\xi|3^m.
$$

Take N independent fair bits in outermost-first order for the
affine maps $x\mapsto(3^b x+b)/2$. Write $Q_N$ for the number
of ones and $C_N$ for the integer numerator of the image of zero,
so $C_0=0$ and appending one more bit b gives
$$
        C_{N+1}=2C_N+3^{Q_N} b,\qquad Q_{N+1}=Q_N+b.
$$
The stationary law $\mu$ is the limit law of
$(C_N/2^N,C_N/2^N)$ in G, with the same bit sequence in both
coordinates. Define
$$
  B_N(\xi,\eta)=\sum_j\left|\mathbb E\,1_{Q_N=j}
       \chi_{\xi,\eta}(C_N/2^N,C_N/2^N)\right|,\qquad
      B=\sup_{N\ge C H} B_N
$$
for a sufficiently large absolute constant C. In particular
$|\widehat\mu|\le B$ by convergence. The following bounds hold.

**At each frequency**, for every $A>0$, with
$p_t(j)=2^{-t}\binom tj$ and $t=\lfloor\log_2 X\rfloor+3$
when $X\ge1$,
$$
 \boxed{\displaystyle
 B(\xi,\eta)\ll_A
 \begin{cases}
      \displaystyle\sum_j p_t(j)(1+|j-m|)^{-A},&X\ge1,\\
      (1+m)^{-A},&X<1 .
 \end{cases}}                                                     \tag{1}
$$
Thus $B\ll H^{-1/2}$. In particular, for every nonzero
$a\in\mathbb Z[1/3]$,
$$
                 \sum_{i\in\mathbb Z}
                 B(3^i a,3^i a\bmod1)\ll1                         \tag{2}
$$
with an absolute bound. The word length can change with i.

**Over the whole dual**, for every $u>0$,
$$
 \boxed{\begin{aligned}
      \sum_\eta \operatorname{Leb}\{\xi:B(\xi,\eta)>u\}
                         &\ll u^{-2},\\
      \frac1M \#\{(\xi,\eta):M(\xi-\eta)=\beta\bmod1,\ B(\xi,\eta)>u\}
                         &\ll u^{-2}
 \end{aligned}}                                                   \tag{3}
$$
uniformly in every positive integer M and real class $\beta$.
For $M=1$, $\beta=0$, the second bound is the weak $\ell^2$
bound on the ordinary solenoid dual. Allowing general periods
keeps the unwrapped physical scale. Both inequalities imply
strong summability for every exponent greater than two, with
the $(2+\epsilon)$-power integral $O(1/\epsilon)$ for
$0<\epsilon\le1$.

## 2. Stopping at a prescribed binary length

The real coordinate has a uniformly bounded half moment for
every finite word length, since the average of the square root
of the affine slope is $(1+\sqrt3)/(2\sqrt2)<1$. Consequently
dropping the real phase at frequency v costs $O(\sqrt{|v|})$
also in the sum over absolute values at separate counts.
When $X<1$, this and the pure ternary bound in COUNTED_PHYSICAL
give (1). Suppose henceforth that $X\ge1$. Then
$$
                1/8\le X/2^t<1/4,\qquad t\le H+3.                \tag{4}
$$
For an integer $s\ge0$ and any real $r\bmod 2^s$ write
$$
       P_{s,j}(r)=\mathbb E\,1_{Q_s=j}E(r C_s/2^s)
$$
using zero outside $0\le j\le s$. Put
$$
          r=\xi-2^t\{2^{-t}\eta\}_3\bmod 2^t.
$$
Indeed $E(r C_t/2^t)=\chi_{\xi,\eta}(C_t/2^t,C_t/2^t)$.
Condition on the first t bits. For a prefix count j the
remaining multiplier is $3^j2^{-t}$ in both coordinates.
By independence and the triangle inequality over final counts,
$$
     B_N(\xi,\eta)\le\sum_j |P_{t,j}(r)|
                   B_{N-t}(3^j2^{-t}\xi,3^j2^{-t}\eta).
$$
The last factor is $O_A((1+|j-m|)^{-A})$ uniformly.
For $j\ge m$ the trit character is trivial, and the real
frequency has magnitude between $3^{j-m}/8$ and
$3^{j-m}/4$. Use the pure real estimate in COUNTED_PHYSICAL
(3). For $j<m$ the trit depth is $m-j$ and the real
frequency is at most $3^{-(m-j)}/4$ in magnitude. Delete
the real phase by the half moment and apply the pure ternary
estimate. Both uses have sufficient tail length since
$1+m+t\ll H$ and C can be increased once. This proves
$$
            B(\xi,\eta)\ll_A
            \sum_j |P_{t,j}(r)|(1+|j-m|)^{-A}.                     \tag{5}
$$

The trivial $|P_{t,j}|\le p_t(j)$ now gives (1).
When $t\ge H/4$, use $\max_j p_t(j)\ll t^{-1/2}$.
If $t<H/4$ then $|\xi|<1$ for large H, so
$m\ge H/\log_2 3-1$ and $m-j\gg H$ on the support.
This proves the claimed pointwise bound.

For (2) write $a=3^l b$ with integer $b\ne0$ prime to three.
For $i+l\le0$ we have $X=|b|$ fixed and
$m=-(i+l)$. Sum (1) first in m at fixed j, then over
the single binomial law. For $i+l>0$ the trit character
vanishes. The real estimate (3) of COUNTED_PHYSICAL is
summable on this geometric progression.

## 3. A scalar threshold on the binary tree

Fix $M,\beta$ from (3). Use the real frequencies
$$
  \mathcal R_s=\{r\bmod 2^s:Mr=\beta\bmod1\}.
$$
There are $M2^s$ points. Each parent at level $s-1$ has
two children r and $r+2^{s-1}$, considered modulo $2^s$.
For $s\ge1$, at every grade j let
$$
 \begin{aligned}
       a_j&=P_{s-1,j}(r),\quad
       u_j=P_{s,j}(r),\quad v_j=P_{s,j}(r+2^{s-1}),\\
       z_j&=E(3^{j-1}r/2^s)\quad(j\ge1),\qquad
       d_{s,r,j}=\min(|u_j|,|v_j|).
 \end{aligned}
$$
By appending the innermost bit one gets
$$
         u_j=\tfrac12(a_j+z_j a_{j-1}),\qquad
         v_j=\tfrac12(a_j-z_j a_{j-1}).                            \tag{6}
$$
At $j=0$ take the second input zero, so its phase is
irrelevant. All arrays are extended by zero outside the
indicated grade support.

For the potential $\Phi(y)=(|y|^2-u^2)_+$ at threshold $u>0$,
$$
      \Phi(u_j)+\Phi(v_j)\le
       \tfrac12(\Phi(a_j)+\Phi(a_{j-1}))-u^2 1_{d_{s,r,j}\ge u}.
$$
This is the same two-output estimate as in CURRENT_SPECTRUM
§2, since $|u_j|^2+|v_j|^2=(|a_j|^2+|a_{j-1}|^2)/2$.
Summing in j counts every parent twice with half weight.
Sum over sibling pairs and telescope over s. The initial
potential is at most M, since $P_{0,0}=1$. Counting r on
both children now gives
$$
       \#\{(s,r,j):s\ge1,\ r\in\mathcal R_s,\ d_{s,r,j}\ge u\}\le 2M u^{-2}.      \tag{7}
$$

We next transfer (7) to the term in (5), uniformly over
its possible terminal grades m. Keep $s=t$ and suppose
$r$ is the point specified in §2. It belongs to
$\mathcal R_t$ whenever $M(\xi-\eta)=\beta\bmod1$.
At the distinguished grade $j_0=m+1$,
$$
      z_{j_0}=E(3^m\xi/2^t),\qquad
               \min(|1-z_{j_0}|,|1+z_{j_0}|)\gg1                 \tag{8}
$$
by (4). The trit term is an integer after multiplication
by $3^m$. For the parent sibling put
$a'_j=P_{t-1,j}(r+2^{t-2})$ and
$d'_j=\min(|a_j|,|a'_j|)=d_{t-1,r\bmod2^{t-1},j}$.
Applying (6) one step earlier gives
$$
                   a_j-a'_j=z_j^2(a_{j-1}+a'_{j-1})              \tag{9}
$$
for $j\ge1$. Because $t\ge3$ both stages exist.

Write $d_j=d_{t,r,j}$ for this calculation. First, (6) implies
$$
             \big||a_j|-|a_{j-1}|\big|\le2d_j .                  \tag{10}
$$
Second, at $j=j_0$ we have
$$
          |a_j|+|a_{j-1}|\ll d_j+d'_j+d'_{j-1}.                  \tag{11}
$$
If $a_j$ or $a_{j-1}$ is the smaller of its parent sibling
pair in modulus this follows from (10). Otherwise $|a'_j|=d'_j$,
$|a'_{j-1}|=d'_{j-1}$. Choose $\epsilon=\pm1$ so that
$|a_j-\epsilon z_j a_{j-1}|=2d_j$. Subtract (9) and apply
(8) to get
$$
       |\epsilon z_j-z_j^2|\,|a_{j-1}|
                \le 2d_j+|a'_j|+|a'_{j-1}|.
$$
This proves (11), also for zero terms or $j_0>t$.

By (10) we may move from $j_0$ to any other j at cost twice
the sum of the intervening $d_k$. Use also
$|u_j|\le(|a_j|+|a_{j-1}|)/2$. Inserting in (5), for instance
with $A=5$, yields
$$
 B(\xi,\eta)\ll d'_{m+1}+d'_m+
                     \sum_{k\in\mathbb Z}
                       (1+|k-m|)^{-3}d_{t,r,k}.                   \tag{12}
$$
In this step each $d_{t,r,k}$ need only occur for terms with
$|j-m|\ge |k-m|-2$. Control of the smaller sibling at each
**individual** grade makes the summation over m possible.

## 4. Counting frequencies

On the lattice in (3) the map $(\xi,\eta)\mapsto(t,r,m)$
is injective when $X\ge1$. For fixed t and m the fraction
$\{2^{-t}\eta\}_3$ lies on the $3^{-m}$ grid. Its contribution
to r therefore lies on a grid of spacing $2^t3^{-m}$ modulo
$2^t$, whereas $|\xi|<2^{t-2}3^{-m}$. The resulting intervals
for different trit characters are disjoint even on the circle,
and then the real value is determined. In particular we pay
no multiplicity depending on t for frequencies of different
trit depths.

Use the weak square norm in the equivalent form
$$
         \sup_{0<|I|<\infty}|I|^{-1/2}\sum_{i\in I}|c_i|.
$$
A count bound $\#\{|c|>u\}\le L^2/u^2$ implies this norm is at
most $2L$ by integration of the tail on I, and conversely the
norm bounds L in the count inequality. By (7) the norm of
$d_{t,r,m}$ on the triples is $O(\sqrt M)$ and so is that of
any shift of the last coordinate. For the two parent terms
in (12) a parent has at most two children. Thus the triangle
inequality and the summable kernel in (12) give the same norm
bound for B on $X\ge1$.

For $X<1$ there are $O(M)$ points at each m. Indeed writing
$\eta=h/3^m$ and using a real representative of $\beta$,
we need
$$
            |Mh+3^m(\beta+j)|<M
$$
with $0\le h<3^m$, j integral. There are $O(M)$ possible
j and at most two h per j. By (1) this part alone has
squared sum $O(M)$. This proves the lattice bound in (3).
Integrate over $\beta$ at $M=1$ for the whole-dual bound.

## 5. Consequences on the physical space

The proof controls the count-maximized transforms in absolute
value, in particular the transform of the stationary law.
Since $B\le1$, integration of (3) gives the stated strong
power bounds. For $2\le p<\infty$, $p'=p/(p-1)$, the transform
of a sum or difference of two independent stationary variables
has $L^{p'}$ norm $O(p)$, by the estimate of the $2p'$-power
integral. By Hausdorff–Young the density h has
$\|h\|_p\ll p$. Thus $\int_G(e^{c h}-1)<\infty$ for some
absolute $c>0$, by the exponential series, $k!\ge(k/e)^k$
and $\|h\|_1=1$. The estimates hold uniformly on
$G/M\Delta\mathbb Z$ with Haar mass M by the second line
of (3) with $\beta=0$ and normalized dual weight $1/M$.

For three copies with arbitrary signs the product of transforms
is integrable by the third-power bound. Fourier inversion gives
a continuous density on G vanishing at infinity, also continuous
on each indicated quotient. On either dual the absolute mass
of the product on $H\ge R$ is $O(R^{-1/2})$: restrict (3)
to this set and integrate the cubic moment only up to
$O(R^{-1/2})$ by (1). These convolution statements also allow
a fixed translation of each copy. They concern ordinary
independent copies and do not give a value for the diagonal
arrival average in [TOTAL_ARRIVAL](../occupation/TOTAL_ARRIVAL.md).

## 6. Arithmetic replay

[Butterfly.lean](Butterfly.lean) verifies integer forms of the
single-grade drop, the grade summation, the anchor bound from
its numerical premises, propagation in either direction, and
the separation and uniqueness inequalities. With Lean 4.36.0
and Std, the seven printed results use at most `propext`,
`Classical.choice` and `Quot.sound`. [The checker](check_butterfly.py)
uses exact dyadic cyclotomic polynomials for (6) and (9)
through depth eight at all quarter-integral r, and checks the
phase and lattice arithmetic on 132,438 points, including
nonzero translates and periods divisible by three. The analytic
results are written arguments. Replay in this directory with

```sh
lean -DwarningAsError=true Butterfly.lean
python3 -OB check_butterfly.py
```
