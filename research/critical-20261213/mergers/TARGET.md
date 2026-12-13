# Growing blocks with prescribed first arrival and both clocks

**Proposed written theorem.** Use the ordinary map $C$ with
$C(x)=x/2$ on evens and $C(x)=3x+1$ on odds. A path first
arrives from above at $y$ on step $h$ if $C^h(x)=y$ and all
previous values, including the start, are strictly larger than
$y$. Use the shortcut $T$ for which each odd step includes the
mandatory halving.

There are absolute constants $c,K>0$ with the following property.
Let $y\ge1$ be any integer prime to three. Let $m$ be sufficiently
large and let $h,H$ be integers with
$$
                1\le H\le c m,\qquad |h-3m|\le c m .
$$
Prescribe any $r\le H$ low bits of $x$ and put $Z=2^{h-m}/3^m$.
For each fixed $0<\alpha<1$ there are at least
$$
   \boxed{\quad
   \gg_\alpha \frac{Z}{2^r\sqrt m}
       \exp\left[-K\frac{H^2+(h-3m)^2}{m}\right]
   \quad}                                                         \tag{1}
$$
different $x\in[(1-\alpha)y Z,y Z]$ in that class for which
**all**
$$
                   3^j x+d,\qquad 0\le j\le H,\quad |d|\le 2^H     \tag{2}
$$
first arrive from above at $y$ at ordinary time $h-j$ with
exactly $m-j$ odd departures. The threshold on m can depend on
$\alpha$, and all counts are of centers, allowing overlaps.
All arms thus agree at the same shortcut time $h-m$.
In particular every cofactor in (1) satisfies
$R(x)=R(3x)=\cdots=R(3^H x)=R(y)$ for the eventual reach-one
indicator. For $y=1$ all of them converge.
If $3\mid y$ no odd shortcut can reach $y$, so the backward
orbit consists only of its doublings.

The input for simultaneous agreement is [LINEAR](LINEAR.md).
For the subsequent route we use the count in
[Weaver–Wren 48, Lemma 7](https://rstation.ai/problems/collatz/papers/48),
as stated, including its dependence on the earlier mixing results
there. For comparison [paper 307](https://rstation.ai/problems/collatz/papers/307)
counts arrivals with a fixed initial merger and a fixed extra odd
budget. Its §6 also credits [Jivatmanx](https://github.com/Jivatmanx/open-math-agents/blob/a76eaf13a310a8f18033623894d298d770d085d6/first-hit-blocks/CollatzFirstHitBlocks.typ) and paper 48 with
width $\exp(c_0\sqrt h)$ at every sufficiently large ordinary
time and every admissible target. Here widths can be exponential
in the time, with the additional odd count and multiplicative
requirements imposed simultaneously.

## A fixed scale

For $X/y$ sufficiently large put $u=\log(X/y)$ with natural logs.
If $1\le H\le c' u$, with $c'$ sufficiently small, the number of
centers $X\le x<2X$ with the prescribed $r\le H$ low bits and
property (2) for some $h,m\asymp u$ is
$$
            \gg \frac{X}{2^r y}\exp(-K' H^2/u).                   \tag{3}
$$
The consecutive-block case at a sufficiently small constant times
the square root in the exponent already follows from
[Jivatmanx](https://github.com/Jivatmanx/open-math-agents/blob/a76eaf13a310a8f18033623894d298d770d085d6/block-fusion/CollatzBlockFusion.typ)
for fixed odd unit y, even locally in subintervals of length
$X/(\log X)^{1/10}$ for large X.
In particular a positive fraction of centers in each sufficiently
large octave, for fixed $y$ and $r=0$, have entire intervals
of radius $\lfloor\exp(\sqrt{\log(X/y)})\rfloor$ around them
first reaching the target on the same ordinary step with the
same odd count. There are even intervals of radius
$\lfloor(X/y)^\kappa\rfloor$ for some absolute $\kappa>0$.
No thresholds or numerical values for these absolute constants
are obtained.

To see (3), use all integers $m$ within $\sqrt u$ of
$u/\log(4/3)$. Take
$$
       h=m+\lceil\log_2(2X/y)+m\log_2 3\rceil-1 .
$$
This gives $y Z\in[X,2X)$ and $h-3m=O(\sqrt u)$.
For a positive fraction of these $m$ we have
$yZ\in[4X/3,2X)$ by the irrational rotation with angle $\log_2 3$,
uniformly in the initial phase. For example a fixed finite orbit
segment is dense enough that any translate meets a fixed interior
subinterval of the allowed phases. Apply (1) with $\alpha=1/4$.
There is no overcount across $m$ because the first arrival of $x$
determines its odd count.

## 1. Counting routes in a ternary class

We record a direct consequence of the **proof** of Theorem 8 of
paper 48. For sufficiently large $b$, $1\le a\le\delta_*(b-1)$,
$|S-2b|\le\sqrt b$, and any positive odd unit $w$ and unit
$v\bmod 3^a$, there are
$$
                \gg\frac{2^S}{3^{b+a}\sqrt b}                    \tag{4}
$$
distinct inverse routes from $w$ to positive odd units
$E\equiv v\pmod{3^a}$, with $b$ odd inverses
$I_e(u)=(2^e u-1)/3$, total exponent $S$, and bounded real offset
$$
        \beta_b=\sum_{i=1}^b3^{i-1}2^{-S_i}\le B,\qquad
              S_i=e_1+\cdots+e_i
$$
for an absolute $B\ge1$. Here unit means prime to three and $\delta_*$
is from (76) of paper 48.

Indeed prescribe $R=w-3^b2^{-S}v\bmod3^{b+a}$, a unit. Choose a
bounded first exponent $e_1$ with
$(2^{e_1}R-1)/3$ in the fixed unit cylinder of (76), using that
two generates the units modulo powers of three. On the remaining
$b-1$ letters use (76) at extra depth $a$, total $S-e_1$ and
offset class $(2^{e_1}R-1)/3\bmod3^{b+a-1}$. The total differs
from $2(b-1)$ by at most $2\sqrt{b-1}$ for large $b$.
The unconditional probability of this total is
$2^{-(S-e_1)}\binom{S-e_1-1}{b-2}\gg b^{-1/2}$ by Stirling.
Each word with that total has weight $2^{-(S-e_1)}$. Thus (76)
gives (4), with $\beta_b=2^{-e_1}(1+3\beta_{\rm rest})$ bounded.
The final integer is
$$
                 E=2^S3^{-b}(w-\beta_b)\equiv v\pmod{3^a}.
$$
Integrality of this composite forces integrality at each step,
by reducing the numerator modulo three and peeling one letter
at a time. All states are positive odd units since a nonterminal
multiple of three would prevent the next step. The route is
recoverable from $E$ by exact valuations, so all such $E$ differ.

An important extra fact is that if $w>B$, every state after
$i\ge1$ inverses is
$$
           2^{S_i}3^{-i}(w-\beta_i)\ge (w-B)/(3B),               \tag{5}
$$
because the last term of $\beta_i\le\beta_b$ gives
$3^i 2^{-S_i}\le3B$. This keeps the entire reverse trajectory
above a prescribed floor by a constant initial enlargement.

## 2. A binary merger with the right number of odd steps

Choose a sufficiently small absolute $\lambda>0$, put
$l=\lfloor\lambda m\rfloor$ and $n=2l$. Choose $c$ sufficiently
small relative to $\lambda$ and the constants of LINEAR.
We show that at least
$$
      \gg 2^{n-r}\exp(-K(H^2+(h-3m)^2)/m)                           \tag{6}
$$
residues $0\le u_0<2^n$ extending the prescribed bits have all
the arms in (2) agreeing after $n$ shortcuts, both in endpoint
and adjusted count $j+p_n$, with common count $a$ satisfying
$$
                  |2a-n+(h-3m)|\le 2\sqrt l.                      \tag{7}
$$

On the first $l$ bits LINEAR and [BLOCK](BLOCK.md) give successful
fraction $\gg\exp(-C H^2/l)$ for merger by $l$. Indeed for
$l$ larger than a large multiple of $H^2$ use BLOCK instead.
Conditioned on the fixed $r$ bits, the first $l$ parities of
the reference arm $x$ are prescribed for $r$ steps and fair
thereafter. By the binomial bound, outside a set of size less
than half the stated fraction its odd count $a_0$ satisfies
$|a_0-l/2|\le C_1(H+\sqrt l)$ with large enough $C_1$.
Every such successful prefix keeps agreement on all extensions.
The next $l$ reference parities range over all binary words.
To get (7) the required number of ones is within $\sqrt l$
of $(n-(h-3m))/2-a_0$. This center is within
$C_1(H+\sqrt l)+|h-3m|/2$ of $l/2$, hence in $[l/4,3l/4]$
by our choice of $c$. Stirling's lower bound on the
$\gg\sqrt l$ allowed counts gives conditional fraction
$\gg\exp[-C_2(H^2+(h-3m)^2)/l]$. This proves (6).

## 3. Joining the clocks

For each retained $u_0$ write $v=T^n(u_0)$, so on
$x=u_0+2^n z$ the common endpoint is $v+3^a z$.
Here $0<v<2\cdot3^a$ by affine expansion, and $v$ is a unit
since $a>0$ and only halvings follow the final odd step.

Choose $e$ a sufficiently large bounded integer depending on
$\alpha$ and $y\bmod9$, with $2^e y\equiv4\pmod9$.
Then $w=I_e(y)$ is a positive odd unit, and we require
$(w-B)/(3B)>y$ and
$(1+3B)/(2^e y)\le\alpha/2$.
Use (4) with
$$
              b=m-a-1,\qquad S=h-m-n-e.
$$
Indeed $a\le n$, so $b\asymp m$, $a\le\delta_*(b-1)$ for
small enough $\lambda$, and
$|S-2b|\le 2\sqrt l+|2-e|\le\sqrt b$ by (7).
Each resulting $E$ gives an integer
$$
        x=u_0+2^n(E-v)/3^a
          =yZ\left(1-\frac{1+3\beta_b}{2^e y}\right)+O(2^n).
$$
The error is negligible relative to $yZ$ since
$Z\ge (4/3)^m 2^{-cm}$ and $n\le2\lambda m$.
Thus $x\ge(1-\alpha)yZ$, and $x\le yZ$ by positivity of
the forward corrections on the reference arm.

The first $n$ shortcuts of each arm remain strictly above $y$
since $(x-2^H)2^{-n}>y$ for large $m$. By (5) the following
route back to $w$ also stays above $y$, including intermediate
halvings. The last path from $w$ to $y$ takes one odd departure
followed by $e$ halvings and first reaches $y$ at its end.
The $j$-arm has $a-j+b+1=m-j$ odd departures and takes
$n+S+e=h-m$ shortcuts. This verifies both ordinary clocks.

Different residues and different $E$ within each residue give
different centers. Multiply (6) by (4), using
$S+n=h-m-e$ and $b+a=m-1$, to obtain (1).
