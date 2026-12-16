# Smooth shells and additive frequencies of bounded binary precision

**PROPOSED, conditional.** Use the one-block estimate C1355 (1)
of [lean_assurance_lab 355](https://rstation.ai/problems/collatz/papers/355)
with its own assumptions, in the form stated in [Fresh §2](FRESH.md).
For the extra power and the smooth estimates we assume also
$\|h\alpha\|_{\mathbb R/\mathbb Z}\gg h^{-\nu}$ for $h\ge1$
and some $\nu\ge1$, where $\alpha=\log_2 3$. This is the
finite-type logarithmic-form bound used in
[Diffusion](../dual/DIFFUSION.md). The estimates using these
inputs are conditional on them. The parity-clock estimate
[Dyadic](DYADIC.md) is finite and unconditional.

Take $B\ge1$, $X=B2^R$ with $R$ large, and a complex label
$|f|\le1$ on the positive integers such that $f(Tx)=f(x)$
for $x>B$. The constants will be independent of $B$ and $f$.
Write $p_f$ for its natural mean. Use nonnegative integers
$m,b$ with $m+b\le0.008R$, and $D=2^m3^b$.
There is an absolute $\eta>0$ such that the following hold.

1. If $w$ is smooth, supported in $[1,2]$ and has
   $\|w^{(j)}\|_1\le C_j R^{\eta j}$ for all $j\ge0$, then
   uniformly over every residue $u\bmod D$,
   $$
      \boxed{\quad
        \frac D X\sum_{x\equiv u\bmod D} w(x/X) f(x)
           =p_f\int w +O_A(R^{-A})\quad(A>0).\quad}             \tag{1}
   $$
   Constants may depend on the $C_j$. This allows normalized
   bumps on a relative width as small as $R^{-\eta}$. It also
   allows arbitrary unions of the residues by averaging.
2. For a sharp cutoff, with $(k,D)=1$, $D>1$, and
   $e(t)=\exp(2\pi i t)$,
   $$
    \boxed{\quad
    \sup_{1\le y\le2}
    \left|\frac1X\sum_{X\le x<yX} f(x)e(kx/D)\right|
       \ll
    \begin{cases}
       R^{-A}\quad(\text{each fixed } A>0), & b>0,\\
       m^{-1/2}R^{-1/2-\eta}, & b=0 .
    \end{cases}\quad}                                          \tag{2}
   $$
   Without the logarithmic-form bound, the second line still
   holds with $\eta=0$. In particular (2) covers all odd dyadic
   numerators at the stated precisions. [Dissociated](../dual/DISSOCIATED.md)
   treats wider frequency ranges with a different bound.

As usual the sharp cutoff also permits multiplication by
$w(x/X)$ at cost $O(\|w\|_\infty+\operatorname{Var}w)$ by partial
summation. The estimates apply to bounded Hilbert-space-valued
labels by testing unit vectors, with the mean in (1) understood
weakly.

## 1. Removing the input progression

Let $g(y)=f(\lfloor y\rfloor)$, $F(s)=g(2^s)$, and set
$$
    A_w(s)=\int w(v) g(2^s v)\,dv
            =\int \phi(t)F(s+t)\,dt,\qquad
    \phi(t)=(\log2)2^t w(2^t).
$$
Here and below $\log$ without a subscript is natural. We will
use $w$ supported in $[1,2]$ of bounded variation, possibly
with polynomial growth in $R$ of its bound and variation.
The first $m$ parities are fixed in a given residue $u$.
Write $q=p_m(u)$ and $s=\log_2 X-m+\alpha q$. Then
$$
    \frac D X\sum_{x\equiv u\bmod D} w(x/X) f(x)
                        = A_w(s)+O_A(R^{-A}).                    \tag{3}
$$

Indeed after $m$ steps the images occupy one class modulo
$3^{q+b}$ in the interval $[2^s+C,2^{s+1}+C)$ with
$0\le C\le(3/2)^m$. The map increases with the input along
that class and gives every point of the indicated progression
there. All the initial trajectories stay above $B$. On any
subinterval of length $J\ge 2^{s-0.01R}$ in the unshifted
interval, use the one-block estimate with
$t=\lfloor0.9R\rfloor$ and $j=\lfloor R^{1/3}\rfloor$.
We have $q+b\le t/100$ for large $R$ and
$2^t3^{q+b}/J$ exponentially small in $R$. Ordinary trajectories
through these $t$ steps remain above $B$, since $s\ge\log_2 B+0.992R$.
The output comparison to precision $3^j$ is independent of
the entering residue except on an exponentially small binomial
tail. Hence the progression average of $f$ agrees with the
ordinary average to $O_A(R^{-A})$. Shorter intervals have
exponentially small mass in this normalization, and endpoints
and the shift $C$ likewise cost exponentially little. This
proves (3) for subintervals, and partial summation proves it
for the stated $w$. A polynomial cost is absorbed by increasing
$A$.

## 2. The harmonic averages at high rank

Here we give details of the smooth improvement to the integrated
harmonic argument in [Harmonic](../dual/HARMONIC.md).
Put $r_0=\log_2 B$, $\beta=\alpha-1$,
$P A(s)=(A(s-1)+A(s+\beta))/2$ and
$D_h A(s)=A(s+h)-A(s)$. For $s-r_0=U$ large, uniformly on
$0\le h\le1$,
$$
       \left|\int_s^{s+h}(F-PF)\right|\ll_A U^{-A}.             \tag{4}
$$
In fact on every real subinterval of $[2^s,2^{s+1}]$ split
the integer starts into even and odd. The even branch gives
the integral on half the interval and the odd branch gives
the sum on one residue modulo three on the interval scaled
by $3/2$, up to $O(1)$ endpoint changes. The one-block argument
of §1 with entering exponent one and $R$ replaced by $U$
removes that residue after normalizing the total by $2^s$.
This gives the two half weights of $P$ in ordinary integrals,
since the odd density at the output is $1/3$. Partial summation
with the reciprocal weight yields (4).

Use kernels supported in a bounded interval and of polynomially
bounded variation and supremum in $R$. At $s\ge r_0+R/2$, (4)
gives $A_w=PA_w+O_A(R^{-A})$. Telescoping for $\lfloor R/8\rfloor$
steps costs the same type of error. At each intermediate point
the rank remains at least $r_0+3R/8$. The result is convolution
with the binomial weights on $s-\lfloor R/8\rfloor+\alpha j$.
Thus for every fixed $l\ge1$,
$$
        |D_\alpha^l A_w(s)|\ll_l R^{-l/2}\|\phi\|_1
                                      + O_A(R^{-A}).            \tag{5}
$$
Split the trials into $l$ nearly equal groups and take one
difference on each group. Unimodality bounds each difference
in sum norm by twice the maximum binomial probability.
The same proof applies with $A_w$ differentiated $j$ times
for smooth $\phi$, using the kernel $(-1)^j\phi^{(j)}$.
Constants in error terms can depend on the kernel bounds
and the fixed orders of differentiation.

The natural mean exists by [Harmonic §3](../dual/HARMONIC.md),
whose proof for each fixed $B$ uses just (4) and (5) at large
ranks. We recall the normalization for the uniform estimate.
Put
$$
    \mathcal B F(s)=\tfrac12\int_{s-1}^s F
                      -\tfrac12\int_s^{s+\beta} F ,
          \qquad \mu=(1-\beta)/2>0 .
$$
Its increment over length $h$ is the integral of $F-PF$.
Summing (4) to infinity therefore gives
$\mathcal B F(s)=\mu p_f+O_A((s-r_0)^{-A})$, with the limit
identified by ordinary partial summation. The error is uniform
in the threshold. The convergence rate of the unsmoothed
ordinary mean itself need not be used.

## 3. Killing all polynomial errors for smooth tests

Choose a convergent denominator $Q$ of $\alpha$ with
$$
                         R^{2\eta}\le Q\le R^{1/4}.              \tag{6}
$$
Such a denominator exists for sufficiently small fixed
$\eta>0$. Indeed the last denominator at most $R^{1/4}$ has
$\|Q\alpha\|\ll R^{-1/4}$ and the assumed lower bound applies.
The shifts $\{j\alpha\}$, $0\le j<Q$, form an $O(1/Q)$
net modulo one by the convergent property.

Use now smooth kernels $\phi$ of bounded support with
$\|\phi^{(j)}\|_1\ll_j R^{\eta j}$. The supremum and variation
bounds needed above follow from the next derivative in $L^1$.
For any fixed $l\ge1$, $j\ge0$, let
$G=D_\alpha^l A_w^{(j)}$. We claim
$$
      |G(s)| \ll Q\sup|D_\alpha G|+
                      Q^{-1}\sup|G'|+O_A(R^{-A}),               \tag{7}
$$
with the suprema over a fixed bounded neighborhood of $s$.
We work sufficiently far above $r_0+R/2$ for all the finitely
many neighborhoods needed below.

By the integrated equation each of $G$ and
$H=D_\alpha^{l-1}A_w^{(j)}$ satisfies
$$
                      D_1 H=\tfrac12 D_\alpha H+O_A(R^{-A})
$$
and the same relation with $G$ in place of $H$. Thus translating
$G$ by either $1$ or $\alpha$ costs at most a constant times
$\sup |D_\alpha G|$ and an arbitrarily small power error.
Reach the $Q$ grid shifts by a step by $\alpha$ followed by
one or two steps back by one, keeping the intermediate positions
in a bounded interval. Interpolating over gaps of size $O(1/Q)$
by the derivative bound controls the oscillation of $G$ on
$[s,s+2]$ by the right side of (7). Finally
$$
    \int_0^1 G(s+t)\,dt
       =\int_0^\alpha D_1 H(s+t)\,dt
       =\tfrac12\int_0^\alpha G(s+t)\,dt+O_A(R^{-A}).
$$
As $\alpha/2<1$, this controls $G(s)$ itself by that oscillation
and proves (7).

Iterate (7) $L$ times, with $L$ any fixed positive integer.
Estimate all surviving terms by (5). For $s\ge r_0+0.8R$,
this gives
$$
 |G(s)|\ll_{j,l,L}
 R^{\eta j-l/2}\big(QR^{-1/2}+Q^{-1} R^\eta\big)^L
                                     +O_A(R^{-A}).
$$
All the neighborhoods fit for sufficiently large $R$ depending
on $L$. By (6) this is $O_A(R^{-A})$ for every $A$, choosing
$L$ accordingly. In particular the increments of $A_w^{(j)}$
by $1$ and $\alpha$ are superpolynomially small at high rank.
For $j\ge1$ the same grid argument compares $A_w^{(j)}$
to its average over a unit interval, now $D_1 A_w^{(j-1)}$.
It follows that
$$
       |A_w^{(j)}(s)|\ll Q^{-1}\sup|A_w^{(j+1)}|+O_A(R^{-A}).
$$
Iteration and (6) again give $O_A(R^{-A})$ for $s\ge r_0+0.9R$.
In particular $A_w$ has this small oscillation over any bounded
interval. Apply $\mathcal B$ to $A_w$, commuting it with the
kernel. The flux estimate of §2 gives
$$
     \mu A_w(s)=\mu p_f\int\phi+O_A(R^{-A})
                         \qquad (s\ge r_0+0.95R).
$$
The kernels in (1) give exactly the assumed derivative bounds
on $\phi$ by change of variables. Since $\int\phi=\int w$,
(3) now proves (1).

## 4. Sharp cutoffs and the binary clock

If $w$ is the indicator of $[1,y)$, mollify $\phi$ in the
log coordinate at radius $R^{-\eta}$ by a fixed smooth compactly
supported probability kernel rescaled to this radius. The result
satisfies §3 uniformly in $y$ and the $L^1$ error is $O(R^{-\eta})$
by bounded variation. By (5) the error kernel contributes at
most $O(R^{-1/2-\eta})$ to $D_\alpha A_w$. Hence
$$
             |D_\alpha A_w(s)|\ll R^{-1/2-\eta}
                              \quad(s\ge r_0+0.96R).             \tag{8}
$$
Without (6) use (5) directly, giving $O(R^{-1/2})$.

Sum (3) against the character modulo $D$ and divide by $D$.
Its main term depends only on $q=p_m(u)$, fixed by $u\bmod 2^m$.
If $b>0$, the sum over ternary residues is zero. If $b=0$,
use [Dyadic (1)](DYADIC.md) on
$H(q)=A_w(\log_2 X-m+\alpha q)$, whose first differences
satisfy (8). This proves (2).

The bounds concern a range of additive rational frequencies
and conditional means. A pointwise estimate at all real
frequencies, or eventual constancy of the label, does not
follow from them.
