# How long does it take to merge a whole interval?

**Alternative proof and proposed extension of a sharp bound.** Write
$T(2u)=u,\ T(2u+1)=3u+2$ and let $p_t(z)$ count the odd departures
before time $t$. Consider the list
$$
       (T^t(x+j),p_t(x+j)),\qquad 0\le j<D.
$$
Write $C_t$ for the number of distinct pairs. It is enough to take
$x$ through one complete residue system modulo $2^t$.
An average or fraction below is just over these $2^t$ cases. A
merger of a pair of entries persists at every subsequent time.

For every integer $D\ge2$ and $t\ge0$,
$$
 \boxed{\quad
   \Pr(C_t>1)\asymp
      \min\left(1,\frac{\log D}{\sqrt{t+1}}\right).
       \quad}                                                       \tag{1}
$$
In particular the time for fusion with any fixed success fraction
strictly between zero and one has order $(\log D)^2$. For the lower
bound at fractions near zero, use the reflection estimate in §4
before replacing it by a constant. For fixed $D$ the coefficient
$\lim_{t\to\infty}\sqrt t\,\Pr(C_t>1)$,
whose existence follows from [Leen](https://doi.org/10.5281/zenodo.23268753),
has order $\log D$ as D grows.

**Prior result.** [Jivatmanx, *A logarithmic bound for synchronization
of consecutive Collatz trajectories*](https://github.com/Jivatmanx/open-math-agents/blob/a76eaf13a310a8f18033623894d298d770d085d6/block-fusion/CollatzBlockFusion.typ)
already proves the logarithmic upper bound in (1), using a count
of stopped representatives. The upper bound for consecutive
starts is not claimed as new here. Our proof uses spacing at
each count throughout the evolution. It works for the family (2)
with arbitrary initial bits as used in [LINEAR](LINEAR.md).

[Weaver 13](https://rstation.ai/problems/collatz/papers/13)
gives logarithmic and squared-logarithmic lower bounds in two limiting
regimes. [Weaver 124](https://rstation.ai/problems/collatz/papers/124)
gives the upper bound with $(1+\log D)^4$ in place of $\log D$.
[Weaver 248](https://rstation.ai/problems/collatz/papers/248)
orders the formulas by current odd counts, compares neighbors and
uses the extreme gap for a lower bound on Mersenne families. We use
these ideas in §§3–4. The key additional step here is (4). By
contracting a sum over **distinct** formulas, the comparison cost
becomes linear in H even with exponentially many inputs.

## 1. A larger family and a deterministic statement

Take an integer $H\ge1$. Include even the **entire** list
$$
     (T^t(3^h x+c),h+p_t(3^h x+c)),\quad
         0\le h\le H,\quad |c|\le 2^H
                                                                  \tag{2}
$$
for integer $h,c$. One can use any nonempty subfamily as well. The
second coordinate is the exponent in the slope after restoring
the common power of two. Allow the first $r\le H$ low bits of $x$
to be fixed arbitrarily. For $t\ge C H$ with a sufficiently large
absolute C the number $C_t$ of distinct pairs satisfies
$$
                         \mathbb E(C_t-1)\ll H/\sqrt t.           \tag{3}
$$
For the consecutive block of D inputs, this gives
$\mathbb E(C_t-1)\asymp(\log D)/\sqrt t$ when
$t\ge C\lceil\log_2 D\rceil$, with the lower bound proved below.
The same upper bound as in (3) for $\Pr(C_t>1)$ holds for every $t\ge r$,
with $\sqrt{t+1}$ below. In particular at $t=C' H^2$, for large
enough $C'$, at least half of the extensions of **every** such
prefix merge every entry of (2). Each successful class works on
**all** its ordinary integer lifts. Restrict to lifts with all
inputs positive for the usual Collatz map.

There is also a deterministic consequence for a single interval
$I$ of $2^n$ consecutive positive integers. Partition it into
blocks of $D$ consecutive starts, leaving one possible shorter
block. Fix $0<\eta<1$. For $2\le D\le 2^{\sqrt n}$, apart from
$O_\eta(2^n\log D/\sqrt n)$ starts, the **blocks** have a common
future within each block, at the same time and with equal odd
counts, by $\lfloor\eta n\rfloor$ shortcuts. Indeed, apply (1)
with length $2D$ starting at $z-D+1$ for each $z\in I$. These
windows contain the respective blocks. Their lower endpoints run
through complete periods, using the integer extension of T at the
left boundary. For example one may take $D=2^{o(\sqrt n)}$ to
obtain an exceptional fraction tending to zero.

## 2. One cost per distinct formula

After the lowest $j$ bits are fixed, the first $j$ parities of each
input are fixed. Its endpoint is the affine formula
$$
                     3^k2^{-j}x+d,\qquad k=h+p_j.
$$
Keep one copy of each $(k,d)$, denoting the set by $L_j$.
Then $C_j=|L_j|$ and the equality of any two counted entries
depends only on those bits. For fixed k, all the d's differ by
integers, by evaluation on any one lift. For the next parity b
of an entry the update is
$$
                   (k,d)\longmapsto (k+b,(3^b d+b)/2).
$$
For $j\ge r$ each b is fair conditional on the bits so far, since
increasing the prefix by $2^j$ changes the endpoint by $3^k$.
We need no independence between the entries.

Set $M_j=\sum_{L_j}\sqrt{|d|}$. For every fixed $\epsilon>0$,
$$
 |L_j|\le \epsilon M_j+
         (2\epsilon^{-2}+2)(H+j+1).                               \tag{4}
$$
Indeed, entries with $|d|\ge\epsilon^{-2}$ pay for themselves,
and the others are spaced by at least one at each k. At each
step a merger can only reduce the sum of costs. Thus
$$
 \mathbb E(M_{j+1}\mid L_j,\text{prefix})\le
       \chi M_j+|L_j|,\qquad
       \chi=(\sqrt{1/2}+\sqrt{3/2})/2<1 .
$$
This follows by subadditivity of the square root on nonnegative
numbers. Use (4) with $\epsilon=(1-\chi)/2$.
At the end of the fixed prefix $M_r\le 2^{O(H)}$, directly by
the family size and $|d'|+1\le(3/2)(|d|+1)$. Summing the geometric
recurrence gives, for an absolute $K$ and $m=K H$,
$$
                         \mathbb E(M_m+|L_m|)\ll H.                \tag{5}
$$
This calculation is the reason an exponential family costs only
linearly many comparisons after a linear number of bits.

## 3. One chain of comparisons

Use [David Leen, *Exact rates in Collatz synchronization*, §2,
“Remaining absorption from a scalar state”](https://doi.org/10.5281/zenodo.23268751)
with $\alpha=1/2$. For a pair with base X uniform in its unread
binary bits and other entry $3^s X+B$ with integer $s\ge0,B$,
initial count difference s, the fraction still unmerged after
$u\ge1$ fresh steps is at most
$$
                  A(1+s+\sqrt{|B|/3^s})/\sqrt u .                 \tag{6}
$$
A short proof is in [PAIR](PAIR.md).
Here merger includes equality of the updated counts. The result
uses the integer offset, with the base chosen on the lower-count
side, including reorientation at ties.

Fix the prefix of length m. Order $L_m$ by nondecreasing k,
breaking ties arbitrarily. Compare each entry just to the next
one. For adjacent formulas $(k,d),(k',d')$ we have
$$
       s=k'-k,\qquad B=d'-3^s d\in\mathbb Z,\qquad
       \sqrt{|B|/3^s}\le\sqrt{|d|}+\sqrt{|d'|}.
$$
Indeed the two formulas evaluated at a lift are integers. On
varying the unread bits the base changes by an odd multiple of
the unread integer, so (6) applies conditionally. The sum of s
over the entire chain is at most $H+m$. Whatever the actual
suffix, the number of different final labels minus one is at
most the number of still unequal neighboring pairs. Summing (6)
and using (5) gives (3) when $t\ge2m$, with $u=t-m$.
For (1) use $H=\lceil\log_2 D\rceil$ and the trivial probability
bound for short times.

## 4. The lower bound on one finite clock

Set $a=\lfloor\log_2 D\rfloor\ge1$. Each parity word of length
a occurs on exactly one class modulo $2^a$, by the odd slope
test for each next bit. Thus the block contains one entry with
a odd departures and another with none. We may select them using
just the first a bits of x. For $t\le a$ the lower bound is
immediate. At time a these two entries have count gap a.
Until it hits zero, the gap holds if both parities agree.
Otherwise its next step is equally likely to be $+1$ or $-1$
given the past. Agreement itself is determined by the past,
since both parities flip with the new bit. Consequently in
$t-a$ steps the gap is at least as likely to avoid zero as a
simple symmetric walk from a in $t-a$ moves. Generate fresh fair
signs at moves and append unused signs if necessary.

By reflection, for the walk $S$ from zero the latter probability
is $\Pr(-a<S_{t-a}\le a)$, of order
$\min(1,a/\sqrt{t-a+1})$ by the binomial formula. It tends to
one when $(t-a)/a^2\to0$ as $a\to\infty$. This proves (1).

To see the matching expectation lower bound, put $u=t-a$ and
select, on the first a bits, one entry per count among
$0,l,2l,\ldots,\lfloor a/l\rfloor l$ for
$l=\lceil 3\sqrt{u+1}\rceil$. Each selected entry acquires
a binomial $(u,1/2)$ count on the unread bits. With probability
at least $3/4$ this is within $\sqrt{u+1}$ of $u/2$. The target
intervals for the resulting counts are disjoint. Thus
$\mathbb E C_t\ge(3/4)(1+\lfloor a/l\rfloor)$, enough if
$a/\sqrt{t}$ is large. For bounded $a/\sqrt{t}$ use (1).

[The small check](check_block.py) exercises the formulas, the
integer offsets and the finite reflection bound. It does not
check the imported estimate or the asymptotic proof.

Even complete merger of a block leaves its common future to be
determined. Exceptional prefixes could include a particular
trajectory of interest at every scale.
