# Separating the ternary cost from the coprime order

**Explore · PROPOSED.** This improves the clock threshold in
[ExactAdjustment](ExactAdjustment.md). A first set of letters
handles the modulus prime to six. Another twenty letters suffice
for all remaining ternary precision, by a short exponential-sum
argument. The estimates remain uniform when the two precisions
are comparable.

## 1. Statement

Use $T,Q_S,M,s,m,p,v,q,u_*$ as in
[ExactAdjustment §1](ExactAdjustment.md). There is an absolute
$C$ such that, for each $M,s$, one can fix
$J=J(M,s)\le C\log^3(2M)$ with the following property.
For every odd positive $z$ prime to three and every integer
$$
             S\ge C\big(M+q\log^3(2q)\big)
$$
there is a positive $w\equiv s\bmod M$ with
$T^S(w)=z$ and $Q_S(w)=J$. Thus in an application allowing a
small constant times $n$ shortcuts for this adjustment, moduli
up to $c n/\log^3(2n)$ are permitted.

## 2. Two levels of ternary precision

Let $d$ be the order of two modulo $q$ ($d=1$ at $q=1$), and put
$$
 L=\operatorname{lcm}(2,d),\quad t=1+v_3(d)=v_3(2^L-1),
 \quad K=20,\quad B=p+v+K,\quad R=\lceil3B/5\rceil+6 .
$$
Reserve an inverse block of $K$ letters of total
$$
 H=KL(A+3^R),\qquad A=m+12 .
$$
Its cost is $O(M)$, since $L\le2q$ and
$3^R=O(3^{3(p+v)/5})=O(2^m3^v)$ by $3^3<2^5$.

First use [ExactAdjustment (1)](ExactAdjustment.md) from $z$
with modulus $3^t q$, residue
$$
        a_*=3^K u_*+\sum_{i=1}^K3^{i-1}\pmod{3^t q}
$$
and clock $S-m-H$. On this modulus the order parameter of that
lemma is $\operatorname{lcm}(2\cdot3^t,d)=3L$. The binary prefix
there has length zero. Hence a budget $O(q\log^3(2q))$ suffices
by its precise bound with $b=12$. We obtain a positive odd unit
$a\equiv a_*\bmod3^t q$ with $T^{S-m-H}(a)=z$ and a fixed odd
count $D_0=O(\log^3(2q))$. Oddness here follows from the last
inverse letter and absence of a binary prefix.

Starting at $a$, our reserved inverse letters must produce
$u\equiv u_*\bmod 3^{p+v}q$. Write $E_0=H$, $E_K=0$, and
$E_i=Lh_i$ for $1\le i<K$. The $i$th letter is $E_{i-1}-E_i$.
Independently vary each $h_i$ in the integer interval
$$
       [(K-i)(A+3^R),\ (K-i)(A+3^R)+3^R).
$$
Every gap is at least $A$, and the action modulo $q$ is unchanged
by these choices. We need
$$
        2^H a-3^K u_*-\sum_{i=1}^K 3^{i-1}2^{E_i}
                                    \equiv0\pmod{3^B q}.         \tag{1}
$$
The left side already vanishes modulo $3^t q$. Thus if $t\ge B$
there is nothing to arrange. Otherwise put $n=B-t$,
$$
       F(h)=\frac{2^{Lh}-1}{3^t},\qquad
       c=\frac{2^H a-3^K u_*-\sum_{i=1}^K3^{i-1}}{3^t}.
$$
It remains to represent **any** $c\bmod3^n$ as
$$
                 \sum_{i=1}^{K-1}3^{i-1}F(h_i).                  \tag{2}
$$

## 3. Short sums for the ternary adjustment

Write $e(x)=\exp(2\pi i x)$. At every level $j\ge1$, $F$ induces
a permutation modulo $3^j$ since
$v_3(F(h)-F(h'))=v_3(h-h')$ for distinct nonnegative integers.
For $a'$ prime to three and any integer $b'$ we have
$$
 \left|\sum_{h\bmod 3^j}
     e\left(\frac{a'F(h)+b'h}{3^j}\right)\right|^2
                              \le 3^{j+\min(t,j)} .               \tag{3}
$$
Indeed group the squared sum by differences $l$ and use
$$
     F(h+l)-F(h)=F(l)+3^t F(l)F(h).
$$
The inner sum vanishes unless $3^j\mid3^t F(l)$ by the permutation
property. At most $3^{\min(t,j)}$ differences remain, each costing
$3^j$.

On any consecutive $3^R$ inputs the mean of
$e(a'F(h)/3^j)$ vanishes if $j\le R$. For $j>R$ its absolute
value is at most
$$
                  (3+2j)3^{(j+t)/2-R}.                         \tag{4}
$$
To see this, expand the interval indicator by Fourier inversion
modulo $P=3^j$. Its normalized Fourier coefficients have absolute
sum at most $1+\sum_{l=1}^{(P-1)/2}1/l\le3+2j$, since each
nonzero frequency of least absolute representative $l$ costs
at most $1/(2|l|)$ by geometric summation. Apply (3) to each
frequency and divide by $3^R$.

Now take each $h_i$ uniformly and independently in its indicated
range. A nontrivial character modulo $3^n$ has reduced denominator
$3^j$, $1\le j\le n$. If $j\le R$ the first factor in (2) kills
the character. This also handles all characters when $n\le R$.
Otherwise $j>R\ge18$. The nineteen factors have reduced levels
$j,j-1,\ldots,j-18$ all positive. Each level $j'$ has $j'+t\le B$,
so its mean has modulus at most $(3+2B)3^{-B/10-6}$, using
(4) or zero. The sum of absolute values of all nontrivial Fourier
coefficients of the law of (2) is therefore at most
$$
            3^B (3+2B)^{19}3^{-19B/10-114}<1 .
$$
The expression decreases for $B\ge20$ and is already below one
at $B=20$. Fourier inversion proves full support, establishing (1)
also in this case.

## 4. Ordinary realization

Divisibility in (1) implies integrality of every intermediate
inverse letter, by reducing successively modulo powers of three.
All are positive odd integers. Their final value $u$ has the
required congruence, and the gap lower bound implies
$u\ge(2^{m+12}-1)/3$. Thus
$$
                 w=s+2^m(u-u_*)/3^p
$$
is positive, integral and congruent to $s\bmod M$ by the same
prefix calculation as [ExactAdjustment §4](ExactAdjustment.md).
It reaches $u$ after $m$ shortcuts with $p$ odd departures,
then $a$ after another $H$ shortcuts with $K$ odds, then $z$
as constructed. Accordingly $J=p+K+D_0$ is independent of $z,S$.
