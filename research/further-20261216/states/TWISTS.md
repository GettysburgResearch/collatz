# A local product with bounded square-class multiplicity

**PROPOSED, source-qualified written theorem.** Unlike the typical-state estimates in [PC1](INCIDENCES.md), the adjacent-triple estimate below has no lower height threshold. It uses an elliptic-curve result in [Sutherland's list of further theorems](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html), with its hypotheses checked explicitly here. We use the readable edition at commit 91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14. We did not independently rebuild the external Lean projects.

Use positive odd states $2^{a_j}x_{j+1}=3x_j+1$, $a_j\ge1$. All multiplicities count **distinct starts**, so one physical date on a cycle cannot be reused on each lap. Write $[n]_2$ for the squarefree representative of the positive integer $n$ modulo rational squares.

## PC4. Three consecutive odd states

Write $x,y,z$ for three consecutive states and $a,b$ for the two gaps. For **each** fixed $a$ and square class $D$, at most $2\operatorname{ack}(7,6)$ distinct $x$ have $[xyz]_2=D$. This bound is uniform in $a$ and imposes no constraint on $b$. There is also a separate argument using $\operatorname{ack}(14,5)$ in place of $\operatorname{ack}(7,6)$.

Indeed
$$
             2^{2a+b}xyz=x(3x+1)(9x+3+2^a)=F(x).
$$
When the parity of $b$ is fixed, $E=[F(x)]_2$ is fixed too. Write $F(x)=Ew^2$. Put $t=27Ex$, $Y=27E^2 w$. Then
$$
                  Y^2=t(t+9E)(t+3(3+2^a)E).
$$
The roots are distinct and their mean $m=-(6+2^a)E$ is integral. The coordinate $X=t-m$ gives a short equation $Y^2=X^3+AX+B$ over the integers with $4A^3+27B^2\ne0$.

At each prime $p\ge5$ we cannot have both $p^4\mid A$ and $p^6\mid B$. Otherwise every integral root $r$ would satisfy $p^2\mid r$, since $v_p(r)<2$ gives $r^3$ uniquely smallest valuation in the equation. Two of our roots differ by $9E$, with valuation at most one.

* [SIntegralPointsCount](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/SIntegralPointsCount.lean) requires precisely this scaling condition at $p\ge5$, and permits denominators of $X$ supported on $6(4A^3+27B^2)$. Our coordinate $X$ is integral. Thus the number of these affine points is at most $\operatorname{ack}(14,5)$.
* [IntegralPointsNumberFields](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/IntegralPointsNumberFields.lean) with field $\mathbb Q$, $c=1$ and height bound $H=0$ gives at most $\operatorname{ack}(7,6)$. Its good-place test considers every rescaling $u$ with $u^4A,u^6B$ integral at the place and the rescaled discriminant a unit. At $p\ge5$ our scaling condition forces $v_p(u)\ge0$ whenever those two coefficients are integral. Hence $u^2 X$ is integral as required. The places over 2 and 3 are exempt.

The map $x\mapsto X$ is injective in each of the two parity cases. The hypothesis of [IntegralPointsCount](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/IntegralPointsCount.lean) about $\gcd(A,B)$ would be stronger and need not hold on a twist.

## PC5. Arbitrarily spaced dates

Take $0<r<s$, and write
$$
   2^{A_i}x_i=3^ix+B_i,\quad
   A_i=\sum_{j<i} a_j,\quad
   B_i=\sum_{j<i}3^{i-1-j}2^{A_j},\qquad x=x_0.
$$
Fix $r,s$ and the two carries $B_r,B_s$. For a fixed square class of $x x_r x_s$ the number of distinct $x$ is at most
$$
      2\operatorname{ack}(7,H+6),\qquad
      H=\left\lceil\log\gcd(B_r,B_s)\right\rceil,                \tag{1}
$$
where the log is natural. If **either pair is adjacent**, the gcd is one. Indeed $B_1=1$ and $B_{r+1}-3B_r=2^{A_r}$ while all $B_i$ for $i\ge1$ are odd. Thus the absolute bound in PC4 holds in this larger setting as well.

To prove (1) fix the parity of $A_r+A_s$ and put $E=[x(3^r x+B_r)(3^s x+B_s)]_2$. It is constant under these restrictions. Put $q=3^{r+s}$. As before $t=qEx$ gives a monic cubic with roots
$$
                   0,\quad -3^sB_r E,\quad -3^rB_s E.
$$
Indeed its value at $t$ is $q^2 E^3 x(3^r x+B_r)(3^s x+B_s)$, a square. Its roots are distinct since $B_i/3^i$ increases strictly, and their mean is integral. Away from $6\gcd(B_r,B_s)$ one of the differences from zero has valuation at most one. The second argument for PC4 now applies with $c=\gcd(B_r,B_s)$, whose absolute log height is at most $H$.

**A limit of the scaling argument.** With no adjacency, rescaling to a minimal short model can create a denominator at a prime of good reduction. The positive path
$$
       166708335957\ \longrightarrow\ 3815651\ \longrightarrow\
       5723477\ \longrightarrow\ 131\ \longrightarrow\ 197
$$
has gaps $17,1,17,1$. Take $r=2,s=4$. Here $B_r=131075$, $B_s=34361704475$ and $5\nmid E x$. The roots above are divisible by $25$ and after division by $25$ reduce modulo 5 to $0,2E,4E$. They are distinct there. Thus scaling the translated coordinate by $1/25$ gives good reduction at 5, but $X/25$ has a denominator divisible by 5. Simply taking $c=1$ in this proof for all triples would fail the stated good-place test.

## Consequence on a simple path

For every simple path of $N$ states with total clock at most $CN$ and every marking of at least $\delta N$ dates, there are $\gg_{C,\delta}N$ distinct square classes of products of **three nearby marked states**, all using the same two relative positions and same intervening gap word of bounded total clock. Indeed group successive marked dates into disjoint triples. All but a fixed small fraction have intervening clock bounded in terms of $C,\delta$, since these spans are disjoint. Choose the most common bounded pattern and apply PC5. One can choose disjoint triples with pairwise distinct product classes by retaining one per class.

This yields a quantitative local obstruction. No argument here bounds the total number of product classes from above on a positive exceptional orbit.
