# A single least binary residue for each gap word

**PROPOSED written theorem.** Use the positive odd map of
[RATIONAL_FLUX](RATIONAL_FLUX.md), with q prime to six.
In the final test below there is **no trit input**. All the
quantities sampled are elementary rational numbers. The limit
comparison uses the strict-column estimate (S) of
[DENOMINATORS](DENOMINATORS.md). The finite identities in §§1–2
are independent of this input.

For each \(N\ge1\), take every string of positive integers
\(w=(g_1,\ldots,g_N)\), in physical order, and put
\[
 l_i=\sum_{a\le i}g_a,\quad t=l_N,\quad P=2^{t+1},\quad
 V=\sum_{i=1}^N 2^{l_{i-1}}/3^i,\qquad l_0=0.
\]
Use exactly one odd residue
\[
       0<r_w(q)<P,\qquad r_w(q)\equiv 2^t-qV\pmod P.
\]
The congruence uses the inverse of the odd denominator.
Define the finite sum
\[
       W_N(q)=\sum_{\substack{w:\ t\le6N\\r_w(q)\le 2^{4N}}}
                          \frac{1}{r_w(q)+qV}.
\]
The comparison with the harmonic flux \(J_N(q)\) is
\[
 \boxed{\displaystyle
 W_N(q)= \frac N2\log3+\frac{\gamma_{\rm E}+2\log2}{2}
                  +\frac{J_N(q)}q+O_L(N^{-L}+q2^{-N})}           \tag{1}
\]
uniformly for \(1\le q\le 2^N\), for any fixed \(L>0\).
Here \(\gamma_{\rm E}\) is Euler's constant. In particular
\[
 \lim_N\frac{W_N(q)}N=\frac12\log3+\frac{\Delta(q)}q              \tag{2}
\]
at every fixed q, by RATIONAL_FLUX. Equality with the base
term at \(q=1\) is equivalent to absence of integer escape.
Any integer escape implies a positive excess at least \(c/q\)
in (2) at **all** q for one fixed \(c>0\).
The critical upper bound remains open.

## 1. Decoding and absolute truncation

On \(X_q\) the odd map is \(S(m/q)=(3m+q)/(q2^g)\),
\(g=v_2(3m+q)\). For a fixed word, affine composition gives
\[
                   S^N(m/q)=A(m/q+V),\qquad A=3^N2^{-t}.         \tag{3}
\]
The gaps are exactly w if and only if the numerator in (3)
is an odd integer before reduction, equivalently
\(m\equiv r_w(q)\pmod P\). Indeed, reversing the gaps from
an odd endpoint gives the required odd intermediate numerators
whenever the original numerator is integral: at each inverse
division by three the congruence needed follows from the full
identity modulo powers of three. Alternatively start forward
with \(3^N(m+qV)\equiv 2^t\bmod P\) and remove one gap at a
time. Modulo \(2^{g_1}\) this implies \(2^{g_1}\mid3m+q\).
The divided identity for the remaining gaps forces the quotient
odd (or use the final odd condition when \(N=1\)). Induct.
Thus each odd m occurs in only one word's progression, and in
particular as a least representative for at most one word.

Let \(W_N^*(q)\) have the same formula as \(W_N(q)\) without
either truncation. Uniformly in q,
\[
                      0\le W_N^*(q)-W_N(q)\ll e^{-cN}.           \tag{4}
\]
For \(r>2^{4N}\), group the distinct r into octaves
\([2^k,2^{k+1})\). Since \(r<2^{t+1}\), necessarily \(k\le t\).
The first k shortcut bits of \(r/q\) therefore have at most
N ones. The parity bijection on numerators and the binomial
lower tail give \(O(2^k e^{-c'k})\) possibilities since
\(k\ge4N\). Sum with the weight bound \(1/r\).
For \(r\le2^{4N},\ t>6N\) the positive numerator in (3)
gives \(1/(r+qV)\le 3^N2^{-t}\). There are at most \(2^{4N}\)
such representatives. This proves absolute convergence and
(4).

## 2. The centered reciprocal, with no lattice sampling in the reference term

Let \(V_N(x)\) be V for the actual N gaps at x. In an expectation
write V for the same expression from **independent** geometric
gaps with \(\Pr(g_i=k)=2^{-k}\). Then
\[
 \begin{split}
 Z_N(q)
  &=\sum_{m>0\ {\rm odd}}
     \left(\frac1{m+q V_N(m/q)}-\mathbb E\frac1{m+qV}\right),\\
 Z_N(q)
  &=\frac{J_N(q)}q+\tfrac12\log q
               +\tfrac12\big(\mathbb E\log B+\gamma_{\rm E}
                                                   +\log 2\big)+o(1),
                                                                    \tag{5}
 \end{split}
\]
where the error tends to zero uniformly in q. Here
\(B=\sum_{i\ge1}3^{i-1}2^{-(g_1+\cdots+g_i)}\) uses independent
gaps. This centers by subtracting exactly the average over
odd binary inputs at each **fixed real** \(m/q\). In fact each
word is one odd class modulo \(2^{t+1}\), of relative weight
\(2^{-t}\). No uniform estimate on sums over q follows from
centering at fixed real arguments.

For the proof, with \(c(x)=3x/(3x+1)\), let
\(c_N(x)=\prod_{i<N}c(S^i x)\). Equation (3) gives
\(c_N(x)=x/(x+V_N(x))\). The finite transport of DENOMINATORS
§2 therefore gives exactly
\[
 \sum_{m>0\ {\rm odd}}
      \left(\frac1m-\frac1{m+q V_N(m/q)}\right)
        =\frac1q\sum_{j<N}D_j(q)=N\nu-J_N(q)/q .                 \tag{6}
\]
The middle equality uses the telescoping losses
\(c_j-c_{j+1}\) at each source.

For \(v>0\) let
\[
        L(v)=\sum_{m>0\ {\rm odd}}\big(1/m-1/(m+v)\big).
\]
One has \(L(v)=\tfrac12(\log v+\gamma_{\rm E}+\log2)+o(1)\)
as \(v\to\infty\). This follows first for \(v=2k\) by
telescoping and subtracting the even terms from a harmonic sum,
then for all v by monotonicity. Also \(A V\) has the law of the
first N terms of B by reversing the iid gaps. The logs of these
partial sums converge in mean to \(\log B\), since they are
bounded below by \(-g_1\log 2\) and above by \(\log^+ B\)
where \(\mathbb E\sqrt B<\infty\). Thus
\[
      \mathbb E\log V=N(2\log2-\log3)+\mathbb E\log B+o(1).
\]
In the forward ordering V tends to infinity almost surely by
the strong law and is at least \(1/3\). Apply bounded
convergence to the error in \(L(qV)\), uniformly for \(q\ge1\).
Together with (6) this proves (5), including absolute convergence
of the series of differences.

## 3. A uniform last-trit estimate from (S)

Let \(\rho_N(z)\) be the trit density of the N-term series of
DENOMINATORS §1. At every \(L>0\) there are nonnegative
functions \(u_N\) depending only on \(\lfloor N/2\rfloor\)
trits, of bounded Haar mean, with
\[
                  \|\rho_N-u_N\|_{1}\ll_L N^{-L}.                 \tag{7}
\]
Indeed the last-minimum formula (3) there has outer words of
grade d with total mean weight exponentially small in d.
Keep those with \(d\le N/4\) and replace their strict suffix
masses by the masses of the same columns at grade
\(\lfloor N/2\rfloor-d\). The change costs \(O_L(N^{-L})\)
in mean by (S). This also proves the nonnegativity and the
mean bound.

Write \(L_0=3^N\), and take \(a=1,3,\ldots,2L_0-1\).
For any q prime to six, the probability weights
\(\rho_N(a/q)/L_0\) on \(a/(2L_0)\) have interval discrepancy
\[
                             O_L(N^{-L})                           \tag{8}
\]
from uniform measure on \([0,1]\). In fact replacing their
densities by \(u_N(a/q)\) costs (7), since these a run
through a full period. Within each lower trit class the points
are equally spaced by \(3^{\lfloor N/2\rfloor}/L_0\).
Sum the interval errors with the nonnegative class weights.
The bound also holds on tests of variation at most one after
subtracting a constant, by integration against interval
indicators.

## 4. Exactly one output period

In (3), using \(m=r_w(q)\), set \(m'=A(r_w(q)+qV)\).
Then \(m'\) is the **least positive output numerator** decoded
from that word on \(X_q\); the other positive inputs add
multiples of \(2L_0\) to it. Its contribution to \(W_N^*(q)\)
is \(A/m'\). Moreover
\[
          0<m'\le2L_0+q(3/2)^N
\]
because \(A V\) is the real mark, at most \((3/2)^N-1\)
by comparison with all one bits. If \(m'>2L_0\) and
\(q\le2^N\), then its representative modulo \(2L_0\) lies in
\([1,q(3/2)^N]\). Grouping words by these representatives,
the sum of their A weights in a class a, **without requiring
positive decoding there**, is exactly \(\rho_N(a/q)\) by
trit legality. Thus (8) bounds the total cost of the terms
with \(m'>2L_0\) by \(O_L(N^{-L}+q2^{-N})\).
Every positive decoding through the first period uses the
least positive input. Consequently
\[
       W_N^*(q)=\frac1q
           \sum_{\substack{y\in X_q\\qy\le2L_0}} M_N(y)
                          +O_L(N^{-L}+q2^{-N}).                   \tag{9}
\]

In all later periods the real cutoff always holds, since
\(2L_0/q\ge2(3/2)^N\). Their contribution to \(J_N(q)/q\)
is
\[
       \sum_{j\ge1}\sum_{a=1,3,\ldots,2L_0-1}
                    \frac{\rho_N(a/q)-1}{a+2L_0 j}.
\]
After centering by the mean, the test in period j is
\((2(j+u))^{-1}\) at \(u=a/(2L_0)\) with weights divided by
\(L_0\). Its variation is \(O(j^{-2})\). Use (8) also for
the uniform discrete points to obtain \(O_L(N^{-L})\) for the
entire tail. Finally
\[
       \sum_{a=1,3,\ldots,2L_0-1}\frac1a
          =\tfrac12\log L_0+\tfrac12(\gamma_{\rm E}+2\log2)
                                             +O(L_0^{-1}).
\]
This proves (1) by (4), (9) and the definition of \(J_N(q)\).
The sum and all precision comparisons are finite or absolutely
controlled. An argument excluding an extra term of order N in
the actual least-residue sum would go beyond these estimates.

[check_grid.py](check_grid.py) compares finite congruence decoding
with forward execution. It also checks the exact finite sum
and the subset whose terminal numerator lies in the first period
by enumerating the possible numerators separately. The truncation
tests include q outside the range of (1), since the exact finite
arithmetic does not use that range. Run with assertions enabled.

[Grid.lean](Grid.lean) checks the finite path equivalence and
the congruence at each odd denominator, the unique representative,
the input and output progressions, uniqueness of the full word
at a fixed grade, and the first-period implication. Its path
relation uses odd numerators after each division, exactly fixing
the full valuations. The sums, the error bounds and the limits
are written mathematics. The file was checked using
`lean -DwarningAsError=true Grid.lean` with Lean 4.36.0 and
the corresponding Mathlib snapshot.
