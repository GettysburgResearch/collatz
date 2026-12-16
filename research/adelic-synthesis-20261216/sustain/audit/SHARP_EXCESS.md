# Sharp growth at every ratio of excess to odd depth

**PROPOSED.** Let $a_{n,k}(z)$ count the ordinary odd histories
of depth n and excess k ending at z as in [Excess](EXCESS.md).
Use the largest entry $M(n,k)=\max_z a_{n,k}(z)$ of that column.
The same assertions below apply to the largest coefficient at k
of the primitive rows $\mathcal L_n$ of [Tower](TOWER.md).
Use base-two logarithms and write
$L=\log 3$, $\kappa=L-1$, and h for binary entropy. Uniformly in
all $n\ge1$ as $k\to\infty$,
$$
 \boxed{\quad
 \log M(n,k)=
 \begin{cases}
    (n+k)h(n/(n+k))-Ln+o(k),& n\le k/2,\\
    \kappa k+o(k),& n\ge k/2 .
 \end{cases}\quad}                                             \tag{1}
$$
In particular the exponent $\gamma$ of Excess is exactly
$\kappa$. Its common open disk of absolute domination has
radius $2/3$. This gives the pointwise classification and
rational convergence of Excess on the full disk. We give no
boundary assertion at $2/3$.

## 1. Extending any trit row without extra cost

Both tables have a single terminal trit class at depth n for
each word of n gaps. Hence
$$
              M(n,k)\ge 3^{-n}\binom{k+n-1}{n-1}.
$$
Also $M(n+1,k)\ge M(n,k)$. For the usual map take a maximizing
z at depth n and extend the forward word by a gap one, using
the new terminal residue $(3z+1)/2\bmod3^{n+1}$. The first
inverse step brings every word to the old row. For the quotient
use the same new terminal residue, since the excess-zero
inverse there is also $(2v-1)/3$ and is always legal at
$v\equiv2\bmod3$. Thus each table admits the same extension.

For $n\le k/2$ the binomial bound gives (1) from below, with
error $O(\log(k+1))$ by Stirling's estimate, including bounded n.
For $n\ge k/2$ use this bound at $\lfloor k/2\rfloor$ and extend.
The exponent matches since
$(3/2)h(1/3)-L/2=\kappa$.

## 2. The upper bounds

For each fixed $t\in(0,1)$, [Rényi (10)](RENYI.md) gives
$$
   \log M(n,k)\le-k\log t+n\max(0,-\log(3(1-t)))+o_t(n)
$$
in either table. On a sequence with $n/k\to a\in(0,1/2]$ take
$t=1/(1+a)$. This gives the first line of (1) in the limit.
For $n/k\to0$ the total number of words already has log $o(k)$.
This proves uniformity in that first range by compactness.
The choice $t=2/3$ gives the desired second upper exponent for
$n=O(k)$.

For arbitrary n use the cut of [Excess §1](EXCESS.md) on the
ordinary table. Here are the needed details to see uniformity.
At a positive odd representative z of the chosen trit row, all
its words are genuine inverse paths. In forward shortcut time
cut at a maximum of
$$
 D_j=j-Lq_j,\qquad q_j=\text{number of ones before date }j.
$$
The prefix has r ones and b zeros with
$r\le b/\kappa$ and $b\le k$, so only $O((1+k)^2)$ choices
are possible. In the suffix with its deficit clock restarted at
zero, all deficits are nonpositive. For suffix length s and
starting integer y the shifted shortcut identity gives
$$
      y+1=2^{D_s}(z+1)-\sum_{j<s:\ \text{zero}}2^{D_j}.
$$
The sum is between zero and k, while $D_s$ is fixed by the
counts. There are at most $k+1$ possible y, and y determines
its suffix. For $r>0$ the prefix starting at the original odd
integer is counted at $(r,b)$ by its trit row at y. The endpoint
can be even, which does not affect the trit necessity. At
$r=0$ there is at most one prefix. Since $r\le k/\kappa$, the
bound at $t=2/3$ applies with error $o(k)$ uniformly for all
these r, taking a constant bound on the series at bounded r.
The polynomial number of choices now gives
$$
                     \sup_n M(n,k)\le 2^{\kappa k+o(k)} .
$$
For the primitive coefficient use [Tower (5)](TOWER.md) and
discard the subtraction in the factor $1-t$. This bounds it by
$\sum_{j=0}^k M(n,j)$ for the ordinary table, with the same
uniform upper exponent.

## 3. What the maximum selects

When $n$ substantially exceeds $k/2$, the lower bound uses one
large family reaching a common intermediate residue, followed
by an arbitrarily long run of ones. An ordinary representative
of the **intermediate** residue must also be $-1$ modulo the
power of two for that run. Choosing different representatives
at different lengths is permitted in (1). Neither this
construction nor the matching upper bound controls the fate of
one fixed positive integer.

[check_renyi.py](check_renyi.py) checks the tilted information
identities on small exact laws using numerical logarithms,
and the count and extension formulas in both tables through
depth seven and excess thirty.
