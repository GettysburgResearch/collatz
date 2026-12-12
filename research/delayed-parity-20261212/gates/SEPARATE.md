# A positive first-merger coefficient for arbitrarily uneven grade gaps

**PROPOSED, SOURCE-QUALIFIED.** Fix \(d\ge2\). Take the \(d\) arms
\(3^{e_i}X+b_i\) of
[PR 233, VANDERMONDE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md)
with common binary Haar X, ordered nonnegative integer grades
\(e_1<\cdots<e_d\) and arbitrary signed integer offsets. Each
shortcut step \(T(x)=(3^a x+a)/2,\ a=x\bmod2\), adds a to that
arm's grade. For the first equality of **both** grade and state
of any pair write \(\tau\). Put
\[
 G=e_d-e_1,\quad r=\min_i(e_{i+1}-e_i),\quad
 V(g)=\prod_{i<j}|g_j-g_i|,\qquad
 H(s)=\lim_n\mathbb E_s[1_{\tau>n}V(g(n))].
\]
We use the existence and interpretation of H from the cited paper,
and its covariance and coupling inputs below. The result concerns
the common input distribution.

**Theorem.** There are constants \(r_d,A_d\) such that
for \(r\ge r_d\), uniformly in G and all offsets,
\[
 \boxed{\displaystyle H(s)\gg_d
         \frac{V(e)}{(1+\log(2+G)/r^2)^{A_d}} .}               \tag{1}
\]
In particular every such family has the exact first-merger
survival exponent \(d(d-1)/4\). For example this covers
\(X,3^{r}X,3^{M}X,3^{M+r}X\) for every \(M\ge2r,\ r\ge r_4\).
In [ALIAS](../probe/ALIAS.md), four arms with
\(r\asymp(\log G)^{1/3}\) satisfy \(H/V\ll(\log G)^{-1/6}\).
Thus (1) requires \(A_4\ge1/2\). For three arms
[TRIPLES](../probe/TRIPLES.md) has a sharper
classification. In four arms even absence of its exceptional
subtriples does not suffice for positivity. The pairs
\((X,3X+1)\) and \((3^M X+1,3^{M+1}X+4)\) force a first-step
merger because their lower parities are opposite, for any \(M\ge4\).

## 1. Correlation except at a multiple of a large power of two

Write \(\xi_i(t)=2a_i(t)-1\), \(R_{ij}(t)=\xi_i(t)\xi_j(t)\),
\(D_t=g_j(t)-g_i(t)\). Each sign is conditionally fair and
each product is predictable. For a fixed pair choose
\(J=\lfloor N^\delta\rfloor,\ M=2^J\), for a sufficiently small
constant \(\delta>0\). Uniformly over **all** initial grades
and offsets, outside probability \(O_A(N^{-A})\) for each fixed A,
\[
 \max_{n\le N}\left|\sum_{t<n:\ M\nmid D_t}R_{ij}(t)\right|
             \ll_A N^{1-\delta},\qquad
 \#\{t<N:M\mid D_t,\ R_{ij}(t)=-1\}\ll N^{1/2+\delta}.          \tag{2}
\]

Here are the changes to
[PR 233, RATES §1](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md).
At mixed steps the gap jumps by a fresh fair sign. The embedded
walk padded to N jumps visits each level at most \(N^{1/2+\delta}\)
times and stays within \(N^{1/2+\delta}\) of its starting point,
with the stated exceptional probability, by that proof. At most
one level in the accessible interval is a multiple of M. This
proves the second estimate. At any other level k,
\(\nu_2(3^{|k|}-1)\le J+2\). Each visit lasts \(O_A(N^\delta)\)
dates outside the same exceptional probability, since l consecutive
matches require equality of the states modulo \(2^l\) and the
unread slope ratio is \(3^k\).

Take \(L=\lfloor(\log_2 N)/4\rfloor\). At \(t\ge L\) condition
at \(t-L\), with both masks \(M\nmid D_{t-L},\ M\nmid D_t\).
The absolute conditional mean of the masked product is bounded
by \(1_{M\nmid D_{t-L}}B_L(3^{D_{t-L}})\) of RATES (2), since
the second mask depends only on the past and the two L-step counts.
By [WIENER (12)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md)
the complete-period mean is \(O(\rho^{2L})\) for some \(\rho<1\).
Covering the interval of visited levels by full periods of
length at most \(2^{L+1}\) and using the occupation bounds, the
sum of the majorants is \(O_A(N^{1+3\delta}\rho^{2L})\).
Take \(\delta<1/8\) small enough that \(\rho^{2L}\ll N^{-5\delta}\).
The centered partial sums on each class modulo \(L+1\) cost
\(O_A(N^{1/2+\delta})\) by the martingale maximal bound. Dropping
the first mask costs at most L times the second count in (2),
since there must have been a jump out of the distinguished level.
This proves (2).

## 2. Doubling the minimum gap with constant probability

Here and below r may be any sufficiently large **lower bound** on
all adjacent gaps. We prove that in \(N=\lfloor\rho_d r^2\rfloor\)
dates, with \(\rho_d>0\) a sufficiently small fixed number,
there is probability at least \(c_d>0\) of no grade tie, minimum
gap at least \(2r\) at the end and a change of at most \(C_d r\)
in each pairwise gap. There is no assumption (3).

Cut the circle of initial grade residues modulo M in the middle
of a largest empty arc (length at least \(M/d\)), and lift these
residues to one interval of length M. Add the true counts thereafter
to get lifted grades. No arm can cross the cut in N steps. Group
successive initial lifts transitively whenever their distance is less
than \(r/(4d)\). Groups have diameter less than \(r/4\) and are
separated by at least \(r/(4d)\). Give every arm in group j weight
\(w_i=(d+1)^j\), numbering the groups from zero in increasing order.

Change the probability law on the N bits by the density
\[
        L_N=\prod_{t<N}\left(1+\lambda\sum_i w_i\xi_i(t)\right),
                          \qquad \lambda=4r/N.
\]
Each factor is positive for large r with conditional mean one,
and \(\mathbb E L_N^2\le\exp(N\lambda^2(\sum_i w_i)^2)=O_d(1)\).
Thus (2) holds with probability \(1-o(1)\) under the new law.
The conditional mean of the i-th grade increment is now
\[
              \tfrac12+\tfrac\lambda2\sum_j w_j R_{ij}(t).
\]
Until the first equality of lifts from different groups, including
the step reaching it, multiples of M among pre-step differences
occur only within groups. Hence by (2) at every such prefix n
\[
 n w_i-O_d(N^{1-\delta})\ \le\
     \sum_{t<n}\sum_j w_j R_{ij}(t)
                \ \le\ ndw_i+O_d(N^{1-\delta}).
\]
The diagonal supplies \(nw_i\). Other within-group contributions
at multiples of M are nonnegative except for the jumps in (2).
For two arms in different groups the cumulative drift of their
lifted difference, higher minus lower, is therefore at least
\(\lambda n/2-o(r)\), by the weight ratio.

Under the new law each centered martingale fluctuation stays within
\(r/(32d)\) through N with joint probability at least \(3/4\)
by the bounded-increment maximal bound and small \(\rho_d\).
On this event and (2), distinct groups cannot have that first
equality. All intergroup differences increase by at least r
at the end. The changes in all pairwise differences are \(O_d(r)\)
by the bounded weights. Original adjacent gaps at most \(2N\)
are unchanged by the initial lift and necessarily span different
groups. Larger gaps stay above \(2r\) deterministically. Thus the
desired event has probability bounded below under the new law
and hence under Haar by Cauchy–Schwarz.

## 3. Doubling with a summable loss in Vandermonde weight

Suppose \(r^2\ge B(1+\log(2+G))\) for a sufficiently large
constant B depending on d. Use successive blocks numbered \(i\ge0\),
with \(r_i=2^i r,\ u_i=i+u_0,\ N_i=\lceil r_i^2u_i^4\rceil\)
for a large fixed integer \(u_0\) chosen before B. At the start
of each block retain only histories with no tie and minimum gap
at least \(r_i\). Write g for the grades on restarting, \(\sigma\)
for the first subsequent tie and \(r'\) for the minimum gap at
the end of this block. We will prove
\[
 \mathbb E[1_{\sigma>N_i,\ r'\ge2r_i}V(g(N_i))]
                      \ge(1-\epsilon_i)V(g),\qquad
 \epsilon_i\le1/2,\quad\sum_i\epsilon_i=O_d(1).                  \tag{3}
\]
The key here is uniformity in the ratios of gaps.

For independent Brownian motions killed on collision starting at
ordered positions x, the time-one density weighted by \(V(y)/V(x)\)
on ordered y has integral one and is bounded by
\[
          C_d\sum_\pi \prod_i\exp(-c_d|y_{\pi(i)}-x_i|^2).
                                                                    \tag{4}
\]
Indeed use the reflection determinant and harmonic identity of
VANDERMONDE (3). Group the x's transitively at distance less than
one. Within each group divide the determinant by its initial
Vandermonde by taking successive divided differences of rows.
The entries in each row are bounded by a constant times a Gaussian
centered at its original point, by the derivative bounds over the
group's bounded diameter. Expand in permutations. Each within-group
terminal gap is bounded by d plus the two displacements in that
term. For cross-group gaps divide by the initial gap, at least one,
to obtain the same bound. Absorb the resulting polynomials into
slightly wider Gaussians. This proves (4).

Apply this at scale \(\sqrt{N_i}\). Under the weighted Brownian law,
terminal minimum gap below \(3r_i\) costs \(O_d(u_i^{-2})\),
by integrating (4) over pairwise strips. Terminal displacement
above \(u_i\sqrt{N_i}\) costs \(O_d(\exp(-c_d u_i^2))\),
since the ordered matching minimizes maximum displacement on
the line. On the remaining event \(V(y)/V(g)\) in original units
is at most \(O_d(u_i^{3K})\) where \(K=d(d-1)/2\), by the minimum
initial gap.

Use [WIDE (1)–(2)](../probe/WIDE.md) on this block. For
\(f_i=(1+\log(2+\operatorname{range}(g)))/N_i\), it couples
the centered grades up to the first tie with independent
variance-rate \(1/4\) Brownian motions. Both the failure and
the probability of different survival decisions are \(O_d(f_i^\gamma)\)
for some \(\gamma>0\), with path error \(\sqrt{N_i}f_i^\gamma\).
Uniformly over histories,
\[
 f_i\ll_{u_0}\frac{1+\log(2+G)+\log r+i}{4^i r^2 u_i^4}
              \ll_{u_0} B^{-1/2}4^{-i},
\]
since the range increases by at most \(\sum_{j<i}N_j\). Hence
on successful comparison and the retained Brownian event, the
actual terminal minimum is at least \(2r_i\) and the relative
Vandermonde error is \(O_d(u_i^2 f_i^\gamma)\), taking B large.
Accounting also for the Brownian weight on failures, the loss is
\[
          O_d(u_i^{-2}+u_i^{3K} f_i^\gamma).
\]
First choose \(u_0\) large and then B sufficiently large to
obtain (3).

## 4. Iteration

Starting under the hypothesis of §3, apply (3) conditionally on
each good prefix. The product of retained fractions
is bounded below. The successful histories have no counted
merger. Take the limit defining H along the resulting deterministic
deadlines. This gives \(H(s)\gg_d V(e)\) in this regime.

Otherwise apply §2 on successive doublings until the prescribed
lower bound on the gaps reaches
\(2\sqrt{B(1+\log(2+G))}\) using the original G. The number of
blocks is \(O_d(1+\log(1+\log(2+G)/r^2))\). On simultaneous success let R
be the final lower bound. Each gap has changed by \(O_d(R)\), so
the new range is at most \(G+O_d(R)\) and satisfies the hypothesis
of §3 for large G. Moreover each final gap is at least a fixed
positive fraction of its original value, since it is also at
least R. Hence the new Vandermonde is \(\gg_d V(e)\). Multiply
the lower probabilities in §2 and use nonnegative harmonicity of H.
Taking \(r_d\) sufficiently large proves (1).

## 5. Fixed ordinary translates

The theorem also applies after any finite prefix reaching the
required gaps. Two examples with all starting grades zero are
\[
        X+(0,6,12,18),\qquad X+(0,12,16,17,18),
\]
where addition is componentwise. At the signed pilot \(X=-17\)
the first list starts at \((-17,-11,-5,1)\), the second at
\((-17,-5,-1,0,1)\). The first list has limiting odd frequencies
\((7/11,1,2/3,1/2)\), the second \((7/11,2/3,1,0,1/2)\).
Indeed \(-11\) reaches \(-1\) through \(-16\), and the short
cycles through \(-17,-5,-1,0,1\) are checked by direct iteration.
Thus all grade gaps eventually exceed \(r_d\), with no earlier
merger. A finite prefix is realized on the entire corresponding
binary cylinder. Nonnegative harmonicity gives positive initial H.

Consequently the fraction of **ordinary** \(2^n\le X<2^{n+1}\)
with no counted merger by date n is asymptotic to a strictly
positive constant times \(n^{-3}\) and \(n^{-5}\), respectively,
by VANDERMONDE (2). At that deadline the event is constant on
each cylinder modulo \(2^n\), since equal grades give equal
unread slopes. The asymptotic concerns a finite deadline only.
