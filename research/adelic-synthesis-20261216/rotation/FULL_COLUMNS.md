# Distinct odd trajectories force independent short shift columns

**Proposed elementary theorem.** This supplies the rank hypothesis
of [Hankel volume](HANKEL_VOLUME.md) for all sufficiently long
segments starting at a fixed integer, even on a fast escape. Here
the exponents $a_t$ can be arbitrarily large. There is no fixed
alphabet, polynomial height bound on the later states, or limit law.
Only the corollary about *all* large cycles uses finite irrationality
measure. Logs here are binary.

Let $x_0,\ldots,x_{N-1}$ be distinct positive odd integers with
$2^{a_t}x_{t+1}=3x_t+1$, $a_t\ge1$. Put
$$
    V_{t,s}=x_{t+s},\qquad
           0\le s<m,\quad 0\le t\le N-m .
$$
If $\log_2(x_0+1)\le N/2$, then for all sufficiently large N and
every $m\le (\log_2 N)/40$, **V has full column rank m**.
The conclusion holds over any field of characteristic zero.
The numerical constant is for convenience.

## 1. What an exact recurrence predicts

Suppose otherwise. Since all entries are rational, the dependence
may be taken rational. Take a last nonzero coefficient at column
r, $1\le r<m$, and solve for that column. We obtain
$$
              x_{t+r}=\sum_{i=0}^{r-1}d_i x_{t+i},
                       \qquad 0\le t\le N-m.                      \tag{1}
$$
Choose a set J of distinct launches $j<N/8$ with the same first
$r-1$ division counts $a_j,\ldots,a_{j+r-2}$. For $r=1$ there
are no counts to prescribe. For offsets $0\le u<r$ there are
common affine functions $f_u$ with
$$
                          x_{j+u}=f_u(x_j)\quad(j\in J).
$$
This follows by composing the prescribed branches. Equation (1)
extends the common affine functions through offset
$L=\lfloor 3N/4\rfloor$, since every recurrence row needed has
index at most $N-m$ for large N.

If $|J|\ge2$, each $f_u$ has nonzero slope by distinctness.
At each offset $0\le u<L$ the two lists of values at offsets
u and $u+1$ are therefore related by an affine function
$z\mapsto Az+B$. For each possible count k the branch function
$z\mapsto(3z+1)/2^k$ is also affine. If k occurs twice on J at
this offset, the two functions agree everywhere. Positivity then
forces **every** count at that offset to be k. Otherwise **all**
counts at that offset are distinct.

But for $K=|J|$ distinct positive counts at even one offset we need
$$
               K(K+1)/2\le\sum_{t<N-1}a_t .                        \tag{2}
$$
If this is impossible, the L counts are common at every offset.
For two launches j and h in J, subtract the iterated affine
relations. Coprimality of three and two gives
$2^L\mid x_j-x_h$. This contradicts
$$
             x_j+1\le (3/2)^j(x_0+1)\le 2^{N/2+N/8}<2^L
$$
and distinctness.

## 2. A large repeated class

The product of the recurrences gives, with $\gamma=\log_2 3$,
$$
  \sum_{t<N-1}a_t
   =(N-1)\gamma +\log_2(x_0/x_{N-1})
               +\sum_{t<N-1}\log_2(1+1/(3x_t))<3N.
$$
Indeed each paired contribution $\gamma+\log_2(1+1/(3x_t))$
is at most two. Consequently some $K\gg\sqrt N$ forces (2)
to fail, for example any $K>3\sqrt N$.

Among the first $\lfloor N/8\rfloor$ launches, at least $N/20$
have first $r-1$ counts of sum at most $60r$ for large N. This
uses that the sum over these launches is at most $3rN$.
There are at most $\binom{60r}{r-1}\le 2^{10r}$
such lists. Use increasing partial sums in $[1,60r]$, and for
$r\ge2$ use $60er/(r-1)\le120e<2^{10}$. For $r=1$ the
list is empty. One class has
$$
                    K\ge N/(20\cdot 2^{10r})\ge N^{3/4}/20.
$$
For large N this violates §1. This proves the full rank assertion.

## 3. Cycles and the tensor

On a primitive odd cycle with minimum s and N dates the clock gives
$$
   0<\sum_t a_t-N\log_2 3
        =\sum_t\log_2(1+1/(3x_t))\le N/s .
$$
The classical finite irrationality measure of $\log_2 3$ (for
example by Baker and Wüstholz) yields $s\ll N^{O(1)}$. Thus the
theorem applies after starting at the minimum. For the cyclic table
with all N rows, the unwrapped table starting at the minimum is
a submatrix up to a row permutation. Its full column rank suffices.

In particular for any positive fixed launch with an escaping orbit,
or for growing primitive cycles, take the tensor
$T(i,j,t)=x_{t+i+j}$ with $0\le i<a$, $0\le j<b$ and
$m=a+b-1\le(\log_2 N)/40$. Use the above rows for t.
The determinant barrier of [Hankel volume](HANKEL_VOLUME.md) applies,
including to arbitrarily high excursions and to every placement.
It is unnecessary to assume independence of the short Fourier
columns of a padded cyclic array. This removes a potential source
of contradiction for this tensor. There is no matching inexpensive
decomposition and no exclusion of the trajectory itself.
