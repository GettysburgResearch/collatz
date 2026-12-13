# Arbitrary inverse powers at all real frequencies of the integer lift

**Proposed written theorem.** In [LIFT_FOURIER](LIFT_FOURIER.md)
one may replace the error in (2) by $O_A(g^{-A})$ for every
fixed $A>0$. The width constant $c_*$ may depend on A. Thus
on the circle, with $e(t)=\exp(2\pi i t)$,
$$
  \sum_{D\ge1} h_g(D)e(\theta D)=
  \begin{cases}
    \psi_m(a)\varphi(t)+O_{A,c}(g^{-A}),
       & \theta=a/3^m+t/3^g,\quad m\le cg,\quad |t|\le 2^{cg},\\
    O_{A,c}(g^{-A}),& \text{otherwise}.
  \end{cases}                                                       \tag{1}
$$
Use reduced centers, including zero. Here $h_g$ is the diagonal
integer density of the stationary pair $V+3^g U$ with independent
arms. The transforms on the right are the trit and real marginals
of one arm, with the conventions of [PHYSICAL_MICRO](PHYSICAL_MICRO.md).
The latter already gives the first line after reducing $c_*$.

The extension is that a nonzero change of representatives can be
charged **repeatedly**. Either it leaves another nonzero carry,
or one of the two new frequencies is far outside the critical
range of [COUNTED_PHYSICAL](COUNTED_PHYSICAL.md). We use that
note and LIFT_FOURIER with **all** their stated dependencies.

## 1. Uniform form of the block expansion

Fix $A\ge 1$ and use the block assertion of LIFT_FOURIER §2
with error $O_{A,c}(g^{-A-4})$. To be explicit, in the trimming
argument take power $A+12$ in UNEQUAL_HORIZONS (3), decrease
the fixed b if necessary and take $J>32(A+12)$ in place
of 128. Indeed the per-count-pair errors are then
$O(g^{-A-12}+g^{-J/16})$ and there are $O(g^2)$ pairs.
All lengths k belong to a fixed finite list in $[\epsilon g,b g]$
for some $\epsilon=\epsilon(A,c)>0$. As before take $b<c/10$,
$b<1/10$, and $\beta<\min(10^{-4},1/(100C_0))$ with $C_0$
from COUNTED_PHYSICAL. Retain the central counts at each block.
The omitted contributions have error smaller than every
inverse power by the binomial tails.

Consider a surviving class at level $s\in[g/2,2g]$, length k,
phase $\theta$ and lift u with
$$
       \theta+u=2^k r+d,\qquad
       3^s(\theta+u)=2^k r'+d',
       \qquad |d|,|d'|\le 2^{\beta k},
       \qquad r,r'\in3^{-\lfloor\beta k\rfloor}\mathbb Z .
$$
Write $p,q$ for the scaled and unscaled counts. The next
level and small phases satisfy
$$
 \begin{split}
      s'&=s+p-q,\qquad x=3^q d/2^k,\qquad y=3^p d'/2^k,\\
      3^{s'}x&=y+N,\qquad N=3^p(r'-3^s r)\in\mathbb Z .
 \end{split}                                                       \tag{2}
$$
In particular $|x|,|y|\le2^{-k/10}$ for large g. Each nonzero N
has **both** bounds
$$
                  |N|\le2^{4g},\qquad v_3(N)\ge k/3,               \tag{3}
$$
since $p\ge k/2-\sqrt k\log k$ and the only denominators
in the parentheses divide $3^{\lfloor\beta k\rfloor}$.
At the first expansion, with $s=g$, outside the intervals
of (1) every N is nonzero by LIFT_FOURIER §3.

In the next block, with length K and lift v, the data are
$$
   x+v=2^K R+x+a,\qquad
   3^{s'}(x+v)=2^K R'+y+b',
$$
where a and $b'$ are ternary rationals of denominator at most
$3^{\lfloor\beta K\rfloor}$, with absolute values at most
$1+2^{\beta K}$. Their exact identities are
$$
    b'\equiv N+3^{s'}a\bmod 2^K,\qquad
    N'=3^P (N+3^{s'}a-b')/2^K,                                    \tag{4}
$$
where P is the new scaled count and $N'$ is the integer in
(2) on completing the K-block. Call a block after the first
a change if $(a,b')\ne(0,0)$. Without a change a nonzero N
stays nonzero and loses exactly K in its binary valuation.

## 2. What happens when the integer becomes zero

Suppose $N\ne0$ but $N'=0$. We claim that **for each fixed
incoming history** the absolute sum of the products of the
two new word amplitudes over the counts of this K-block
is $O_{A,c}(g^{-A-4})$. This bound also holds with the class
restricted to any subset of those counts.

If $a\ne0$, (4) implies
$$
           a=-x+(y+b')3^{-s'},\qquad
                   0<|a|\le 2^{-k/10}+2^{-g/2}
$$
for large g by $s'\ge g/2$ and $K\le g/10$. The order
of $a\bmod1$ is consequently at least $2^{c_1 g}$ for a
fixed $c_1>0$. The unscaled coefficient sum is at most
$$
                 B_K(a,a\bmod1)+O(2^{-k/20})
$$
by LIFT_FOURIER (11). Its ternary depth is comparable to g,
its real log size is bounded, and its height is at most
$4\beta K$ for large g. Thus the second bound of
COUNTED_PHYSICAL (1) gives every inverse power.

If $a=0$, we must have $b'=N$, an integer of absolute value
at least $3^{k/3}$ by (3). The scaled coefficient sum is
bounded by $B_K(b',b'\bmod1)+O(2^{-k/20})$ by the scaled
version of the same argument. The height is again at most
$4\beta K$, this time entirely from the real coordinate. Use
the same off-critical estimate. In both cases the other
coefficient sum is at most one. The bounds on the heights
ensure that the word length hypothesis holds, even when
k and K are very different fractions of g.

## 3. Iteration with disjoint pairs of blocks

Use the expansion to a bounded depth depending only on A,c.
All levels stay in $[g/2,2g]$ for sufficiently large g,
because a central pair changes the level by at most
$2\sqrt{bg}\log g$. At each node the sum of absolute word
weights over all children is at most J, by the binomial
majorants at each selected length. Thus all block approximation
errors together are $O_{A,c}(g^{-A-4})$. Branches on which
the integer becomes zero at some later block cost the same
by §2 and bounded mass of the remaining transform. A branch
without surviving classes ends with just an approximation error.

On every other contributing branch there is at least one change
in each consecutive group of $B=\lceil 5/\epsilon\rceil+2$
blocks after the first by (3)–(4). Use disjoint groups of
$B+1$ blocks, requiring a change somewhere in the **last B**
blocks of each group. This guarantees that its preceding
block lies within the group.

For any fixed place for the change, the absolute sum over
that pair of blocks is $O_{A,c}(g^{-1/4})$, uniformly in the
incoming history before the pair. In fact the proof of
LIFT_FOURIER (9)–(12) works after arbitrary earlier changes.
Freeze the length and lift in the preceding block and the
next length. The integer then has form $3^p N_0$ with
$N_0=r'-3^s r$ independent of the two counts $p,q$. Comparing
(4) at two pairs of counts as in that proof gives
$a=3^q A_0$, $b'=3^p B_0$ with fixed ternary rationals, at
least one nonzero. Use the corresponding counted sum of
COUNTED_PHYSICAL (4) against the preceding binomial atom bound.
Only nonnegative upper bounds on the absolute amplitudes
are used, so all restrictions may be retained. Summing over
the bounded choices of lengths costs a constant.

Bound the other blocks in a group by J each and sum over
the B possible places. This bounds the sum of absolute
weights in one complete group by $O_{A,c}(g^{-1/4})$,
uniformly at its starting node with nonzero integer. Use
$\lceil4A\rceil+1$ such groups, following the initial block.
Successive summation from the last group gives $O_{A,c}(g^{-A})$
by the bounded mass of the final transform. This proves (1).

The number of blocks and the onset of this estimate can be
extremely large. A bound smaller than any inverse power of g
still need not be as small as the contribution of a prescribed
positive integer followed through g odd steps.
