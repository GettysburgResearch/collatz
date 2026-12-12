# A strict improvement in the polynomial obstruction on one trajectory

**PROPOSED theorem and written proof.** This concerns the actual
orbit of a fixed positive integer. It strengthens the large-O
estimate of [PR 230, DEFECT (1)](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/sparse/DEFECT.md)
to little-oh for fixed polynomials and certain moving ones. A local
Subspace Theorem argument is the new input. The algebraicity
condition in the escape consequence is open.

Start at a positive odd integer x and follow its odd states
\(x_j\), writing
\[
 2^{1+u_j} x_{j+1}=3x_j+1,\quad
 r_n=\sum_{j<n}u_j,\quad s_n=\#\{j<n:u_j>0\},\quad
 B_n=\frac{2^{n+r_n}}{3^n}(x_n+1).
\]
Thus \(r_n\) counts even shortcut departures. Both counts tend
to infinity, since an all-odd tail would imply
\(2^k\mid x_j+1\) for all k at some fixed j.
Write \(q=2/3\) and use natural logarithms.

For any fixed integer polynomial f of degree \(d\ge1\),
\[
 \boxed{\displaystyle
    \min\big(n,\log^+(1/|f(B_n)|)\big)
                       =o\big(r_n s_n^{d+1}\big).}               \tag{1}
\]
Allow infinity inside the minimum at a zero. More generally take
polynomials \(f_n\) of fixed degree d with heights \(H_n\)
and leading coefficients \(l_n\). The same conclusion holds
with \(r_n\) on the right replaced by
\(W_n=r_n+\log(2H_n)\), provided
\(\log|l_n|=o(W_n)\). This includes all monic choices.

In particular suppose an odd orbit has
\(\liminf_{j\to\infty}j^{-1}\log x_j>0\). Its real corrected
height
\[
                \xi=x\prod_{j\ge0}(1+1/(3x_j))
\]
is finite. If \(\xi\) is algebraic of degree d, necessarily
\[
               \frac{r_n s_n^{d+1}}{n}\to\infty,
         \qquad \frac{r_n}{n^{1/(d+2)}}\to\infty .              \tag{2}
\]
Indeed truncation before j=n gives \(2^{n+r_n}x_n/3^n\).
The omitted product and the factor \(1+1/x_n\) differ from
one by exponentially small amounts. Apply (1) to a minimal
polynomial, then use \(s_n\le r_n\). Thus even a subsequence
with \(r_n=O(n^{1/(d+2)})\) excludes degree d at such growth.
No assertion is made that the corrected height must be algebraic.

## 1. Local recurrence

Here is the needed lemma. Fix K, a positive constant C, and
\(0<\beta<\tfrac12\log(3/2)\). There cannot be arbitrarily
large lengths L with nonzero integers \(z_0,\ldots,z_L\)
satisfying
\[
 |z_i|\le e^{\beta L},\quad
 2z_i=3z_{i-1}+2g_i,\quad
             g_i=\sum_{j:t_j=i} c_j2^{m_j}\quad(1\le i\le L)
\]
where the **entire** list has at most K terms,
\(1\le t_j\le L,\ 0\le m_j\le CL\) are integers and the
nonzero integer coefficients have
\(\max_j\log |c_j|=o(L)\).
Signs and repeated positions are allowed.

Suppose otherwise along a sequence. Choose an integer
\(0\le b\le L/2\) with a vacant interval of length at least
\(\epsilon_K L\) immediately after b, where
\(\epsilon_K>0\) is fixed. This is possible by dividing the
first half into K+1 disjoint intervals. Expand
\[
 2^{L-b} z_L = 3^{L-b} z_b+
            \sum_{j:t_j>b} c_j2^{m_j+t_j-b}3^{L-t_j}.            \tag{3}
\]
The first term \(Y_0=3^{L-b}z_b\) is nonzero.
Pass to subsequences fixing the number of remaining terms and
the limits of b/L and all exponent pairs divided by L. Group
terms with common limiting pair \((a,h)\), discarding vanishing
groups and fixing the survivors along another subsequence.
Each surviving group Y has
\[
 v_2(Y)=aL+o(L),\qquad v_3(Y)=hL+o(L),\qquad
            |Y|_\infty |Y|_2 |Y|_3\le e^{o(L)} .               \tag{4}
\]
Indeed remove the minimum powers of each prime in the group.
The remaining nonzero integer has size at most \(e^{o(L)}\).
Every h is smaller than the limiting \((L-b)/L\) by at least
\(\epsilon_K\).

If no group survives then (3) violates the size bound on
\(z_L\). Otherwise use the rational Subspace Theorem at
infinity, two and three in the form of
[SPARSE §2](SPARSE.md). Use the coordinate forms on \(Y_0\)
and the surviving groups, replacing just the first real form
by the sum. By (3)–(4) their product of absolute values is at
most
\[
               (2/3)^{L-b}e^{\beta L+o(L)}.
\]
All coordinates have at most exponential size in L. There is
therefore a fixed rational dependence on a subsequence.
Clear its denominators.

Among participating groups other than \(Y_0\), take the
smallest h. There must be such a group since \(Y_0\ne0\).
A unique group there is impossible by 3-order. If several
groups occur there, their a values are distinct. Their weighted
sum in the relation has 3-order at least \((h+\epsilon)L\)
for some fixed positive \(\epsilon\), because all other terms
including \(Y_0\) have that property. Apply the Subspace
Theorem **again**, this time just to the groups at this h.
Replace one 3-adic coordinate form by their indicated weighted
sum, keeping independent systems. By (4) the product gains
a factor \(3^{-\epsilon L+o(L)}\). We obtain a rational
dependence among these groups, impossible by their distinct
limiting 2-orders. This proves the lemma. The second step
avoids treating multiple terms near the same position as a
single coefficient of small height.

## 2. Building the recurrence on an ordinary orbit

Fix n and suppress subscripts on f,H,W,r,s. Use
\[
 a_0=x+1,\qquad a_j=2^{r_j}-2^{r_{j-1}}\ (1\le j\le n),
               \qquad F(X)=\sum_{j=0}^n a_j X^j .
\]
One odd step gives \(B_j-B_{j-1}=q^j a_j\).
Thus \(B_n=F(q)\), and the support A of F has size s+1.
Its coefficient sum is \(x+2^r\). Choose the sign of f so
the leading term is positive and put
\[
       G(X)=F(X)f(F(X))=\sum g_j X^j,\qquad
       M=(d+1)H(x+2^r)^{d+1}.
\]
Then \(\sum|g_j|\le M\), \(\log(1+M)=O_{x,d}(W)\),
and \(G(q)\in 2^n\mathbb Z_{(2)}\) by the factor F. Here
\(\mathbb Z_{(2)}\) means rationals with odd denominator.

Suppose \(|G(q)|\le q^N\) with \(0\le N\le n\).
For \(0\le k\le N\) define
\[
               z_k=q^{-k}\sum_{j\le k}g_j q^j .
\]
The partial sum is divisible by \(2^k\) over odd denominators,
and \(z_k\) has denominator dividing \(2^k\), so it is an
integer. The remaining terms and the bound on \(G(q)\) give
\(|z_k|\le 1+M\). Also \(2z_k=3z_{k-1}+2g_k\).

Between consecutive positions a,b of
\(\{0,N\}\cup(dA\cap[0,N])\), with dA denoting sums of
d members of A, only the leading term \(l F^{d+1}\)
contributes. In particular all \(g_k\) there are nonnegative.
For \(h=b-a\) larger than a fixed constant depending on x,
a positive term occurs at \(a+v\) with \(h/8<v\le h/2\).
Indeed \(a\in dA\). If A were empty in that range for v,
then for \(i=\lfloor h/8\rfloor,\ k=\lfloor h/2\rfloor-i\)
one would have \(2^k(x_{i+k}+1)=3^k(x_i+1)\). This forces
\(2^k\le x_i+1\le2^i(x+1)\), impossible for large h.
As \(a+v\notin dA\), the asserted term is positive.

Consequently a contiguous portion of at least \(h/8-O(1)\)
indices in this gap has nonzero z throughout. If no zero
occurs before the specified positive term, take the first
portion. Otherwise nonnegative forcing there and the positive
term make all subsequent z strictly positive through \(b-1\).

## 3. Counting the windows

Choose \(L=\lceil C_{x,d}W\rceil\) with fixed constant large
enough that \(1+M\le e^{\beta L}\) for a permitted \(\beta\).
Partition the nonvanishing portion of each large gap into
successive windows of L steps, losing fewer than L steps at
its end. Windows can share their endpoint z but use disjoint
sets of forcing positions.

At leading-term positions expand each factor \(a_j\) with
\(j>0\) into its two signed powers of two. This gives at
most \(2^{d+1}(s+1)^{d+1}\) terms over all windows, with
exponents at most \((d+1)r\), and individual coefficients
of magnitude at most \(|l|(x+1)^{d+1}\). The latter have
logarithms \(o(L)\) under the hypothesis. The local lemma
shows that for every fixed K, every window contains more
than K terms once n is sufficiently large. There are at most
\((s+1)^d+1\) gaps. Therefore
\[
          N\ll_d L\big((s+1)^d+1+(s+1)^{d+1}/K\big)
\]
for all sufficiently large n, with implicit constant independent
of K. First letting n and then K tend to infinity gives
\(N=o(Ws^{d+1})\). Finally take the largest eligible N
when \(|G(q)|\le1\). Since \(G(q)=B_n f(B_n)\) and
\(0<B_n\le x+2^r\), passing from G to f costs only
\(O_x(W)\), also when \(|G(q)|>1\). This proves (1)
and its moving-polynomial version.
