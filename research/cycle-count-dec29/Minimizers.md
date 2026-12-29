# Few blocks with small total length of distinct labels

**PROPOSED, written proof.** This is a finite binary-word lemma.
We use a random order only to prove existence. The idea of
minimizers is standard. The argument here is self-contained.

Let $n\ge 2\cdot10^6$, $A\ge1$ and let $v$ be a word with at most
$An$ distinct length-$n$ factors. Take any interval $[a,b)$ of
$T=b-a\ge n$ letters, with $b+n\le |v|$. There is a partition
of this interval into nonempty contiguous words satisfying
$$
   J:=\#\{\text{blocks with multiplicity}\}\le 10^8 T/n,\qquad
   \sum_{\text{distinct blocks }w}|w|
                         \le 81An+T/10^4 .                      \tag{1}
$$
No period bound or recurrence hypothesis is imposed.

## 1. Marks

Put $\ell=\lfloor n/4\rfloor$, $\tau=\lfloor n/10^6\rfloor$.
Use a uniformly random total order of all length-$\ell$ factors.
Mark a position $i\in[a,b)$ if the factors beginning at
$i,\ldots,i+\tau$ are distinct and the least is at one of
the two endpoints. The mark depends only on the length-$n$
factor at $i$. Each position, and likewise each distinct
length-$n$ factor, has probability at most $2/(\tau+1)$
of being marked. By the expectation bound choose an order
with at most $8T/\tau$ marks and at most $8An/\tau$ distinct
length-$n$ factors starting at marks. For example each of
the two failure probabilities is at most $1/4$.

A missing interval of marks $[i,i+\tau]\subseteq[a,b)$
forces equal length-$\ell$ factors at two starts among
$i,\ldots,i+2\tau$. Indeed if all those factors are distinct,
the least is at some $k$. For $k\le i+\tau$, the position $k$
is marked by its left endpoint. For $k>i+\tau$, $k-\tau$
is marked by its right endpoint.

When the two equal factors start at $r<s$, the letters in
$[r,s+\ell)$ agree with a two-sided periodic string of
period $s-r\le2\tau$. In particular this holds on
$[i+2\tau,i+\ell)$. Two such strings agreeing on a common
interval of at least the sum of their periods must coincide.
Indeed the shift by either period can be tested on a full
period of the other string, so both periods act on both strings.

## 2. Ordinary gaps

Use $a,b$ as additional cuts along with all the marks.
For now call a gap $[u,v')$ between consecutive cuts ordinary
if its length is at most $10\tau$. With the possible exception
of the first and last gaps, its entire label is determined by
the length-$n$ factor at $u$. The first subsequent mark within
$10\tau$ can be found just from this factor since
$\ell+11\tau\le n$. Thus, even before omitting some ordinary
gaps in §3, their distinct labels have total length at most
$$
                     80 An+20\tau.
$$
Their number with multiplicity is at most $8T/\tau+1$.

## 3. Long gaps and merging

In any gap $[u,v')$ longer than $10\tau$, the mark-free test
of §1 holds at each $i=u+1,\ldots,v'-\tau-1$.
The resulting periodic strings coincide by their consecutive
overlaps. The letters on
$$
                 [u+1+2\tau,\ v'-\tau-1+\ell)
$$
therefore agree with a common string of period at most $2\tau$.
This conclusion extends beyond the gap on the right, which
is why the statement requires lookahead.

Merge consecutive long gaps whenever the distance from the
end of one to the beginning of the next is at most $\ell/2$.
Here consecutive refers to the list of long gaps, so this
also absorbs intervening ordinary gaps. The periodic intervals
just proved overlap by at least $\ell/2-3\tau-2\ge4\tau$.
Throughout a merged interval $[u,v')$ all letters after the
first $3\tau$ therefore follow a single periodic string of
some period $p\le2\tau$. There are at most $1+2T/\ell$ merged
intervals, by their separation.

For each, take the first $3\tau$ letters as a block. Partition
the remaining letters into blocks of length
$p\lceil\tau/p\rceil\in[\tau,3\tau]$, with at most one shorter
terminal block. The full blocks are all the same word inside
the interval. This costs at most $9\tau$ in distinct label
length per merged interval. Across them all the number of
blocks is at most $T/\tau+2(1+2T/\ell)$.

Take these partitions and the unabsorbed ordinary gaps.
By $\ell\ge n/5$, $n/(2\cdot10^6)\le\tau\le n/10^6$,
the total distinct length is at most
$$
     80 An+29\tau+18\tau T/\ell\le81An+T/10^4 .
$$
The occurrence count from §§2–3 gives the other bound in (1).
