# A consequence for ordinary substring complexity

**PROPOSED written corollary of [Dictionary](DICTIONARY.md).**
For the parity word of an escaping positive orbit, write $p(n)$
for the number of different length-$n$ substrings at **all**
starting positions. Fix $A\ge1$ and $\epsilon>0$.

There exists a constant $C$ such that, at every sufficiently
large $n$ with $p(n)\le An$, the first $Cn$ bits contain a
substring of length at least $n/2$ with period $\le\epsilon n$.
In particular an escaping parity word with bounded powers
satisfies
$$
                         p(n)/n\longrightarrow\infty .
$$
Here bounded powers means there is some integer $r$ for which
no nonempty word occurs $r$ times consecutively. To see the
implication, use $\epsilon<1/(2r)$ and let $A$ be arbitrary.

## 1. Few labels near every position

Use $d=\lfloor n/16\rfloor$ and suppose the asserted short
period is absent in the prefix under consideration. We can
decrease $\epsilon$ to at most $1/64$. All starting positions
below include the needed room for the substrings. For each
position $i$ in an initial interval $[0,H]$ consider the set
of length-$n$ words starting at $i,i+1,\ldots,i+d$. It contains
at least $\lfloor\epsilon n\rfloor+1$ words. Otherwise two of
the first $\lfloor\epsilon n\rfloor+1$ starts give equal words,
producing a forbidden period.

Pick a maximal family of disjoint such sets. Its size is at most
$A/\epsilon$. From each selected position $j$ record the single
word of length $n-d$ starting at $j+d$. Every position $i$ in
the interval has an occurrence of a recorded word starting in
$[i,i+2d]$. Indeed its set meets one of the selected sets, so
the length-$n$ words at $i+a$ and $j+b$ agree for some
$0\le a,b\le d$. The desired occurrence starts at $i+a+d-b$.

## 2. Few distances between labels

Use a special first marker at position zero labelled by the
initial length-$(n-d)$ word. After a marker at $s$ apply §1
at $i=s+d$ to get a new marker at distance in $[d,3d]$.
For a fixed pair of successive labels $U,V$, every possible
distance $l$ satisfies
$$
           U[l:n-d]=V[0:n-d-l]
$$
with half-open indexing. If two distances differ by
$0<q\le\epsilon n$, the prefix of $V$ of length $n-d-\min l$
for this pair of distances has period $q$, by comparing the
two overlaps. Its length is at least $n-4d\ge n/2$.
Thus at most $1+2d/(\epsilon n)$ distances are possible per
ordered pair. The block from one marker to just before the
next is determined by its first label and the distance.

## 3. Applying the arithmetic result

Take a fixed integer $b$ above
$(1+A/\epsilon)^2(1+1/\epsilon)$, and take $D$ from Dictionary
for this $b$ and length ratio 3. Set $H=3dD$ and take $C=3D+4$
so that all the substrings used fit. This produces $D$ blocks
of lengths $[d,3d]$ with dictionary size at most $b$. For
sufficiently large $n$ we have $d\ge D$ and the fixed launch
satisfies $x\le2^{3d}$. This contradicts Dictionary.

A short-period portion of length comparable with $n$ need
not extend to the start or to the entire prefix. This argument
leaves open linear complexity when arbitrarily high powers
are present.

## 4. Substitution examples

There is also a direct application of Dictionary without the
bounded powers condition. If an infinite word is fixed by a
substitution on a finite alphabet, and along some sequence of
iterates the shortest image length tends to infinity while
the longest is at most a fixed multiple of it, any letterwise
coding of this word is impossible for escape. Use the iterated
letter images as the dictionary. For a fixed finite prefix
before such a word one can start the orbit just after that
prefix. This includes, for example, the substitution
$0\mapsto 01,\ 1\mapsto 0$, since the two lengths follow
successive Fibonacci numbers.
