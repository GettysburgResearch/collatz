# Binary filters on high paths and rational coefficients that can move

**Proposed written theorems.** Consider a positive odd Collatz segment
\[
             2^{a_i} x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
             X/R\le x_i\le X .                                     \tag{1}
\]
Take \(N\) launch dates \(0,\ldots,N-1\), with the additional
states specified below. All logs are binary. Fix \(R\ge1\), \(A>0\),
\(\epsilon>0\) and a positive integer J. Constants can depend on these
parameters.

Choose powers of two \(c_i\) with \(Y_i=c_ix_i\in[X,2X)\). Put
\[
 \begin{split}
 2^{b_i}Y_{i+1}&=3Y_i+c_i,\qquad B_{i,t}=\sum_{j<t} b_{i+j},\\
 \gamma&=\log 3,\qquad F_t=\lfloor t\gamma\rfloor,\\
 V_i&=\sum_{k<L} u_k\,2^{B_{i,k}-F_k} c_{i+k},\qquad
 u_0,\ldots,u_{L-1}\in\{0,1\},\\
 D_i(m)&=\sum_{s<m}3^{m-1-s}2^{B_{i,s}} V_{i+s}.
 \end{split}                                                       \tag{2}
\]
The same binary filter u is used at every date. On each interval
\([a,b)\) in a test, with \(m=b-a\), read **either** of
\[
             D_{i+a}(m)\bmod 3^m,\qquad
             D_{i+a}(m)\bmod 2^{F_m}.                              \tag{3}
\]
Allow any at most J disjoint nonempty intervals in
\([0,\lfloor A\log N\rfloor]\) with integer endpoints, mixing the two
types freely. Write M for the product of the moduli in a test.

**Theorem 1.** There are \(C,K>0\) such that for \(X\ge N^C\)
we may take
\[
                     L=\lceil K\log X\log N\rceil.
\]
Assume (1) through date \(N+L+\lfloor A\log N\rfloor\). Choose
the \(u_k\) by independent fair bits. As \(N\to\infty\), with
probability tending to one, **simultaneously** for every test,
every prescription of the residues and every interval P of consecutive
ranks among the first N folded values,
\[
  \boxed{\quad
  \#\{i\text{ of rank in P satisfying the prescription}\}
                    \le N^\epsilon \max(1, |P|/M).\quad}           \tag{4}
\]
This also holds for any predetermined list of at most \(N^2\) subsets
of the launches in place of the rank intervals. In particular for a
uniform launch in P of size \(N^\beta\), one such fixed filter gives
joint min-entropy at least
\[
       \min\left(\beta\log N,\ \gamma\sum_{[a,b)}(b-a)\right)
                     -\epsilon\log N-O(J).
\]
A height range such as \(X=2^{N^\theta}\) for \(0<\theta<1\)
needs just \(o(N)\) extra states for each fixed choice of parameters.
There is no restriction on \(\log X\) relative to N when the
extra segment is supplied.

**Theorem 2.** For a single interval in (3) and any **one** fixed
set P of launches, let \(\mathcal C\) be the collision probability
of the output for two independent uniform launches in P with the
same filter. Then
\[
               \mathbb E_u \mathcal C\ll M^{-1}+|P|^{-1} .        \tag{5}
\]
Here we require only that the odd states in (1) are distinct.
No large exponent C in \(X\ge N^C\) is needed, and K can be chosen
in terms of A and R alone. In particular a filter exists with
collision entropy at least \(\min(\log M,\log |P|)-O(1)\).
The proof of this second assertion uses no Diophantine
approximation input.

The comparison is with [PROJECTORS](PROJECTORS.md). Here the
unshifted coefficients \(u_k\) are bits and the control can hold
simultaneously on a large family of tests and subsets. The filter
length can be much larger than for the selected high differences
there. The measurement involves many dates. Its entropy does not
establish the same bound for the individual tags of (1).

## 1. A small set of forbidden lags for all rational coefficients

We need a variant of [FEW_SUMS §1](../waves/FEW_SUMS.md).
For a rational number use height \(\max(|p|,q)\) in reduced
form \(p/q,\ q>0\). Put
\(\lambda_t=3^t/2^{F_t}\), using the floor also at negative t.

**Lemma.** Fix \(k,D\ge1\) and \(\tau>0\). There is \(B>0\)
such that for every large N we can remove a set \(\mathcal E\)
of at most \(N^\tau\) nonzero integer lags in absolute value
between 1 and N. If \(i_1,\ldots,i_h\) are distinct in
\([0,N)\), \(1\le h\le k\), and no two have an absolute difference
in \(\mathcal E\), then
\[
         \left|\sum_{j=1}^h a_j\lambda_{i_j}\right|\ge N^{-B}       \tag{6}
\]
for **all** rational numbers \(a_j\) of height at most \(N^D\)
that are not all zero.

We give details of why the coefficients can vary, as the union
over coefficients in the fixed-weight estimate would be too costly.
Use induction on h, adding the exceptional lags for smaller h and
allowing a maximum of \(O_k(N^{\tau/2})\) before absorbing the
constant. At \(h=1\) use \(1\le\lambda_i<2\). Outside earlier
exceptional lags all proper nonempty sums, when the coefficients
are nonzero, have magnitude at least \(N^{-D'}\) for some fixed
\(D'\). Zero coefficients can be dropped.

Divide by \(\lambda_{i_1}\) and use the relative clock pairs
\[
        (p_j,q_j)=(i_j-i_1,F_{i_j}-F_{i_1}),\qquad
        \ell_j=\gamma p_j-q_j,\qquad 2\le j\le h,\qquad \ell_1=0.
\]
Here \(|\ell_j|\le1\). Consider the following **single closed set**,
with the coefficients included among its spatial coordinates,
\[
    |\ell_j|\le1,\qquad
         z=\sum_{j=1}^h a_j 2^{\ell_j}.                            \tag{7}
\]
It is definable in the polynomially bounded structure
\(\mathbb R_{\rm an}\). The restricted exponentials are evaluated
only on a compact interval. The rational point with coordinates
\((p_j,q_j), (a_j),0\) has height at most \(T=N^{D+2}\)
using the maximum of the individual heights. A larger fixed
power would also suffice. An exceptional sum smaller than \(N^{-B}\)
puts a point of (7) within \(N^{-B}\) of it.

Apply [Habegger, Theorem 10](https://arxiv.org/pdf/1608.04547#page=24)
with parameter dimension zero and rational degree one. As in
FEW_SUMS, choose the counting tolerance so the covering uses
\(O(N^{\tau/2})\) pieces, and then take B sufficiently large
so the distance to a covering piece is \(O(N^{-G})\), where
G can be any prescribed fixed constant. Use
\(G>D+D'+10+B_0\), where
\(\|l\gamma\|\gg |l|^{-B_0}\) is the
[Baker–Wüstholz estimate in FEW_SUMS](../waves/FEW_SUMS.md).
A point of the covering piece this close still has all proper
nonempty subsums nonzero since coefficients grow at most as \(N^D\).

On each piece so encountered all \(\ell_j\) are constant. Indeed
it is connected and open in a smooth real algebraic locus.
The coordinates \(a_j,z\) are algebraic functions in local
algebraic charts, just as the linear exponents are. Group the
exponents by constant differences, including z in the group
of zero as a coefficient. Distinct groups are linearly independent
over algebraic functions after factoring out their exponentials.
For clarity, restrict to a generic line in local coordinates on
which all nonconstant differences stay nonconstant as germs,
as in FEW_SUMS. Differentiating a minimal relation after division
by one term would give \(df/f=-dg\) with f a nonzero algebraic
germ and g nonconstant algebraic. On a compact smooth model
of the common function field this is impossible at a pole of g,
where the right side has pole order at least two and the left
at most one. Thus each group sums to zero separately. A group
away from zero would contradict the proper subsum test.
The zero-dimensional case is immediate.

By the finite-type estimate two different integer clock tuples
cannot be covered by this same piece. This counts the relative
clock tuples alone, regardless of how many coefficient choices
occur. Add their nonzero absolute index differences to
\(\mathcal E\). The induction proves (6).

For \(Y_i\) in (1) the same conclusion holds, with right hand
side \(XN^{-B}\), after enlarging B and requiring \(X\ge N^C\)
for sufficiently large C. Indeed
\[
       Y_i=2^{F_i-B_{0,i}}\lambda_i Y_0+O_R(N),\qquad
       B_{0,i}-F_i\in\{0,1,2\},                                    \tag{8}
\]
as follows below. Absorb the powers of two into the coefficient
heights before applying the lemma.

## 2. Two recurrences and bounded rational obstructions

We work on time spans at most \(N+L+\lfloor A\log N\rfloor\).
Since \(X\ge N^C\) in Theorem 1 and \(X\ge N\) by distinctness
in Theorem 2, \(L=o(X)\). For (8) only Theorem 1 is relevant.
On any span \(t=o(X)\), multiplying (1) gives
\[
 B_{i,t}=\left\lfloor \log(Y_i/X)+t\gamma+
           \sum_{s<t}\log(1+1/(3x_{i+s}))\right\rfloor .           \tag{9}
\]
Thus \(F_t\le B_{i,t}\le F_t+2\), \(b_i\in\{1,2\}\)
for large X and \(1\le c_i<2R\).
Put
\[
 Z_{i,k}=2^{B_{i,k}-F_k}Y_{i+k},\quad
 U_{i,k}=2^{B_{i,k}-F_k}c_{i+k},\qquad
 M_i=\sum_{k<L}u_k Z_{i,k}.
\]
In particular \(Z_{i,k}=\lambda_k Y_i+O_R(k)\) by (9)
and the product of the state multipliers. This proves (8).
The two relevant recurrences are
\[
 \begin{split}
   2^{b_i}Z_{i+1,k}&=3 Z_{i,k}+U_{i,k},\\
   2^{F_{k+1}-F_k} Z_{i,k+1}&=3 Z_{i,k}+U_{i,k}.                  \tag{10}
 \end{split}
\]
The first, from \(B_{i+1,k}-B_{i,k}=b_{i+k}-b_i\), yields
\[
         2^{B_{i,m}}M_{i+m}=3^m M_i+D_i(m).                       \tag{11}
\]
The second has **the same multiplier at every launch**.

For each interval \([a_l,b_l)\) write \(m_l=b_l-a_l\)
and let its modulus be \(M_l\). Use \(t_l=b_l\) in the
ternary case and \(t_l=a_l\) in the binary case. Study the
normalized output
\[
       W_{i,l}=2^{B_{i,t_l}-F_{t_l}} M_{i+t_l}\pmod {M_l}.          \tag{12}
\]
It is a function of the raw residue in (3) and a bounded number
of possible calendar offsets by (9) and (11). For trits,
\(D_{i+a_l}(m_l)\equiv 2^{B_{i+a_l,m_l}}M_{i+b_l}\pmod{3^{m_l}}\).
For bits the analogous multiplier on \(M_{i+a_l}\) is
\(-3^{m_l}\), a unit. Thus an occupancy bound for W costs at
most a fixed factor for the raw residues. So does a collision
bound, since subdividing each output into at most D parts reduces
the sum of squares of the probabilities by at most a factor D,
and regrouping parts can only increase it.

We record a finite observation. Fix dimension d and constant H
and write \(h_k=F_{k+1}-F_k\). Let integer vectors \(z_k\)
satisfy
\[
     2^{h_k}z_{k+1}=3z_k+e_k,\qquad
     |z_k|_\infty\le HX,\quad |e_k|_\infty\le H .                 \tag{13}
\]
Let \(\theta\in[0,1)^d\) have a common denominator at most
\(N^{D_0}\), for a fixed \(D_0\). For sufficiently small
\(\eta>0\) depending only on d and H, on any interval of at
least \(K_0\log X\) consecutive indices satisfying
\[
                          \|\theta\cdot z_k\|<\eta,               \tag{14}
\]
there is an r in a **fixed finite set** of rational vectors
depending only on d and H such that, with the signed nearest
residues \(w_k\in(-\eta,\eta)\),
\[
                  w_k=(\theta-r)\cdot z_k                        \tag{15}
\]
throughout that interval. Here \(K_0\) need only depend on the
fixed data, and \(X\ge N\).

Indeed on consecutive good indices
\[
         2^{h_k}w_{k+1}=3w_k+\theta\cdot e_k-n_k,\qquad
                n_k\in\mathbb Z,\quad |\theta\cdot e_k-n_k|\le7\eta .
\]
All possible equations \(r\cdot e_k=n_k\) come from a finite
list. Every inconsistent subset has a positive maximum-residual
lower bound on the compact cube \([0,1]^d\). Choose \(\eta\)
to exclude all these subsets and fix one rational solution for
each consistent subset by elimination. No full-rank condition
is necessary. Now \(v_k=w_k-(\theta-r)\cdot z_k\) obeys
\(2^{h_k}v_{k+1}=3v_k\). Clearing the denominators gives
integers bounded by \(O(N^{D_0}X)\). At the first index these
are divisible by at least \(2^{l-1}\) on a stretch of length l.
A large enough \(K_0\) forces zero, proving (15).

## 3. Joint residue bounds on a separated list

Fix an integer h, to be taken large but independent of N.
For h launches \(i_j\) form a vector (13) with coordinates
\[
       z_{j,l,k}=2^{B_{i_j,t_l}-F_{t_l}} Z_{i_j+t_l,k}.
\]
We use (10), so d is at most \(hJ\) and H depends only on R.
These vectors are exactly the coefficients of the binary filter
in (12) before reduction. If the test is nonempty, let
\(\theta_{j,l}=v_{j,l}/M_l,\ 0\le v_{j,l}<M_l\), be any
frequency of the joint finite group. The common denominator
is at most \(M\le N^{\gamma A}\).
By independence its Fourier coefficient has absolute value
\[
                \prod_{k<L}|\cos(\pi\theta\cdot z_k)|.             \tag{16}
\]
If there is no stretch of length \(\lceil K_0\log X\rceil\)
as in (14), disjoint blocks of this length each contribute
at most \(\cos(\pi\eta)<1\). Choose K large enough that
(16) is then below \(N^{-\gamma A h-2}\).

On a long good stretch take r from (15). We have
\[
 z_{j,l,k}=\lambda_{t_l}\lambda_k Y_{i_j}
                           +O_R(L+A\log N).
\]
It follows that
\[
    \left|\sum_j G_jY_{i_j}\right|\ll L+A\log N,\qquad
    G_j=\sum_l(\theta_{j,l}-r_{j,l})\lambda_{t_l}.                  \tag{17}
\]
All \(G_j\) have rational height at most \(N^D\) for fixed D
depending only on h, J, R and A. This uses the bounded list of
rational vectors and \(t_l\le A\log N\). Use (6)–(8) with
these parameters and a small \(\tau>0\). For any h distinct
launches avoiding the resulting forbidden differences, (17)
forces \(G_j=0\) for every j. Here C is taken sufficiently large
that \(XN^{-B}\gg \log X\log N\) with ratio tending to infinity,
uniformly for \(X\ge N^C\).

For each fixed r the equations \(G_j=0\) allow **at most one**
frequency. Indeed subtract two solutions for one j. Write the
differences of the numerators as \(d_l\), so \(|d_l|<M_l\).
The resulting rational equation is
\[
     \sum_l \frac{d_l\,3^{a_l}}{2^{E_l}}=0,\qquad
     E_l=
     \begin{cases}
       F_{b_l}&\text{trits},\\
       F_{a_l}+F_{m_l}&\text{bits}.
     \end{cases}                                                 \tag{18}
\]
Order the intervals by time. After removing the initial power
of three and clearing powers of two, disjointness forces
\(3^{m_1}\mid d_1\). Since \(M_1\le3^{m_1}\), it is zero.
Iterate. This argument also allows coincident observation times
\(t_l\) at adjacent endpoints.

There are only \(O(1)\) exceptional frequencies. Fourier inversion
and (16) therefore give
\[
   \Pr_u\{\text{any prescribed values of W at all h launches}\}
                      \ll M^{-h}.                               \tag{19}
\]
Multiplying by a constant for calendar choices gives (19) for
the raw outputs as well. Empty tests are automatic.

## 4. Simultaneous occupancy

Take \(\tau=\epsilon/4\) and choose h so large that
\(h\epsilon/2>\gamma A+5\). For a set P of size p and one
prescribed output, let S count ordered h-tuples in P with
pairwise different dates avoiding the forbidden lags, all attaining
this output. By (19), \(\mathbb E_u S\ll(p/M)^h\).
If the occupancy exceeds \(Q=N^\epsilon\max(1,p/M)\), greedy
choice gives \(S\ge(Q/2)^h\) for large N. Each previous date
forbids at most \(1+2N^\tau\) choices. Thus this event has
probability \(O_h(N^{-h\epsilon})\). Take a union bound over the
at most \(N^{\gamma A}\) prescriptions per test, the
\(O_{J,A}((1+\log N)^{2J})\) tests, and the specified family
of subsets. This proves (4).

## 5. The pair estimate with just distinctness

Take one observation time t and modulus M as in (12), and
two different launches i,j. Put
\[
 z_{i,k}=2^{B_{i,t}-F_t} Z_{i+t,k},\qquad
 d_k=z_{i,k}-z_{j,k}.
\]
The \(z_{i,k}\) for fixed k are distinct integers as i varies,
since their odd parts are the distinct \(x_{i+t+k}\). In
particular \(d_k\ne0\). They have the common recurrence (10),
so \(d_k\) satisfies (13) in dimension one with a fixed H.
For each pair let \(D_{ij}\) be the \(\lceil L/4\rceil\)-th
smallest of the positive \(|d_k|\), counted with multiplicity.

Consider the frequency \(\theta=v/M\) for the output difference.
If (14) fails on \(C_1\log N\) or more dates, choose \(C_1\)
large enough that (16) with \(z_k=d_k\) is below \(N^{-2}\).
Otherwise remove all failing dates and every good run shorter
than \(\lceil K_0\log X\rceil\). At most
\[
      C_1\log N+(C_1\log N+1)\lceil K_0\log X\rceil
\]
dates are removed, below \(L/4\) if K is chosen sufficiently
large. On each remaining run use (15), and let
\(\Delta(\theta)\) be the distance from \(\theta\) to the finite
list of r there, taking the whole fixed list even if some of
its members are unused. At least \(L/2\) retained indices have
\(|d_k|\ge D_{ij}\). On them
\[
          \|\theta d_k\|=|\theta-r|\,|d_k|
                             \ge \Delta(\theta) D_{ij}.
\]
Using \(|\cos(\pi v)|\le\exp(-2\|v\|^2)\) bounds (16)
by \(\exp(-L D_{ij}^2\Delta(\theta)^2)\).
The average over \(v=0,\ldots,M-1\) is
\(O(1/M+1/(\sqrt L D_{ij}))\). Indeed sum the Gaussian once
about each possible center, bounding the tails by integrals.
Hence the pair collision probability for W is at most
\[
                   N^{-2}+O(1/M+1/(\sqrt L D_{ij})).
\]

Since at least \(L/4\) indices have \(|d_k|\le D_{ij}\),
\[
  \sum_{\substack{i,j\in P\\i\ne j}}D_{ij}^{-1}
    \le \frac4L\sum_{k<L}\sum_{\substack{i,j\in P\\i\ne j}}
               \frac1{|z_{i,k}-z_{j,k}|}\ll |P|\log(2|P|).
\]
For fixed i,k, distinct integers allow at most two neighbors
at each positive integer distance. Now \(\sqrt L\gg\log N\),
so averaging over pairs including the diagonal proves (5)
after the calendar comparison in §2.


## Scope of checks

[Filters.lean](Filters.lean) verifies the defect recurrence and exact
elimination in (15) after clearing denominators, and injectivity
in (18) after clearing powers of two. Run
`lean -DwarningAsError=true Filters.lean` under Lean 4.36.0
with Mathlib. Both printed theorems report only propext,
Classical.choice and Quot.sound.

The command `python3 -OB check_filters.py`
replays [integer controls](check_filters.py) on both clocks
in (10), 301,056 finite carry windows for (11)–(12), 315,753
frequencies over all 2,131 mixed tests through six dates, and
11,242 homogeneous comparisons. The finite inputs do not establish
the asymptotic hypotheses. The definable-set input, Fourier analysis
and probabilistic argument are on paper. Neither theorem excludes
a positive cycle or an escape.
