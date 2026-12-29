# Placing inverse launches in a prescribed octave and residue

**Explore · PROPOSED.** This elementary ingredient of
[Coefficient](Coefficient.md) uses the ordinary shortcut
$T(x)=x/2$ on even integers and $T(x)=(3x+1)/2$ on odd integers.
The modulus in the following result need not be a power of two
or three.

## 1. Placement lemma

There is an absolute constant $C$ with the following property.
Given any odd positive integer $z$ coprime to three, any modulus
$M\ge1$ and any residue $s$, for every real $D\ge C M^4$ there
is a positive integer $w\equiv s\pmod M$ whose shortcut trajectory
visits $z$ and with
$$
                         2^D z\le w<2^{D+1} z .                  \tag{1}
$$

We prove this by adding an inverse path to $z$ before prescribing
an initial parity sequence. Two facts matter. The finite affine
graph below is strongly connected even after adding a modulus
prime to six. Its cycle at $(1,1)$ lets us adjust the *real*
size along with the congruence.

## 2. Initial parity constraint

Write $M=2^m3^v q$, $\gcd(q,6)=1$, and take the representative
$0\le s<M$. Put $u_*=T^m(s)$, extending $T$ to zero, and let $p$
be the number of odd departures in these $m$ steps. Every
positive $w\equiv s\pmod{2^m}$ has these same first $m$ parities
by induction. Thus
$$
       T^m(w)=u_*+3^p(w-s)/2^m=3^p w/2^m+\Delta ,
        \qquad 0\le\Delta\le(3/2)^m .
$$
The last bound follows by bounding each added half by its
amplification under the remaining steps. It suffices to reach $z$
from an odd $u\equiv u_*\pmod{3^{p+v}q}$ so large that
$w=2^m(u-\Delta)/3^p$ is positive. Indeed then
$w=s+2^m(u-u_*)/3^p$ is integral in the required residue class.

## 3. The finite graph

Let $d$ be the order of two modulo $q$ (set $d=1$ if $q=1$),
$r=1+\max(p+v,v_3(d))$ and
$$
                  L=\operatorname{lcm}(2\cdot3^{r-1},d).
$$
The order of two modulo $3^r$ is $2\cdot3^{r-1}$ and
$v_3(2^L-1)=r$, since $v_3(4^j-1)=1+v_3(j)$ by binomial
expansion. Vertices are pairs of residues
$(x,t)\in(\mathbb Z/3^r)^\times\times\mathbb Z/q$.
An edge with label $g\bmod L$ goes to $(y,t')$ precisely when
$$
             2^g x=1+3y\bmod3^r,\qquad
             t'=A_g(t)=(2^g t-1)/3\bmod q .                    \tag{2}
$$
The second map is a permutation. For a given pair $x,y$ there
is at least one label since two generates all the units. Every
edge lifts from an actual odd positive representative $a$ of the
source. Among three consecutive lifts of its label spaced by $L$,
exactly one attains the required target modulo $3^r$ after
$I_g a=(2^g a-1)/3$. Indeed adding $L$ changes the numerator
by a multiple of $3^r$ whose quotient is nonzero and constant
modulo three. This does not change the action modulo $q$.

Here is a proof of strong connectivity. At the ternary vertex
$1$, all loops in the ternary graph act by a group of affine
permutations modulo $q$, since this is a finite monoid of
permutations. It contains $A_2$, fixing $1$ with multiplier
$4/3$. For each prime $l\mid q$ there is also a loop acting by
a map $B$ with $B(1)\ne1\bmod l$. Otherwise define $f(x)$ in
$\mathbb F_l$ by transporting $1$ from the ternary vertex $1$
to $x$ along any path. This is well defined by appending a path
back and using invertibility. It satisfies $f(1)=1$ and
$f(y)=A_g(f(x))$ on every ternary edge.

For $r>1$ this $f$ factors through reduction modulo $3^{r-1}$,
because vertices $y$ equal modulo $3^{r-1}$ share every incoming
label and source. The identity descends to **all** edges on the
smaller modulus. For a label $g$ and an edge on that modulus
lift $y$ arbitrarily, then set $x=2^{-g}(1+3y)\bmod3^r$.
Iterate to modulus three. There every terminal unit is possible
with the same incoming label and source, so $f$ is constant one.
The edge with source two and label one would require
$1=A_1(1)=1/3\bmod l$, impossible.

The commutator of $A_2$ with such a $B$ is a translation nonzero
modulo $l$. Indeed $A_2 B$ and $B A_2$ have the same multiplier
and their difference at $1$ is $(B(1)-1)/3$. Thus the subgroup
of translations contains elements jointly generating all of
$\mathbb Z/q$. This also holds trivially for $q=1$. Travel to
ternary vertex $1$, use a loop to set the second coordinate and
then travel to any desired ternary vertex. This proves strong
connectivity of the paired graph. Each pair of vertices can
therefore be joined in fewer than $3^r q$ edges.

## 4. The last edge and the real size

From $z$ take a path to $(1,1)$, then a path to the paired
residues of $(1+3u_*)/4$, interpreted by modular inversion.
A final letter $g\equiv2\bmod L$ now yields
$u\equiv u_*\bmod 3^{r-1}q$. This covers the required modulus.
Here the top trit of $u$ is free, and even a nonunit $u$ is
allowed since we take no further odd inverse step. All sufficiently
large positive lifts work for this last letter.

Write $\gamma=\log_2 3$. For $J$ total added odd inverse letters,
the leading term for $\log_2(w/z)$ is
$$
                  m-p\gamma+\sum_i g_i-J\gamma .                \tag{3}
$$
Its value modulo $L$ is fixed by the chosen route. At $(1,1)$
we can insert arbitrarily many single-edge loops of label two.
Each adds $2-\gamma\in(0,1/2)$ modulo $L$. Hence with at most
$\lceil L/(2-\gamma)\rceil$ such loops we can arrange for the
residue of (3) to have a lift in $[D+1/4,D+3/4]$. Indeed step
forward by $2-\gamma$ until passing the next lift of $D+1/4$.

Lift every letter except the last to the interval
$[m+12,m+12+3L)$, using (2) at the actual integer source.
The desired value of (3) then specifies the last letter, in its
correct label. We have
$$
           L\le3^r q,\qquad
           3^r q\le3\max(3^{m+v}q,q^2)\le 3M^2 .
$$
Thus $J=O(M^2)$ and the sum of the already lifted letters is
$O(M^4)$. Choosing the absolute $C$ large enough ensures the
final letter is also at least $m+12$.

Each actual inverse step contributes the extra factor
$1-1/(2^{g_i}a)$ at its current positive odd source $a$.
These sources more than double at every step, so the product
is at least $1-2^{-m-11}$. Also $u\ge (2^{m+12}-1)/3$ from
the last step, giving $1-\Delta/u>0.999$. Together these factors
change (3) by less than $1/4$ in absolute log base two. This
proves (1).
