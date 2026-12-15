# A partial permutation and a triangular factor

**Proposed written theorem.** Keep the coordinate at 2 in the binary system of [§2 of START](../START.md) until normalizing a solution. There is an exact compression from even numbers prime to three to
$$
       A=\{2,8,14,\ldots\},\qquad D=\{14,38,62,\ldots\}
$$
with respective steps 6 and 24. The leading map becomes a bijection $A\setminus D\to A$. Its inverse $\psi$ satisfies
$$
   2y-1=3^k b,\quad 3\nmid b,\qquad
   \psi(y)=\text{the unique member of } A\text{ in }\{2^k b,2^{k+1} b\}.       \tag{1}
$$
In these coordinates the whole equation is
$$
      h|_D=0,\qquad h_{\psi(y)}=h_y+\sum_{z\in C(y)} h_z\qquad(y\in A).       \tag{2}
$$
The sets $C(y)\subset A$ are finite, $C(2)=\varnothing$, and every entry satisfies
$$
              z-2\le \begin{cases}
                 (y-2)/2 & y\in D,\\
                 (y-2)/32 & y\notin D.
              \end{cases}                                                    \tag{3}
$$
In particular the hard step after compression is propagating across $\psi$. The rest of each row has a uniform scale separation even when $\psi(y)$ is very small relative to $y$. Neither (2) nor (3) proves that dimension is one.

## Elimination and an identity

Use [PR 238, TRANSFORM (3) and (4)](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md) over $\mathbf F_2$. Write $S_-$ for the negative-magnitude map and $P_j$ for its grade-$j$ first visits, as in START. For each $n\ge1$ let $R(n)$ be the following formal row in free symbols at the even indices prime to three.

* If $3\nmid n$, take its free symbol when n is even and zero when n is odd.
* If $3\mid n$, add $R(d)$ over $n=2^i d-m+1$, $i\ge1$, $m\in P_i$, $d\ge2$.

Here $m\le2^i<n$, $d=\lceil n/2^i\rceil<n$. For $(b,6)=1$ put
$$
          K(2^a b)=\sum_{i=1}^{a}R(2^{a-i}3^i b).
$$
An exact label corresponds bijectively to $h=Kh$ at even indices prime to three. The omitted odd indices prime to three contribute only zero identities. The coordinate $h_2$ equals the original label at 1.

First, $R(p)=0$ whenever $3\mid p$ and $p\equiv1\pmod4$. Indeed let $W_r$ be the sum of $R(d)$ over $r=2^j d-m$ for $j\ge0$, $m\in P_j$, $d\ge2$. Then $W_r=0$ for $r\equiv2\pmod3$ by elimination. Also $W_{2u}+W_u=R(2u+1)$ for every $u\ge1$ since the even m are exactly doubles of members one grade lower. Write $p=4u+1$. Then $u\equiv2\pmod3$ so $W_u=R(2u+1)=0$, whence $W_{2u}=0$ and $R(p)=W_{4u}+W_{2u}=0$.

Second, for $j\ge0$, v positive odd with $3^j v\equiv1\pmod4$,
$$
                     R(3\cdot2^j v)=R(3\cdot2^{j+1}v).                         \tag{4}
$$
A term of grade i on the left requires $i>j$, since $m=1$ is unavailable in positive grades. Thus $m=1+2^j c$ for positive odd c and $d=(3v+c)/2^{i-j}$. For $i\ge j+2$ we have $c\equiv v\pmod4$ and $3^j c\equiv1\pmod4$. Pair with $m'=1+2^{j+1}c$ in grade $i+1$ on the right, with the same d. After j and $j+1$ odd departures the negatives are at $1+3^j c$ and $1+3^{j+1} c$, respectively. The first then takes an even and an odd step and the second two even steps to $(1+3^{j+1}c)/4$. This gives membership on one side exactly when the other qualifies. If $3^j c=1$ the extra odd step after hitting 1 is a loop, so the even counts still agree with this shift. The argument reverses for every right grade at least $j+3$.

At $i=j+1$ on the left we must have $c=1$ and $1+3^j\le2^{j+1}$ after the first j odd departures, forcing $j=0,1$. The same argument at right grade $j+2$ forces $j=0$. For $j=0$ the pair is $2\in P_1$, $3\in P_2$. For $j=1$ the left child $(3v+1)/2$ is odd and prime to three, contributing zero. This proves (4).

For $a\ge1$, $p=3^a b\equiv1\pmod4$, we consequently have
$$
                         K(2^a b)=K(2^{a-1}b).                                  \tag{5}
$$
Discard $R(p)=0$ and apply (4) to the remaining terms with $j=a-i-1$ and $v=3^{i-1}b$ for $1\le i<a$, using $3^j v=3^{a-2}b\equiv p\pmod4$.

## Largest term

For even $x=2^a b$ prime to three take $k=a$ if $3^a b\equiv3\pmod4$ and $k=a-1$ otherwise. When $k=0$, equivalently $x\equiv6\pmod8$, (5) gives $K(x)=0$. Otherwise put
$$
                       y=F(x)=(3^k b+1)/2\in A.
$$
By (5) we have
$$
              K(x)=\sum_{r=0}^{k-1} R\big((2/3)^r(2y-1)\big).                  \tag{6}
$$
At $r=0$ the term $i=1,m=2$ gives the free symbol at y. At grade 2 the candidate for $r=0$ is again 2 and is unavailable. For $r\ge1$ a contributing grade must exceed r. At $r=1,i=2$ the only possibility has $m=3$ and $d=(3v+1)/2$ with $v=(2y-1)/9\equiv3\pmod4$, so $R(d)=0$. Every remaining term starts with $i\ge3$ and gives indices at most $\lceil y/4\rceil$. In particular the largest term is unique.

For given $y\in A$ the two preimages in (1) have identical K rows by (5). One is in A, the other $4\bmod 6$. These exhaust the preimages. In A the zero rows occur precisely at D. This proves the bijection.

## The compression

In the free symbols project an index $d\in A$ to itself. At $d\equiv4\pmod6$ delete it if $K(d)=0$, otherwise replace it by $\psi(F(d))$, its twin. This gives a projection J with each surviving index at most $2d$. Write $L(y)=K(\psi(y))J=\{y\}\mathbin{\triangle} C(y)$, where symmetric difference adds rows. Every solution agrees with its extension by J since the twins have identical rows. Conversely extending a solution of (2) by J solves all rows, including the discarded ones. Thus this changes no dimensions. The bound $z\le 2\lceil y/4\rceil\le y/2+1$ proves the first estimate of (3) for all y, and the row at 2 is immediate.

For the sharper bound take $y\notin D$, so $y\not\equiv6\pmod8$. At $r=0$ a candidate m in grade $i\ge3$ must be $2\bmod4$. Through grade 6 these are exactly
$$
               (i,m)=(3,6),(5,22),(6,30).
$$
The first has $d=(y+2)/4$, odd and prime to three whenever integral here. The second needs $y\equiv6\pmod{16}$. The third gives $d=(y+14)/32\equiv2\pmod3$, so no growth by projection occurs and $d-2\le(y-2)/32$.

At $r\ge1$ we require $v_2(m-1)=r$. The odd members of grades 3 through 6 are respectively
$$
                \varnothing,\quad\{11\},\quad\{15\},\quad\{29,43\}.
$$
Both small lists follow directly by reversing first visits from 1 with $u\mapsto2u$ and legal $u\mapsto(2u+1)/3$, excluding the loop. For $m=11,15,29,43$ the respective candidates d are
$$
    (y+7)/12,\quad (y+10)/24,\quad (y+31)/72,\quad (y+31)/48 .
$$
None is integral here. Grades $i\ge7$ give $z\le2\lceil(2y-1)/128\rceil\le 2+(y-2)/32$. This proves (3).

Consequently $L=I+C$ has row-finite inverse $I+C+C^2+\cdots$, with row y of $C^j$ reaching only $z-2\le2^{-j}(y-2)$. Inverting (2) gives an additional way to move from y to $\psi(y)$, with all correction terms of the form $h_{\psi(z)}$ on the smaller scales in (3). In particular when $y\notin D$ and $y>2$, every correction lies strictly below y since $\psi(z)\le4(2z-1)/3$.

## Reproduction

[leading.py](leading.py) implements the original recurrence and the compression separately. Running `python3 leading.py` through 100,000 checks 33,334 original rows and 16,667 compressed rows, of which 4,902 have a lower term. The finite test supplements the written proof. No Lean verification is claimed here.
