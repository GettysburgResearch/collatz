# Exact persistence exponents above a power of the launch scale

**Explore · PROPOSED.** This removes the cubic error from
[Moderate][mod] (8). No assumption on the eventual behavior of
ordinary trajectories is used. The upper bound uses
[AboveFair][af] (2), including its dependencies. The matching
lower bound is the construction in [Moderate][mod] §6 using
[OptimalSupply][sup] and [Residues][res].

## 1. Statement

Write $T(2x)=x,\ T(2x+1)=3x+2$. Fix $0<\alpha<1$.
Let $N(\alpha,c;X)$ count all integers $x\in[X,2X)$ with
$$
    T^i x>X^\alpha\qquad(0\le i\le (1-\alpha)c\log X).
$$
This includes any never-crossing trajectories. Write
$$
\begin{aligned}
   L&=\log2,\quad D=\log3,\quad\gamma=D/L,\quad
   c_0=2/(2L-D),\\
   a&=cD/(cL-1),\quad s=\log_2(a/(a-1)),\\
   \psi&=\log(2^s-1)-(s-1)D,\quad H(v)=v\log v-(v-1)\log(v-1),\\
   E(c)&=(H(a)-D)/(aL-D)=s-\psi(cL-1)/D .
\end{aligned}
$$
Let $h_2$ denote binary entropy in bits. Take $c>c_0$ with
$H(a)>D$. Suppose some $\gamma<\beta<2$ satisfies
$$
 \begin{aligned}
 h&=h_2(1/\beta),\\
 \psi&\le\min\{(s-h)(\beta L-D),(1-h)D\}.
 \end{aligned}                                                     \tag{1}
$$
Then
$$
 \boxed{\alpha+(1-\alpha)E(c)\ \le\
  \liminf_{X\to\infty}\frac{\log N}{\log X}\ \le\
  \limsup_{X\to\infty}\frac{\log N}{\log X}\ \le\
       \max\{\alpha+(1-\alpha)E(c),1-\alpha(1-h)\}.}              \tag{2}
$$
In particular if
$$
                 (1-\alpha)(1-E(c))\le\alpha(1-h),              \tag{3}
$$
the exponent exists and equals $\alpha+(1-\alpha)E(c)$.
All assertions hold in every fixed residue class, also when
retaining only launches that eventually cross.

For any fixed $\beta$ in that interval, (1) holds close enough
to $c_0$ on the right by continuity, while
$1-E(c_0+t)=(2L-D)^3 t^2/(4D^2)+O(t^3)$ by [Moderate][mod] §2.
Thus the exact result holds for every $\alpha$ as above and
sufficiently small $t>0$, even for $M t^2\le\alpha<1$ at once
if $M>(2L-D)^3/(4D^2(1-h))$. The limit in $X$ is taken at fixed
parameters. The estimate has no useful strict saving as
$\alpha\downarrow0$ at fixed $t$.

## 2. One cut

Put $B=\log X$, $m=\lfloor(1-\alpha)c B\rfloor$, $x_i=T^i x$,
and let $Q_i$ count the odd departures in the first $i$ steps.
Choose any $k$ maximizing
$$
                  i-\beta Q_i\qquad(0\le i\le m).
$$
Let $j=m-k$, $z=x_k$, $q=Q_k$, $A=kL-qD$. Along a counted
trajectory
$$
           \log z=\log x-A+O(m X^{-\alpha}),
 \qquad    0\le A\le (1-\alpha)B+O(1).                          \tag{4}
$$
Indeed the accumulated logarithmic correction adds at most
$1/(3X^\alpha)$ per odd departure, $z>X^\alpha$, and $k\ge\beta q$.

Fix $k,q,z$. Invert the first $k$ steps, grouping the inverse
shortcut steps up through each reverse odd step as one letter.
These have the form $v\mapsto(2^g v-1)/3$ with $g\ge1$.
There are $q$ letters, possibly followed by a string of
doublings of length $k-S_q$, where $S_i$ are the letter partial
sums. The maximum property gives $S_i\ge\beta i$ at every inverse
prefix. Every such word has code $Z_q\equiv z\bmod3^q$, including
when $z$ is even. The letters and $k$ recover the launch.
At fixed $S_q$ the normalized weight of each word in
[AboveFair][af] (2) is $e^{q\psi-s(LS_q-qD)}$. Thus the number
of launches at these $k,q,z$ is at most
$$
                     e^{sA-q\psi+o(B)}.                        \tag{5}
$$
Here $S_q\le k$, there are only $O(B)$ possible totals, and
$q=0$ has just the doubling option. The same argument at $s=1$
gives $e^{A+o(B)}$. Errors are uniform over the chosen endpoints
and dates since $q=O(B)$.

Now every prefix of the final $j$ steps from $z$ has at least
$1/\beta$ proportion odd departures, if nonempty, again by maximality
at $k$. Put
$$
             r=\min\{j,\lfloor\alpha B/L\rfloor\}.
$$
By (4) we have $2^r\ll e^{B-A}$ and $z\ll e^{B-A}$. In each
full or partial interval of $2^r$ possible starts $z$, the length
$r$ parity words are distinct. The binomial bound at proportion
$1/\beta>1/2$ therefore gives at most
$$
                       e^{B-A-(1-h)Lr+o(B)}                    \tag{6}
$$
choices of $z$ overall.

When $r=j$, multiply (5) and (6). Substituting $q=(kL-A)/D$,
the logarithm of the count at $k,q$ is at most
$$
  B+(s-1+\psi/D)A-m L\psi/D
       +j L(\psi/D-(1-h))+o(B).
$$
The last coefficient is nonpositive by (1), while the coefficient
of $A$ is positive. Substituting (4) yields
$[\alpha+(1-\alpha)E(c)]B+o(B)$. When $r<j$, use the $s=1$
version of (5) with (6) to get $[1-\alpha(1-h)]B+o(B)$.
Summing over polynomially many choices of $k,q$ proves the upper
bound.

## 3. Matching counts and scope

For the lower bound use [Moderate][mod] §6 at any
$a'\in(a_*,a)$ where $H(a_*)=D$. We recall why that construction
works here for every fixed $\alpha\in(0,1)$. Start at odd units in
$(X^\alpha/2,X^\alpha]$ and invert a bounded gap to clear
$2\cdot3^n X^\alpha$, where $n$ is a sufficiently large fixed word
length in [OptimalSupply][sup] (1). Consecutive supplied $n$-letter
words with mean cost within $\epsilon$ of $a'$ expand at block
ends for large $X$. Even the intermediate states remain above the
floor since inverse letters shrink by at most a factor three. The
number of blocks is
$$
 \left\lfloor \frac{(1-\alpha)B}{n(a'L-D+2\epsilon L)}\right\rfloor .
$$
This leaves room for octave and residue placement by [Residues][res]
as in [Moderate][mod] §6. The block time alone exceeds the deadline
for small $\epsilon$ since $a'/(a'L-D)>c$. This gives exponent at least
$\alpha+(1-\alpha)(H(a')-D-\epsilon)/(a'L-D+2\epsilon L)$.
Let $\epsilon\downarrow0$ and $a'\uparrow a$.

This argument detects the loss from a long terminal interval of high
odd density by testing the first $\lfloor\alpha B/L\rfloor$ steps
of that interval. At a fixed floor its test length can be zero.
In particular (2) does not exclude any individual never-crossing
start.

## 4. Bounded checks

Run [check_moving_floor.py](check_moving_floor.py) with Python 3.
On three finite octaves it verifies both segment conditions, the
endpoint relation and the reverse letters for every surviving
launch. Both branches in §2 occur. This checks the cut and leaves
the asymptotic estimates to the argument above.

[af]: AboveFair.md
[mod]: ../../exceptions/Moderate.md
[sup]: ../../exceptions/OptimalSupply.md
[res]: ../../exceptions/Residues.md
