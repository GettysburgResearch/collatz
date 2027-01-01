# A first-disagreement test for several jets at once

**Explore · PROPOSED, unconditional.** The full joint differential
independence of all the moment series in [Moments](reciprocity/Moments.md)
is **OPEN**. This gives a local step for that problem, including
different derivative orders in the same equation. It identifies
what must be compared when only certain linear combinations of
the jets can be detected.

## 1. A recognition lemma for divided powers

Write $[n]$ for the $n$th divided coefficient as in
[Exponential](Exponential.md). Let $C_1,\ldots,C_l$ have
algebraic divided entries integral outside a fixed finite set
of primes. Suppose the $C_i$ are linearly independent over
$\overline{\mathbb Q}(t)$. Consider differences $u_{i,n}$ of
two lists of entries, in a residue field at a place above $p$.
Assume
$$
          \sum_i C_i U_i=0,\qquad [n]U_i=u_{i,n}                  \tag{1}
$$
there. Use a fixed finite alphabet and for every infinite word
$\omega$ over it suppose given $l$-by-$d$ matrices $A_k(Z)$,
$k\ge0$, over $\overline{\mathbb Q}[Z]$. Each depends on
only a fixed finite prefix for that $k$, and all have degree
bounded by one constant independently of $k,\omega$. Allow
a fixed finite collection of such systems. Their entries are
integral away from a fixed set of primes.

**E6.** Suppose the first date with any nonzero difference
is $j$ and the whole subsequent column vector has the form
$$
          (u_{i,j+k})_{i=1}^l=A_k(j)v\qquad(k\ge0)                \tag{2}
$$
for some word and some vector $v$ of length $d$ over that
residue field. There is a **fixed nonzero** $P\in\mathbb Z[Z]$
such that, outside finitely many primes, $p\mid P(j)$.
Only a fixed finite number of rows after the first difference
are needed. In particular if the starting shift was $p$,
the divisibility is by a prime factor of $P(n)$ at the absolute
date $n=p+j$.

To see this, consider over $\overline{\mathbb Q}(Z)$ the rows
$$
        R_m(Z)=\sum_{k=0}^m \binom{Z+m}{m-k}
                     ([m-k]C_i)_{i=1}^l A_k(Z),\qquad m\ge0,     \tag{3}
$$
where the middle expression is a row vector. For each infinite
word, their span contains every row of $A_0$. Otherwise take
a rational vector $v(Z)$ in their common kernel with
$A_0v\ne0$, clearing its denominators. Thus $W_k=A_k v$
are polynomial vectors of uniformly bounded degree. For each
nonzero one write $b_k$ for its leading vector coefficient
at degree $d_k$. Let
$$
                    h=\max_{W_k\ne0}(d_k-k).
$$
Only a finite nonempty set $I$ attains the maximum, which
is nonnegative by $W_0\ne0$. In (3) times $v(Z)$ take the
coefficient of $Z^{m+h}$. It gives
$$
         \sum_{\substack{k\in I\\ k\le m}}
              \frac{1}{(m-k)!}([m-k]C_i)_i b_k=0
                         \qquad(m\ge0).
$$
In ordinary series coordinates these are precisely the entries
of $\sum_i C_i (\sum_{k\in I} b_{k,i}t^k)=0$. At least one
polynomial multiplier is nonzero, a contradiction.

Containment in the row span has a finite witness for each word.
It persists in a neighborhood of that word since only finitely
many prefixes were used. Compactness of the full word space gives
a finite list of witnesses. Clear their denominators in $Z$
and exclude the finitely many rational primes in constant
denominators. Take $P$ to be the product of the norms of the
nonzero clearing polynomials after making their coefficients
integral. If $p\nmid P(j)$, specialization and reduction preserve
each required row identity. But (1) at date $j+m$ says exactly
$R_m(j)v=0$ by the absence of earlier differences. Hence
$A_0(j)v=0$, a contradiction. This proves E6.

The argument also works over characteristic zero at each
nonnegative integer $j$ with $P(j)\ne0$. It allows arbitrarily
long delays in the original relation before some of the linear
coefficients become visible.

## 2. Application to local observations on two paths

Consider two binary words with states updated at each date
by $B_0(x)=x/2$ or $B_1(x)=(3x+1)/2$ according to the word.
The states may live in characteristic zero or in an odd residue
field. Neither path needs to satisfy a parity rule here. Form
a finite list of outputs by taking polynomial combinations in
$t$ of derivatives of the exponential series of powers of the
states or of the bits. Thus a term $t^b D^a$ on an input $f$
has divided entry
$$
                   n^{\underline b} f_{n-b+a}                     \tag{4}
$$
for $n\ge b$. The falling factorial is zero for $0\le n<b$,
where the output is interpreted as zero.

If the two resulting output lists solve the same equation
$\sum_i C_i H_i=A$, with independent $C_i$ as in §1, their
first inequality at any sufficiently large relative index $j$
satisfies E6. Indeed take $b_{\max}$ from the finite list and
use both words starting at relative date $j-b_{\max}$. For
the vector $v$ in (2) take one and all needed powers of the
two starting states there. All later states are affine in these
starting states, with only powers of two as new denominators.
Thus (4) at $j+k$ is polynomial of uniformly bounded degree
in $j$ with coefficients linear in $v$, for each fixed local
pair of words. The required dependence on finitely many letters
holds. The same reasoning works in characteristic zero.

In particular beyond a fixed initial length, **two exact solutions
agreeing on the initial outputs have the same outputs forever**.
The statement is about the chosen outputs. It need not give
equality of the two paths or even equality of their next bits.
[Prime positions](PrimePositions.md) uses the output statement
itself to address this problem.
