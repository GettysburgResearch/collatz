# Two components exhaust bounded affine relations on a rich triple orbit

**Proposed conditional theorem, elementary proof without a machine search.** Let $T(y)=(3^e y+e)/2$, $e=y\bmod2$, on positive integers. Use the input from [COMPANIONS](COMPANIONS.md). Starting at $x$, every successive group of three shortcut steps has input parities $110$ or $101$. Call these bits $\delta_i=0,1$. At boundaries write

$$
              X_i=T^{3i}x=2z_i-5,\qquad 8z_{i+1}=9z_i+\delta_i,
              \qquad z_i\equiv-\delta_i\pmod8.
$$

Assume every finite binary word occurs in the bit sequence. Here are **exactly two** components of the positive Collatz graph with the following property. A component means an equivalence class under forward orbits meeting, without a time constraint.

* For some $y$ in the component there are infinitely many pairs $(i_j,t_j)$ of input indices and output times. The $i_j$ strictly increase with bounded gaps, the $t_j$ are nondecreasing with bounded increments, and $T^{t_j}y=a_j z_{i_j}+b_j$ with the coefficients drawn from some finite list of **rational** pairs with $a_j>0$.

These components are represented by $x$ and $5z_0-5$. In particular, neither lookahead, prescribed residues at past dates, nor a varying finite choice of rational denominators gives a third component under the stated hypotheses. This strengthens the integral-label and variable-time results, and uses no finite classification from those notes. It leaves existence of any positive launch with this infinite language open.

## Passing to synchronized odd slopes

Fill gaps in input indices by holding the output time fixed. Each missing relation follows by expressing the earlier $z$ in terms of the current one and the intervening input word. Bounded gaps preserve the finite-list property. Write $t_i$ for the resulting times. They go to infinity since $z_i\to\infty$ and the slopes are bounded away from zero.

For a relation $T^{t_i}y=az_i+b$, let $n=v_2(a)$, possibly negative. Replace time $t_i$ by $s_i=t_i+n$. For $n\ge0$ compose the formula with the actual next $n$ shortcut branches. For $n<0$ invert the actual preceding $-n$ branches, discarding finitely many initial dates as needed. The result is another finite list of rational formulas. Every new slope has 2-adic valuation zero, and every intercept is 2-adically integral since both observed arguments are integers. We call such slopes odd. The increments $s_{i+1}-s_i$ are bounded in absolute value.

For consecutive observations at the adjusted times, compare slopes using the actual intervening shortcut branches, inverting when time decreases. For fixed labels, bit and intervening branches there is an affine equality in $z_i$. There are only finitely many such equalities, so eventually all observed equalities hold identically, as a false identity has at most one solution and $z_i\to\infty$. Comparison of 2-adic valuations of slopes now gives $s_{i+1}-s_i=3$.

For the rest of the proof $(a,b)$ denotes these adjusted labels. With $(a',b')$ the next label and $\delta$ the input bit, the identity is

$$
             a'=3^{q-2}a,\qquad
             8b'=3^q b+F-a'\delta .                                \tag{1}
$$

Here $q$ counts the odd departures and $F$ is the offset in the numerator of $T^3$. Their values depend only on $b-a\delta$ modulo eight, reducing rationals by inversion of the odd denominator.

| residue | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| $q$ | 0 | 2 | 1 | 2 | 1 | 1 | 2 | 3 |
| $F$ | 0 | 7 | 2 | 5 | 4 | 1 | 10 | 19 |

Keep just the labels that occur infinitely often and discard a finite initial segment. This finite directed graph is strongly connected. It includes every observed edge on the tail. By (1) a label and bit determine at most one successor. In fact every label admits both bits within the graph. Otherwise, starting with the set of all possible current labels, choose one and append a word that forces it to fail. Such a word exists from each label by strong connectivity and a missing edge. Determinism reduces the possible set by at least one. Iterating would give an absent word.

## The minimum slope decides the graph

Let $\mu$ be the minimum slope. All slopes are $\mu3^d$ with $d\ge0$ an integer. Along either constant-bit continuation the bounded quantity $r=-b/a$ satisfies

$$
             r=\sum_{j\ge0}\frac{8^j}{9^{j+1}}
                        \left(\frac{F_j}{a_{j+1}}-\delta_j\right).
$$

This follows by iterating (1). We have $F_j/a_{j+1}\le10/\mu$, since $q=3$ implies $a_{j+1}\ge3\mu$. Taking all zeroes and all ones gives $0<r\le10/\mu-1$. Equality at zero would force $q=0$ forever on the zero continuation. Thus $\mu<10$.

It is convenient to allow a change of sign. Replacing $z$ by $-1-z$ complements the input bit and replaces $(a,b)$ by $(-a,b-a)$. Formula (1) and the residue table are unchanged. Write the resulting slopes as $s3^d$ where $s=\mu$ or $-\mu$, using the same choice everywhere. For either sign the new intercept satisfies

$$
                         -10\cdot3^d\le b<0.                       \tag{2}
$$

At $d=0$ both bits must have $q\ge2$. Their residues differ by the odd number $s$ modulo eight. Hence one residue is 6 and the other is 1, 3 or 7. Choose the sign to give $s\equiv3$ or $7$ modulo eight.

### Case $s\equiv3$

The two residues in order are either $(1,6)$ or $(6,3)$. In both cases $q=2$ for both bits. Thus all successors of a minimum label are minimum labels. Strong connectivity gives $d=0$ everywhere.

Set $h=-b-7$. On the all-zero continuation $-b$ is a weighted average of 7 and 10. On the all-one continuation $-b+s$ is a weighted average of 10 and 5, by (1). Thus $0\le h\le3$ and $-2\le h+s\le3$. The two possible pairs of successors of $h$ are

$$
\begin{array}{c|cc}
   &0&1\\ \hline
 (1,6)&9h/8&(9h+s-3)/8\\
 (6,3)&(9h-3)/8&(9h+s+2)/8 .
\end{array}
$$

For $s>0$ choose the smallest $h$. The second row would decrease $h$ on zero since $h<3$. The first row decreases it on one unless $h=3-s$. This forces every $h=3-s$, and the zero successor gives $h=0$, so $s=3$. For $s<0$ choose the greatest $h$. The first row increases it on zero unless $h=0$, which would force every $h=0$ and violate the other transition. The second row increases it on one unless $h=-2-s$. Thus every $h=-2-s$, and the zero successor gives $h=3$, so $s=-5$. Undoing the sign change leaves exactly the constant formulas $(3,-7)$ and $(5,-5)$.

### Case $s\equiv7$

At a minimum label the two residues must be $(6,7)$. Zero preserves the minimum slope. Its iterates force $b=-10$, since $b\mapsto(9b+10)/8$ has no other bounded forward orbit.

From a minimum label follow a one and then zeroes. The first successor has $d=1$ and $b_1=-(251+3s)/8$. Let $u=-b/3^d\le10$. Then $u_1>221/24$. On each following zero step whose **target** exponent is at least one we have

$$
              u'=(9u-F/3^{d'})/8\ge(9u-10/3)/8 .
$$

For $q=3$ this uses $d'\ge2$, since we only consider steps before returning to the minimum. Two such zero steps already force $u>10$. Thus there must be a first return to $d=0$ after $j=2$ or $3$ bits.

At return the intercept must again equal $-10$. The triple odd counts must be $(3,1)$ or $(3,2,1)$. Write $G$ for the total offset of the $3j$ output steps. From (1),

$$
                      9^{j-1}s=G-10(9^j-8^j).
$$

For $j=3$, $G\le19\cdot27+8\cdot3\cdot10+64\cdot4=1009$, so $s<-10$. For $j=2$, $G=19\cdot3+8F$ with $F\in\{1,2,4\}$. The only possibility with $|s|<10$ is $s=-9$. But then the word $110$ from the minimum gives $(d,b)=(1,-28),(2,-82),(2,-91)$, violating (2). This eliminates the last case.

## Identifying the components

The adjusted times eventually have the form $3i+c$. The formula $3z_i-7$ equals $T(X_i)$. The formula $5z_i-5$ also follows its own shortcut trajectory, using $110$ and $011$ respectively, by direct substitution. Both launches are positive and grow without bound. Were their paths to meet, corresponding late values would differ by a fixed shift in time. The limit of their ratio or its reciprocal would belong to $\{3^q/2^j:0\le q\le j\}$ for a fixed $j$, by the finite affine formulas for those intervening steps. The actual limit $5/2$ precludes this. Thus the two trajectories are disjoint and both give the claimed property.
