# Conditional entropy and recovery after erasing blocks

**Explore · PROPOSED, written proof.** We work on ordinary
positive integers with the shortcut $T(2x)=x,\ T(2x+1)=3x+2$.
Logs are binary. The odd clock takes one departure for
$2^{g_i}x_{i+1}=3x_i+1$. We first prove an elementary hereditary
pair-energy estimate, with a constant depending on a **fixed**
height ratio. This allows [Curvature](Curvature.md) to be used
again after conditioning on arbitrary common readings, even
when the individual fibres are sparse. Sections 3 and 4 use the
finite-place Subspace Theorem via [Windows](Windows.md).

## 1. Entropy growth on a binary tree with missing nodes

Let $\mathcal A$ be a finite set of integers. Suppose for a
fixed $b\ge1$ that for every $j\ge0$ and every $u\bmod 2^j$,
the elements of $\mathcal A$ congruent to $u$ occupy
**strictly fewer than** $2^b$ residue classes modulo
$2^{j+b}$. We say only that there is a missing choice within
each such block. Every subset satisfies the same hypothesis.

If $X,Y$ are independent with any common law on $\mathcal A$,
there is $c_b>0$ independent of $\mathcal A$ and the law such
that
$$
                  H(X-Y)\ \ge\ (1+c_b)H(X)-O_b(1).              \tag{1}
$$

First, take independent $U,V$ in $\mathbb Z/2^b$ with each
law missing at least one value. Put $U_0,V_0$ for their
parities. For some $a_b>0$,
$$
 H(U-V)-\tfrac12(H(U)+H(V))
                \ \ge\ a_b(H(U_0)+H(V_0)).                      \tag{2}
$$
In fact the left side is half the sum of the two mutual
informations of $U-V$ with the inputs. By projecting to
parity it is at least
$H(U_0-V_0)-\tfrac12(H(U_0)+H(V_0))$, using subtraction
modulo two. Let $p,q$ be the smaller probabilities of the
two parity laws. For $s=p+q\to0$ the projected bound is
$(1/2+o(1))(H(U_0)+H(V_0))$ uniformly. Indeed the first
entropy is $H_2(s-2pq)=s\log(1/s)+O(s)$ and the other two
sum to $s\log(1/s)+O(s)$ by the binary entropy formula.
If $s=0$ there is nothing to prove.

Away from $s=0$ use compactness of the finite probability
simplices restricted to laws with a missing value. Equality
to zero on the left of (2) requires the difference to be
independent of both inputs. If, say, $U$ has two possible
values of opposite parity, the conditional law of $U-V$
given each of them being the same would force the law of
$V$ invariant under an odd shift. This means uniform on
the entire group, a contradiction. Thus the ratio has a
strictly positive lower bound.

For integers use low-to-high blocks in the binary expansion
modulo $2^L$, taking $L$ large enough that $X,Y,X-Y$ are
each determined by their own residue. For each alignment
modulo $b$ take the partition into full blocks of $b$ bits
and at most two partial end blocks. In the chain rule
for $X-Y$ condition each block additionally on all lower
bits of **both** inputs. These determine the lower bits
of the output and the borrow into the current block.
The two input blocks are conditionally independent, and
the output is their difference modulo the block size,
up to that fixed borrow. For each full block starting at
$j$, apply (2) under this conditioning. The partial blocks
always give at least the average of the two input entropies.
By the chain rule the sum of baseline terms is $H(X)$.
The full block at $j$ gives the additional term
$$
         2a_b H(\lfloor X/2^j\rfloor\bmod2\mid X\bmod2^j).
$$
Averaging the $b$ alignments counts every starting position
through $L-b$ once in the sum before division by $b$.
The last $b-1$ positions contribute at most $b-1$ bits.
This proves (1), also for integers of either sign.

## 2. Pair energy on every subset

Under the same missing-choice condition there is $\tau_b>0$
such that for every nonempty $\mathcal B\subseteq\mathcal A$
$$
                  E(\mathcal B)\ll_b|\mathcal B|^{3-\tau_b}.     \tag{3}
$$
Here $E$ counts ordered pairs with the same difference as
in Curvature. We include the short additive-combinatorics
argument so no quantitative form of Balog–Szemerédi–Gowers
is required.

Failure for this $b$ gives examples with $K=|\mathcal B|$
tending to infinity and $E(\mathcal B)\ge K^{3-o(1)}$.
Call a difference popular if its multiplicity in
$\mathcal B-\mathcal B$ is at least $E(\mathcal B)/(2K^2)$.
The set $S$ of such differences has size at most $K^{1+o(1)}$.
At most half the energy comes from the other differences.
As each multiplicity is at most $K$, the bipartite graph
on two copies of $\mathcal B$ joining $x,y$ when $x-y\in S$
has at least $K^{2-o(1)}$ edges.

Choose a positive integer $r$ tending to infinity so slowly
that the $r$th power of the edge density is $K^{-o(1)}$.
The expected common neighborhood on the left of $r$
independent uniform right vertices has size at least
$K^{1-o(1)}$ by convexity. The expected number there of
ordered pairs of vertices with fewer than $K^{1-3/r}$
common neighbors on the right is at most $K^2 K^{-3}$.
Deleting at most one vertex per such bad pair gives a
set $\mathcal D$ on the left of size $K^{1-o(1)}$.
Each difference in $\mathcal D-\mathcal D$ has at least
$K^{1-3/r}$ representations in $S-S$ by subtracting
the same common neighbor from both vertices. Hence
$|\mathcal D-\mathcal D|\le K^{1+o(1)}$. For independent
uniform $X,Y$ on $\mathcal D$ this contradicts (1).
This proves (3).

### Ordinary realization

Fix $F>1$ and assume that for all $x$ in the set of initial
states, the shortcut iterates for the needed dates stay
in $[M,FM]$. Take $b$ large enough that $2^b>F$.
A block of $b$ consecutive even departures would shrink
by a factor $2^{-b}<1/F$, which is impossible.
By the bijection
of parity words with binary residues, once $x\bmod2^j$
is specified, a full set of continuations modulo $2^{j+b}$
would realize every next word of length $b$. Thus the
missing-choice condition holds. For finite segments one
only needs this through $j+b\le L$, where $2^L$ exceeds
the diameter of the set of initial states. For larger
$j$, an interval of that diameter has fewer than $2^b$
representatives of a fixed class modulo $2^j$ when
$2^{j+b-1}$ exceeds the diameter. In particular it is
enough to take $L=\lceil\log(FM+1)\rceil$ for the
stated strip.

Alternatively, if only odd states are assumed in $[M,FM]$,
all intervening shortcut states are in $[M,2FM]$ for $M$
large. Use this enlarged constant in the argument.

## 3. Three further readings after an arbitrary common part

Apply the preceding observation to sets $\mathcal X$ of
initial states in $[M,FM]$ with their needed forward
shortcut trajectories as above. Put $N=\log M$. Multiplying
all the initial states by a common power $2^{o(N)}$ is
also allowed, since it preserves their energy on every
subset. Let $X$ be uniform on the initial states with this
possible common scaling. Take any fixed list of readings
in [Windows (1)](Windows.md), deterministic on $X$,
partitioned into four labels $W,A,B,C$. Assume the real
intervals of $W$ together with **any two** of $A,B,C$
have union of length at least $N-o(N)$, counting only
nonzero forms. Then with $\tau>0$ depending only on $F$,
$$
 \boxed{\displaystyle
       \frac{H(X\mid W,A)+H(X\mid W,B)+H(X\mid W,C)}3
             \le(1/2-\tau/18)H(X\mid W)+o(N).}                  \tag{4}
$$

Indeed in each fibre of the common part $W$, of size $K$,
the pair-difference hypotheses of [Curvature §1](Curvature.md)
hold by including its zero differences. The conditional law
is uniform. By (3) the fibre has energy $O_F(K^{3-\tau})$.
Thus the three additional entropy contributions sum to at
least $(3/2+\tau/6)\log K-o(N)$ by Curvature (3), uniformly
even for small fibres. Since all labels are deterministic,
subtract from $3\log K$ and average over $W$.

## 4. Randomly retaining whole blocks

Choose a fixed $n=2^h$ with $h\ge1$ and $2n$ disjoint
reading intervals each of length at least $N/n-o(N)$,
in the same situation as §3. Write $G_j$ for the average
over uniform $j$-element subsets of the entropy of $X$
conditional on the labels of those $j$ intervals. The
entropy is computed with the subset specified. For
$0\le l\le h$,
$$
 \boxed{\displaystyle
       G_{n-n/2^l}
          \le 2^{-(1+\rho)l}H(X)+o(N),
              \qquad \rho=-\log(1-\tau/9)>0 .}                 \tag{5}
$$
We can always decrease $\tau$ to lie in $(0,1)$.
Indeed permute the $2n$ intervals uniformly and take the
first $n-2m$ for $W$, then the next three groups of $m$
as $A,B,C$, with $1\le m\le n/2$. Every union in §3
contains $n$ intervals. Each enlarged common set is a
uniform $(n-m)$-element subset, so
$G_{n-m}\le(1/2-\tau/18)G_{n-2m}+o(N)$. Iterate from
$m=n/2$ down through powers of two.

For example on a primitive cycle with all odd states
in $[M,FM]$, sample the start uniformly on the odd clock.
Take the $2n$ readings of $Y_{i,t}\bmod2^l$ of
[Application §1](Application.md) with bit length here
$l=\lceil N/n\rceil$, at dates
$t=0,q,\ldots,(2n-1)q$ where $q=\lceil l/\gamma\rceil$,
$\gamma=\log3$. These disjoint intervals meet (5).
The result is the same up to $o(N)$ for readings of
$x_{i+t}\bmod2^l$ since the alignment exponents are bounded
in terms of $F$ and the number of readings is fixed.
The inequality also holds in this example for any subset
of odd starting states, with its uniform law.

The exponent in (5) means that when a fraction $v=2^{-l}$
of the $n$ blocks is missing in this experiment, the
remaining entropy costs at most $v^{1+\rho}H(X)+o(N)$
on average. Here $v$ is fixed before taking $N$ large.
The experiment chooses from a pool of $2n$ blocks and
makes no claim for a particular selection. The estimates
permit a profile in which the entropy of the readings
saturates well before $n$ blocks. Thus they do not yet
force an upper bound on the largest possible period.
