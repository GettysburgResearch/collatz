# Ordinary first visits with a polylogarithmic congruence budget

**Explore · PROPOSED, source-qualified.** This uses
[Oversampling](Oversampling.md) and hence the analytic assumptions
identified there. In particular the Fourier and arithmetic estimates
in [Blocks](../../exceptions/Blocks.md) require independent review.
No part uses a violation of the ordinary rule. The starts are
selected. The argument gives no control of a prescribed individual
launch.

## 1. The clocks

Use $T(2v)=v$, $T(2v+1)=3v+2$, and write $Q_S(w)$ for its number
of odd departures up to but excluding date $S$. Define
$\tau_z(w)$ as the first date $j\ge0$ with $T^j w=z$, or infinity.

There are absolute constants $A>1$, $C_0>0$ such that for each
modulus $M\ge1$ and residue $s$ there exists
$$
                   1\le J\le C_0\log^A(2M)
$$
with the following property. For every positive odd $z$ prime to
three and every integer $S\ge C_0\log^A(2M)$ some positive integer
$w$ satisfies
$$
           w\equiv s\bmod M,\qquad
           \tau_z(w)=S,\qquad Q_S(w)=J.                        \tag{1}
$$
The full clock counting multiplications and divisions separately
is then $S+J$. This gives an alternative to
[Offsets](../../grid/Offsets.md) for arbitrary $M$, reducing
its sufficient budget $O_\epsilon(M^{2/3+\epsilon})$ to a power
of the logarithm. The exponent here may be very large and the
thresholds are ineffective. A logarithmic budget remains open here.

More precisely set
$$
   M=2^m3^v q,\quad(q,6)=1,\quad 0\le s<M,\quad
   p=Q_m(s),\quad u_*=T^m(s),\quad D=3^{p+v}q,
$$
extending $T$ to zero. For any integers $b\ge1$ and
$$
      n\ge C\log^A(2M),\qquad S\ge 66n+C(m+b+1),              \tag{2}
$$
we may take $J=p+2+3n$ and have at least
$$
                    \frac{c_*}{D}\left(\frac{1024}{27}\right)^n
                                                               \tag{3}
$$
distinct witnesses to (1), all satisfying
$$
               (1-2^{-b})\frac{2^S z}{3^J}
                       \le w<\frac{2^S z}{3^J}.               \tag{4}
$$
Here $C,c_*>0$ are absolute. Equation (1) follows by taking $b=1$
and the least admissible $n$ in (2) and enlarging $C_0$.

## 2. Two preparatory inverse steps

At a positive odd $y$ an inverse letter $I_e(y)=(2^e y-1)/3$
is legal when integral, with $e\ge1$. The output is then odd
and the forward path returns to $y$ in exactly $e$ shortcuts
with one odd departure.

Use $P=27$, $Q=2^{66}$ and the fixed ball $a_0\bmod3^r$
of [Oversampling §4](Oversampling.md). Write $H=S-m-66n$.
Choose $1\le h\le2\cdot3^{r+1}$ such that
$$
                    2^h\equiv2^H z-3-9a_0\bmod3^{r+2}.
$$
The right side is a unit and $2$ generates the units modulo these
powers by $v_3(4^j-1)=1+v_3(j)$. Put $g=H-h$, which by increasing
$C$ in (2) can be made at least $4m+b+40$. Our new source is
$$
        a=I_h(I_g z)=(2^H z-2^h-3)/9\equiv a_0\bmod3^r.
$$
Both letters are legal. Reduction modulo three first forces
$2^g z\equiv1\bmod3$.

## 3. The long code

Take the $n$ blocks from Oversampling §3 with successive triples
of inverse letters of the specified lengths. For each such word,
the composite output is
$$
           u=Q^n(a-X_n)/P^n .
$$
This follows by composing $I_e$ and retaining the remaining
power of two for each term. To impose $u\equiv u_*\bmod D$,
require
$$
          X_n\equiv a-P^n Q^{-n}u_*\pmod{DP^n}.                 \tag{5}
$$
All dyadic rational numbers here can be reduced modulo this odd
modulus. Since $\max(1,\lceil\log_P D\rceil)\ll\log(2M)$,
the lower bound on $n$ ensures the hypotheses of Oversampling (5)
and $3^r\mid P^n$. The requested residue is in the fixed ball.
Thus at least the number (3) of words achieve (5), since all
$1024^n$ words have the same sampling weight. In particular the
final $u$ is integral, forcing every preceding division by three
to be legal. A nontrivial ternary denominator can only grow under
the inverse letters. All output states are positive odd integers.

Set $w=s+2^m(u-u_*)/3^p$. This is an integer congruent to $s$
modulo $M$. Starting at $w$ the first $m$ parities are those of
$s$ since $2^m\mid w-s$. Thus $T^m w=u$. Reversal of the inverse
letters gives the claimed clock counts, and distinct words yield
distinct $w$ because the odd-return gaps through these prescribed
dates are determined by $w$.

## 4. Positivity and first arrival

Every inverse letter increases its input by at least the factor
$2^e/6$, interpreted as a lower bound on output divided by input.
Thus $I_g z\ge2^g z/6$, $a\ge2^g z/18$, every three-letter block
at least doubles its input, and its intermediate odd states
have size at least its input divided by nine. In the forward
direction the intervening even values are all at least twice the
upcoming odd state. This excludes any earlier visit to $z$ on
these segments.

The ratio of the exact inverse output to its leading linear term
is the product, over letters at odd inputs $y$, of
$1-2^{-e}/y$. The sum of their deficits is at most
$$
           2^{-g}+6\cdot 2^{-g}
                 +\sum_{j=0}^{n-1}\frac{27}{2^j a}
           \le 1024\cdot2^{-g}.
$$
The initial parity prefix has
$u_*=3^p 2^{-m}s+\Delta$ with $0\le\Delta\le(3/2)^m$
by its affine formula. Hence
$w=2^m(u-\Delta)/3^p$, losing an additional fraction
$\Delta/u\le18(3/2)^m2^{-g}$. Together these losses prove (4)
and in particular positivity. Finally
$w/2^m=(u-\Delta)/3^p>z$ by the choice of $g$ and $p\le m$,
so the first $m$ steps also avoid $z$.

## 5. Scope

This gives first visits in *all* residue classes modulo even
$\exp(S^\delta)$ for a fixed sufficiently small $\delta>0$
and all sufficiently large clocks. For example take
$n=\lfloor S/100\rfloor$, $b=1$ and $0<\delta<1/A$.
A modulus $2^m$ can prescribe any desired first $m$ parities.
These choices do not force the trajectory of a fixed positive
launch, even if its entire initial segment is prescribed to
increasing lengths. The starts in (4) move rapidly to infinity.
