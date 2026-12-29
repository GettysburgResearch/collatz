# One edit and the moving arithmetic rank on the same starts

**Explore · PROPOSED, computer-assisted finite arithmetic plus counting.**
This combines the one-edit family A of [Ghost](Ghost.md) with the ordinary
minimum-rank question for the infinite dictionary of
[MOVING_GHOST_RANK](../../astra-three-routes/pass4/MOVING_GHOST_RANK.md).
The count uses the two substitutions of [Five](Five.md) with different
centers. The rank here differs from $P$ in [Five](Five.md).

Use $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. A forward edit
replaces one $T(x)$ by $T(9x+4)$ and still counts as one halving. Let

$$
 g_a=3^a-2^{a+1},\qquad c_a=3^a-2^a,\qquad Z_a(x)=g_a x+c_a,
 \qquad R_*(x)=\min_{a\ge0}\frac{Z_a(x)^2}{3^{v_3(Z_a(x))}},
$$

using zero for a component with $Z_a(x)=0$. The index $a$ ranges over
all nonnegative integers. For $g=g_a$, $c=c_a$ and $G=|g|$, we have
$3\nmid g$, $|c|\le5G$ and $G\ge3^{a-1}$ for $a\ge3$. The rank
minimum is attained since a nonzero component is at least $|Z_a(x)|$.

## 1. The result

Set $D=88519643$ and $M=319204443$. Take $X\to\infty$, integers
$1\le B\le C$, $A\ge300$, $2^C3^A\le X^{0.005}$, and sample uniformly
in one class

$$
 X\le n<2X,\quad n\equiv r\pmod {2^C},\quad Dr+M\equiv0\pmod {2^B},
 \quad n\equiv27\pmod {3^A}.                                \tag{1}
$$

Here $v_3(n)=3$, $v_3(2n+1)=0$ and $R_*(n)=n^2/27$. Indeed the index
zero supplies this value. All other components are ternary units before
squaring and have absolute linear form at least $n-1$.

**Theorem.** A relative fraction at least $9/10-o(1)$ in (1) satisfy the
following property, uniformly in the displayed range. No endpoint through
$B$ forward halvings with at most one edit equals $T^L(m)$ for any
$L\ge0$, $m>0$ with **either**

$$
                        m<n\qquad\text{or}\qquad R_*(m)<R_*(n).
$$

The donor clock is arbitrary. In particular the ordinary path alone has
this obstruction. An edited meeting would not prove ordinary convergence.
The ordinary subcase concerns actual rank diagrams.

**Corollary.** One can force the least forward clock of an ordinary
lower-$R_*$ merger into $(B,C]$ with $C/B\to121/120$, unboundedly many
changes of active mode, and both clocks allowed in the minimization. This
holds for at least the stated fraction on the following classes. Take
$A=300$, $B=19+30l$, $l\to\infty$, $j=\lceil l/12\rceil$, $C=B+3j$.
Use the ordinary parity prefix from [Ghost](Ghost.md) then append $j$
copies of `100`. The parity bijection specifies $r$ modulo $2^C$.

The prefix has 16 odds in its first 19 slots and 19 in each subsequent
period of length 30. The formula from [Ghost](Ghost.md) and
$T_{100}(x)=(3x+1)/8$ give

$$
 m=T^C(n)\le(3/8)^j\frac{3^{16}}{2^{19}}
          \left(\frac{3^{19}}{2^{30}}\right)^l(n+M/D)+1/5=o(n),
$$

since $(3/8)(3^{19}/2^{30})^{12}<1$. Thus $m<n$ and
$R_*(m)\le m^2<R_*(n)$ for **every** such member for large $l$.
This supplies an ordinary upper certificate with $L=0$. One may take
$l=\lfloor(\log_2 X)/10000\rfloor$, giving order $\log n$ on the
forward clock alone with both initial ternary valuations fixed.

Here a mode consumes consecutive copies of `1` repeated $a$ times then
`0`, with mode zero consuming even departures, as in the cited moving-rank
packet. The first two ordinary modes are 7 and 9. Every 30 consecutive
slots of the periodic part contain `00` and a `1`, so no single mode can
cover 30 of those slots. Ordinary odd runs through $C$ have length at most
nine. With one edit, odd runs through $B$ have length at most eleven.

## 2. Preliminary bounds

A meeting before date $B$ can be continued to that date by ordinary
steps. Let $Y$ be any such forward endpoint at $B$, $b=B$, and let $f$
count the forward multiplications by three including two extra for an
edit. By the signed calculation for family A in [Ghost](Ghost.md),

$$
      Y=3^f(n+M/D)/2^b-y/D,
$$

where $y>D$ is an integer fixed by the prefix and edit choice. It lies
on a path to one of three signed anchors, with grade $w(y)=30f-19b$.
On the signed magnitudes $S(x)=x/2$ if even and $(3x-D)/2$ if odd, the
grade satisfies $w(x)=19-30[x\text{ odd}]+w(S(x))$. Throughout these
anchor basins the signed certificate gives

$$
                      w(Q)\ge0,\qquad Q\le M2^{w(Q)/19}.      \tag{2}
$$

This finite input is replayed by [check_twentyseven.py](check_twentyseven.py),
including [check_ghost.py](check_ghost.py)'s one-edit check.

Write $T_*=\lfloor0.6\log_2 X\rfloor$, $V=100X^{1.006}$ and let $N$
be the size of (1), so $N\gg X^{0.995}$. As in [Five](Five.md), all
comparison clocks $L\ge T_*$ together cost $o(N)$ starts. The details
that change are as follows.

* For $m>V$ only the rank criterion could apply. Write $|gm+c|=3^i u$
  for a successful component. Then $u<2X3^{-i/2}$, and $3^{i/2}>GV/(4X)$
  since $|gm+c|\ge Gm/2$. Each $(a,i,u)$ gives at most two $m$. Summing
  over $i$ and $a$ costs $O((X^2/V)\sum_a1/G)=O(X^{0.994})$ donors.
* Use these donors as seeds together with all values up to
  $\lfloor X^{0.98}\rfloor$ and the $O(X^{0.989})$ short-fall exceptions
  up to $V$ from [AllClocks](AllClocks.md). The same segment count gives
  $O(T_* X^{0.994})$ distinct points of the forward union up to $V$.
  Each of the at most $B+1$ endpoint functions is injective and lies
  below $V$, since $f\le B+2$. The extra factor $B+1$ still costs $o(N)$.

Suppose now that $Y=T^L(m)$ with $L<T_*$. Let $p$ count the donor odds,
$q=p-f$ and $\alpha=2^{L-b}3^{-q}$. We have
$Y\ge n/2^B\ge X^{0.995}$ and the ordinary affine offset on the donor
arm is at most $(3/2)^L\le X^{0.36}$. The forward linear term alone is
$3^f n/2^b$, with all other contributions nonnegative. Consequently
$m\ge(1-o(1))\alpha n$ and $m\to\infty$ uniformly. The respective
necessary conditions for a size or rank reduction are

$$
             \alpha<101/100\qquad\text{or}\qquad
             3^{v_3(gm+c)}>26G^2\alpha^2.                  \tag{3}
$$

The latter is for at least one mode index. Only $O(\log X)$ such indices
can actually occur because $|gm+c|\le R_a(m)<n^2/27$ on a successful
component. We use this cutoff only for rounding errors.

In (1), $u=(n-27)/3^A$ runs over $N$ consecutive terms of a progression
of step $2^C$. A single class modulo $3^i$ costs at most $3^{-i}+1/N$.
All congruences used below come from a fixed forward choice, comparison
word and, for the rank version, mode. Thus all rounding errors total
$O((B+1)(1+\log X)2^{T_*}/N)=o(1)$. For main terms we group identical
formulas across **all** forward choices. This avoids repeating the main
cost for every edit date.

## 3. Donors with at most $f$ odd inputs

Put $d=-q\ge0$, $E=L-b$. Reverse the whole donor word also from $-y/D$.
The initial numerator difference contains $3^f$ and the signed path stays
integral in numerators, since each odd inverse consumes one such factor.
Write $-Q/D$ for its start. As in [Ghost](Ghost.md), (2) gives

$$
 \begin{aligned}
 w(Q)&=19E+30d\ge0,\qquad Q>D,\qquad Q\le M2^{w(Q)/19}\le M\alpha,\\
 \alpha&=2^E3^d\ge\chi^d,\qquad \chi=3/2^{30/19}>1000/999,\\
 m&=\alpha(n+M/D)-Q/D\ge\alpha n.
 \end{aligned}                                               \tag{4}
$$

Thus a size reduction is impossible. Set

$$
 x=\alpha(27+M/D)-Q/D,\quad K=cD-gQ,\quad \tau=d+1,
 \qquad e=\max(0,-E).
$$

We have $27\alpha\le x<31\alpha$, $m=x+\alpha(n-27)$, and $2^e x$
is integral since $m$ is. Congruences with powers of two in denominators
are interpreted by inversion at odd moduli. In particular
$Q\equiv\alpha M\pmod D$. Also

$$
             D(gm+c)=g\alpha(Dn+M)+K.                        \tag{5}
$$

The first summand has valuation $\tau$ since $v_3(27D+M)=1$.
We have $0<|K|\le9DG\alpha$. To see nonvanishing, $K=0$ would give
$Q/D=c/g>1$ and hence $a\ge2$. The signed point $-c/g$ is periodic
under the word of $a$ ones then zero. Indeed $-c/g+1=-2^a/g$ has
exact binary valuation $a$, and the affine map of that word fixes
$-c/g$. Its odd frequency $a/(a+1)\ge2/3$ differs from $19/30$ at
every signed anchor, which it could therefore never reach.

Let $i$ be the least nonnegative integer with $3^i>26G^2\alpha^2$.
If $i\le\tau$, (5) forces $3^i\mid K$ and hence $26G\alpha<9D$.
If $i>\tau$, (5) forces $v_3(K)=\tau$, and therefore

$$
                       2^e\le3DG.                            \tag{6}
$$

### The finite part, $i\le A+d$

Here $3^i$ divides $gx+c$. For $i>\tau$ we have

$$
  26G^2\alpha^2<3^i\le2^e|gx+c|\le36G\alpha 2^e,
$$

so (6) gives $\alpha<6D$. This bound also holds for $i\le\tau$.
Thus $d<5000$ by (4). Also **$a<40$**. Otherwise
$3^a>12MD>2Q-D$ and

$$
             K=3^a(D-Q)+2^a(2Q-D)
$$

gives $v_3(K)=v_3(2Q-D)$. For $i>\tau$ this strengthens (6) to
$2^e\le3D$ by $3^{d+1}\le2M\alpha$, giving $26G\alpha<108D$,
impossible at $a\ge40$. For $i\le\tau$ we already have a stronger
bound on $G\alpha$.

The exact finite check `residue_check` loops over these indices and
every $E$ with $19E+30d\ge0$, $2^E3^d<6D$. It uses the necessary
bounds for $i\le\tau$ or $i>\tau$ just proved. Here $i\le120$ by
$26(G\cdot6D)^2<3^{120}$, so for $d\ge120$ only the first case
can occur. The two congruences are

$$
 Q\equiv\alpha M\pmod D,\qquad
 Q\equiv\alpha(27D+M)+cD/g\pmod {3^i}.
$$

The checker tests every CRT candidate in $(D,M\alpha]$ against (2)
and the exact required grade, by running the signed trajectory. Among
372390 parameter triples after the cuts, only nine distinct $(Q,w)$
survive the size and congruence tests. The only actual match has
$d=E=0$, $Q=M$, so $m=n$. It gives no strict reduction.

### The remaining precision, $i>A+d$

Here $3^{A+d}\mid gx+c$ and thus

$$
                   3^{A+d}\le36G\alpha 2^e.                 \tag{7}
$$

For a given $a,d,E$, the same CRT with $A+d$ in place of $i$ gives
at most $4\alpha/3^{A+d}+1$ values of $Q$. Requiring divisibility
by $3^i$ in (5) then fixes $u$ modulo $3^{i-A-d}$ for each $Q$.
Thus the combined main cost for that triple is at most

$$
        \frac{4}{26G^2\alpha}+\frac{3^{A+d}}{26G^2\alpha^2}. \tag{8}
$$

For clarity, the following estimates sum over all modes and even all
$(d,E)$ with $d\ge0$, $19E+30d\ge0$ where needed. We use

$$
 \sum_{d,E}\alpha^{-1/2}\le
   \frac1{(1-\chi^{-1/2})(1-2^{-1/2})}<8000,
 \qquad \sum_a G^{-1/2}<4.
$$

* For $E\ge0$, (7) implies $G\alpha\ge3^A/36$ and (8) is at most
  $2/(G\alpha)\le12\cdot3^{-A/2}/\sqrt{G\alpha}$.
* For $E<0$, (7) implies $G\ge3^A/36$. Besides (6), we have
  $2^e\le3D\cdot2M\alpha$. Indeed if $3^a>2M\alpha$, the formula
  for $K$ gives $2^e\le3D$ as above. Otherwise $G\le2M\alpha$ and
  (6) suffices. Taking the geometric mean gives
  $2^e\le3D\sqrt{2M\alpha G}$. Substituting $3^d=2^e\alpha$ into
  (8) now bounds it by $10^{12}3^A/(G^{3/2}\sqrt\alpha)$.
  For $G\ge3^A/36$ we have $\sum G^{-3/2}\le2(36/3^A)^{3/2}$,
  since the positive $g_a$ grow by at least a factor three.

Together these cost less than $10^{19}3^{-A/2}<1/10000$.

## 4. Positive substituted donors when $q>0$

Reverse exactly the last $f$ odds from $Y$, stopping on the last odd
inverse. For $f=0$ do nothing. Equations (4) with $d=0$ now give the
physical value $z$ there and its substitution at $n=27$:

$$
 z=2^E n+H,\quad z_*=27\cdot2^E+H,\quad
 H=(2^E M-Q)/D\ge0,\quad Q>D,\quad w(Q)=19E,\quad E\ge0.   \tag{9}
$$

Here $E$ is the peeled length minus $b$. The integer $Q$ is odd, so
$H$ is odd for $E>0$ and even otherwise. Thus $z_*$ is always odd and
lies in $[27\cdot2^E,31\cdot2^E)$.

Continue backwards from $z$ and $z_*$ through $s=\min(q,A)$ more odd
inverses. For $q<A$ take the entire remaining path, otherwise stop on
the last odd inverse. This stays integral on both arms since
$3^A\mid z-z_*$. The substituted path stays positive. With $J$ the
length of this part, $m'$ its physical start and $x$ its substituted
start, we have

$$
 T^J(x)=z_*,\quad \beta=2^{E+J}3^{-s},\quad
 m'=x+\beta(n-27),\qquad 1<x\le2^J3^{-s}z_*<31\beta.         \tag{10}
$$

Indeed 1 never reaches $z_*\ge27$. For each fixed $(s,x)$ there is at
most **one** formula (10) across all edit choices. In the trajectory
from $x$, with $s$ odds already taken, there is at most one odd endpoint.
This fixes $J$ and $z_*$, and the disjoint intervals in (9) fix $E$.

### Finite positive test

Put $W=2^{22}$. For $1\le x\le W$, [check_five.py](check_five.py)
checks arrival at 1 using at most 222 odds. Thus $s\le222$ for such
$x$. In particular $q<A$, $s=q$, $\beta=\alpha$, $m'=m$. Moreover
$v_3(gx+c)<A-q$ for every $a$. For $a\le14$ use
$0<|gx+c|\le3^{14}(W+5)<3^{78}$. For $a\ge15$ use
$gx+c=3^a(x+1)-2^a(2x+1)$ and $2x+1<3^{15}$. Hence
$v_3(gm+c)=v_3(gx+c)$.

In fact for **any** $q<A$, the size case of (3) requires $x\le31$,
and the rank case with $v_3(gx+c)<A-q$ requires

$$
               26G^2 x^2/31^2<3^{v_3(gx+c)}\le G(x+5).
$$

This forces $x\le41$, $G\le222$, $a\le5$. The finite test
`positive_check` follows every $2\le x\le41$ until 1, testing each
odd endpoint with at least one odd departure and every $E$ permitted
by (9). It checks the two inequalities (3) with the known valuation.
Four distinct candidate signed pairs $(Q,19E)$ remain before the grade
check. None has the required grade. Consequently all remaining cases
have $x>W$, and for $q<A$ they require

$$
                 3^{A-q}\mid gx+c.                           \tag{11}
$$

### Counting before the boundary

Exactly as in [Five](Five.md), (3) applied to
$m=x+2^{E+J}3^{A-q}u$ costs at most
$3^{A-q}/(26G^2\alpha^2)$ besides rounding. By uniqueness in (10),
$x<31\alpha$ and (11), the main cost for $0<q<A$ is at most

$$
 \frac{31^2}{26}\sum_a G^{-2}\sum_{x>W} x^{-2}
                    \sum_{j\ge1:\ 3^j\mid gx+c}3^j.          \tag{12}
$$

For $j\le J_0=\lfloor\log_3(G(W+5))\rfloor$, the relevant progression
of step $3^j$ has sum of $x^{-2}$ bounded by $W^{-2}+1/(W3^j)$.
For $j>J_0$ one has $x\ge 3^j/G-5\ge3^j/(2G)$, giving the bound
$(4G^2+2G)3^{-2j}$ by the same integral test. Multiplying by $3^j$
and summing over $j$ gives at most

$$
 \frac{3G(W+5)}{2W^2}+\frac{J_0}{W}+\frac{3G^2}{3^{J_0}}
       \le \frac{11G+a+14}{W}.
$$

Use $G\ge3^{a-1}$ for $a\ge3$ and $G=1$ for $a=0,1,2$. Then
$\sum_a G^{-1}<3.2$, $\sum_a G^{-2}<3.02$ and
$\sum_a aG^{-2}<4$. Thus (12) is less than $3700/W$.

### Counting from the boundary onwards

Here $s=A$, $m'=x+2^{E+J}u$. For any remaining inverse word of length
$t$ and odd count $d$, $T^t(m)=m'$ and $\alpha=\beta 2^t/3^d$.
The affine identity $2^t m'=3^d m+F$ with fixed integer $F$ forces
one class of $u$ modulo $3^d$. Additionally imposing $3^i\mid gm+c$
fixes the class modulo $3^{d+i}$ since $3\nmid g$. Hence the rank
case of (3) costs at most

$$
     \min\left(\frac{3^d}{26G^2\beta^2 4^t},\quad 3^{-d}\right).
$$

For the size case use the same formula with $1/(26G^2)$ replaced by
$21/20$. Indeed if $\alpha<101/100$, that first bound exceeds
$3^{-d}$ and otherwise there is no cost.

For fixed $d$ sum over every word as in [Five](Five.md). The weights
$3^d4^{-t}$ sum to $4/3$, by splitting the inverse word into $d$ blocks
of zero or more even inverses then one odd inverse, followed by any
number of even inverses. Adding the size case and all rank components
therefore costs at most

$$
 \frac{4}{3\beta^2}\left(\frac{21}{20}+\sum_a\frac1{26G^2}\right)
                       <\frac{8}{5\beta^2}.
$$

Alternatively multiply the first bound to power $2/3$ by the second
to power $1/3$. The same block sum gives a cost at most

$$
 \frac{\beta^{-4/3}\rho^d}{1-4^{-2/3}}
    \left((21/20)^{2/3}+\sum_a (26G^2)^{-2/3}\right)
     <\tfrac52\beta^{-4/3}\rho^d,\qquad
     \rho=\frac{3^{1/3}}{4^{2/3}-1}<0.95.
$$

Use the first estimate for $d<\lceil14\log x\rceil$ and the second
thereafter, with natural logarithms. By $\beta>x/31$ and
$0.95^{14\log x}\le x^{-0.7}$ the total for this $x$ is at most

$$
 \frac{8\cdot31^2(14\log x+1)}{5x^2}+50(31/x)^{4/3}x^{-0.7}
                   \le22000(1+\log x)/x^2.
$$

Summing over $x>W$ gives at most $22000(2+\log W)/W$ by the integral
test. Adding (12) and Section 3 gives a main cost less than

$$
            \frac1{10000}+\frac{3700+22000\cdot18}{2^{22}}<1/10.
$$

Restoring the rounding errors and long-clock exceptions proves the theorem.

## Replay and boundary

Run `python -B check_twentyseven.py` in this directory. It verifies the
signed input for family A, the finite congruence and positive-marker tests,
and the small ordinary orbit bound. All arithmetic tests use exact integers
or fractions. The sign and counting arguments above are paper proofs.

The obstruction concerns a finite forward horizon which grows across
ordinary starts. It does not rule out a terminating adaptive selector or
imply nonconvergence. Only the unedited subcase and the corollary's
upper path are ordinary rank diagrams. The same source family exhibits
why a single relaxation can still leave the ordinary rank target out of
reach through a long sequence of mode changes.
