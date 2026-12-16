# A polynomial rigidity bound simultaneously at auxiliary primes

**PROPOSED theorem.** This extends [Polynomial slice rigidity](RIGIDITY.md) by packing failures of an exact matrix identity. It avoids any enumeration of possible periods. The prime list depends only on the given integer segment and the rank threshold.

## 1. Statement

Use the distinct shortcut segment, launch bound and cube A of [Rigidity §1](RIGIDITY.md). There are absolute $C,c>0$ such that for any integer $r\ge1$ and $n\ge Cr^2$, either a periodic tail starts by time $n/6+r$ with primitive period at most $2^r$, or the following holds. There is a set of primes E satisfying
$$
                         \sum_{p\in E}\log p\ll n r^2                \tag{1}
$$
such that for **each** $p\notin E$ no tensor of slice rank at most r over any field of characteristic p agrees with A outside $c r^{-6}n^3$ or fewer failed cells.

This includes rational slice-rank fits whose values differ from A by elements of $p\mathbb Z_{(p)}$ on the successful cells, with arbitrary rational values elsewhere. Here $\mathbb Z_{(p)}$ means rationals with denominator prime to p. Indeed on any wholly successful Cartesian subarray the fit is p-integral. The reduction has slice rank at most r by intersecting its three singled-out rational subspaces with the corresponding free local lattices and extending bases. In these bases all coefficients outside the three coordinate slabs vanish, hence still vanish after reduction. This is the local hypothesis sufficient for Rigidity §§2–3.

In particular, on an escaping trajectory and for $P/(nr^2)\to\infty$, the exception fraction among primes in $[P,2P]$ is $O(nr^2/P)$ by the prime number theorem. Taking $r$ of order $\sqrt n$ with sufficiently small constant gives this rank lower bound at almost all primes around $n^{2+\eta}$ for every fixed $\eta>0$, for exact fits. For any fixed r, this recovers the order of the exceptional log mass in [Escape](ESCAPE.md).

## 2. Integral obstructions for a fixed dimension

Assume there is no such periodic tail. Let $1\le d\le r$, $I=[n/8,3n/4]$ rounded inward and
$$
 J=\{t:[t,t+2d-2]\subset I\},\qquad
 B_t=(x_{t+i+j})_{0\le i,j<d}.
$$
Define a family of subsets of J of size at most four. Include a singleton if $\det B_t=0$ over the integers. For $a,b,c',e\in J$ with $a+c'=b+e$, include their set if
$$
            B_a\operatorname{adj}(B_b) B_{c'}-(\det B_b)B_e        \tag{2}
$$
has a nonzero integer entry. Record one such entry as the witness on that set. Repeated indices are allowed. When necessary retain just one reason for inclusion, preferring a singular singleton.

**Packing claim.** Every set meeting all members of the family has size at least $\kappa n/d$ for an absolute $\kappa>0$. Otherwise the complementary set S is missing fewer than $\kappa n/d$ indices of J. On S all $B_t$ are invertible over the rationals and (2) vanishes for all the indicated quadruples.

For $0\le h\le n/32$ the matrix
$$
                       T_h=B_{t+h}B_t^{-1}
$$
is independent of the pair $t,t+h\in S$, by (2) with $(a,b,c',e)=(t+h,t,v,v+h)$. Any two nonnegative increments with sum in this range have a common chain of three dates in S by the density bound, so $T_h=T^h$ for $T=T_1$. No gap of S exceeds $n/32$ for sufficiently small $\kappa$ and large C. Hence
$$
                         B_t=T^t V\quad(t\in S)
$$
for one fixed invertible matrix V. Extend the right hand side to all integers t and let $y_t=(T^t V)_{00}$.

For each $i,j<d$ the two sequences $(T^t V)_{ij}$ and $y_{t+i+j}$ agree everywhere. In fact S contains a run of at least $4d$ consecutive indices, by splitting J at the at most $\kappa n/d$ missing indices and using $n\ge Cd^2$. Thus the two sequences agree on at least d consecutive dates by actual Hankel overlap. Both obey the characteristic polynomial of T in both directions. In particular $x_t=y_t$ on the union
$$
                    \bigcup_{a\in S}[a,a+2d-2].                   \tag{3}
$$

This union contains a run of at least $(d+1)(d+2)/2+1$ consecutive dates. Indeed any two disjoint components of (3) that are consecutive require at least $2d-1$ missing starts between them. The union has size at least $|S|\ge n/2$ and at most $1+\kappa n/(d(2d-1))$ components. Taking C large and $\kappa$ small proves the claim uniformly, including $d=1$. The earliest and latest agreements in I straddle $n/6$ and $2n/3$. The argument in Rigidity §4 with d in place of r forces the prohibited periodic tail. This proves the packing claim.

Take a maximal collection of disjoint sets in this family. Its union meets every member, so its size in **sets** is at least $\kappa n/(4d)$. Keep this collection fixed for each d.

## 3. Testing a modular fit

A successful fit as in §1 would, by Rigidity §§2–3, give a sequence y with invertible shift span of minimal dimension $d\le r$ over a field of characteristic p, with at most $O(c n/r^2)$ missed dates in I. If $d=0$, p divides at least half the $x_t$ for $t\in I$. Include all such primes in E at cost $O(n)$ in total log, by the product of these positive integers and $\log x_t=O(n)$ on I.

For $d\ge1$, at most $O(cdn/r^2)$ starts of J fail to have all $2d-1$ dates in agreement. On the other starts the reductions of $B_t$ are invertible with the form $U T^t V$ for fixed invertible d-square matrices U,T,V. Indeed the d successive shifts of y are a basis of its minimal shift space, and evaluation on d consecutive dates is an isomorphism by the two-sided minimal recurrence. These are the column and row maps, with T the shift. Formula (2) therefore vanishes in this field on each fully agreeing quadruple.

Since $d\le r$, choose c small enough so fewer than half the packed sets meet a failed start. A surviving set cannot be a singular singleton. Its nonzero witness must be divisible by p. Thus p divides at least half as many witnesses as the size of the packing. For each d include all such primes in E. Every witness has log magnitude $O(nd)$ by expansion of determinants, using $\log x_t=O(n)$ and $d\le n$. The product over the nonzero witnesses therefore gives total exceptional log $O(nd)$ at dimension d, **even if the same witness integer is used more than once**.

Summing over $1\le d\le r$ gives
$$
                       \boxed{\sum_{p\in E}\log p\ll n r^2}.       \tag{4}
$$
No independence of witnesses across dimensions is assumed. The cost in (4) concerns the exceptional characteristics of a modular fit. It is not a lower bound on a local functional of the tensor.

## What remains open

A contradiction would follow if a hypothetical escape forced a successful rank-r fit at a family of primes of log mass larger than (4), with $Cr^2\le n$ and $\epsilon\le cr^{-6}$. The results on height comparison have yet to supply this implication. Different primes are allowed to have different fits, and even different sets of errors.
