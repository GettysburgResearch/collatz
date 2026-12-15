# Nonlinear equations in a high window with arbitrary coefficients

**Proposed elementary theorem.** For the ordinary shortcut
$T(u)=(3^e u+e)/2$, $e=u\bmod2$, put $x_i=T^i x$ and $y_i=T^i y$. Count **distinct** points. Real coefficients of an equation may be chosen after seeing both paths, with no height bound.

For each $D\ge2$ there is $C_D$ such that for every $L\ge1$ and every real irreducible polynomial $F$ of degree from two to $D$,

$$
 \boxed{\quad \max(x,y)>\exp(C_D L)
 \quad\Longrightarrow\quad
    \#\{(x_i,y_i):0\le i<L,\ F(x_i,y_i)=0\}\ll_D\log^2(2+L).\quad}   \tag{1}
$$

No lower bound is imposed on the smaller launch or on the states later in the window. In particular the estimate covers an arbitrary simultaneous shift on a primitive cycle at high states, including very large spread. This strengthens the high part of [CURVES](CURVES.md). For related restrictions with small equations and in comparable size ranges see [PR 237, RETURN_HEIGHTS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/RETURN_HEIGHTS.md) and [SHORT_PERIODS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/SHORT_PERIODS.md). The method here uses a family of algebraic projections and two applications of the dyadic label of the **date**, $v_2(3^{Q_i}/2^i)=-i$. The estimate is for one curve at a time.

## 1. Consequences for whole paths

In $N$ dates, for any $H\ge1$ the number of distinct points on $F=0$ with $\log\max(x_i,y_i)\ge H$ is

$$
                     \ll_D (1+N/H)\log^2(2+H).                     \tag{2}
$$

Start a window of length $\lfloor H/(2C_D)\rfloor$ at the first such hit and then use the next uncovered hit. Bounded $H$ causes no problem. In particular heights at least $\exp(N^\alpha)$, for fixed $0<\alpha<1$, give a power saving with no further hypotheses. If either trajectory grows at least exponentially, the total over **all** heights is $O_{D,x}(\log^3(2+N))$ when the first trajectory has that growth, uniformly in the second launch. Indeed divide the times into dyadic intervals and use (2) on each with $H$ proportional to its length, after a finite initial segment.

When the points are all distinct, write $H_* = 1+\max_{i<N}\log\max(x_i,y_i)$. Summing (2) at dyadic thresholds gives

$$
       \sum_{\substack{i<N\\ F(x_i,y_i)=0}}\log\max(x_i,y_i)
         \ll_D N\log^3(2+H_*)+H_*\log^2(2+H_*).                    \tag{3}
$$

In particular (3) applies on any primitive cycle traversed once, with the second coordinate given by any fixed shift. These results do not settle existence of a large cycle or an escaping path.

## 2. The projection argument

Interchange coordinates if needed to assume $x>\exp(C_D L)$. Greedily keep points with distinct first coordinates and distinct second coordinates, losing at most a factor $2D$ because $F$ has no line factor. Work with their index set $I$.

We may assume $F$ irreducible over $\mathbb C$. Otherwise two relatively prime conjugate factors have to vanish at every real point of the curve. In detail, a non-real factor together with its conjugate gives a real factor after rescaling, so their product is the entire irreducible real polynomial. A factor proportional to its conjugate can be scaled to be real. The resultant bound in [CURVES §1](CURVES.md) gives $O_D(1)$ distinct first coordinates in the non-real case. A polynomial in one variable alone also poses no problem.

Let the prefix maps fixed by the two actual parity words be
$$
               X\longmapsto A_iX+C_i,\qquad
               Y\longmapsto B_iY+D_i.
$$
In particular $A_i=3^{Q_i(x)}/2^i$, where $Q_i(x)$ is the number of odd departures in the first $i$ steps, and likewise for $B_i$. Numerators and denominators of all four coefficients have size $\exp(O(L))$.

**Claim.** There is a nonzero polynomial $R$ of degree $O_D(1)$ with rational coefficients such that
$$
                           R(A_i,C_i)=0\qquad (i\in I).             \tag{4}
$$
No bound on the coefficients of $R$ will be needed.

### Varying the two starting coordinates

Make a matrix with rows $i\in I$ and columns the $M=\binom{D+2}{2}$ monomials of degree at most $D$ evaluated on
$$
                      (A_i X+C_i, B_iY+D_i).
$$
If $|I|<M$ we already have the theorem. All $M$-row minors vanish at $(x,y)$. Clearing denominators gives integer polynomials of degree $O_D(1)$ and coefficient size $\exp(O_D(L))$. These polynomials involve only the two prefix lists.

If some minor is nonzero as a polynomial, take a primitive irreducible rational factor $g$ of it vanishing at $(x,y)$. Its coefficients still have size $\exp(O_D(L))$. To see this, for bounded degrees substitute $X=t,Y=t^k$ with $k$ larger than the total degree, preserving individual coefficients. Use Gauss's lemma before substitution. The leading coefficient of the resulting integral factor divides the full leading coefficient, and the univariate root bound and expansion of the factor give the asserted estimate. Thus $g$ cannot depend on $X$ alone, by the same root bound and the size of $x$.

In fact $g$ divides every minor. Otherwise the resultant in $Y$ with a minor not divisible by $g$ would be a nonzero integral polynomial in $X$ of the same bounded degree and exponential size by its determinant, vanishing at $x$. Enlarge $C_D$ to exclude this. This uses only that $g$ has positive degree in $Y$ and is irreducible over $\mathbb Q$.

Consequently the projection of the data
$$
                    (A_i,C_i,B_i,D_i)\mapsto
                    (A_i X+C_i,B_iY+D_i)                           \tag{5}
$$
lies on some nonzero equation of degree at most $D$ for all complex $(X,Y)$ on $g=0$. If all minors were zero polynomials, every complex pair works instead. In the case $g\propto Y-y$ choose a second pair $(X_1,y)$ with $X_1\ne x$. In every other case choose two more pairs $(X_1,Y_1),(X_2,Y_2)$ so that $x,X_1,X_2$ are distinct and $y,Y_1,Y_2$ are distinct. This is possible since $g$ has a root in $Y$ for all but finitely many $X$, and a horizontal component would force $g$ to depend only on $Y$. Indeed its constant ordinate would be algebraic, and the minimal polynomial of that ordinate would divide all coefficients of $g$ as a polynomial in $X$. The only such irreducible through $(x,y)$ is proportional to $Y-y$.

### Three projections force an equation on the first prefix list

Use $u=A_i x+C_i$, $v=B_i y+D_i$, $s=A_i X_1+C_i$, and $t=B_iY_1+D_i$. The change from $(A_i,C_i)$ to $(u,s)$ is invertible. In the horizontal case $t=v$, and we have $F(u,v)=G(s,v)=0$ with $G$ a nonzero equation. The resultant in $v$ is a nonzero polynomial in $u,s$ since $F$ is irreducible and depends on $u$. Its degree is bounded in terms of $D$.

In the other case the three equations are
$$
     F(u,v)=0,\quad G(s,t)=0,\quad
     H(\alpha u+(1-\alpha)s,\,\beta v+(1-\beta)t)=0,               \tag{6}
$$
where $\alpha,\beta$ are different from both zero and one. Use each irreducible complex factor $G_0$ of $G$ separately. A vertical factor itself gives an equation in $s$. Otherwise take the resultant of $F$ and the third equation in $v$, then its resultant with $G_0$ in $t$. This gives a polynomial of bounded degree in $u,s$ vanishing on the projected data for that factor.

Here is a justification that the latter polynomial is nonzero. At generic complex $u,s$ both root sets $F(u,v)=0$ and $G_0(s,t)=0$ have full degree with simple roots. Locally take the roots as holomorphic functions $v=v(u)$ and $t=t(s)$. Up to nonzero leading factors, the iterated resultant is the product of the expression in $H$ over all these pairs of roots. This also covers an expression independent of one of the eliminated variables by taking the appropriate power. If the product vanished identically, a factor would vanish identically on a product of open disks. The two arguments of $H$ there have Jacobian determinant
$$
                   \alpha(1-\beta)t'(s)-(1-\alpha)\beta v'(u).
$$
This cannot vanish identically, since that would make $v'(u)$ constant and force the nonlinear irreducible $F$ to have a line factor. Thus the arguments contain an open set by local invertibility, impossible for a nonzero polynomial $H$ vanishing on their image.

Multiply the resulting nonzero equations in $u,s$ over the factors and substitute back to $A_i,C_i$. This gives (4) with complex coefficients. Rational coefficients are available by ordinary linear algebra since every input to that evaluation matrix is rational. This proves the claim.

## 3. A dyadic partition of a list of dates

The next fact uses only integer parity words and the valuation of a multiplier. Suppose $w_i=T^i w$ on a window of length $L$, with distinct $w_i$ at a subset $J$ of dates. Suppose $a_i$ are nonzero rationals with $v_2(a_i)=-i$. If a nonzero rational polynomial of bounded degree $d$ vanishes on $(a_i,w_i)$ for every $i\in J$, one can partition $J$ into $O_d(\log(2+L))$ groups with this property.

* In a nonsingleton group with initial date $i_0$, all gaps $i-i_0$ are multiples of the least period $l$ of a single periodic parity word. The segment on $w$ from $i_0$ to each $i$ is the corresponding initial part of this periodic word.

To prove it, clear denominators and write the equation as $\sum_j a_i^j q_j(w_i)=0$. For each nonzero integer polynomial $q_j$ let $b_j$ be $\min_{c\ne0}v_2(c)$ over the coefficient list, including a list of size one. If there is just one nonzero polynomial, boundedly many values of $w_i$ are possible.

Consider the distinct affine functions $b_j-ji$ of the date $i$. Place a breakpoint at each intersection of two functions and add endpoints $-1,L+1$. At distance at least $H\ge1$ from every breakpoint the minimum is unique, say at $j$, and separated by at least $H$ from the others. Thus
$$
                           2^{-b_j}q_j(w_i)\equiv0\pmod{2^H}.       \tag{7}
$$
For an integer polynomial of degree at most $d$ with an odd coefficient, roots modulo $2^H$ occupy at most $d$ residue classes modulo $2^m$ for $m=\lfloor H/d\rfloor\ge1$. Otherwise interpolate at $d+1$ roots distinct modulo $2^m$. Each denominator in Lagrange interpolation has valuation at most $d(m-1)<H$, forcing every coefficient to be even.

For clarity, subdivide the interval between consecutive breakpoints at its midpoint and according to dyadic distance $[H,2H)$ from the nearer end, $H$ a positive power of two. Ignore intersections outside the observation interval after adding the endpoints. Dates at distance below one, or with $H<2d$, give boundedly many singletons. Each further interval has length at most $H$ and can be split into $O_d(1)$ pieces of diameter at most $m/2$. The minimizing $j$ is constant on each piece. Split by the at most $d$ classes in (7). This costs $O_d(\log(2+L))$ groups in all.

Within one group the $w_i$ share the same initial $m$ parity bits, since they coincide modulo $2^m$. Each positive gap from $i_0$ has length at most $m/2$ and is a period of this common word by overlap. They all give the same infinite periodic continuation. Indeed repeat its first block of one such length $a$ indefinitely. Any other such length $b$ preserves the first $a$ digits under a shift by $b$ since $a+b\le m$. This proves the claim.

## 4. Applying the partition twice

In (4), substitute $C_i=x_i-A_i x$. This invertible linear substitution gives a nonzero equation on $(A_i,x_i)$ to which §3 applies. On any resulting nonsingleton group we have
$$
                             x_i=z+r A_i
$$
for fixed rationals $z,r$ with $r\ne0$. Indeed $z$ is the fixed point of one full period of the prescribed parity word, and $r=(x_{i_0}-z)/A_{i_0}$. A whole number of periods has multiplier $A_i/A_{i_0}$ and fixes $z$. Distinctness excludes $r=0$.

Now substitute this expression into $F(x_i,y_i)=0$. The resulting nonzero polynomial on $(A_i,y_i)$ has bounded degree and can again be replaced by a nonzero rational equation by linear algebra. Apply §3 to this second trajectory, with the **same** multipliers $A_i$ since their valuation is all that is required. This gives $O_D(\log^2(2+L))$ subgroups. Both periodic segment properties hold on each subgroup, by starting each periodic word at its first date there.

For a nonsingleton subgroup let $l$ be the least common multiple of the two word periods. With the first date as origin all the observed pairs therefore have the form
$$
                  (z_1+r_1\lambda_1^k,\ z_2+r_2\lambda_2^k),
                  \qquad k\ge0\text{ integral},
$$
with $r_1r_2\ne0$, and $\lambda_j=3^{q_j}/2^l$ the multipliers over $l$ common dates. If $\lambda_1=\lambda_2$ these points lie on a line, giving at most $D$ hits. Otherwise the positive numbers $\lambda_1^a\lambda_2^b$ for $a+b\le D$ are all distinct. Equality would first give equal $a+b$ by taking $v_2$, and then equal exponents since the multipliers differ. Substituting into $F$ gives a nontrivial real linear combination of at most $\binom{D+2}{2}$ distinct positive bases raised to $k$. Such a combination has fewer real zeros than its number of nonzero terms. Divide by the first exponential and apply Rolle's theorem and induction to the derivative. This leaves $O_D(1)$ hits per subgroup, proving (1).

The argument gives no analogous exclusion for a moving choice of a separate curve at each point. The low-height part of a long trajectory still needs other tools.
