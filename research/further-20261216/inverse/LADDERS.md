# Restricted Fourier operators and inverse records

**Proposed written estimate.** This applies [Fisher](FISHER.md)
and the elementary kernel of [Restrict §2](RESTRICT.md).
The estimate allows an arbitrary grade and no typicality.
One term uses upper bounds for the critical record transfer at
a list of gap lengths. We leave its polynomial growth as a
hypothesis for the short form (3), and give a form (2) valid
without it. All logs are binary.

## 1. The estimate

Use the shortcut \(T(X)=(3^bX+b)/2\), parity b, on signed
integers. Write
\[
 \gamma=\log 3,\quad a=2/3,\quad \lambda=\log(3/2),\quad
 q_i(X)=\sum_{j<i}(T^j X\bmod2),\quad
 D_i(X)=i-\gamma q_i(X),\quad T^i X=2^{-D_i(X)} X+\beta_i(X).
\]
Call a length t trajectory a record if
\(D_t>D_i\) for \(0\le i<t\), so the empty trajectory qualifies.
For integer \(g\ge0\) set
\[
 L(g)=\sup_z\sum_{t\ge0}
      \sum_{\substack{T^t X=z,\ \mathrm{record}\\ |D_t(X)-g|\le1}}
                         a^{t-q_t(X)},\qquad
 \Lambda(m)=\log\left(1+\max_{0\le g\le m} L(g)\right).          \tag{1}
\]
The supremum is over all signed integers. These are finite.
Indeed \(0\le\beta_t\le t\) at a record by the affine
composition formula. For given t and g there are at most
two grades and at most \(O((t+1)2^g)\) possible X per grade.
Each has at least \((1-1/\gamma)t\) even departures. Thus
the range \(t>C(1+g)\) has an exponentially small bound in t
for sufficiently large absolute C. In particular, inserting
\((t+2)^A\) in (1), for fixed \(A\ge0\), gives at most
\(C_A(g+2)^A(1+L(g))\).

Let \(\mathcal X\) be any finite family of records of length
m with a common terminal y, identified by their starts X.
Use \(Q\ge2\) integral, \(N=\lfloor\log Q\rfloor\), and assume
\(D_m(X)\ge N\) on the family. Set
\(\nu=\sum_{X\in\mathcal X} a^{m-q_m(X)}\delta_X\).
Take any progression P as in Fisher §1, and set
\[
      D=\log(Q/|P|),\qquad
      E(P)=\sum_{j=1}^l\log(1+\log R_j).
\]
With the complementary gaps g furnished by Fisher (1), for
each \(0<\epsilon<1\) we have
\[
 \begin{split}
  \log\sup_h\nu(h+P-P)\le {}&
     -(\lambda-\epsilon)D+C_\epsilon(1+l)
        +C\big(\log(m+2)+E(P)\big)\\
       &+\Lambda(m)+\sum_{\text{gaps}}\Lambda(g).
 \end{split}                                                     \tag{2}
\]
Here h ranges over residues modulo Q. Use the gap estimate
of Fisher (1) with sufficiently small parameter depending on
\(\epsilon\). Constants C are absolute. A logarithm of zero
means \(-\infty\).

For a short operator formulation suppose that
\(L(g)\le C_0(g+2)^{C_0}\) for all g. **This polynomial
hypothesis is open here.** Use the trit lifts and prescribed
intervals of Restrict §1, now without any relation between
m and the length n of the lift path except the displayed
lower bound on \(D_m\). Thus \(M=2^b\) for some integer
\(b\ge1\), \(Q_i=3^{r_i}\) with \(0\le r_i\le b\), and
\(Q=\prod_{i<n}Q_i\). For the set E of frequency residues
whose lift labels agree with the prescribed strings on
the disjoint intervals \(I_j\), \(1\le j\le l\), put
\[
   B=\sum_{i\notin\bigcup I_j}\log Q_i+
        \sum_j\big(\log Q_{I_j}-b|I_j|\big)_+ .
\]
For any complex function f on \(\mathcal X\),
\[
 \boxed{\displaystyle
 \sum_{v\in E}|\widehat{f\nu}(v/Q)|^2
      \le (m+2)^C 2^{(1-\lambda+\epsilon)B+C_\epsilon(1+l)}
           \prod_j (1+b|I_j|)^C\,\int |f|^2\,d\nu .}              \tag{3}
\]
In (3), C may depend on \(C_0\) and \(C_\epsilon\) on both
\(C_0\) and \(\epsilon\). The coefficient \(1-\lambda\) is
less than .416. Unlike an error at scale m, the overhead
apart from the powers of m is adapted to the list of
prescribed lengths.

## 2. Decoding at the selected scales

For (2), fix h and restrict \(\nu\) to the displayed residue
set. If its mass A is positive, take V with this restriction
normalized to probability. Then
\[
                \log A= H(V)-\lambda\,\mathbb E(m-q_m(V)).
                                                                   \tag{4}
\]
Use the scale selection J from Fisher, and partition
\([0,N)\) into its components and complementary gaps. For
each boundary i in this partition use
\[
          \tau_i=\min\{t\le m:D_t(V)\ge i\},\qquad
                         i\le D_{\tau_i}(V)<i+1 .
\]
These dates are strictly increasing, since an upward step has
size one. They begin with \(\tau_0=0\). Include a last segment
from \(\tau_N\) to m, possibly empty. Every segment is itself
a record, and the increments per segment corresponding to
\([i,j)\) obey
\[
       |D_{\tau_j}-D_{\tau_i}-(j-i)|<1 .
\]

Supply the lengths t and grades q of all segments, including
the last. Supply also the integer parts of \(\beta\) at all
their endpoints. The entropy cost of these data is at most
\[
                        C\,\mathbb E\sum \log(t+2) .             \tag{5}
\]
Indeed give the numbers in forward order. Two nonnegative
integers at most t cost \(O(\log(t+2))\) bits by a
self-delimiting code. On each segment the end intercept is
\(2^{-(t-\gamma q)}\) times the initial intercept plus a
number in \([0,t]\). Thus given the previous integer part
the new one has at most \(t+2\) possibilities. This avoids
paying repeatedly for a potentially large earlier intercept.

With these data given, specify all the trajectory segments
in **reverse** order. Their terminals are then known.
Use also a common independent random shift uniform on
\([0,2^N]\) for nested grids of widths \(2^j\), \(0\le j\le N\).
Giving the shift does not change (4). Write \(C_j\) for
the index of the width-\(2^j\) cell containing V. At a segment
corresponding to a component \([i,j)\) of J, the known
terminal \(T^{\tau_j} V\) and supplied data confine V to
an interval of length at most \(2^{j+1}\), by the formula
for \(\beta_{\tau_j}\). Thus \(C_j\) can be supplied at
bounded cost. Giving \(C_i\) then costs conditional entropy
at most
\[
       H(C_i\mid C_j,\mathrm{shift})=\sum_{i\le s<j} e_s(V)
\]
by the shifted-grid identity of Restrict §3. This upper
bound drops the other conditioning. Given \(C_i\) and the
supplied data, the integer \(T^{\tau_i} V\) has only
boundedly many possibilities by the same affine relation.
The starting integer and length give the whole segment.
The contribution of these components to the reverse
entropy sum is thus
\[
                   O(1+l)+\sum_{s\in J}e_s(V) .                 \tag{6}
\]

For any segment of length t and grade q, write \(e=t-q\)
for its even count. Pay the cost (5) by adding
\(C\log(t+2)\) to the segment's contribution in (4).
On the selected components of lengths \(g=j-i\),
we have \(e\ge g-1\) and \(e\ge(1-1/\gamma)t\). Hence
\[
       C\log(t+2)-\lambda e\le-(\lambda-\eta)g+O_\eta(1)
\]
for any \(0<\eta<\lambda\). Summing, and using (6)
and Fisher (1), gives an upper bound
\[
                 -(\lambda-O(\eta))D+O_\eta(1+l)
\]
for the selected components, taking the parameter in
Fisher sufficiently small.

At each complementary gap of length g, use the conditional
entropy variational bound on its possible segments into the
known terminal with weights \((t+2)^C a^e\). In detail,
entropy plus the expectation of the log weight is at most
the log of the sum of the weights on the full allowed
set. This set may be enlarged to all records into the
given terminal with scale in \([g-1,g+1]\), now allowing
all lengths and grades. By (1) and its polynomial-weight
observation, the result is at most
\[
                    \Lambda(g)+C'\log(g+2).
\]
For the last segment from \(\tau_N\) to m we may instead
sum over all \(0\le g\le m\), at log cost at most
\(\Lambda(m)+C''\log(m+2)\). This proves (2) after
the last estimate of Fisher (1) and a sufficiently small
choice of parameters. Nothing here uses the polynomial
hypothesis for (3).

## 3. Positive kernel estimate

For the intervals in (3), let P be the progression from
Restrict §2, omitting all factors of length one. For
\(E\ne\varnothing\), choose \(v_0\in E\) and the same box
law \(\sigma\) as there. Then
\[
 \begin{gathered}
 |\widehat\sigma((v-v_0)/Q)|\ge 2^{-l}\quad(v\in E),\qquad
 \|\sigma\|_\infty\le2^l/|P|,\\
 D\le B+3l,\qquad E(P)\le\sum_j\log(1+b|I_j|).
 \end{gathered}
\]
Multiplying the squared summands by
\(|\widehat\sigma((v-v_0)/Q)|^2\), enlarging the sum
to all v and using orthogonality gives the upper bound
\[
       2^{3l} \frac{Q}{|P|}
       \sum_{X-X'\in P-P}|f(X) f(X')|\nu(X)\nu(X') .
\]
As throughout, the support constraint here is on residues.
By the arithmetic-geometric mean inequality and symmetry
the double sum is at most
\(\sup_h\nu(h+P-P)\int|f|^2\,d\nu\).
With the polynomial hypothesis, the extra terms
\(\Lambda\) in (2) cost at most a fixed multiple of
\[
       1+l+\log(m+2)+\sum_{\mathrm{gaps}}\log(1+g).
\]
Apply Fisher (1) with a sufficiently small parameter
depending on \(C_0,\epsilon\), and use (2) with the same
selection and a small parameter. This proves (3).
