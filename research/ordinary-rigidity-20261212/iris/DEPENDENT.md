# Sparse real convolution with dependent inputs

This extends the proposed [SPARSE](../noether/SPARSE.md) lemma.
It uses that note's two marginal estimates (3)–(5), whose proofs
require no relation between the two laws. All entropies here are
in bits. In particular \(H_N(V)=H(\lfloor 2^N V\rfloor)\).

Let \(X,Y\) be jointly distributed bounded reals, \(Z=X+Y\), with
Y in an interval of length at most two. Assume the marginal
representation (1) of SPARSE for X at precision N, with expected
nonzero count K. For any fixed shift s write
\(X_j=\lfloor 2^j(X-s)\rfloor\). For each coarse cell \(i\) of
positive mass put
\[
 h_{j,m}(i)= H(X_{j+m}\mid X_j=i),\qquad
 U=\sum_{j=0}^{N-m}\Pr(h_{j,m}(X_j)\ge m-\tau).
\]
Use an empty sum for \(N<m\). For every integer \(m\ge1\),
\(\tau>0,\ \epsilon>0\) there is a finite C independent of N, K,
s and the joint law (with fixed representation parameters) such that
\[
 H_N(Y)\ \le\ C\big(1+I(Y;Z)+I(Y;X)\big)+\epsilon K+2U .      \tag{1}
\]
The coefficient of U is absolute. One may also average U over s.
All assertions apply under any fixed conditional probability,
including one conditioned on an integer part of Y. When integrating
over a finite measure one multiplies the constant term by its mass.

## 1. Conditional narrow cells

Use the shifted nested grids of SPARSE §2 for Y, with independent
uniform shift \(v\in[0,1)\), cell width \(r=2^{-j}\) and
\(Y_j^v=\lfloor 2^j(Y-v)\rfloor\). Work in a single conditional law
given \(W=(v,Y_j^v)\). Let B be its next Y bit, h its entropy, t
the cell midpoint, and put
\[
 D=\Pr(|Y-t|\le2\eta r)\,H(B\mid |Y-t|\le2\eta r).
\]
A term of mass zero is zero. By SPARSE (5), cells with \(D>c_1h\)
cost at most \(H_N(Y)/8+O(1)\) in summed h, by taking \(\eta\)
small enough for a fixed small absolute \(c_1>0\).
All subsequent arguments use cells with \(D\le c_1 h\).

Let A be a large dyadic integer. For \(Ar\le1\) take a further
independent uniform shift u of a grid of width \(Ar\) for X and
denote its observed cell by J. For each \(u,J\) choose a center
maximizing the conditional probability of X in a closed interval
of radius \(\eta r\) given \(W,u,J\). Let G mean membership in that
interval and set \(p=\Pr(G^c\mid W)\), averaging also over u and J.
One can use the leftmost maximizer since the cell laws have
bounded support and interval mass is upper semicontinuous in the
center. Using centers chosen without W could only increase the
averaged failure probability. Hence, by SPARSE (4),
\[
                  \sum_j {\mathbb E}_W p\le C_{A,\eta}(1+K).       \tag{2}
\]

Within the conditional law given W let \(F=(Z,u,J)\). Then
\[
 I(B;F)\le I(B;Z)+h/A,\qquad
             \Pr(G)H(B\mid F,G)\le D .                            \tag{3}
\]
Here the last conditional entropy is taken on the event G.
Indeed given Z, X lies in an interval of length r, which identifies
J except for a set of u of measure at most \(1/A\). Given Z, u
is independent of B, so averaging this cost gives the first bound.
On G the possible Y interval given F has width at most \(2\eta r\).
If it straddles t, it is contained in the indicated strip. The
weighted entropy on that ambiguous event is bounded by D by
concavity. Neither bound uses independence of X and Y.

There is an absolute \(c>0\) such that for any \(\lambda>0\)
one can choose \(p_0>0\) so that for \(p\le p_0\),
\[
       I(B;F)+I(B;X)\ \ge\ c h-\lambda p .                        \tag{4}
\]
To see this, let q be the minority probability, \(a=\log_2(1/q)\),
omitting deterministic B. If \(q<p^2\) then \(h\le h_2(p^2)\le
\lambda p\) for sufficiently small \(p_0\). For \(a\le64\),
\(H(B\mid F)\le D+h_2(p)+p\) suffices by (3). In the other cases
let \(b=\Pr(G^c\mid B\text{ minority})\). If \(b>1/4\), relative
entropy on this event yields
\[
 I(B;X)=I(B;X,u)\ge q[b\log_2(1/p)-1]\ge q(a/8-1),
\]
since G is determined by X and u within the conditional law.
For \(b\le1/4\), let E consist of observations F with posterior
minority probability on G at least \(\sqrt q\), taking zero
where undefined. Then
\[
 \Pr(E)\le p+\sqrt q\le2\sqrt q,\qquad
 qa\Pr(E^c\mid B\text{ minority})\le bqa+2D .
\]
The second estimate charges at least \(a/2\) posterior surprisal
on G outside E for each minority outcome. Testing E now gives
\(I(B;F)\ge q[(a/2-1)\Pr(E\mid B\text{ minority})-1]\).
These bounds give (4), for example with \(c_1=1/100,\ c=1/32\),
since \(qa\le h\le q(a+\log_2 e)\).

Choose \(1/A<c/2\). By (3)–(4), (2), and the chain rules
\[
 \sum_{j<N} I(B;Z\mid W)\le I(Y;Z),\qquad
 \sum_{j<N} I(B;X\mid W)\le I(Y;X),                              \tag{5}
\]
the total h on these narrow cells costs at most
\(C(I(Y;Z)+I(Y;X))+\epsilon(1+K)/4\), choosing \(\lambda\) after
A and \(\eta\). This fixes \(p_0\). The other cells have summed
probability at most \(C_{A,\eta}(1+K)/p_0\), so among them one can
discard those with minority probability below a sufficiently small
fixed \(q_0>0\) at further cost at most \(\epsilon(1+K)/4\).

## 2. Broad cells with conditional dependence

Remain within the law given W. Both B probabilities are at least
\(q_0\). For an integer L to be chosen, abbreviate
\[
        d=I(B;Z),\qquad f=I(Y_{j+L}^v;X).
\]
After averaging W and summing j the d terms cost at most \(I(Y;Z)\)
and the f terms at most \(L I(Y;X)\), by the nested chain rule.
We claim that for fixed m and \(\tau\), one can choose integers
\(a\ge m,\ L\ge1\) and a threshold \(\delta>0\) so that
\[
 j\ge a,\quad d+f\le\delta
 \quad\Longrightarrow\quad
 H(X_{j-a+m}\mid X_{j-a},W=w)\ \ge\ m-\tau/16 .                 \tag{6}
\]

Here are details of the smoothing used for (6). Write
\(\mu={\cal L}(X)\), \(\nu_i={\cal L}(Y\mid B=i)\), in the
conditional law given W. The nonnegative difference of cumulative
distributions \(\beta=F_{\nu_0}-F_{\nu_1}\) is supported on the
Y cell and has integral \(\Delta\ge c(q_0,\eta)r>0\).
Indeed \(\Delta\) is the sum of the two conditional mean distances
to t. If this ratio were arbitrarily small, Markov's inequality
would place both laws in the strip with probability tending to one,
contrary to \(D\le c_1h\) and \(h\ge h_2(q_0)\).

Let \(\sigma\) be uniform noise on \([0,r2^{-L/2}]\). Then
\[
 \|\mu*(\nu_0-\nu_1)*\sigma\|_{\rm TV,norm}
             \ll_{q_0}\sqrt d+\sqrt f+2^{-L/2}.                    \tag{7}
\]
Use the full variation norm. The conditional Z laws given B have
distance \(O_{q_0}(\sqrt d)\) by Pinsker, also after adding noise.
For each law round Y to the left endpoint at level \(j+L\) before
adding noise. This costs \(O(2^{-L/2})\) in variation by the
translation bound for a uniform interval. The joint law of X and
this rounded Y is within \(O(\sqrt f)\) of their product before
conditioning on B. Since the rounded Y determines B and the bit
probabilities are bounded below, the estimate holds conditionally
at cost \(O_{q_0}(\sqrt f)\). Reversing the rounding under the
product law proves (7).

The probability density \(g=\mu*(\beta/\Delta)*\sigma\), translated
to be the law of \(X+V\) with independent \(0\le V\le2r\), has
distributional derivative of total variation at most (7) divided
by \(\Delta\). Averaging g over the shifted X cells of width
\(2^a r\) changes it in \(L^1\) by at most this variation times
\(2^a r\), by summing oscillations. The averaged law has uniform
conditional m-bit blocks. Under the averaged law the probability
of lying within \(2r\) of a boundary of width \(2^{a-m}r\) is at
most \(4\cdot 2^{m-a}\). The same bound plus the discrepancy holds
for \(X+V\). Thus the pair consisting of the coarse cell and m
finer bits for X is arbitrarily close in variation to a law with
uniform conditional m-bit blocks, choosing first a large, then L
large, then \(\delta\) small. Continuity of conditional entropy
on the finite finer alphabet gives (6) uniformly in the number
of coarse cells. For instance couple the two pairs with mismatch
probability z and pay at most \(h_2(z)+zm\) by conditioning on
success or failure.

## 3. Removing the conditioning

Each W satisfying (6) has conditional probability at least \(7/8\)
of a coarse X cell \(i=X_{j-a}\) such that
\[
        H(X_{j-a+m}\mid X_{j-a}=i,W=w)\ge m-\tau/2.
\]
If \(h_{j-a,m}(i)<m-\tau\), the conditional and unconditional
laws of the m finer bits within this coarse X cell have relative
entropy at least \(c(m,\tau)>0\), by continuity and Pinsker.
Summed over all such pairs \((i,w)\), the cost is bounded using
\[
 \sum_{a\le j<N} I(X_{j-a+m};W\mid X_{j-a})
 \ \le\ \sum_{a\le j<N} I(X_{j-a+m};Y\mid X_{j-a})
 \ \le\ m I(X;Y).
\]
The first comparison uses independence of the grid shift v.
The other pairs cost at most U in total probability.
Consequently the retained h from (6) is at most
\((8/7)U+C I(X;Y)\). The remaining broad cells cost at most
\(C(I(Y;Z)+I(Y;X))\) by the d and f bounds, plus the bounded
initial range \(j<\max(a,\log_2 A)\).

Finally the shifted bit entropies sum to at least \(H_N(Y)-O(1)\)
by the chain rule, the length bound on the Y support and the
overlap of shifted and unshifted N-cells. Collect the estimates,
moving \(H_N(Y)/8\) to the left. This gives (1).
