# A power error for decoding an integer from one trit unit

**PROPOSED written theorem, source-qualified.** We improve
[UNITS (2)](UNITS.md) to a power of the ratio of requested
to available precision, and recover **gaps**, each of which
may have arbitrarily many bits. The proof uses the growing
label space and uniform clock difference in [RATE (1)](RATE.md).
It also uses the counted pair bound of [RAYS §2](RAYS.md).
No independent choice of the unknown time shift is required.

Under $\mathbf P_1$ of [JOINT](JOINT.md), sample the positive
odd integer y with probabilities $2f(y)$ and then an inverse
word with law $\mathbb Q_y$ of [VERTICAL](VERTICAL.md).
Here f is the real density. Write
$$
       v=v_3(Z-y),\qquad U=3^{-v}(Z-y),\qquad
       X_b=V_{L_b},\quad X_0=y
$$
where Z is the ternary value of the word and $L_b$ the raw
date of its b-th inverse one. The value $X_b$ determines y
and the entire inverse word through this date by applying
b forward odd steps. Conversely y and these bits determine
$X_b$.

For integers $0\le b\le n$, $n\ge1$, there is a deterministic
map of $U\bmod 3^n$ estimating $(v,X_b)$ with
$$
 \boxed{\displaystyle
          \mathbf P_1\{\text{error}\}
             \le C\left(\frac{1+b}{n}\right)^c }                  \tag{1}
$$
for some absolute $c,C>0$. The same conclusion holds for
estimating $y,v$ and the first b inverse bits. The proof
gives no efficiency bound. For the cell in UNITS (1) at
**integer** roots one obtains a bound
$O(((1+b)/(n-J))^c)$ simultaneously for unknown
$0\le j\le J<n$, see §4.

## 1. The angular code

First work on the event $v=0$, of probability $2/3$.
Under this conditioning $X_n$ has law $\nu_n$ of
[TRIADIC §2](TRIADIC.md) for $n\ge1$. Indeed its numerator
$a=3^n X_n$ is odd, and
$$
                  Z-y\equiv-2^{-L_n}a\pmod{3^n}                  \tag{2}
$$
by the prefix identity. Thus $v=0$ precisely selects the
units. Use $M=2\cdot 3^{n-1}$ for their number. Write
$u=a\bmod 3^n$ and
$$
      X_n=x_0(u)+2D,\qquad 0<x_0(u)<2,\quad D\ge0
$$
using the odd numerator representative $x_0$ of PAIRTIME.
For fixed u the mass at each lift D is at most
$C M^{-1}(1+D)^{-2}$. In particular the law of u is
dominated by a constant times uniform.

For the representative let $T_n(u)$ be its total time to
the odd integer and $Y_{n,b}(u)=S^{n-b}x_0(u)$ as in RATE.
Define
$$
                 R_i(u)=-2^{-T_n(u)-i}u\pmod{3^n}.
$$
For a general lift use superscript D for $T_n^D,Y_{n,b}^D,R_i^D$.
Then $U\bmod 3^n=R_0^D(u)$ and $X_b=Y_{n,b}^D(u)$.

We need two consequences of the counted pair bound, with
expectations computed at **uniform** u. First, for every D,
$$
       \#\{(R_0^D(u),Y_{n,b}^D(u)):u\}\ll
                    \frac{(1+D)^{1/2}M}{\sqrt{1+n-b}} .            \tag{3}
$$
Second, at $b\le n/2$,
$$
   \Pr\{(T_n^D,Y_{n,b}^D)\ne(T_n,Y_{n,b})\}
                        \ll(1+D)^{1/2}/\sqrt n .                  \tag{4}
$$

For (3), order the units cyclically by successive
multiplication by two, using that 2 generates their group.
At neighbors write $x=x_0(u)+2D$ and
$x'=x_0(2u)+2D=2x-d$ for an odd d of modulus at most
$2D+3$. Each is odd. Thus $Tx'=3x+(1-3d)/2$.
Compare x with $Tx'$ at effective grade one for the
second arm. Over $\lfloor(n-b)/2\rfloor$ more steps
a counted join gives $T_n^D(2u)=T_n^D(u)+1$ and the same
$Y_{n,b}^D$, provided $n-b$ is at least four. It therefore
keeps the observed pair constant across the neighbors.
The comparison fails with probability $O((1+D)^{1/2}/
\sqrt{1+n-b})$ by [PAIR (1)][P] with exponent $1/2$.
For precision on the input law, there are at most three
possible d at a fixed D. Test each without conditioning
on the choice of d. Up to the displayed number of steps
the binary digits of x are dominated by a constant times
Haar, by complete periods since $2^{n/2}\le3^n$ and the
restriction to odd units costs a constant. The test depends
only on these digits, since at equal effective grades the
slopes in unused digits coincide. Counting changes on the
cycle proves (3), covering bounded $n-b$ trivially.

For (4) the initial pair has grade gap zero and integer
offset $2D$. Apply the same argument directly, with the
short comparison ending before the two required marks.

## 2. Simultaneously decoding many shifts

Write $p=(1+b)/n$ and take p sufficiently small. Use
$c_0<1/8$ no greater than the exponent of RATE (1).
For integers $0\le i,i'\le J\le n^{1/4}$ call a pair
of uniform-group inputs $u,u'$ incompatible if
$$
       R_i(u)=R_{i'}(u'),\qquad
       (i,Y_{n,b}(u))\ne(i',Y_{n,b}(u')) .
$$
The number of such ordered pairs for these fixed shifts
is at most
$$
                         C M\sqrt n\,p^{c_0/2}.                  \tag{5}
$$
Indeed equality of observations gives
$$
       j=T_n(u')-T_n(u)+i'-i,\quad
       u'=2^j u,\quad \Delta=i-i'.
$$
Sum over all integral j. When $|j|\le\sqrt n\,p^{-c_0/2}$
the cost at a single j divided by M is $O(p^{c_0})$ by RATE.
For $i=i'$ use its off-diagonal bound. For larger absolute j
one of the two clocks differs from $2n$ by at least $|j|/3$,
since $J\le n^{1/4}$. Apply the second moment bound from
TRIADIC (5) with the same compact grid domination as in RATE.
Summation gives (5).

For each observed unit r count the input pairs $(i,u)$
giving it, and assign a most frequent answer
$(i,Y_{n,b}(u))$. If the answer counts are $s_l$ and their
sum is s, the number of erroneous inputs is at most
$$
                 s-\max_l s_l\le
                   \left(s^2-\sum_l s_l^2\right)^{1/2}.
$$
The quantity under the square root counts incompatible
ordered pairs at this observation. The number of possible
observations is $O((1+J)M/\sqrt n)$ by (3) at $D=b=0$,
since shifts merely rotate the image. Thus Cauchy–Schwarz
and (5), summed over $i,i'$, give a total of at most
$$
                     C(1+J)^{3/2} M p^{c_0/4}
$$
erroneous inputs. In particular a uniform u outside probability
$O((1+J)^{3/2}p^{c_0/4})$ gives a correct answer at **every**
shift from zero through J.

Returning to $X_n$ under $v=0$, the initial u has bounded
density. By (4) and the lift weights, using D instead of
zero in the actual input and desired label costs
$O(n^{-1/2})$ for all shifts combined. Hence from
$2^{-i}U\bmod3^n$ we recover $(i,X_b)$ with the same
simultaneous bound. This also permits i chosen as a function
of the whole input.

## 3. Restoring v

There is an exact description of the unconditional law.
Start with an independent integer l of probabilities
$(2/3)3^{-l}$, $l\ge0$, and a fresh root and inverse
path $(y_0,\omega_0)$ having law $\mathbf P_1$ conditioned
on $v=0$. Put
$$
       y=S^l y_0,\qquad i=\text{elapsed time for these l odd steps}.
$$
Prepend to $\omega_0$ the reverse of those i raw parities.
This produces the required law and $v=l$. In fact $v\ge l$
means exactly that $X_l$ is an odd integer by (2) before
conditioning. Under $\mathbf P_1$ each such integer has mass
$3^{-l}2 f(X_l)$ there by JOINT (3). The remaining inverse
path has law $\mathbb Q_{X_l}$. Restricting to $v=l$
selects the unit event on this tail. The original prefix
is uniquely determined by $X_l$.

The resulting unit is $U=2^{-i}U_0$, with $U_0$ the unit
of the fresh path. We have $i\le 2l+\log_2 y_0$ by the
ordinary gap identity in TRIADIC. The law of $y_0$ is
$\pi_*$ and has quadratic upper envelope. Thus
$\Pr(i>J)\ll e^{-c_1 J}$ for some absolute $c_1>0$.

Use §2 with $J=\lceil C_1\log(1/p)\rceil$ for a sufficiently
large fixed $C_1$. This is below $n^{1/4}$ when p is sufficiently
small. On success we know i and the first b inverse gaps of
the fresh path, including its root $y_0$. Since the ordinary
elapsed times starting there strictly increase with the number
of gaps, we can read l, y and the prepended prefix. This
recovers the original $X_b$ even if the prefix alone already
contains b gaps. The failure bound proves (1) on decreasing c.

## 4. An unknown power of three

At an odd integer root the cell of UNITS (1) determines
$3^j(Z-y)\bmod3^n$. On $v\le(n-J)/2$ its valuation is
$w=j+v<n$ for all $0\le j\le J$, and removing this power
gives the **same** $U\bmod 3^{\lfloor(n-J)/2\rfloor}$ for
every such j. Apply (1) once and subtract v from w. The
remaining tail for v is exponentially small in $n-J$.
The trivial estimate handles bounded remaining precision
or b above the available depth. This proves the simultaneous
claim. The decoder is a statement about the disintegrated
stationary measure at integer addresses. It places no
restriction on the forward gap list starting at a prescribed
integer.

[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md

## Finite checks

[Power.lean](Power.lean) verifies the conversion to a unique
shift j in §2 using additive angle coordinates, and proves
the finite decoder bound for any observation alphabet and
table of nonnegative integral counts on a nonempty finite
label alphabet. The latter theorem bounds the square of
the number of errors by the number of observations times
the number of incompatible ordered pairs. Both declarations
were checked with Lean and Mathlib 4.36.0, warnings as errors,
with reported axioms among propext, Classical.choice and
Quot.sound. The analytic estimates are written mathematics.

[check_power.py](check_power.py) checks the inverse identity,
the finite decoder inequality through $n=12$, and the direct
shift sum for incompatible pairs through $n=8$. Run
`python -X utf8 -B check_power.py`. At $n=12$, $b=4$ and
shifts $i=0,1,2$, the 354,294 units give 287,092 possible
observations, 364,916 errors among 1,062,882 inputs, and
2,729,106 incompatible ordered pairs. These finite numbers
do not test the exponent in (1). In particular $b/n$ does
not tend to zero in this experiment.
