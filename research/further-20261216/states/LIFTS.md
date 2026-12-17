# What a projective lift of Collatz would have to change

**PROPOSED, written obstruction.** Arbitrary switching among finitely many expanding projective maps, followed by a bounded-degree algebraic observation, cannot represent arbitrarily long simple Collatz paths. This remains true for odd time with unbounded individual gaps and bounded average clock. The proof below gives a recursive bound. It uses projective degrees alone and does not give a dynamical model of Collatz.

## 1. The encoding allowed here

Fix integers $n\ge1$, $d\ge2$, $m\ge1$, $e\ge0$, $h\ge1$, and a real $C\ge1$. Consider the following data over any number field, or even over any algebraically closed field of characteristic zero.

* Choose $m$ maps $f_j:\mathbb P^n\to\mathbb P^n$, each given by $n+1$ homogeneous forms of a common degree $d_j\in[2,d]$ without any common projective zero over the algebraic closure.
* Choose a nonzero bihomogeneous equation $H(z,x)=0$ of bidegree $(e,h)$ on $\mathbb P^n\times\mathbb P^1$. At each visit require $H(z_i,\cdot)$ to be a nonzero form. The value $x_i$ may be **any root** of that form. In particular one may use a rational observable $x=P(z)/Q(z)$ of degree $e$ where defined.
* Let $z_{i+1}=f_{j_i}(z_i)$, with the map choice unrestricted at every step. Require $x_0,\ldots,x_{M-1}$ to be distinct positive integers following either the shortcut rules $x\mapsto x/2,(3x+1)/2$, or the odd rules $x\mapsto(3x+1)/2^a$ with $a\ge1$. In the odd case assume $\sum_{i<M-1}a_i\le CM$.

**Conclusion.** The number of visits $M$ is bounded solely in terms of $n,d,m,e,h,C$. The coefficients, number field, initial height and all map choices may change with the path. No smallness assumption on any canonical height is needed. The same conclusion holds if one allows either shortcut rule without imposing parity, or any of the odd rules without imposing the valuation test.

For the shortcut problem the result already rules out exact encodings of the whole family of paths, since the $M$ states $2^{M-1},2^{M-2},\ldots,1$ are distinct. In odd time the launch $2^{M+1}-1$ gives $M$ distinct states $3^i2^{M+1-i}-1$ with gaps one. A fixed positive odd orbit eventually satisfies the average clock condition for its prefixes, by $2^{a_i}x_{i+1}\le4x_i$.

## 2. Relevance of the hypotheses

The [further statements](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html)
[DynamicalHeightGap](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/DynamicalHeightGap.lean),
[UniformPreperiodicPoints](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/UniformPreperiodicPoints.lean) and
[UniformSmallPoints](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/UniformSmallPoints.lean)
use precisely the indicated type of projective endomorphism, with a single map fixed during iteration. They respectively bound the positive canonical height from below for nonpreperiodic points, bound the number of preperiodic points, and bound the number of points below a specified canonical height. Switching maps is allowed in our obstruction only. The external point-count statements do not supply bounds for that switching system.

For a direct single-map encoding the tempting strategy would be to lift the slow growth of the Collatz states to subexponential growth of their logarithmic heights upstairs. Then canonical height would vanish and the gap would force preperiodicity. The obstruction here applies before one tries to compare heights. It covers auxiliary projective coordinates with arbitrarily fast growth. Multiplying the degree-one branch formulas by common factors violates the no-common-zero requirement.

## 3. A strictly increasing ratio of degrees

Work over the algebraic closure. Put $V=\mathbb P^n\times\mathbb P^1$ and use the Segre embedding. Write $A,L$ for the hyperplane classes from the first and second factors. We use the standard [numerical intersection formula for proper maps](https://stacks.math.columbia.edu/tag/0BEL), in particular Lemma 33.45.7, and projective Bézout for cutting a variety by a hypersurface. Smoothness of subvarieties is unnecessary.

Every possible step on $V$ is a product $G=(f_j,\phi)$ with $\phi$ a projective linear automorphism. It is finite. Indeed $f_j$ pulls the hyperplane bundle back to an ample bundle, hence contracts no curve, and a proper morphism with finite fibers is finite. Any nonempty composition $G$ is still of this type, with
$$
                         G^*A=qA,\qquad G^*L=L,
$$
where $q\ge2$ is the product of the input degrees.

Let $Y\subseteq\{H=0\}$ be a closed set. For an irreducible component $F$ of dimension $r\ge1$ containing an observed point, projection to $\mathbb P^n$ is generically finite onto its image. In fact on the nonempty open where $H(z,\cdot)$ is nonzero, there are at most $h$ possible second coordinates. If projection to $\mathbb P^1$ is nonconstant too, then both integers
$$
              a(F)=A^r\cdot F,\qquad b(F)=A^{r-1}L\cdot F
$$
are positive. The first counts the projection degree times the degree of its image. The second is the degree of a general fiber over $\mathbb P^1$ inside the first projective space. The Segre degree is $a(F)+r b(F)$ since $L^2=0$.

Suppose $F,F'$ have the same dimension $r$ and satisfy these conditions. If $G(F)\subseteq F'$, finiteness gives equality. Writing $t$ for the degree of this restricted finite map, the projection formula gives
$$
             t a(F')=q^r a(F),\qquad t b(F')=q^{r-1}b(F).
$$
Thus $a/b$ increases by a factor of at least two. If the sum of degrees of the irreducible components of $Y$ is at most $D$, a chain of such components has at most
$$
                       T=1+\lfloor 2\log_2 D\rfloor
$$
vertices, since $1/D\le a/b\le D$.

## 4. The cost of a transition off that chain

For two irreducible components $F,F'$ with $G(F)\not\subseteq F'$, every point in $F$ mapped into $F'$ belongs to a hypersurface section of $F$ of total degree at most
$$
                          q\,\deg F\,\deg F'.                      \tag{1}
$$
This section is proper and may be empty. To see this, choose $p\in G(F)\setminus F'$ in the Segre ambient space. There is a homogeneous form of degree at most $\deg F'$ vanishing on $F'$ but nonzero at $p$. For a hypersurface take its equation. In higher codimension, project linearly to a projective space of dimension $\dim F'+1$ so that the fiber plane through $p$ misses $F'$. Such a plane exists by the dimension count for a general plane through $p$. Take the center to be a hyperplane of that plane missing $p$. The projection is finite on $F'$ as the hyperplane bundle there is ample. The image is a hypersurface of degree at most $\deg F'$ by the projection formula, and its equation pulls back to the desired form.

A separating form of degree $u$ has bidegree $(u,u)$ on $V$. Pull it back by $G$ to bidegree $(qu,u)$. Multiply by a form in the second coordinate of degree $(q-1)u$ nonzero at a chosen preimage of $p$ on $F$. This gives a form of bidegree $(qu,qu)$, hence the restriction of a Segre ambient form of degree $qu$ by pairing the variables in every monomial. Its intersection with $F$ is proper. Bézout proves (1).

## 5. A bounded average clock is enough

Give a shortcut step cost one and an odd step cost its gap. At each cost $a\ge1$ there are at most $2m$ possible product maps. All nonempty words of total cost at most an integer $R$ give at most
$$
                       K(R)=(1+2m)^{R+1}
$$
different compositions. Indeed words of exact cost $s$ are counted above by $2m(1+2m)^{s-1}$ via compositions of $s$. The first projective degree of each such word is at most $d^R$.

We bound a more general list of $M$ observations in $Y$ with pairwise distinct second coordinates. Each transition may now be **any nonempty word** of the original steps. The total cost is at most $C M$. Suppose $\dim Y\le r$ and the sum of component degrees is at most $D\ge1$. Define
$$
 \begin{aligned}
 B(0,D,C)&=D,\\
 T&=1+\lfloor 2\log_2 D\rfloor,\qquad R=\lceil 2CT\rceil,\\
 D'&=D+K(R)d^R D^2,\qquad C'=4(T+1)C,\\
 B(r,D,C)&=4(T+1)B(r-1,D',C')\qquad (r\ge1).
 \end{aligned}
$$
Then $M\le B(r,D,C)$.

The case $r=0$ just counts points. For $r\ge1$, assign each visit to one component containing it. Select the following visits.

1. Select all those assigned to components of dimension below $r$, or to components of dimension $r$ with constant second coordinate. Each constant component contributes at most one visit by distinctness.
2. For a transition of cost at most $R$ with consecutive assigned components $F,F'$ of dimension $r$ and nonconstant second coordinate, select its source if the word $G$ satisfies $G(F)\not\subseteq F'$.

All selected visits lie on a closed subset of $Y$ of dimension at most $r-1$ and total component degree at most $D'$. For rule 1 use the lower-dimensional components and the individual points used on constant components. For rule 2 take the sections in (1), summing over all short words and component pairs.

Let $J$ be the number selected. Break the unselected visits into runs, also splitting at transitions of cost greater than $R$. There are at most $J+1+CM/R$ runs. Each run is a chain as in §3 and has at most $T$ visits. Hence
$$
               M-J\le T(J+1+CM/R),\qquad
               M\le2(T+1)J+2T.
$$
If $M<4(T+1)$ the asserted bound follows immediately. Otherwise $J\ge M/(4(T+1))$. The selected subsequence has transition words of total cost at most $CM\le C'J$ by concatenating successive intervening words. The induction hypothesis bounds $J$ by $B(r-1,D',C')$, proving the claim.

Apply the result to $Y=\{H=0\}$, of dimension $n$ and total component degree at most $ne+h$ by intersecting $eA+hL$ with $(A+L)^n$. Thus $B(n,ne+h,C)$ suffices. In particular unbounded gaps in odd time introduce no truncation assumption.

**Scope.** The proof leaves room for encodings with growing complexity, singular rational maps, nonalgebraic decoding or indirect uses of height theorems on other arithmetic data. It supplies no bound on the length of an unencoded path.
