# Just the signed trit, with the two clocks compressed to one scalar

**Explore · PROPOSED · written proof for review.** This strengthens
[Green](Green.md) and shortens its main estimate. The only
ingredient for passing from Abel sums to ordinary order is
[Green (59)](Green.md). The lower bound for Abel sums uses
elementary estimates and [check_scalar.py](check_scalar.py).

Let $S$ be the odd map and keep the equivalence classes of
[Green §1](Green.md). Put
$$
                           \chi(x)=(x\bmod 3)-1 .
$$
This is the trit of [ClockMass (34)](ClockMass.md) and of
[PR 246, Increments](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md).
In **each** failure component of minimum $M$ one has
$$
   \boxed{\displaystyle
    \sum_C\left[\lim_{X\to\infty}
                  \sum_{x\in C,\ x\le X}\frac{\chi(x)}x\right]_+
                      >\frac{.07}{M}.}                         \tag{60}
$$
Here $[u]_+=\max(0,u)$ and the sum is over the synchronized
classes. One can first replace $1/x$ by $x^{-\sigma}$,
sum without cutoff, and take the lower limit as
$\sigma\downarrow1$ of the full left hand side. This still
gives (60) without any equidistribution theorem.

In fact the bound survives merging classes by a **single real
label**. More generally the same conclusion holds on the union
of any nonempty family of failure components that admits the
following common slope. Use $M$ the minimum of that union.

* On an escaping component choose $\alpha=\log_2 3$, or any
  other fixed slope satisfying the bounds below.
* For a primitive odd cycle of length $K$ and total gap $A$
  take $\alpha=A/K$. All cyclic components in the family must
  have the same slope.

For each component take its pair label $(k,b)$ as in Green,
and use the scalar
$$
                       L=b-\alpha k+c_D                         \tag{61}
$$
for any real offset $c_D$ chosen separately per component.
Group by $L$ before taking positive parts. The multiples of
$(K,A)$ disappear in (61), so it is well defined. Crucially
$$
                L(x)=L(Sx)+g(x)-\alpha .
$$
For an escape and $\alpha=\log_2 3$ this is the logarithm of
corrected height up to an additive constant.

## 1. Let the classes choose their own transition probabilities

All labels involved lie in a countable union of cosets of
$\mathbb Z+\alpha\mathbb Z$. Fill unused labels with zero.
For $1<\sigma<1.01$ sufficiently near 1 let $m_r(l)$ be the
sum of $x^{-\sigma}$ at label $l$ in residue $r\bmod3$.
Use
$$
 m=m_0+m_1+m_2,\qquad d=m_2-m_0,\qquad
 f(l)=\sum_{L(x)=l}\big(x^{-\sigma}-(x+1/3)^{-\sigma}\big).
$$
All sums are over the chosen union of components.
As in [Green §3](Green.md), $0\le f$ and
$\|f\|_1\le (1.01/3)(1/M+1/2)/M<.18/M$,
using $M\ge10000$. All norms use counting measure.

The incoming term at a point $y$ of residue 0 vanishes.
On residue 1 it sends mass $y^{-\sigma}(3/2^a)^\sigma$
along every even gap $a\ge2$, and on residue 2 along every
odd gap $a\ge1$. Its total at a label, before transport, is
$$
       w=w_1m_1+w_2m_2,\qquad
       w_1=\frac{3^\sigma}{4^\sigma-1},\qquad
       w_2=2^\sigma w_1.
$$
Both $w_1$ and $w_2$ decrease strictly immediately to the
right of 1. For $w_2$ this follows from
$\log 6-(4/3)\log4<0$, and $w_1$ has an even smaller
logarithmic derivative. Hence
$$
 w\le c_\sigma(m_1+2m_2)
      =c_\sigma(m+d)\le c_\sigma(m+[d]_+),
      \qquad c_\sigma=\max(w_1,w_2/2)<1.
$$

Normalize the outgoing contributions at each label with $w>0$
to probability, giving a Markov kernel $P$ from that label
to labels increased by $a-\alpha$. At zero use the odd gap
law. Everywhere a step is a mixture of the odd and even
versions
$$
        a=1+2J\quad\text{or}\quad a=2+2J,
        \qquad\Pr(J=j)=(1-4^{-\sigma})4^{-\sigma j}
                                    \quad(j\ge0).
$$
The mixing proportions can be completely different at every
label. The distribution of $J$ is common. Reindexing by all
odd predecessors as in Green gives
$$
       m=f+Pw\le f+c_\sigma Pm+c_\sigma P[d]_+ .
$$
Iterate. The remainder tends to zero in sum norm since
$c_\sigma<1$. Dropping the discount increases the bound,
so for $U=\sum_{n\ge0}P^n$ we have
$$
                          m\le U(f+[d]_+) .                      \tag{62}
$$
No assertion about a bounded operator $U$ on all of
$\ell^1$ is needed.

## 2. Why exact returns are scarce

We use $\alpha\le1.59$ and require every denominator of a
rational $\alpha$ to be at least 192. For cycle slopes both
follow from [Green §1](Green.md) and
[check_scalar.py](check_scalar.py), applying its interval test
to the **reduced denominator** $h$ by raising
$3<2^\alpha\le3+1/10000$ to $h$.

All entries of $U$ are at most 4. To see this, an exact
return to a given label after $n>0$ steps needs a gap
sum $\alpha n$. For irrational $\alpha$ this is impossible.
For rational $\alpha$ the time must be a multiple of the
denominator $h$. At $z=19/20$ the conditional moment of a gap
at every step is bounded by that for the odd law. In particular
$$
             z^{-\alpha}\mathbb E(z^a\mid\text{past})
       \le z^{-.59}\frac{1-4^{-\sigma}}{1-4^{-\sigma}z^2}
                           <.9985
$$
for $\sigma$ sufficiently near 1. The last inequality holds
strictly at 1 by the integer comparison in the script.
Iterating conditionally shows that the probability of return
at time $n$ is at most $.9985^n$. Hence the expected number
of visits starting at that label, counting the initial visit,
is at most
$$
                         \frac{1}{1-.9985^{192}}<4 .
$$
From any other label condition on the first hitting time.
This proves the claimed entry bound without any smoothness
or label independence of the chosen transition probabilities.

At the label of the minimum, (62) now gives
$$
                  M^{-\sigma}\le4(\|f\|_1+\|[d]_+\|_1).
$$
The bound on $\|f\|_1$ used a fixed constant strictly below
$.18$ after multiplying by $M$. Taking lower limits proves
(60) for the Abel version at scalar labels. Sum norm
convergence to ordinary size order follows from
[Green §4](Green.md), since regrouping cannot increase a sum
norm. Finally refining a partition can only increase the
sum of positive parts. This proves (60) also for the exact
classes.

## 3. Finite consequence and limitation

In [Columns (1)](../individual/Columns.md) use $M=3$ for
the modulus, and subtract the column for residue 0 from the
column for residue 2. The resulting single vector uses exactly
the trit $\chi$. Summing its positive parts and passing to the
limit as in [Green §4](Green.md) gives a full Collatz test.
If all starts succeed the limit is zero. Otherwise it exceeds
$.07/M$ with $M$ the smallest odd failure. This removes the
extra binary question of [OneTrit](../individual/OneTrit.md)
at the cost of retaining the endpoint and total clock in the
finite rows. No assumption about any nonstandard cycle is
needed to compute the finite test.

The scalar compression theorem uses labels depending on the
component when written in terms of ordinary starts.
It does not justify discarding the endpoint from the finite
test. The unresolved estimate is an upper forcing the positive
sum to vanish. The signed trit cannot simply be given its
uniform average on the small starts.
