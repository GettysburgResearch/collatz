# A descent test for every moderately expanding template

**PROPOSED elementary theorem.** Let $T$ be the shortcut map,
$T(x)=x/2$ on evens and $(3x+1)/2$ on odds. A word records actual
input parities, earliest first. Let $U$ have length $h$ and $a$
ones. Suppose
$$
                 2^h<3^a<2^{h+1},\qquad 3a\le 2h.                  \tag{1}
$$
Let $P,W$ be **any** two fixed words. For all sufficiently large
$k$, if the parity stream of a positive integer $x$ starts with $P$
and continues as an arbitrary infinite concatenation of
$$
                              U,\qquad U^k W ,
$$
then $x$ is not the least counterexample. In fact exponentially many
distinct positive integers in $(x/2,x]$, including $x$, have prefix
$P$ and never reach one. If $x$ escapes, all those integers escape
on pairwise disjoint orbits. This also rules out $x$ as the least
escaping start.

This applies, for example, to **every ordering** of $a$ ones and
$h-a$ zeros with $h=\lfloor a\log_2 3\rfloor$ and $a\ge6$.
Indeed $\log_2 3>19/12$ and $3a/2$ is integral or half-integral.
It requires no fixed lower bound on the excess of $3^a/2^h$ over
one. There is no requirement that $U$ be a negative integer cycle.
The threshold is computable and grows at most linearly in the
length of $W$ and the number of ones of $P$ for each fixed $U$.
Section 2 gives a finite test.

## 1. Symmetric changes inside a periodic string

For a word $V$ let $T_V$ be the formal affine map even off its
parity class. Write $p(V)$ for the number of ones, and
$$
             T_V(z)=\frac{3^{p(V)}z+C_V}{2^{|V|}},\qquad
             C_{AB}=3^{p(B)} C_A+2^{|A|}C_B .
$$
Integrality of the endpoint from an integer input forces every
bit, by reduction modulo two followed by induction. Hence distinct
words of fixed length and weight have distinct $C$ modulo the
power of two determined by their length.

We claim that in $U^\infty$ starting at some $0\le j<h$ there is
a string $V$ of length $l$ with a finite set of integers
$\mathcal D$ containing zero such that
$$
   1<\lambda=3^{p(V)}/2^l<|\mathcal D|,\qquad
   C_V+(\mathcal D-\mathcal D)\subseteq
           \{C_F:|F|=l,\ p(F)=p(V)\}.                                \tag{2}
$$
We take $V$ to have period dividing $l$ in the surrounding
infinite periodic word. Thus the same construction is available
in each successive disjoint copy.

For the main case we use one of the following changes. In every
row $r\ge0$. The outer words have the same length and weight as
the middle word and their two numerators average to its numerator.

| First replacement | Middle | Second replacement |
|---|---|---|
| $01\,0^r100$ | $10^{r+3}1$ | $0^{r+2}101$ |
| $011\,1^r00$ | $100\,1^r01$ | $001\,1^r01$ |
| $1101\,1^r00$ | $0111\,1^r00$ | $1010\,1^r01$ |
| $111\,1^r0100$ | $011\,1^r0101$ | $100\,1^r0111$ |

It suffices to check $r=0,1$ in each row. By concatenation the
numerators are linear combinations of $1,2^r$ in the first row
and of $3^r,2^r$ in the others. Additional common context preserves
the averaging identity. If the middle word occurs in a rotation
of $U$, take that rotation as $V$ with $l=h$. Set
$\mathcal D=\{0,d\}$ for the absolute change $d>0$ of its numerator.

To see coverage, count runs **cyclically**. Write $b=h-a$.
From (1), $3b/2<a\le 2b$, using $\log_2 3<5/3$.

* Any zero run of length three or more gives row one, with room
  in $h$ since $a\ge2$.
* With both single and double zero runs, choose a double followed
  by a single, with $t$ ones between. Row two needs $t+5$ bits.
  With at least three one runs, $h\ge t+5$. Otherwise $b=3$,
  $a=6$ by (1), and only $t=5$ can fail. This is the rotation
  class of $001111101$.
* With only double zero runs some one run has length $t\ge3$,
  giving row three on $t+3$ bits. The only length issue is one
  run, so $b=2,\ a=4$, the class of $001111$.
* With only single zero runs and at least one single one run,
  some run of $t\ge2$ ones precedes a single one run.
  Row four needs $t+5$ bits. Three or more runs give this;
  two runs give $b=2,\ a=4$, the class of $010111$.
  In the remaining case all one runs have length two by $a\le2b$.
  These are repetitions of a rotation of $011$.

For repetitions of $011$ take $V=(011)^4$. For the two exceptions
of length six take $V=U_0^2$ with $U_0$ the displayed representative.
All three choices have $\lambda=(9/8)^4<2$ and a symmetric
change in [check_templates.py](check_templates.py).
For the length-nine exception use
$$
      V=(001111101)^2,\qquad
      \mathcal D=\{0,559872,693279\},\qquad
      \lambda=(9/8)^6<3 .
$$
The same script gives the six changed words. This proves (2).
Every nonzero difference in $\mathcal D-\mathcal D$ is nonzero
modulo $2^l$ by endpoint uniqueness.

## 2. Finding a single slope that works forever

Let $G=3^a-2^h$, $H=C_U$, $c=H/G$. The formal map of $U$ fixes
$-c$. Put $w=|W|,\ i=p(W),\ q=p(P)$ and
$$
                R=G C_W+H(2^w-3^i).
$$
If $R=0$, both maps fix $-c$, so an entire tail starting at $z$
forces $Gz+H$ divisible by arbitrarily high powers of two.
This is impossible for positive $z$.

Choose $j,l,\lambda,\mathcal D$ as above. Put
$$
  r=\left\lceil(q+1)/a\right\rceil,\qquad
  m=\left\lfloor\frac{h(k-r)-j}{l}\right\rfloor,\qquad
  T_0=2h+w+q+2l.
$$
Here is a sufficient test, including an explicit count $N$:
$$
 m\ge1,\qquad 2^{hk}>2H+2G(3/2)^q+10G,\qquad
             N=\frac{(|\mathcal D|/\lambda)^m}{6\cdot3^{T_0}}>1.  \tag{3}
$$
At least $N$ starts have the asserted properties. The three tests
hold for all sufficiently large $k$ by (2).

Write $U^k=L V^m J$, where $|L|=j$ and $rh\le |J|<rh+l$.
The suffix $J$ includes $r$ copies of $U$. Its slope $\sigma$
has numerator divisible by $3^{q+1}$ and
$\sigma\le3^{q+a+l}$. Form the $|\mathcal D|^m$ sums
$$
                 S=2^{-l}\sum_{\nu=0}^{m-1}d_\nu\lambda^\nu,
                         \qquad d_\nu\in\mathcal D.
$$
They are distinct by clearing denominators at the highest differing
index and reducing modulo $2^l$. All lie in $[0,3^l\lambda^m)$,
since $\max\mathcal D\le3^l$ by $0\le C_F\le 3^l$ and
$\lambda-1\ge 2^{-l}$.

Group the sums by the residue of the integer $2^{lm}S$ modulo
$|R|$ and by real intervals of width $|R|/(4G3^i\sigma)$
starting at zero. The number of groups is at most
$$
       |R|+4G3^i\sigma\,3^l\lambda^m
                 \le 6\cdot3^{T_0}\lambda^m ,
$$
using $G,H\le3^h$ and $|R|\le2\cdot3^{h+w}$. In a fullest group
subtract the same extreme element from every entry so each
difference $e$ satisfies $e/R\le0$. Then $2^{lm}e/R$ is an
integer. By (2) the changes of each digit are realized by new
words of the same length and weight. Place them highest index
first, leaving $L,J$ intact. The resulting replacement $F$ for
$U^k$ satisfies the formal identity
$$
                         T_F(z)-T_{U^k}(z)=\sigma e .
$$

## 3. Returning to positive integers

For each of these at least $N$ distinct changes put
$$
     v=3^i\sigma e/R,\qquad
     \mu=1+Gv\in[3/4,1],\qquad
     D(z)=z+v(Gz+H)=\mu(z+c)-c .
$$
The denominator of $v$ divides $2^{hk}$, and its numerator is
divisible by $3^{q+1}$. The same holds for $v=0$ by convention.
Comparison at the fixed point and of slopes gives
$$
                 T_U D=D T_U,\qquad T_{FW} D=D T_{U^k W}.
$$
In fact $T_W(-c)+c=R/(G2^w)$, so the change on the left in
the second identity is $3^i\sigma e/2^w$, exactly the required
change on the right.

At each original boundary $z$ following $P$, the next bits begin
with $U^k$. Multiplying the affine iterate around $-c$ by $G$
gives $2^{hk}\mid Gz+H$. Thus $D(z)$ is integral at every boundary
even when $c$ is not an integer. By (3), $z>c+2(3/2)^q+10$,
so $D(z)>2$. Endpoint integrality makes each partner word actual.
No orbit so obtained can reach one.

At the first boundary $z=3^q x/2^{|P|}+C$, where
$0\le C=T_P(0)\le(3/2)^q-1$. Pull back to
$$
                    y=x+(D(z)-z)2^{|P|}/3^q .
$$
The divisibility of $v$ at three makes $y$ integral and it has
prefix $P$. Also $1-y/x=(1-\mu)(z+c)/(z-C)<1/2$.
The starts are distinct and include $x$. For escape, the bounded
lengths of all blocks give escape of every companion. The ratios
on aligned boundaries tend to quotients of distinct $\mu$, all
units at three and in $(1/2,2)$. As in [GENERAL](GENERAL.md), a
meeting even at different times would make one such quotient a
product of integer powers of two and three, which is impossible.

**Limit of the test.** The proof uses one fixed inserted word and
the forced runs of a single template. Neither (1) alone nor an
average growth condition forces such an infinite decomposition.
For $U=110$ the specialized calculation in [GENERAL](GENERAL.md)
gives smaller thresholds.
