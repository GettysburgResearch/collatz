# An unconditional construction from finite deadlines

**PROPOSED.** Use the positive shortcut map $T(2x)=x$, $T(2x+1)=3x+2$.
The argument also works if the odd step is $3x+1$ with no halving.
Write $H(x,h)$ for hitting 1 by clock $h$, including clock zero, and
take $H(0,h)$ false. Use $(\mathbb N,+,H)$ with 0 included. The two
smallest constants and order have their usual additive definitions.
For bounded formulas use the standard language with $0,1,\le$ and
addition. Powers used as coefficients in formulas below are fixed numerals.

This gives a reconstruction of both deadline claims in the screenshots.
It uses the elementary part of [the packing argument](InvariantArithmetic.md).
It needs neither the affine-separation theorem nor the predecessor-density
theorem, nor an assumption that any input fails to hit 1.

## 1. A clock comparison

Let $e=0$ on the shortcut and $e=1$ on the unshortened clock. Define
$$
 P(x)\quad\Longleftrightarrow\quad
    x>0\ \wedge\ \exists h\ (H(x,h+e)\wedge\neg H(3x,h)).
$$
Writing $\tau$ for first hit time, possibly infinite, this says that
$\tau(x)<\infty$ and $\tau(3x)>\max(0,\tau(x)-e)$. Since $3x>1$,
one may drop the maximum. Hence $P(2x)=P(x)$.

The two forbidden odd classes of the dyadic marker lemma apply here.
For $x=23\pmod {32}$ and $x=33\pmod {256}$ the two arms $x,3x$
merge after 5 and 8 shortcut steps respectively, with the first
arm having one more odd step. Neither sees 1 before the merge, as
is checked at the least representative and then by affine lifting.
Thus the hit clocks differ by $e$ if finite, so $P$ fails on both classes.

For the converse, run the packing construction in
[InvariantArithmetic](InvariantArithmetic.md) up to and including its
last two binary digits. Use $K$ sufficiently large that the slopes of
the second group exceed those of the first even after those digits.
All first arms $L_{ij}$ now reach $A n+u$ at a common shortcut time
$k$, and all $3L_{ij}$ reach $B n+v$ at that time, for the same free
high quotient $n$. Here $A=3^a$, $B=3^b$, $b>a$, $0<u<A$ and
$3\nmid u$. These are statements about the fixed affine prefixes only.

Choose $n=(2^l-u)/A$ with arbitrarily large $l$. Such $l$ exist because
2 generates the units modulo $3^a$. In detail,
$v_3(4^{3^r}-1)=r+1$ by cubing and induction, so the order is
$2\cdot3^{a-1}$. The second endpoint then exceeds $2^l$ for all
sufficiently large choices. No arm hits 1 earlier in the fixed prefix
since all intermediate slopes in $n$ are positive. Now the first group
needs exactly $l$ more halvings, whereas the second group needs more
than $l$ more shortcut steps or never hits. Each shortcut step can at
most halve its input. This proves $P(L_{ij})$ simultaneously. On the
unshortened clock, the numbers of additional prefix steps are
$e(a-i)$ and $e(b-i-1)$ for the paired arms. The latter is at least
the former, so the same witnesses work.

Consequently the approximate comparison $R$ in the invariant-label note
works **with $P$ in place of $D$**. In particular there is a fixed $C$
such that, writing $\nu=v_2$ on positive inputs,
$$
 \nu(x)\le\nu(y)\implies R(x,y)\implies\nu(x)<\nu(y)+C .
$$
All occurrences of $P$ in $R$ are positive. The finite disjunction
$$
 Q(x,y)=\bigvee_{0\le j<2^C} R(2^C y,x+jy)
$$
means $\nu(x)\ge\nu(y)$. Indeed, if that inequality holds one can
make $x+jy$ divisible by $2^{\nu(y)+C}$ by solving a congruence with
odd coefficient. Otherwise every sum has valuation $\nu(x)$.
Thus $Q$ and its complement on positive inputs (the latter is
$Q(y,2x)$) each have an existential definition with quantifier-free
matrix, allowing negative $H$ literals. The constants are extremely
large. This is an expressibility argument.

## 2. Obtaining the exponent as an ordinary integer

Below, a formula of the desired type means an existential block followed
by bounded quantification. Such formulas are closed under bounded
universal as well as bounded existential quantifiers. For a finite
range of inputs needing witnesses, first existentially guess one common
bound for all the witnesses and then search up to that bound inside the
matrix. This uses finiteness of the range, with no assumption about
computing the bound. The class is closed under conjunction and disjunction.

Write $\operatorname{Pow}(p)$ for $p>0$ and
$\nu(u)<\nu(p)$ for every $0<u<p$. This recognizes powers of two.
Both signs have formulas of the desired type by §1. We have
$$
 p=2^i\quad\Longleftrightarrow\quad\operatorname{Pow}(p)
 \ \wedge\ H(p,i)\ \wedge\ \forall j<i\ \neg H(p,j).
$$
A code $z$ has bit one at such a power $p$ exactly when
$z=u+p+r$ for some $0\le u\le z$, $0\le r<p$ with $u=0$ or
$Q(u,2p)$. Both signs of this test have the desired definitions.

## 3. Arithmetic by bounded checks

For $a>0$, express $a\mid b$ by guessing $M=2^b$ and a bit mask $z<2M$.
Require the bit at 1 to be set. For each $1\le i\le b$ and the power
$p=2^i\le M$, require the bit at $p$ to be zero if $i<a$ and otherwise
to equal the bit at $2^{i-a}$. Require the final bit at $M$ to be one.
All the power addresses can be bounded by $M$, and subtraction here
means an additive equality using a bounded index. For nondivisibility
require the final bit to be zero instead. Induction on $i$ proves both
claims. Use $0\mid b$ exactly when $b=0$.

For $a>0$, $v=a^2$ iff $v+a$ is the least positive common multiple of
$a,a+1$. Check both divisibilities there and exclude each smaller
positive candidate by a failed divisibility. The complement uses a
failed test or a smaller successful candidate. Include $0^2=0$
separately. Finally $xy=z$ iff
$$
            (x+y)^2=x^2+y^2+2z .
$$
Guess the three square values and verify them. Replacing the last
equality by inequality gives the complement. All unbounded quantifiers
in either definition may therefore be placed in a single leading
existential block.

The fragment is computably enumerable by enumeration of the witnesses
and finite evaluation. It is c.e.-hard by the classical
Davis–Putnam–Robinson–Matiyasevich theorem, substituting the definitions
in existential polynomial equations over the naturals. The full theory
is mutually computably interpretable with true arithmetic on the same
domain, since finite simulation defines $H$ arithmetically. The degree
is $0^{(\omega)}$. None of this shows that evaluating a single $H$
instance is undecidable, or that its unbounded projection is complete.
