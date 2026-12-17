# Uniformity in the target and positive mass at one lag

**PROPOSED written theorem.** This sharpens the record cut in
[Sparse](../coordinator/SPARSE.md) for a varying **nonperiodic**
endpoint. Together with [Increments](INCREMENTS.md) it identifies
a nonnegative primitive of the travelling signed profile. The
references and analytic inputs are those of these notes.

## 1. Statements

Use odd positive integers, the odd return $\Phi$, $h_n(y)$,
$w(x)$, $k(x)$ and the escaping rays $y_{C,j}$ of Increments.
Write $p_n(y)=h_n(y)/y$ with the numerator extended periodically
to **all** positive integers. Let $h(y)=\mathcal F^y(\mathbb R)$
from [Diagonal](DIAGONAL.md). On an escaping component define
$$
           M_C(k)=\sum_{\substack{x\in C,\ x\ \mathrm{odd}\\k(x)=k}}
                                   \frac{w(x)}x.
$$
Then the individual positive sums are finite, and
$$
 \begin{split}
  M_C(k-1)-M_C(k)&=d_C(k),\\
  M_C(+\infty)&=0,\qquad M_C(-\infty)=\nu E_C,                    \tag{1}
 \end{split}
$$
where $d_C(k)$ is Increments (2) and the notation at infinity
denotes limits. In particular $M_C(k)=\sum_{i>k}d_C(i)$.

There is an absolute $c>0$ with
$$
    M_C(k)\ll\left(\min\{x\in C:x\ \mathrm{odd},\ k(x)\ge k\}\right)^{-c}
                                                                \tag{2}
$$
uniformly in $C,k$. The minimum exists since the reference
ray has unbounded positive lag. Moreover,
$$
   \boxed{\displaystyle
      \sup_{y\ \mathrm{odd,\ nonperiodic}}
      \left|p_n(y)-\frac{h(y)}y-
         \sum_{C,j\ge0:\,y=y_{C,j}}\big(M_C(j-n)-\nu E_C\big)
      \right|\longrightarrow0 .}                                \tag{3}
$$
In the sum, $C$ ranges over escaping components, $j$ over
nonnegative integers. There is at most one summand. In particular
$\sup_{n,\ y\ \mathrm{odd,\ nonperiodic}}p_n(y)<\infty$.
An ordinary escaping ray would give positive entries moving
out to infinity even in this uniform approximation.

## 2. A record bound independent of the endpoint

Write $A_j(x)$ for the number of halvings in the first $j$
odd returns, put $\sigma=7/4$, and let $m(x)$ be the largest
length (possibly infinite) through which
$A_j(x)<\sigma j$ at every nonempty prefix. Put
$$
 H_i(x)=3^i\Pr(Z_i\equiv x\bmod3^i,\ S_j\ge\sigma j\ (j\le i)),
      \qquad H_0=1.
$$
These functions are uniformly bounded with uniform limit $H$ by
Transfer §§2–3. For a nonperiodic odd $y$, each odd $x$ visiting
$y$ has a unique return count $d$ with $\Phi^d x=y$.
We claim that for $X\ge2$, uniformly in $y$ as above,
$$
       \sum_{\substack{x\ \mathrm{odd},\ x\ge X\\
                          \Phi^d x=y,\ m(x)\ge d\ {\rm for\ some}\ d}}
                               \frac1x\ll X^{-c}.                   \tag{4}
$$

Take $D=\lfloor(\log_2 X)/(2\sigma)\rfloor$. For $d\le D$
the number of possible starting integers per $d$ is at most
$2^{\lfloor\sigma d\rfloor+1}$, by enumerating the bits of
the forward segment and inverting them from $y$. This costs
$O(X^{-1/2})$ after summing over these $d$ and using $1/x\le1/X$.

For $d>D$, put $x\in[2^j,2^{j+1})$. The first $s=\min(d,j)$
shortcut bits contain at least $\lfloor s/\sigma\rfloor$ odd
departures by the record condition. When $j\le d$ this test
only depends on $j$, and each $x$ is counted at most once
across **all** such $d$. The total harmonic weight on that
octave is $O(2^{-c_0j})$ by parity periods and binomial tails.
Sum over $j\ge\lfloor\log_2 X\rfloor$. For $j>d$ fix $d$.
Only $O(d+1)$ octaves can occur, since
$$
                  y\,2^{-d}\le x\le y\,2^{\sigma d}/3^d .
$$
The lower bound uses $\Phi z\le 2z$ for positive odd $z$.
Each such octave costs $O(2^{-c_0d})$ by the same bit count.
Summing over $d>D$ proves (4) for some $c>0$.

By the exact identity (4) of Sparse,
$$
    p_n(y)=
      \sum_{\substack{x\ \mathrm{odd},\ d\le n\\
                         \Phi^d x=y,\ m(x)\ge d}}
                       \frac{w_d(x)}x H_{n-d}(x).                 \tag{5}
$$
All terms are nonnegative. The part from $x\ge X$ is
$O(X^{-c})$ by (4), independently of $y,n$. The same holds
in the fixed-$y$ limit for $h(y)/y$, which uses $H$ in place
of $H_{n-d}$ and all $d$. This proves uniform boundedness.
In particular both $p_n(y)$ and $h(y)/y$ are $O(X^{-c})$ if
$y$ is on no forward odd path from a start $x<X$.

## 3. A positive sum at one lag

For a fixed escaping component and $n\ge0$, $j=n+k\ge0$,
the unrestricted word expansion gives exactly
$$
  w(y_{C,j})p_n(y_{C,j})=
       \sum_{\substack{x\ \mathrm{odd}\\\Phi^n x=y_{C,j}}}
                                       \frac{w(x)}x .
$$
Indeed each odd inverse path has weight $w_n(x)/x$ after
division by its odd endpoint, and
$w_n(x)w(\Phi^n x)=w(x)$. For fixed $k$ the sets on the right
increase with $n$ and exhaust the lag $k$ slice. Since
$w(y_{C,j})\to1$ as $j\to\infty$, we get
$$
                        M_C(k)=\lim_n p_n(y_{C,n+k}).             \tag{6}
$$
This is finite by §2. In (5) at that moving endpoint every
contributing $x$ has lag $j-d\ge k$. Thus (4) gives (2),
and hence $M_C(+\infty)=0$. Using the first-gap recursion
and absolute convergence on each slice,
$$
       M_C(k-1)=
          \sum_{x\in C,\ x\ \mathrm{odd},\ k(x)=k}
                         \frac{w(x)}x h_1(x).
$$
Subtract $M_C(k)$ and apply $h_1-1=\chi$ to get the first
identity of (1). Summing by Increments (2)–(3) now gives the
limit at minus infinity. This argument shows in particular
that the signed series in Increments (2) is absolutely
convergent for each *fixed* lag.

## 4. The uniform profile on rays

A second formula for (6) is
$$
 M_C(k)=\sum_{\substack{x\in C,\ x\ \mathrm{odd}\\m(x)=\infty,\ k(x)\ge k}}
             \frac{w(x)}x H_{k(x)-k}(x).                           \tag{7}
$$
To see this, take $j$ sufficiently large for any **fixed**
finite set of starts on $C$. Each has then reached $y_{C,j}$
at return count $j-k(x)$. A record of this length is possible
eventually precisely when $m(x)=\infty$. For $j=n+k$,
the remaining depth $n-(j-k(x))$ is $k(x)-k$. Also
$w_{j-k(x)}(x)\to w(x)$. In (5) the tail from $x\ge X$ is
$O(X^{-c})$ uniformly. The same bound passes to (7) by
nonnegativity, or directly by testing the first $\lfloor\log_2 x\rfloor$
bits on all infinite records and summing over octaves.
This proves (7). The comparison just made in fact gives
$$
      \sup_{n\ge0}\big|p_n(y_{C,j})-M_C(j-n)\big|
                    \longrightarrow0\qquad(j\to\infty)            \tag{8}
$$
for each fixed $C$. To check uniformity, first discard the tails,
then use the same finite list of starts for every $n$. Each
retained term either vanishes on both sides or uses exactly the
same bounded $H_{k(x)-(j-n)}(x)$ on both sides.

Along each fixed ray use (8) and Flux (3) for large $j$.
For bounded $j$ use $p_n(y)\to h(y)/y$ and (1). This proves
(3) on any fixed finite set of rays. For the remaining ones,
(2) and (4) permit discarding all components whose smallest
odd member exceeds $X$, at cost $O(X^{-c})$ in the supremum.
Only finitely many components remain. Outside their chosen rays,
the forward odd paths from starts below $X$ contain only finitely
many nonperiodic points, since each escape in a component
eventually merges with its reference and every other start
is eventually periodic. Use fixed-$y$ convergence on these
finitely many points, and (4) on the rest. Let $X$ grow.
This proves (3).

## 5. A probability law at every integer lag

There is a second exact normalization. On each fixed escaping
component put $a_C=\nu E_C$ and, for every $k\in\mathbb Z$, define
on odd members $x$ of lag $k$ the weights
$$
                 \pi_k(x)=\frac{h(x)w(x)}{a_C x}.
$$
They sum to one at each lag and satisfy $\Phi_*\pi_k=\pi_{k+1}$.
In fact the law at $k$ assigns mass tending to one to the
single state $y_{C,k}$ as $k\to+\infty$. All assertions are for
one component, with its chosen reference.

For a nonperiodic odd $y$ use the first-gap recursion
$$
             h(y)=\sum_{g\ge1:\,2^g y\equiv1\ (3)}
                           3\cdot2^{-g} h((2^g y-1)/3).          \tag{9}
$$
To justify passage to the infinite sum, iterate the even side
of Diagonal (10). The remainder after $r$ steps is
$2^{-r}h(2^r y)$. For even targets tending to infinity along
this special sequence it tends to zero. Indeed by Flux (4) its
value divided by $y$ is $\nu$ times the mean weighted visits to
$2^r y$. Since $y$ is nonperiodic these visits are unique.
The fixed-threshold comparison of Flux §3 shows that the
densities of their visiting sets tend to zero. Every fixed
ordinary trajectory hits at most finitely many of the $2^r y$,
since each such hit leads to $y$ by halving and a trajectory
has only finitely many steps before its sole possible visit to
$y$. Thus the comparison at a fixed large threshold suffices,
then let that threshold grow.

Using (9) and the exact identity
$w(z)/z=3\cdot2^{-g}w(y)/y$ for the odd predecessor
$z=(2^g y-1)/3$ gives consistency under $\Phi$. For $j\ge\max(k,0)$
the sum of $\pi_k$ over predecessors reaching $y_{C,j}$ in
$j-k$ returns is therefore $\pi_j(y_{C,j})$, by nonnegative
iteration. These predecessor sets increase to the whole slice.
By Flux (3), $\pi_j(y_{C,j})\to1$ as $j\to\infty$, proving
both claims.

This also identifies the weighted trit masses on each slice.
For
$$
      m_k=\sum_{x\in C,\ x\ \mathrm{odd},\ k(x)=k}
                                 \frac{w(x)}x\delta_x
$$
we have $\int h_n\,dm_k=M_C(k-n)$ by the finite first-gap
recursion. Thus $h_n m_k\to a_C\pi_k$ in sum norm at every
fixed lag, since the nonnegative weights converge at each
point and the masses converge by (1).

## Scope

[check_slices.py](check_slices.py) verifies the finite nesting
and weight identity used in (6), and the one-return integral
transfer on test functions $h_n$ with exact geometric tails.
The record and side formulas are finite identities as in
[Sparse](../coordinator/SPARSE.md), [Diagonal](DIAGONAL.md)
and [Increments](INCREMENTS.md). The tail bounds and limits
are written proofs. A moving positive profile can occur only
on an escape under these results. No contradiction from its
hypothetical existence has yet been obtained.
