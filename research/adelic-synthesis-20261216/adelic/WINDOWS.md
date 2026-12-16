# A common determinant profile for a single odd track

This is a finite calculation. It uses a track as the **coefficients** of a family of linear forms. The independent probe inputs required by the simultaneous comparison paper are separate variables. No assertion of independence of orbit states is needed.

## Source and scope

Read [OpenAI, Simultaneous adelic comparison and arithmetic tensor geometry, 14 December 2026](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex) at blob `440a38e44279db31aef0cc1d03dd94debf1e7a81`. Relevant passages include the [simultaneous law](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L215-L237), [linear forms with positive-valuation minors](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L8279-L8323), and [geometric limit](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L8485-L8517).

The following arithmetical identities have elementary proofs. Only their interpretation as *actual window capacities* uses the linear readings proposition of that preprint as an external hypothesis. In particular the real angle of a Collatz iterate is a different variable from the radius in that paper.

## Two coordinate systems and two anchors

Take any finite track of positive odd integers
$$
2^{a_i}x_{i+1}=3x_i+1,\qquad T_i=\sum_{k<i}a_k.
$$
Use arbitrary dates $0\le i\le n$ and the two extra labels $O,I$. Write
$$
(A_i,B_i)=(3^i,2^{T_i}x_i),\quad
(A_O,B_O)=(1,0),\quad(A_I,B_I)=(0,1).
$$
The real slopes are strictly increasing. In fact
$$
z_i=B_i/A_i=x_0+\sum_{k<i}2^{T_k}/3^{k+1}.
$$
Their logarithmic phases differ from those of the ordinary odd states by $-i\log_2 3$ modulo one. For $i<j$ define
$$
C_{ij}=\sum_{i\le k<j}3^{j-1-k}2^{T_k-T_i}.
$$
The absolute two-row determinants $D$ satisfy
$$
 D_{ij}=3^i2^{T_i} C_{ij},\quad D_{Oi}=2^{T_i}x_i,
 \quad D_{iI}=3^i,\quad D_{OI}=1.                     \tag{1}
$$
Every $C_{ij}$ is coprime to six by its first and last terms. These formulas follow by expanding $A_i A_j(z_j-z_i)$ and the two anchor determinants. In particular every date has a different projective direction, even on a repeated cycle.

For a set $S$ of $m\ge2$ labels use the square integer matrix $V$ with rows
$$
        (A_i^{m-1-k} B_i^k)_{0\le k<m},\qquad i\in S .
$$
Its absolute determinant is $\prod_{\{i,j\}\subset S}D_{ij}$. Divide each finite row by $A_i^{m-1}$ and use the ordinary Vandermonde determinant, expanding on row $I$ first if present.

## Full profile, including every prime power

Write $d_{p,1}\le\cdots\le d_{p,m}$ for the prime valuations of the Smith factors of $V$. They can be computed **without** forming $V$:
$$
 \sum_{j\le k}d_{p,j}=\min_{R\subset S,\ |R|=k}
                       \sum_{\{i,j\}\subset R}v_p(D_{ij}).         \tag{2}
$$
Indeed every $k$-row minor on $R$ is divisible by the product of brackets on $R$. As a polynomial in independent coordinate pairs the minor vanishes when any two rows are proportional. Each bracket is primitive irreducible, and distinct brackets are nonassociate in the integer polynomial ring. This proves the divisibility. To see sharpness choose a homogeneous polynomial $L$ of degree $m-k$ whose value on each of those rows is a unit. Such an $L$ need not exist over the base residue field. Work over the unramified extension with residue cardinality greater than $k$, choose a linear form avoiding those $k$ directions, and raise it to the required degree. Every coordinate pair is primitive at $p$, since $x_i$ is a unit at three for $i\ge1$. The $k$ columns of degree $k-1$ multiplied by $L$ are integral linear combinations of the old columns. Their determinant on $R$ attains the stated valuation. Cauchy–Binet gives the reverse bound for the old columns, whose valuations are unchanged under the extension. The determinantal divisor formula for Smith form now gives (2).

At radius $r$ in a band $[l,u)$ take all $m$ form heights equal to $h\ge0$ and the $m$ coordinate heights equal to zero. Normalize rescaled valuations by $k(p)=\log p$ using natural logarithms. The determinant maximum in the source, with the coordinate rows adjoined, is exactly
$$
 P_p(r,h)=\max_{0\le k\le m}\left(kh-\frac{\log p}{r}\sum_{j\le k}d_{p,j}\right)
 =\sum_{j=1}^m(h-d_{p,j}\log(p)/r)_+.                           \tag{3}
$$
Choosing $k$ non-coordinate rows and $m-k$ coordinate rows is precisely choosing a minor of size $k$. At trivial valuation the maximum is $mh$. For fresh independent residue inputs of the same sector, each of field size at least $u/l$, the source's linear readings proposition identifies the integral of (3) against $d\omega\,dr/r$ with the joint increment. This statement uses the preprint's local limits for each fixed matrix and band, before varying $m$. We make no interchange of the orbit-length and local limits.

## Exact loss and where the starting integer enters

Let $D_p(t)=m t-P_p(1,t)$, so that $r(mh-P_p(r,h))=D_p(rh)$. For every $t\ge0$,
$$
   D_p(t)=\sum_j\min(t,d_{p,j}\log p).
$$
At saturation the sum over all primes gives the *exact* log determinant, by the integer product formula. After removing two and three, (1) gives
$$
 \sum_{p>3}D_p(\infty)
    =\sum_{i<j\in S\text{ dates}}\log C_{ij}
       +\mathbf 1_{O\in S}\sum_{i\in S\text{ dates}}\log (x_i)_{(6')}.       \tag{4}
$$
Here $(x)_{(6')}$ removes all factors of two and three. In the absence of $O$, **the whole profile** at every radius at every prime is determined by the finite valuation word, by (1)–(3). The saturation discrepancy between profiles with and without $O$ is exactly the sum of the log core heights. Comparing the two matrices does not justify subtracting inequality upper bounds. Equation (4) is an equality.

Thus a high-rank reading, even with truncation at intermediate valuations, can totally miss ordinary extraction. Every positive odd valuation word can be lifted for finitely many steps, by solving the final oddness congruence modulo $2^{T_n+1}$ and reading the equations backwards modulo successive powers of two. Distinguishing *small* lifts requires an anchor or an additional constraint. With $O$ retained, measuring all depths recovers standard height. A proof by this route needs a genuinely independent lower estimate at intermediate depths or a constraint on the anchored increments as the word grows. No such estimate proving descent is asserted here.
