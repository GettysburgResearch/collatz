# Congruent pairs across arbitrary low returns

**Proposed written theorem, source-qualified.** Observe a positive
integer trajectory of the shortcut map \(T(x)=(3^{x\bmod2}x+
(x\bmod2))/2\). Use binary logarithms. We give a copy bound with
no positive lower bound on the log profile. It requires independence
of specified differences, with a sufficient test in terms of **only
the arrival times and the offsets of the copies**. Different portions
of the path can have the same height. No charged interval has to
contain a high excursion.

## 1. Statement

Write \(x_i=T^i x_0\) and let \(q_i\) count odd departures among
the first i steps. Work along a sequence of N-step observations,
\(N\to\infty\), with \(\log x_0=O(N)\) and distinct departing
states. Suppose
\[
             N^{-1}\log x_{\lfloor Nt\rfloor}\to f(t)
              \quad (0\le t\le1)
\]
uniformly. One can always extract such a subsequence by linear
interpolation. Write \(H=f(0)\) and \(P=\int_0^1(f')_+\).
The function f is Lipschitz and \(-1\le f'\le\log_2(3/2)\)
almost everywhere, the upper bound following by using \(x_i+1\)
instead of \(x_i\). Also
\[
  \log x_i=\log x_0+q_i\log 3-i+O(\log(2N))
\]
uniformly by summing the logarithmic corrections at distinct
positive integers.

Select a fixed number of pairs \((s_e,t_e)\) of distinct departure
times, ordered by \(s_e<t_e\). Write
\[
   k_e=v_2(x_{t_e}-x_{s_e}),\qquad
   (s_e,t_e,k_e)/N\to(S_e,T_e,l_e),\qquad
   G=\sum_e\mathbb Z(T_e-S_e).
\]
Take a subsequence for the limits. The number \(k_e\) is exactly
the length of the common parity prefix, allowing continuation
past the observations. Indeed the valuation drops by one per
equal departure and zero valuation means opposite parity.

**Time test.** If the numbers \(T_e+l_e\) are pairwise distinct
modulo G, then
\[
               \boxed{\displaystyle\sum_e l_e\le H+P.}            \tag{1}
\]
Neither the source intervals nor the target intervals need to be
disjoint. One may replace \(l_e\) on the left by
\[
   l_e+\max_{0\le u\le \min(l_e,1-T_e)}
                             (f(T_e+u)-f(T_e)).                  \tag{2}
\]
For example, copies in windows of one common shift D with distinct
scaled right endpoints in an interval of length strictly less than
\(D/N\) in the limit pass the test when \(D/N\) has a positive
limit. If all shifts are \(o(N)\), one needs only distinct
limiting right endpoints. The theorem applies when f returns to
zero between copies. It does not show that enough separated
endpoints exist in an arbitrary word.

## 2. The field and the difference columns

Work on stabilized subsequences, and use the arithmetic inputs
[PR 229, SLOW](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/descent/SLOW.md),
[PLUCKER (5)](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/descent/PLUCKER.md)
and the general S-integer budgets in
[QUOTIENT §1](https://github.com/GettysburgResearch/collatz/blob/860bf4fc05817269f9e769c997f147c3de965a14/research/pursuit-20261211/arithmetic/QUOTIENT.md).
For nonzero z use \(h_v(z)=\lim N^{-1}\log|z|_v\) at the three
places \(v=\infty,2,3\), passing to further subsequences where
needed, and put \(h=h_\infty\). The same arguments allow upper
bounds for the limits.

Define
\[
      U_i=2^i3^{-q_i}x_i,\qquad
      R_e=2^{t_e-s_e}3^{q_{s_e}-q_{t_e}},\qquad
      V_e=U_{t_e}-R_e U_{s_e}
          =2^{t_e}3^{-q_{t_e}}(x_{t_e}-x_{s_e}).
\]
Let K be the field generated over the slow rational coefficients
of SLOW by **just** the units \(R_e\). As in SLOW use the Laurent
ring of generators chosen modulo the slow field by their normalized
valuation pairs. Every \(R_e\) is a monomial times a slow coefficient.
For every nonzero \(a\in K\), \(-h_2(a)\in G\) by the local
weight formula in SLOW. We have
\[
 \begin{split}
    h(R_e)&=f(S_e)-f(T_e),\\
    h_2(V_e)&=-(T_e+l_e),\\
    h_3(V_e)&\le T_e+f(T_e)-H .
 \end{split}                                                       \tag{3}
\]
Consequently the time test implies that the \(V_e\) are independent
over K. In a nontrivial dependence all nonzero terms would have
different normalized binary valuations, impossible by the ultrametric
inequality. In the rest of the proof this independence **alone**
suffices in place of the time test.

The variable \(V_e\) does not change on sliding both dates forward
by any \(r_e\le k_e\). In fact the two states use exactly the same
bits, their difference acquires the multiplier \(3^{q_{t_e+r_e}-q_{t_e}}
2^{-r_e}\), and the ratio \(R_e\) does not change either. Choose
\(0\le r_e\le\min(k_e,N-t_e)\) with \(r_e/N\to u_e\). Put
\(s'_e=s_e+r_e, t'_e=t_e+r_e\). In particular
\[
         V_e=U_{t'_e}-R_e U_{s'_e},\qquad
     h(R_e)=f(S_e+u_e)-f(T_e+u_e).                               \tag{4}
\]

## 3. A determinant estimate with chronological differences

List the distinct dates in (4) as \(i_1<\cdots<i_m\), stabilizing
the order. Write \(z_j=\lim i_j/N\). Define the column vector Y by
\[
          Y_1=U_{i_1},\qquad Y_j=U_{i_j}-U_{i_{j-1}}\quad(j>1).
\]
The entries are S-integers. The elementary telescoping identity
\[
          U_{i+1}-U_i=(x_i\bmod2)\,2^i3^{-q_{i+1}}
\]
gives real upper costs
\[
 h(Y_j)\le c_j,\quad c_1=H,\quad
      c_j=H-\min_{[z_{j-1},z_j]} f\quad(j>1).                    \tag{5}
\]
Use the same bound on a zero entry. To see (5), each positive
summand is at most \(U_i/x_i\), and all \(U_i\) have normalized
real log \(H+o(1)\).

Write \(V=M Y\) by (4), with M a Laurent polynomial matrix, and
let n be the number of pairs. Assume \(n>0\). The independence
of V forces M to have rank n. Choose a set J of n columns maximizing
\[
                    h(\det M_J)+\sum_{j\in J}c_j                   \tag{6}
\]
among nonzero minors. We claim
\[
   0\le h(\det M_J)+\sum_{j\in J} c_j+
                          \sum_e\big(h_2(V_e)+h_3(V_e)\big).      \tag{7}
\]
For this step put \(A=\operatorname{adj}(M_J)\) and \(W=AV\),
indexing W in the order of J. Cramer's rule in \(W=AMY\) and (6)
give
\[
                 h(W_j)\le h(\det M_J)+c_j.
\]
The entries of W are S-integers up to a common denominator of
logarithmic height \(o(N)\), by the Laurent expressions with
slow coefficients. The column list consisting of V and W has the
representation with matrix \([I,A^\top]\) on basis V. Its
maximal minors are already primitive by the identity minor.
In PLUCKER (5) take W at infinity and V at both finite places.
The left side is \(h(\det A)=(n-1)h(\det M_J)\). The right side
is bounded above by the sum of the displayed real bounds and the
finite-place terms in (7). Rearranging proves (7). This use of
the adjugate keeps track of a determinant which would be lost by
treating arbitrary rational functions of the clocks as S-integers.

To bound (6), expand \(M=B C\) where B expresses (4) on the
chronological U list and \(C_{ij}=1_{j\le i}\) takes the partial
sums of Y. Each nonzero term of Cauchy–Binet on J uses an ordered
n-element set I of U indices and a permutation matching rows e
to one of their two dates in I. Its normalized real weight,
by (4), is exactly
\[
                \sum_{i\in I} f(z_i)-\sum_e f(T_e+u_e).            \tag{8}
\]
A nonzero minor \(C_{I,J}\) requires the interlacing
\[
            j_1\le i_1<j_2\le i_2<\cdots<j_n\le i_n
\]
in **indices within the chronological list**, since its nested
rows must all be distinct and nonempty. Consequently
\[
                \sum_{i\in I} f(z_i)+\sum_{j\in J} c_j
                                \le nH+H+P.                       \tag{9}
\]
Indeed the first selected height costs at most H plus the upward
variation from zero to its time. For each later selected i, the
preceding selected height is at an index at most \(j-1\).
Subtract the minimum in (5), leaving at most the upward variation
between consecutive selected times. These intervals do not overlap.
If the first j exceeds one, the extra subtracted minimum only helps.

Combining (8)–(9) bounds (6) by
\(nH+H+P-\sum_e f(T_e+u_e)\). Now (3) and (7) give
\[
          \sum_e[ l_e+f(T_e+u_e)-f(T_e)]\le H+P.
\]
Optimize the slides independently to obtain (1)–(2).

## 4. Scope

The independence needed here is over the group of relative clocks
for the selected pairs. If several scaled right endpoints agree
modulo the time-offset group, the time test may count only one of
them. Even with that coincidence the proof works whenever the
difference columns are independent over K. No general result forcing
such independence on an arbitrary positive path is asserted.

## 5. Charging the gaps and just one occurrence per class

There is a sharper form for disjoint blocks. It gives the same upward
variation charge as in
[PR 231, NOVELTY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/NOVELTY.md)
without its strict positivity assumption on the interior of the log
profile. Here we need the independence in §2 instead.

Partition the observation into a fixed number of consecutive blocks
of shortcut steps, grouping identical parity words into classes.
Use singletons as needed for arbitrary gaps. For each class c choose
its earliest occurrence as representative and pair its starting time
s with the starting time t of each later occurrence. Take the same
hypotheses as §2 that the resulting \(V_e\) are independent over K.
In particular, one may use the time test with the **actual** first
mismatch times, which can exceed the ends of the chosen blocks.

For any block k write \(a_k,a'_k,m_k\) for its limiting initial,
terminal and minimum normalized log heights, including both endpoints.
For occurrences of one class c the quantities
\[
              d_c=a'_k-a_k,\qquad v_c=a'_k-m_k
\]
are independent of k. Indeed the log changes along corresponding
prefixes agree up to \(o(1)\), by the uniform correction bound in §1.
If \(L_c\) denotes the limiting normalized block length, then
\[
 \boxed{\displaystyle
      \sum_{e} l_e\ \le\ H+\sum_c v_c.}                           \tag{10}
\]
In particular, writing C for the union of all nonrepresentative
intervals on the limiting time axis, one obtains
\[
    |C|=\sum_c(\#c-1)L_c
       \le H+\int_{[0,1]\setminus C}(f')_+
       \le H+(\log_2 3-1)(1-|C|).                                \tag{11}
\]
This counts disjoint copies of arbitrary varying profiles. For
\(H=0\) their proportion is at most \(1-1/\log_2 3\).

### A matrix with one input per word

Put \(Z_c=U_{\rm end}-U_{\rm start}\) on the representative r of c.
Write \(R_k=1\) for the representative and use \(R_e\) from §2 for
the other k. At every occurrence
\[
    U_{\rm end,k}=U_{\rm start,k}+R_k Z_c,\qquad
    h(R_k)=a_r-a_k,\qquad h(Z_c)\le H-m_r .                         \tag{12}
\]
The equality is the sliding identity of §2. As before use the
upper bound also on zero inputs. The outputs are
\(V_e=U_{\rm start,k}-R_k U_{\rm start,r}\).
Let M give the linear map from the formal input list consisting
of \(U_0\) and the \(Z_c\) to these outputs. All coefficients are
Laurent polynomials over the same field. The input cost of
\(U_0\) is H, and for \(Z_c\) use (12). Thus the adjugate proof
of (7) applies without any change. We shall prove that every
nonzero full row minor has
\[
    h(\det M_J)+\sum_{j\in J} c_j
              \le \sum_e(H-a_{k(e)})+H+\sum_c v_c ,               \tag{13}
\]
where \(c_j\) denotes its input cost and \(k(e)\) the later
occurrence. Combining (13), (7) and (3) proves (10).

### Expanding by classes

Give every block k separate start and end variables \(S_k,E_k\),
even at coincident dates. Keep the chosen input columns J and
set all other inputs to zero. Enlarge the square minor matrix
by adding the state columns and the following rows:
\[
 S_1-U_0,\qquad S_{k+1}-E_k,\qquad
                          E_k-S_k-R_k Z_c .                         \tag{14}
\]
Use the output rows \(S_k-R_k S_r\), one for each later occurrence.
These rows with (14) form a square matrix whose determinant agrees
with the old one up to sign. In fact in chronological order the new
equations have a triangular state matrix with unit diagonal, and
eliminating the states leaves exactly \(M_J\).

Give the columns \(S_k,E_k\) costs \(H-a_k,H-a'_k\), respectively.
The new rows in (14) are assigned the same costs as their leading
state variables \(S_1,S_{k+1},E_k\). The output row for k is
assigned \(H-a_k\). For any matrix entry define its excess to
be its normalized real log plus its column cost minus its row cost.
The costs of added columns and rows cancel. Hence (13) asks to
bound the total excess of the determinant by \(H+\sum_c v_c\).
The linking rows in (14) have zero excess, with the sole possible
exception of the initial input \(U_0\), which costs H.

Expand the determinant by row groups, using one group per class
for the last type of row in (14) together with all its output rows.
Singleton linking rows are separate groups. For a class with m
occurrences, a nonzero square subdeterminant of its \(2m-1\) rows
must use at least \(m-1\) start columns, since the output rows use
only those columns. It must also use at least \(m-1\) end columns.
Indeed add to each output row its own update row minus \(R_k\)
times the representative update row. This replaces the outputs
by \(E_k-R_k E_r\) without changing the determinant. All possible
columns are these starts, ends and the one input \(Z_c\).

Return to the original rows of this group. Every output entry has
excess zero. Each update row has excess zero on its end, \(d_c\)
on its start, and \(v_c\) on the input, by (12). In a nonzero
group determinant the output rows consume \(m-1\) starts and the
end columns consume at least \(m-1\) update rows. Thus at most one
update can incur an excess, at most \(v_c\) since
\(v_c\ge\max(0,d_c)\). This applies also to singleton classes.
It is important to group the rows *before* estimating. An expansion
without first discarding the identically zero minors can charge the
same rise twice. Summing over the groups proves (13).

The proof requires the selected comparison columns to be independent.
It is compatible with copies which have the same initial and terminal
height, provided their time or arithmetic data give that independence.
