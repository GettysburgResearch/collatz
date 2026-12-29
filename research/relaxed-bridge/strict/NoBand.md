# Why a fixed bounded interval cannot drive the clocks indefinitely

**Explore · PROPOSED.** This is an obstruction to one possible
linear-time proof, with a deliberately limited scope. It does not
exclude $O(1+\log x+\log y)$ paths and does not apply to the
two-ended, prescribed-clock certificate of [Three](../grid/Three.md).

Consider either of the following one-ended procedures. The real
coordinate is allowed to vary independently of the integer residue.
A bound $B>0$ is fixed.

* Forward, start with a positive integer $x$ and a real $u\in(0,B]$.
  Apply any legal slots $U^kD$, $0\le k\le3$, updating
  $u\gets(3^ku-1)/2$.
* Inverse, start with a positive unit $y$ and a real $v\in(0,B]$.
  Double the integer and $v$ together, or divide the integer
  minus one by 3 when exact and update $v\gets(v-1)/3$. We may
  even allow arbitrary consecutive inverse multiplications.

These are the coordinates of Three after removing the first
or last operations. If one could keep the active coordinate in
$(0,B]$ indefinitely, its multiplier would grow exponentially.
A target-dependent truncation of such a procedure would be a
natural way to seek logarithmic paths. The following theorem rules
out an invariant family containing even one full rectangle of a
residue class times a nondegenerate real interval.

**Theorem.** In every forward class modulo $2^m$ and open interval
$I\subset(0,B]$, there are a subclass modulo a higher power,
an open subinterval and a finite $N$ such that **no** legal path
from any pair in that subrectangle can keep $u$ in $(0,B]$ for
$N$ slots. The same holds in every inverse unit class modulo
$3^m$ with $v$ in place of $u$, counting $N$ inverse
multiplications, regardless of the number of doublings.

The choice of path can use the full input. In particular a
successful invariant built solely from finitely many such
rectangles is impossible, regardless of subdivision precision.
There is no assumption of a uniform positive lower edge.

## Forward proof

Use rational inputs with denominator a power of 3 and ordinary
parity after inverting that denominator modulo powers of 2.
Choose $t$ with denominator dividing $3^D$ in the prescribed
binary class such that $u_*=-2t-1$ is inside $I$. This is possible
for $D$ large, since the allowed $t$ have spacing $2^m/3^D$.
Choose an open subinterval of $u=u_*+\epsilon$ inside $I$ with
$$
                   0<\eta<\epsilon<3^{-D-3}
$$
for some fixed $\eta$. After $n$ slots and $a$ multiplications
write $Q_n=3^a/2^n$, and run the same slots on $t$ to give $t_n$.
The updates give the exact identity
$$
                   u_n+2t_n+1=Q_n\epsilon .
$$
Through the first slot at which $a\ge D$ we have $a\le D+2$.
Hence as long as $u_n>0$, the signed value $t_n$ is negative
through this slot. From this slot on it is also an integer.
Indeed legal divisions introduce no powers of 2 into the reduced
denominator, and $D$ multiplications clear the powers of 3.
All further operations preserve negativity. If the specified
slot has not occurred, the same strict negativity already holds.
Thus a successful path always has $Q_n\eta<B+1$.

On the other hand, by telescoping the real updates,
$$
 Q_n=\frac{u_n+1/2}{u_0}
         \prod_{i=1}^{n-1}\left(1+\frac1{2u_i}\right)
    \ge \frac1{2B}\left(1+\frac1{2B}\right)^{n-1}.
$$
Choose $N>m$ making the two bounds incompatible. Any positive
integer congruent to $t$ modulo $2^N$ allows the same slots through
length $N$, proving the claim.

## Inverse proof

Choose a positive dyadic $t$ with denominator dividing $2^D$,
in the prescribed ternary unit class and inside $I$. Choose an
open subinterval of $v=t+\epsilon$ inside $I$ with
$0<\eta<\epsilon<2^{-D}$ for some fixed $\eta$. With $a$ inverse
multiplications and $b$ doublings the real and signed inputs
evolve to values satisfying
$$
                     v'-t'=R\epsilon,\qquad R=2^b/3^a .
$$
Interpret inverse steps on dyadics by exact divisibility of
the numerator by 3. Until $b=D$ the reduced denominator of $t'$
divides $2^{D-b}$. If $t'<0$ then $|t'|\ge2^{b-D}$, whereas
$R\epsilon<2^{b-D}$. This contradicts $v'>0$. At $b=D$ the
signed state is an integer and nonnegative, so every subsequent
legal operation preserves nonnegativity. Thus $R\eta<B$.

Group each inverse multiplication with the doublings just before
it. For the resulting real values $v_i$,
$$
    R\ \ge\ \frac{v_a+1/3}{v_0}
           \prod_{i=1}^{a-1}\left(1+\frac1{3v_i}\right)
       \ge \frac1{3B}\left(1+\frac1{3B}\right)^{a-1}.
$$
Terminal doublings only increase $R$. Choose $N>m$ as before
and transfer legality through $N$ inverse multiplications by
congruence modulo $3^N$. An infinite sequence of doublings alone
also cannot stay in the band.

## Scope

The obstruction uses a signed input chosen to match a **fixed**
residue while the real parameter varies independently. It leaves
open approaches tying the real parameter to increasingly many
digits, using several correlated states, or limiting the number
of updates before changing the active coordinate. In particular
[Turns](../grid/Turns.md) and [Reverse](../grid/Reverse.md) can
replace their working paths by new grid witnesses from the original
endpoint.
