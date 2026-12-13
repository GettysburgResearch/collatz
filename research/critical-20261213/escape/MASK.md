# A limit on using only exceptional dates

**Proposed written obstruction.** In GRID a clean interval after $n$
contains no exceptional date. The theorem below obstructs finding
large clean minors by allowing arbitrary row and column positions,
even if one measures total clean length by a minimum over permutations.
The result is about supports alone. It does not realize the support
by an integer trajectory.

Fix $0<c<1$. There is one $H\subset\mathbb N_{>0}$ with
$$
                     |H\cap[1,N]|=O_c(\log^2(2N))
$$
for which the following holds at every integer $N\ge1$. Let $Y_0,\ldots,Y_N$
be real numbers with $Y_h=\beta Y_{h-1}$ at every $h\notin H$, $h\ge1$,
where $\beta>0$ is fixed. Choose arbitrary nonnegative integer row
and column positions $a_i,b_j$, $1\le i,j\le k$, with all
$a_i+b_j\le N$. Let
$$
 D_{ij}=\max\{d\in\mathbb Z_{\ge0}: a_i+b_j+d\le N,\quad
                    H\cap(a_i+b_j,a_i+b_j+d]=\varnothing\}.
$$
Then
$$
    \det(Y_{a_i+b_j})\ne0
       \quad\Longrightarrow\quad
             \min_{\pi\in S_k}\sum_i D_{i,\pi(i)} < cN.           \tag{1}
$$
In particular no nonsingular minor can have a common clean length
$D$ with $kD\ge cN$.

## 1. A sparse set meeting all large sums

We construct $H$ meeting $A+B$ whenever $A,B$ are finite sets of
integers with $A+B\subset[1,N]$ and $|A|,|B|\ge cN/2$.
For every dyadic $M$ choose a multiset of $O_c(\log(2M))$ dates
from $[1,M]$ whose normalized exponential sums at every nonzero
frequency modulo $M$ have modulus less than $c/4$.
Such multisets exist by independent uniform choices and Hoeffding's
inequality applied to the real and imaginary parts, then a union
bound over the frequencies. For all sufficiently large $M$ we can
also require all dates to exceed $\sqrt M$. This fails with
probability $O_c(\log(2M)/\sqrt M)$, while the Fourier condition
can be arranged with probability tending to one. Use the full set
at finitely many initial scales if necessary.

Let $H$ be the union of the supports. Only scales through $N^2$
and finitely many initial scales can contribute up to $N$, giving
the asserted counting bound. For the hitting property choose the
least dyadic $M\ge N$. The sets $A,B$ each inject modulo $M$,
since $A+B\subset[1,N]$. Their densities $u,v$ modulo $M$ are at
least $c/4$. By Fourier inversion, Parseval and Cauchy–Schwarz, the
average over the multiset of the normalized convolution $1_A*1_B$
is at least
$$
                      uv-\epsilon\sqrt{uv}>0,
$$
where $\epsilon<c/4$ bounds the nonzero Fourier coefficients of
the uniform probability on the multiset. Some date of $H$ thus
belongs to $A+B$ modulo $M$, hence as ordinary integers.

## 2. From a nonsingular minor to two large sets

Suppose (1) fails for a nonsingular minor. Order both lists
increasingly, which is strict by nonsingularity. Write
$g_i=a_{i+1}-a_i$ for $i<k$, $g_k=N-a_k$, and similarly
$f_j=b_{j+1}-b_j$ for $j<k$, $f_k=N-b_k$.

Replace row $i$ by row $i+1$ minus $\beta^{g_i}$ times row $i$,
in ascending order for $1\le i<k$, leaving the last row unchanged.
This preserves nonsingularity. A changed entry is zero whenever
$D_{ij}\ge g_i$. The determinant expansion therefore gives a
permutation $\pi$ with
$$
            D_{i,\pi(i)}\le g_i \qquad (1\le i\le k),
$$
where the final row uses $D_{kj}\le N-a_k$. Applying the analogous
column argument to the original matrix gives a permutation $\rho$
with $D_{\rho(j),j}\le f_j$ for every $j$.

By the finite assignment problem duality theorem, choose real
$u_i,v_j$ with
$$
 u_i+v_j\le D_{ij},\qquad
 W=\sum_i u_i+\sum_j v_j
      =\min_{\sigma\in S_k}\sum_i D_{i,\sigma(i)}\ge cN.
$$
Use $s_+=\max(s,0)$. Choose $t\in\mathbb R$ with
$$
           \sum_i(u_i-t)_+-\sum_j(-v_j-t)_+=W/2.
$$
This is possible by continuity since the left side is $W$ for
sufficiently negative $t$ and zero for sufficiently positive $t$.
Subtracting from $W$ also gives
$$
           \sum_j(v_j+t)_+-\sum_i(t-u_i)_+=W/2 .
$$
Put
$$
 R_i=\min(g_i,(u_i-t)_+),\qquad
 S_j=\min(f_j,(v_j+t)_+).
$$
Indeed $(u_i-t)_+-(-v_{\pi(i)}-t)_+$ is bounded above both by
$(u_i-t)_+$ and by $(u_i+v_{\pi(i)})_+\le g_i$. Summing and using
the column permutation for the second formula gives
$\sum_i R_i,\sum_j S_j\ge W/2$.

Form sets of integers
$$
 A=\bigcup_{R_i>0}(a_i+[0,\lceil R_i\rceil-1]),\qquad
 B=\bigcup_{S_j>0}(b_j+[1,\lceil S_j\rceil]).
$$
The intervals within each union are disjoint by the gap bounds,
so $|A|,|B|\ge W/2\ge cN/2$. For a positive pair of widths,
$$
 \lceil R_i\rceil+\lceil S_j\rceil-1
      \le \lceil R_i+S_j\rceil\le D_{ij}
$$
because $R_i+S_j\le u_i+v_j$. Thus $A+B\subset[1,N]$ avoids $H$,
contradicting §1. This proves (1).
