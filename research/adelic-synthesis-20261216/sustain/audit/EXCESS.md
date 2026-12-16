# Uniform excess counts and the exceptional ternary points

**PROPOSED.** The pointwise limit of the rescaled geometric trit
masses is supported on a countable set of explicitly coded dyadic
rationals. We give a formula at every ternary integer. It holds for
all complex gap parameters in a disk extending past $13/20$.
Every rational point has exponential convergence with constants
allowed to depend on that point.

The integer dichotomy at the ordinary law and a dense set of
exceptional dyadics are in [rStation 354](https://rstation.ai/problems/collatz/papers/354).
[Maximum](MAXIMUM.md) compares the largest finite mass to every
other residue. Here we bound the counts at a fixed **excess**
uniformly in the trit depth. This gives a full pointwise classification
and an example of a change of maximizer when the parameter increases.

## 1. A uniform bound at each excess

Use base-two logarithms and put $L=\log_2 3$, $\kappa=L-1$,
$d=2-L$. As in [Reciprocity](../dual/RECIPROCITY.md),
$a_{q,k}(z)$ is the number of admissible inverse strings of $q$
gaps $a_i\ge1$ with $\sum_i(a_i-1)=k$, starting at $z\in\mathbb Z_3$.
The inverse step $y\mapsto(2^{a_i}y-1)/3$ must remain in
$\mathbb Z_3$. Write
$$
  A_q(z,t)=\sum_{k\ge0}a_{q,k}(z)t^k,\quad
  N_k=\sup_{q\ge1,z}a_{q,k}(z),\quad
  \gamma=\limsup_{k\to\infty}\frac{\log_2 N_k}k.
$$
Our bound, with the finite test in §2, is
$$
          \boxed{\qquad \kappa\le\gamma<31/50.\qquad}           \tag{1}
$$
For the lower bound, average $a_{q,k}$ over all $3^q$ residues.
The result is $3^{-q}\binom{q+k-1}{q-1}$ since each word fixes one
residue. Taking $q=\lfloor k/2\rfloor$ and using Stirling gives
the exponent $\kappa$.

For the upper bound take a positive odd representative of $z$
modulo $3^q$. Every counted word is realized from a positive odd
launch with this exact endpoint by the inverse formulas. The
shortcut word has $q$ ones and $k$ zeros. Use the deficit
$D_j=j-Lq_j$ of [Record](RECORD.md), with $q_j$ the one-count in
the first $j$ steps. Cut at a date where the deficit is largest.
Write $r,b$ for the numbers of ones and zeros of this prefix.
Since its deficit is nonnegative, $r\le b/\kappa$ and $b\le k$.
Thus there are $O((k+1)^2)$ possible pairs, regardless of $q$.

Every prefix deficit on the remaining suffix is nonpositive
when measured from its start. For an arbitrary shortcut segment
of length $s$ with initial integer $x$, final integer $w$, and
parities $u_j$, the shifted affine identity is
$$
       x+1=2^{D_s}(w+1)-\sum_{j<s:\ u_j=0} 2^{D_j}.
$$
Indeed an odd step multiplies the shifted state by $3/2$ and an
even step sends it to half the shifted state plus $1/2$. On our
suffix the sum costs at most $k$ even if the suffix has arbitrarily
many ones. At fixed $r,b$ this leaves at most $k+1$ possible
intermediate integers. Each determines its suffix.

The first block ends at its own largest deficit. We have therefore
proved, with $M$ the endpoint count of Record and $M(0,0)=1$,
$$
          N_k\ll(k+1)^3
             \max_{0\le b\le k,\ 0\le r\le b/\kappa} M(b+r,r).
                                                                    \tag{2}
$$
If $r>b$, Record (2) bounds the log count by
$b-\kappa r+O(\log(2+b))\le db+O(\log(2+b))$. For $0\le r\le b$
with $b>0$ put $p=r/(b+r)$. By Record (1) the log count is at most
$$
         b f(p)+o(b),\qquad
         f(p)=\frac{h(p)(1-Lp)}{1-p},                            \tag{3}
$$
where $h$ is binary entropy. Thus even without the finite test,
$\gamma\le A(\kappa)$ in the notation of
[Classes](CLASSES.md). Section 2 sharpens the low-$p$ part.

## 2. A small transfer inequality for the remaining range

Take $t_0=7/10$ and $m=3^{10}$. The integer vector $v$ from
[check_excess.py](check_excess.py) is positive on units modulo $m$
and zero on nonunits. Its checked property, at all residues
modulo $3m$, is
$$
        \sum_{a\ge1:\ 2^a z\equiv1\bmod3}
                    t_0^{a-1} v((2^a z-1)/3)
                \le \frac{1129}{1000}v(z).                      \tag{4}
$$
The code constructs a candidate by 60 rounded iterations, taking
the maximum over the three lifts at each step. The check then uses
fresh exact integer arithmetic. If $U$ is doubling on the argument
and $w(z)=\mathbf1_{2z\equiv1\bmod3}v((2z-1)/3)$, a sum of
$b'$ terms of $(1-t_0U)^{-1}w$, scaled by $10^{b'-1}$, doubles
its length by application of $10^{b'}+7^{b'}U^{b'}$ with the
resulting scale $10^{2b'-1}$. The test uses 64 terms and adds
$\|v\|_\infty t_0^{64}/(1-t_0)$ on unit rows. It checks $118098$
unit lifts, with the nonunit rows zero.

The first level $A_1(\cdot,t_0)$ is bounded by a constant times $v$,
so (4) gives
$$
                \sup_z A_r(z,t_0)\ll(1129/1000)^r.
$$
A prefix counted by $M(b+r,r)$ can have initial zeros. Strip them.
For $r\ge1$ this leaves a word starting at an odd integer, of
excess at most $b$. The remaining word determines the number of
stripped zeros. The congruence for its intercept is exactly the
one defining $a_{r,j}$ at that endpoint, even if the actual endpoint
is even. Equivalently the last formal inverse gap gives a positive
odd predecessor at either endpoint parity. Hence
$$
      M(b+r,r)\le\sup_z\sum_{j\le b}a_{r,j}(z)
                    \ll (10/7)^b(1129/1000)^r .
$$
At $p\le3/8$ we have $r\le3b/5$, giving an exponent below
$31/50$ per zero by $(10/7)^{50}(1129/1000)^{30}<2^{31}$.

For $3/8\le p\le1/2$ use (3). The function $f$ is decreasing there.
Indeed $h'(p)/h(p)$ decreases, while
$\kappa/((1-p)(1-Lp))$ increases and is already larger at $3/8$.
Now
$$
         f(3/8)=\left(3-\frac{3L+5\log_2 5}{8}\right)
                                 \frac{8-3L}5<31/50
$$
using $L>1.5849$, $\log_2 5>2.3219$. These comparisons are included
in the integer check. The upper exponents have a strict margin, so
(2) proves (1).

## 3. All ternary arguments

Set $R_*=2^{-\gamma}>2^{-31/50}>13/20$. Uniformly in the trit
depth and argument, all series $A_q$ have a common absolutely
summable majorant on each compact subdisk $|t|<R_*$. For positive
$t>R_*$ with $t<1$ the supremum of $A_q(z,t)$ over $q,z$ is
infinite by a single-coefficient lower bound.

Let $F_a(w)=(3w+1)/2^a$ and put
$$
     \mathcal D=\{F_{a_1}\cdots F_{a_j}(-1):
                         j\ge0,\ a_i\ge1\}.
$$
Function composition places $F_{a_1}$ on the outside. For $z\ne-1$
write $C_z(t)$ for the sum of $t^{\sum_i(a_i-1)}$ over all such
representations with $a_j\ge2$. These are exactly the inverse paths
from $z$ that **first** reach $-1$ on step $j$. Set $C_{-1}=1$,
and use the zero polynomial off $\mathcal D$. Then
$$
 \boxed{\qquad
   \lim_{q\to\infty} A_q(z,t)=C_z(t)M_\infty(t),\qquad
     M_\infty(t)=\lim_{q\to\infty}A_q(-1,t)
                     \quad (|t|<R_*).\qquad}                    \tag{5}
$$
For each fixed $z$ this convergence is locally uniform in $t$.
At positive $t<R_*$ precisely the countable set $\mathcal D$ gives
nonzero limits. The set is dense in the ternary units. Indeed from
any unit one can take an inverse step to a unit, and repeat to any
prescribed depth $q$. Replacing the resulting last argument by
$-1$ gives a member of $\mathcal D$ in the desired residue modulo
$3^q$ since each forward $F_a$ gains one trit of agreement.

Here are details of (5). At $-1$ the coefficients increase with
depth by prepending an inverse gap one. Each is bounded by $N_k$,
so coefficientwise monotone convergence and the common majorant
give $M_\infty$. Away from $-1$ every member of $\mathcal D$ is
a noninteger dyadic rational. Indeed at the innermost nontrivial
step the value is $-2^{1-a_j}$. Thereafter each outer step $F_a$
increases the reduced denominator exponent by exactly $a$.
Consequently for a fixed such $z$ with reduced denominator $2^B$,
every first-entrance word has $\sum_i a_i=B+1$ and $j\le B$.
Only finitely many occur.

For fixed $z\ne-1$ and fixed $k$, paths of excess at most $k$
avoiding $-1$ cannot have unbounded lengths. Otherwise finite
branching and successive subsequences give an infinite such path.
After its last excess it consists of ones. At that date the
argument must be congruent to $-1$ modulo every power of three,
contradicting avoidance. The paths through $-1$ are a finite
sum over first entrances, followed by the series at $-1$ with
the remaining depth. This proves (5).

In fact the coefficients of $C_z$ are zero or one. For each
excess $k$ the length $j=B+1-k$ is fixed, and the intercept
$$
          \sum_{i=1}^j 3^{i-1}2^{B+1-a_1-\cdots-a_i}
                       =2^{B+1}z+3^j
$$
determines the word. Read the last term first by its exact
binary order, subtract, and continue. If a word has $k=1$ then
$z+1=(3/2)^B/3$. For a word of any excess $k$ we have
$$
      z+1\le(3/2)^B\frac{2^k-1}{3^k},
$$
since the intercept is maximal when all excess is placed at the
last inverse gap. The factor is strictly smaller than $1/3$ for
$k\ge3$. Thus in the presence of $k=1$ the only possible
excesses are $1,2$. Otherwise the sum is bounded by
$t^2/(1-t)$ for $0<t<1$. In particular at $0<t\le1/2$ every
$z\ne-1$ has $C_z(t)\le t+t^2\le3/4$.

For $z=-1/4$ both words occur, since
$F_3(-1)=F_1 F_2(-1)=-1/4$. Hence
$$
       \lim_{q\to\infty}\frac{A_q(-1/4,t)}{A_q(-1,t)}=t+t^2
                            \qquad (0<t<R_*).
$$
In particular the maximizer of [Maximum](MAXIMUM.md) is no longer
a maximizer for large $q$ if $(\sqrt5-1)/2<t<R_*$. We do not
identify the first parameter where it ceases to maximize.

## 4. Exponential convergence at each rational point

First, the coefficients of $M_\infty-A_q(-1,\cdot)$ vanish at
every excess $k<dq$. Indeed
$$
  A_{q+1}(-1,t)-A_q(-1,t)=
      \sum_{a\ge3,\ a\ {\rm odd}} t^{a-1} A_q(-(2^a+1)/3,t).
$$
With $y=(2^a+1)/3$ every legal inverse path from $-y$ remains
at negative integers of absolute value at least three. Multiplying
the forward inequalities $|3w+1|\ge(8/3)|w|$ gives an excess at
least $dq-\log_2 y$ on that path. Since $y\le2^{a-1}$ the
claimed vanishing follows by summing over subsequent depths.
The coefficient of $t^k$ in $M_\infty$ counts the negative odd
integers first reaching $-1$ in odd time at excess $k$, including
$-1$ itself at zero. One simply removes the initial inverse
gap-one loops.

Next take $z\in\mathbb Q\cap\mathbb Z_3$, $z\ne-1$, of positive
reduced denominator $D$. All inverse arguments have denominators
dividing $D$ because legality cancels the factor of three.
On a path avoiding $-1$ every shifted value $w+1$ is therefore
at least $1/D$ in ordinary absolute value. In forward order an
$a=1$ step multiplies this absolute value by $3/2$. An $a\ge2$
step satisfies
$$
       |F_a(w)+1|\ge 2^{-a}D^{-1}|w+1|.
$$
For $|w+1|<2^a$ use the lower bound $1/D$ at the output. Otherwise
use $2^a(F_a(w)+1)=3(w+1)+2^a-2$. At excess $k$ there are at most
$k$ non-one gaps and their total is at most $2k$. Thus
$$
       (\kappa+2+\log_2 D)k
                         \ge \kappa q-\log_2(D|z+1|).            \tag{6}
$$
The nonentrance terms have excess at least linear in $q$ up to a
constant depending on $z$. A linear cutoff gives exponentially
small tails on each compact subdisk by the majorant of §3.
The first-entrance part has finitely many fixed shifts of the
exponentially convergent series at $-1$. This proves the stated rate.

For a **positive integer** $z$ the stronger elementary cutoff is
$k\ge\kappa q-\log_2 z$ by the positive launch formula. It allows
a moving endpoint $z=S^q y$ to carry the term from its own launch
at a moving excess. Dividing by the weight of that excess can
remove the exponential gain entirely. Pointwise classification
therefore leaves the original positive escape problem open.
