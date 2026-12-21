# Excluding smaller ancestors, including late arrivals

A finite intersection test for the [run](RUN.md) should also account
for ordinary least ancestry. There is a trap. At $y\equiv5\bmod9$ the
nonunit $(2y-1)/3$ is a smaller predecessor. Thus the
[four-launch examples](LIFT.md) cannot work at unlimited incoming time.
Here we use $y\equiv1\bmod9$ and **allow multiples of three** in the
ordinary ancestry problem. The score competition in the run still
uses units.

## 1. A short interval implies least ancestry through the deadline

Use the [shortcut notation](CLOCK.md). Write
$y=2^R u-1$, $R,u\ge1$, $t=R+m$, $Y=E_t(y)$, $q=Q_t(y)$. Put
$b_l(Y)=\min\{x>0:E_l(x)=Y\}$. Assume

$$
 \begin{aligned}
 b_l(Y)&>y\quad(0\le l\le m),\\
 E_t(w)=Y,\ Q_t(w)\le q&\quad\Longrightarrow\quad L_t(w)\ge L_t(y)
                 \quad\text{for all positive }w,\\
 2^tY/3^q&<y+2 .
 \end{aligned}                                                     \tag{1}
$$

**Lemma.** No smaller positive integer reaches $Y$ in at most $t$ steps.
Furthermore $q$ is the largest possible count at time $t$, even for
nonunits. For $y\equiv1\bmod9$ the unrestricted unit minima at $Y$
at times $t,t+1,t+2$ are $y,2y,(4y-1)/3$.

First, a larger count at $t$ would give an even launch with count $q$,
by running through the surplus odd steps and padding on the left by
evens. This launch must belong to $[y,y+2)$, hence equal $y+1$.
But $E_R(y+1)=u\le y$, impossible by the first line of (1).

For a smaller $z$ arriving at $t-d$ we may assume $0\le d\le R$, by
the same first line. Put $w=2^d z$ and $j=q-Q_t(w)\ge0$. Then

$$
 3^j y\le 2^d z <3^j(y+2).
$$

Thus $3^j<2^d$. The center $3^j(y+1)$ is a multiple of $2^d$, so
$w$ must equal this center. But $E_R(w)=3^j u<2^R u$, again impossible.
This proves least ancestry through the deadline.

For the three minima, $y$ wins by maximality of its count and (1).
The next optimizer is $2y$, as there is no direct odd predecessor and
no larger count at $t$. At the next update the prior count is at most
$q+1$. A skip of one is impossible in the presence of the direct
predecessor of $2y$. Apply [the update](CLOCK.md).

[Deadline.lean](Deadline.lean) proves these statements as *maxAll*,
*byDeadline* and *three*. The remainder is a written argument with
an exact finite calculation.

## 2. Use the earliest late arrival

In addition to (1) assume $R\ge1024$ and

$$
                   2^tY/3^q < y+1+(8/9)^R.                       \tag{2}
$$

**Sieve lemma.** For each fixed $K\ge1$ there is a set of residues
modulo $3^{\max(K,2)}$, all $1\bmod9$, of mass greater than $1/50$
among **all** residues, with the following property. For every
sufficiently large $y$ in this set satisfying (1)–(2), no smaller
positive integer reaches $Y$ through $t+K$. The size threshold may
depend on $K$. The mass bound does not.

Suppose $1\le d\le K$ is the *first* extra time admitting such a $z$.
All $E_i(z)$ for $1\le i\le d$ are at least $y$. A smaller one
would itself reach $Y$ earlier. Write

$$
 w=E_d(z),\qquad a=Q_d(z),\qquad j=q-Q_t(w)\ge0,\qquad g=a-j .
$$

By (1)–(2) and the linear lower bound for $w$,

$$
          y\le w/3^j < y+1+(8/9)^R.
$$

Let $D_i$ denote the affine numerator of the first $i$ bits of the
word from $z$, so $2^i E_i(z)=3^{Q_i(z)}z+D_i$. The update
on a bit $e$ is $D_{i+1}=3^e D_i+e2^i$ starting at zero.
With $D=D_d$, we have
$z=2^d 3^{-g}(y+O(1))-D/3^a$.
Since $z<y$, for sufficiently large $y$ this implies $3^g>2^d$.
Indeed the lower bound $z\ge 2^d3^{-g}y-O_K(1)$ first excludes all
$g\le0$, leaving finitely many exponents, and equality is impossible.
Since $E_i(z)\ge y$ for $1\le i\le d$, the same comparison gives
$3^{g-Q_i(z)}\le2^{d-i}$. At $i=1$ this implies $g\le1+\lfloor
\log_3(2^{d-1})\rfloor$. Thus with $F_j=\lfloor\log_3(2^j)\rfloor$,

$$
       g=1+F_d,\qquad Q_i(z)\ge g-F_{d-i}\quad(1\le i\le d).        \tag{3}
$$

This is where choosing the earliest extra time pays for the sieve.
The number of eligible words is $B_d$, obtained by discarding the
forbidden initial counts at each step of Pascal's recurrence.

## 3. The residue cost per word

For a fixed word in (3), $j=a-g$ is known. Set $v=3^j(y+1)-w$.
Then

$$
  -3^j(8/9)^R<v\le3^j,\qquad
  2^dv+D\equiv0\pmod {3^j},\qquad
  2^d(y+1)\equiv (2^dv+D)/3^j\pmod {3^g}.                         \tag{4}
$$

The first congruence allows at most two values of $v$. Each fixes
one residue of $y$ modulo $3^g$. For $d\le100$ the lower bound is
strictly above $-1$. Also $v=0$ would give $E_R(w)=3^j u\le y$ since
$3^{100}<2^{1024}$. Thus there is just one candidate, in $(0,3^j]$.

[The certificate](sieve.py) starts with the residue 1 modulo 9.
Through 22 it removes the union exactly, respecting earlier exclusions.
The remaining mass is $412942/4782969>0.086$. For $23\le d\le512$
subtract $B_d/3^{1+F_d}$, doubled for $d>100$. This costs less than
$0.066$. Beyond 512, $g>5d/8$ since $3^5<2^8$. The sum of $2^{Q_d}$
over all words is $3^d$, so

$$
             B_d/3^g \le (3/2^{13/8})^d < (39/40)^d .
$$

The doubled geometric tail is less than $0.0002$. The script checks
the **combined** remainder exceeds $1/50$ using exact rational arithmetic.
These estimates upper-bound the losses for every finite cutoff, even
one below 22. Run `python3 -B synchronous/sieve.py`.

The argument excludes bounded extra times uniformly in the mass
estimate. It gives no fixed ordinary launch avoiding all extra times
by passage to a limit in the trits.
