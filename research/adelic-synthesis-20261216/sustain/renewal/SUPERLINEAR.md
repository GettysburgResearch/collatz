# A superlinear information obstruction over every residue ring

**PROPOSED, conditional on [Full shift](FULLSHIFT.md), [Replica law](../bridge/REPLICA_LAW.md), [Levels](../dual/LEVELS.md), [Arcsine](ARCSINE.md) and their stated inputs.** We study the same ordinary-integer tensor as [Entropy](../dual/ENTROPY.md). In contrast to its fixed-error estimate, the result here concerns errors tending to zero, at any rate. The proof uses a finite family of displacements, whose size can be an arbitrarily large fixed number before taking the height to infinity.

## 1. Statement

Let f be a Boolean label on the positive integers satisfying $f(Tx)=f(x)$, with natural mean $0<p<1$. Let X tend to infinity through integers and put $R=\log_2 X$. On the three copies of $\mathbb Z/X\mathbb Z$ form the tensor
$$
                  A(i,j,k)=f(X+[i+j+k]_X),
$$
using representatives from zero to $X-1$. A slice over $\mathbb Z/m\mathbb Z$ is a function of one index times a function of the other two, with any of the three indices isolated. Each modulus and fit may use its own error set.

For every fixed $C>0$ there is $\delta_{f,C}>0$ such that for all large X, uniformly for integers $m\ge2$, every approximation of A by r slices over $\mathbb Z/m\mathbb Z$ with $r\log_2 m\le CR$ has disagreement fraction at least $\delta_{f,C}$. Equivalently, on **every** sequence of such fits with disagreement tending to zero,
$$
                \boxed{\qquad \frac{r\log_2 m}{\log_2 X}\longrightarrow\infty .
                       \qquad}                                             \tag{1}
$$
The proof also works for f invariant above a fixed finite cutoff under the corresponding fixed-cutoff form of the stated inputs. For the indicator of reaching 1, the positive density and mean hypotheses described in [Boundary](BOUNDARY.md) and [Harmonic](../dual/HARMONIC.md) would ensure $0<p<1$ if Collatz fails. Thus even a **bounded multiple** of $\log_2 X$ in the numerator of (1), on any unbounded sequence with errors tending to zero, would suffice for a contradiction for that indicator. The proof provides no such approximation.

We use two ingredients. First, when a fixed number of binary paths have all their pairwise displacements outside a sparse exceptional set, there is positive limiting probability that **all** their final positions are distinct. The paths are allowed to spend a positive fraction of their time tied. Second, for a common ordinary lower label profile sampled independently of these positions, no nontrivial modular relation can hold almost surely. Subset sums isolate that obstruction in a slice approximation.

## 2. A sparse set and the limiting clock

Take $H=\lfloor\sqrt X\rfloor$, $J=2H$, $d=2-\log_2 3$, $\lambda=d/2$, $N=R/\lambda$, $q=\lfloor(\log_2 J)/d\rfloor$, $n=2q$. Then $n/N\to b=1/2$. All logarithmic heights here use cutoff one. Take the deterministic exceptional set $E_X\subset\{1,\ldots,J\}$ supplied by [Levels (3)](../dual/LEVELS.md) with height J and $u=1/2$. In particular
$$
                         |E_X|\le J^{1/2+o(1)} .                             \tag{2}
$$
The statement used from that covering proof is the following. For two binary Haar starts with integer displacement $D\in[1,J]\setminus E_X$, mark the steps of shared runs of length at least $\lceil n_0^{1/10}\rceil$ starting at equal counts, with $n_0=\lfloor(\log_2 J)/\lambda\rfloor$. Through date $n_0$, the probability that at least $n_0/2$ steps are marked tends uniformly to zero. We have $0\le n_0-n\le1$, so the same mark bound $n_0/2$ applies through n, keeping this threshold and clipping runs there.

Fix k and suppose that
$$
    0\le D_i\le J,\qquad
          |D_i-D_j|\notin E_X\cup\{0\}\quad(i\ne j).                       \tag{3}
$$
For the full binary-period draw from $u+D_i$ of Full shift, let $Z^{(X)}_i(t)$ be the linearly interpolated position
$$
            (2p_i(v)-v)/\sqrt N\qquad\text{at }t=v/N,\quad 0\le v\le n.
$$
Here $p_i(v)$ counts odd departures through v steps. We may rescale the observation interval linearly to $[0,b]$, changing its length by $o(1)$. Along any sequence we can pass to a subsequential joint limit $Z=(Z_1,\ldots,Z_k)$ on this interval. The coordinates are continuous martingales in the joint filtration, starting at zero, with $d\langle Z_i\rangle=dt$. For $i\ne j$ their cross brackets are nondecreasing and supported on $\{t:Z_i(t)=Z_j(t)\}$, and
$$
             \langle Z_i,Z_j\rangle_b\le b/2
                       \quad\text{almost surely}.                            \tag{4}
$$

Indeed this is the **single full-period copy** of [Replica law §3](../bridge/REPLICA_LAW.md). The marginal fair walks give tightness and bounded fourth moments. Include in the convergence their cumulative cross compensators, scaled sums of $+1/N$ on shared steps and $-1/N$ on mixed steps. The predictable sign is determined by the current prefix. By the block estimate there the difference from the scaled cumulative marked time is uniformly $o_{\Pr}(1)$, using the same threshold as Levels. Hence the limits of the compensators are nondecreasing with derivative at most one and supported at equality. The martingale identities for coordinates and their products pass by uniform integrability and identify the limiting brackets. Each pair is a translate of the experiment counted in (2) and has the stated bound on its total marked time outside a vanishing probability. This gives (4) for all pairs since k is fixed.

The occupation formula for the difference of two continuous martingales implies its bracket gives zero mass to its zero set. Its bracket is $2\,dt-2\,d\langle Z_i,Z_j\rangle$. Together with support at equality this proves
$$
       d\langle Z_i,Z_j\rangle_t=\mathbf1_{\{Z_i(t)=Z_j(t)\}}\,dt,
        \qquad
       \int_0^b\mathbf1_{\{Z_i(t)\ne Z_j(t)\}}\,dt\ge b/2
                 \quad\text{almost surely}.                                \tag{5}
$$
The lower bound in (5) holds along the whole realized path. A lower bound on its expectation would serve a different purpose.

## 3. A simultaneous separation lemma

We claim that any family of continuous martingales with the stated individual brackets and (5), starting together, satisfies
$$
                    \Pr(Z_i(b)\text{ all distinct})>0 .                     \tag{6}
$$
The proof works with any common positive lower bound on the unequal times in (5). For $k=1$ the conclusion is immediate.

First fix a deterministic date $s<b$. Group coordinates by equality at s. Conditional on the past at s, with strictly positive probability no two different groups touch each other on $[s,b]$. To prove this, put one open interval of common radius w around each distinct position there, choosing w so the intervals are disjoint. The radius can be chosen from a countable list according to the positions at s. For coordinate i with center $z_i=Z_i(s)$ take
$$
           V_i(t,x)=\exp\!\left(-\frac{\pi^2}{8w^2}(b-t)\right)
                     \cos\left(\frac{\pi(x-z_i)}{2w}\right).
$$
These functions solve the backward heat equation and are nonnegative in the respective intervals. Stop their product along Z at the first exit of any coordinate from its own interval or at b. In Itô's formula the diagonal terms cancel by the heat equation. A cross term only contributes at equal coordinates. Before exit those coordinates have identical centers, so the two spatial derivatives give a square, multiplied by nonnegative factors. Hence the stopped product is a submartingale, being bounded, or by first localizing its martingale part at each fixed radius. Its initial value is strictly positive and it is zero on exit. This proves the conditional assertion. Random centers known at s are legitimate in the formula by applying it to the increments from s.

Choose $\eta>0$ with $k\eta<b/2$. Starting at date zero with one group, maintain on an event of positive probability in the past of a deterministic date s a fixed equality partition into h groups. Require for every pair **still in one group** that its accumulated unequal time through s is at most $(h-1)\eta$. This holds initially. If $h<k$, the preceding conditional assertion gives a positive probability subevent where all different groups stay apart up to b. On that subevent, (5) forces at least one of the current groups to separate at some date strictly before b. Let $s_*$ be the infimum of dates after s with such a separation. Before $s_*$ the within-group coordinates remain equal. By continuity a rational date $s'$ with $s<s'<b$ and $s'<s_*+\eta$ can be chosen on each such path when some group is split. At $s'$ the partition strictly refines the old one and pairs still together have accumulated unequal time at most $h\eta$.

There are only countably many rational dates and finitely many partitions. Thus one deterministic $s'$ and one new partition satisfy these conditions on a set of positive probability. Retain only the conditions through $s'$ (the new partition and the required unequal-time bounds, together with the earlier event), obtaining an event in the past at $s'$. There is no conditioning on future tube survival in the next step. The number of groups has strictly increased. After at most $k-1$ repetitions all positions are distinct on a positive probability event at some deterministic date. Apply tube survival once more to conclude (6).

Moreover the terminal law restricted to all positions distinct is absolutely continuous on $\mathbb R^k$. Indeed on this event all coordinates were distinct throughout some $[b-1/j,b]$, with $1/j<b$. On each such interval follow the coordinates to first contact, then continue all increments by fresh independent Brownian motions. If already tied at the left endpoint, switch immediately. The extended vector of increments is a standard vector Brownian motion by the continuous martingale characterization, since the bracket matrix is the identity in rate up to the stop and thereafter. Its terminal vector added to the random initial vector has a density by independence of the increments from the past. On the event of separation throughout this interval it agrees with the original vector. Take the countable union. This is the separated case of [Replica law §4](../bridge/REPLICA_LAW.md).

## 4. No almost sure relation on a separated family of displacements

Call a subset $S\subset\{0,1\}^k$ admissible if it contains no two points differing in exactly one coordinate. In particular
$$
             S=\{\mathbf y:\textstyle\sum_i c_i y_i=c_0\pmod m\}
$$
is admissible for **any** $m\ge2$ when every $c_i$ is nonzero modulo m. No division by a coefficient is needed. For fixed k there is $\epsilon_{f,k}>0$ such that uniformly for displacements as in (3), every admissible S and all sufficiently large X,
$$
 \boxed{\quad
       \Pr_{X\le x<2X}\big((f(x+D_i))_{i=1}^k\notin S\big)
                              \ge\epsilon_{f,k}.
       \quad}                                                               \tag{7}
$$
Here x is uniform on the integers. Replacing $x+D_i$ by $X+[x-X+D_i]_X$ also works, decreasing the constant if necessary, because the cyclic seam costs at most $J/X=o(1)$.

Suppose the probability tends to zero on a sequence. Use $B=1$ and unit slopes in [Full shift (3), §6](FULLSHIFT.md), at width J as above. Write $r=R-dq\sim R/2$ and $b_l=2^{[l]_d}$ with reduction to $[0,d)$ as there. For real y uniform on $[2^r,2^{r+1})$ put
$$
      A_X(y,w)=f(\lfloor b_{\lfloor w\sqrt N\rfloor}y\rfloor),
       \qquad
      Q_X(\mathbf w)=
              \Pr_y\big((A_X(y,w_i))_i\notin S\big) .
$$
All the lower labels use the **same** y. Full shift replaces the probability in (7) by
$$
                    \mathbb E Q_X(\mathbf Z^{(X)}(b))+o(1),                \tag{8}
$$
where the positions are from the full-period experiment of §2 and are independent of y. Indeed their unnormalized terminal indices are integers and the omitted offsets after scaling are bounded. Formula (8) applies to the whole test S.

Under [Arcsine (1), (5)](ARCSINE.md) with the fixed-density comparison there, uniformly for w and v in compact sets,
$$
 \Pr_y(A_X(y,w)\ne A_X(y,v))
      =2p(1-p)\left(1-\operatorname{erfc}\!
                       \left(\frac{|w-v|}{2\sqrt{1-b}}\right)\right)+o(1).
                                                                          \tag{9}
$$
In fact the individual means tend uniformly to p on the indicated fixed-factor shells. The two-label formula uses $f^2=f$, and $N=2R/d$ converts the exponent of the complementary error function to that in (9). The fixed $b=1/2$ is the elapsed fraction of the full time, so $r/R\to1-b$.

The difference between $Q_X$ at any two tuples is bounded by the sum of the corresponding coordinate disagreements in (9). By taking finite nets and a subsequence there is a locally uniform limit Q, continuous and nonnegative. This compactness uses only a vanishing additive error in the modulus, even though $Q_X$ is a step function. For two tuples differing only in coordinate i, **the sum** of their two failure probabilities is at least the disagreement in that coordinate: if both tuples of Boolean values lie in S they must agree there. Thus by (9) the zero set of Q meets every line parallel to a coordinate axis in at most one point. By Fubini it has Lebesgue measure zero.

Use a further subsequence for the martingale limit in §2. Tightness, local uniform convergence and weak convergence make (8) tend to $\mathbb E Q(Z(b))$. This is strictly positive by (6) and absolute continuity on the separated event, a contradiction. This proves the uniform assertion (7). It also applies for any bounded range of k by taking the minimum of finitely many positive constants.

## 5. Two subset-sum cancellations

Suppose there are fits as in §1 with $r\log_2 m\le CR$ on a sequence and disagreement $e_X\to0$. Denote their three lists of isolated coefficients by $A_i(i), A_j(j), A_k(k)$ of lengths $r_i,r_j,r_k$, summing to r. For the rest of this section i,j,k are the tensor indices. Write the fit over the ring as
$$
       L(i,j,k)= A_i(i)\cdot B_i(j,k)
                +A_j(j)\cdot B_j(i,k)
                +A_k(k)\cdot B_k(i,j).
$$
Fix an integer $t>5C+5$. Put $\zeta_X=e_X^{1/2}+X^{-1}$. All but $o(X)$ indices k have disagreement proportion at most $\zeta_X$ in their $(i,j)$ matrices. Partition the k interval into blocks of length H, dropping the final incomplete one. Some block has at least $H/2$ of these good indices. In it choose greedily a set K of $\lfloor X^{1/5}\rfloor$ good indices, any two differing in absolute value outside $E_X$. At a choice one excludes at most $2|E_X|+1\le X^{1/4+o(1)}$ indices by (2), and the available length has order $X^{1/2}$.

There are more t-element subsets of K than possible sums of their $A_k$ lists, since
$$
         \binom{|K|}t=X^{t/5+o(1)}>X^C\ge m^{r_k}.
$$
Choose two distinct subsets with the same sum and cancel their intersection. This gives a nonempty set $K_0$ of at most $2t$ distinct indices with signs $\xi_k\in\{1,-1\}$ such that
$$
                         \sum_{k\in K_0}\xi_k A_k(k)=0 .
$$
In particular the matrix $\sum_{k\in K_0}\xi_k L(i,j,k)$ has the separated representation $V(i)\cdot W(j)$, where
$$
 \begin{split}
     V(i)&=\big(A_i(i),\ \textstyle\sum_{k\in K_0}\xi_k B_j(i,k)\big),\\
     W(j)&=\big(\textstyle\sum_{k\in K_0}\xi_k B_i(j,k),\ A_j(j)\big).
 \end{split}
$$
The lists now have length $r_i+r_j\le r$. In the true tensor for this sum the probability over $(i,j)$ that one or more entries used came from a disagreement is at most $2t\zeta_X$. Thus all but $o(X)$ of the rows i have proportion of such j at most $\sqrt{2t\zeta_X}$.

Again select an interval of length H containing at least $H/2$ good rows i. This time choose greedily a set I of $\lfloor X^{1/5}\rfloor$ good rows so that for distinct $i,i'\in I$ and **every** $k,k'\in K_0$,
$$
                  |i-i'+k-k'|\notin E_X\cup\{0\}.
$$
A chosen row forbids at most $(2t)^2(2|E_X|+1)$ other rows, so the same bound suffices. By the t-subset count for V there is a nonempty $I_0\subset I$ of size at most $2t$ and signs $\eta_i$ with $\sum_{i\in I_0}\eta_i V(i)=0$. The two cancellations imply
$$
        \sum_{i\in I_0,\ k\in K_0}\eta_i\xi_k
                 f(X+[i+j+k]_X)=0\pmod m
$$
except for a proportion at most $2t\sqrt{2t\zeta_X}=o(1)$ of j. The integer offsets $i+k$, after subtracting the smallest of them, all lie in $[0,2H]$. They are distinct and satisfy (3), including within a row by the first greedy choice. Translating uniform j by that smallest sum preserves the cyclic law. Every resulting coefficient is a nonzero residue, including when $m=2$. This violates the cyclic version of (7) for at most $4t^2$ coordinates.

This proves (1) by contradiction. In particular for any fixed C the lower error constant exists, by taking a sequence if the infimum of the errors were to tend to zero along a subsequence. The argument is qualitative. It does not give a fixed positive error threshold as $C\to\infty$, or any power saving in X for the fraction of excluded launches.
