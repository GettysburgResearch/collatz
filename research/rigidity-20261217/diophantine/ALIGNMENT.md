# An exact obstruction for the common-divisor case

**PROPOSED written result.** Here is a further restriction in the case
left open by [THREE](THREE.md) with rotation order \(m\ge3\)
dividing the odd count p. The comparison uses only the rational
Subspace Theorem. It concerns the actual states of the cycle,
even if the spread is unbounded.

Let \(D=N/m\), \(q=p/m\), and compare the m states
\(x_{jD+t}\), \(0\le j<m\), numbering from a minimum at date zero.
Put
\[
     r_j(t)=\#\{\text{odd departures from }t
                      \text{ through }t+jD-1\}-jq .
\]
As in THREE fix C and take \(s(h)\le C\log N\), where h has
order m. For all sufficiently large N, there are
\(\gg_{C,m}\log N\) disjoint intervals within \([0,D)\), each
containing two stretches of unanimous bits with the following
properties.

* Both stretches have length at least a fixed positive fraction
  of the interval and the interval length is at least \(N^{1/3}\).
* In one stretch \(r_j(t)=0\) for all j. Every one of the m arcs
  of length D from those positions has exactly q odd departures.
  In the other stretch \(r_j(t)=d_j\) for m **distinct** bounded
  integers \(d_j\), with \(d_0=0\).
* At **every date** in the equal-count stretch the m states have
  the form \(U_t+V_t3^{-d_j}\). Throughout the other stretch they
  have the form \(U_t+V_t3^{d_j}\). The coefficients are
  rational, with \(V_t\ne0\), and the identities are exact.

The equal-count stretch need not come first in time. The d vector
may depend on the interval. The proof shows that the two forms of
the states are forced already for boundedly many discrepancies
among m paths on a long block from low initial heights. The
assignment of the signs and the count conclusion use the cycle.
No impossibility of the indicated pattern is claimed.

## 1. A local statement for any fixed number of paths

Write \(\gamma=\log_2 3\), \(c=\gamma-1\). Fix B and
\(m\ge3\). On T shortcut steps take m positive integer paths,
pairwise distinct at every date and without revisits on any one
path, with at most B dates of nonunanimous
departure bits. Assume
\[
        H=\max_j\log_2(x_{j,0}+1)\le 10^{-4} T/m .                 \tag{1}
\]
For all sufficiently large T there are two unanimous stretches
i and k of lengths at least \(\eta T\), \(\eta=\eta(B,m)>0\).
With \(q_{j,ik}\) the number of odd departures of path j from
the start of i to the start of k in chronological order
\(i<k\), put
\[
                         e_j=q_{j,ik}-q_{0,ik}.
\]
All m of these integers are distinct. At every date in i the
states \(x_{j,t}\) are of the form \(U_t+V_t3^{-e_j}\) and at
every date in k of the form \(U_t+V_t3^{e_j}\), with rational
coefficients and \(V_t\ne0\).

As in THREE we argue along a sequence \(T\to\infty\), taking
subsequences. We fix the number of unanimous stretches and every
departure pattern at the at most B exceptional dates. Write
\(t_i,l_i\) for the start and length of **each** unanimous stretch
of positive length. Retain in the index set I those with a positive
limit of \(l_i/T\). The others cover \(o(T)\) steps altogether.
As before \(Q_t\) counts earlier unanimous odd departures,
\(B_{j,t}\) counts earlier odd departures at exceptional dates on
path j, and we set
\[
        P_t=3^{Q_t}2^{-t},\quad A_{j,t}=3^{B_{j,t}},\quad
        a_i=(A_{j,t_i}^{-1})_{j=0}^{m-1}.
\]
Use the observations of all pairwise differences at \(t_i\),
divided by \(P_{t_i}\). Decide all fixed rational relations on a
diagonal subsequence, working modulo eventual equality.

At i the leading vectors of these differences span
\(U_i=a_i^\perp\subset\mathbb Q^m\). There is a well-defined map
from \(U_i\) to the observation space, sending w to
\[
                    \sum_j w_j \frac{x_{j,t_i}}{P_{t_i} A_{j,t_i}} .
\]
Let \(K_i\subset U_i\) be its kernel and \(k_i\) its rank. We
have \(1\le k_i\le m-1\). Each vector in a fixed basis of
\(K_i\) gives an exact zero form for all sufficiently late
samples. The same zero holds with \(t_i\) replaced by any time
through the end of the stretch, since all differences evolve by
the common multiplier.

## 2. Counting independent real forms at each height

For any fixed subset J of I, take the chronological basis of
observations from J only. At two take the reverse basis and at
three the chronological one, as forms on that same vector.
Let \(E_i,F_i\) count their respective new elements in chronological
and reverse orders. As in THREE (4)–(6),
\[
         \sum_{i\in J}F_i(t_i+l_i)-\sum_{i\in J}E_i t_i
                          \ \ge\ \sum_{i\in J} k_i l_i .           \tag{2}
\]
This follows by integrating the intersection dimension of the
past and future spans, which contain the whole i-th observation
space throughout a retained stretch i.

For the real forms use that the total logarithmic correction
on every path
\[
             \sum_{t<T,\ b_{j,t}=1}\log_2(1+1/(3x_{j,t}))
\]
is \(O(\log(T+2))\) by summing over distinct positive integers.
Thus we may take
\[
    H'=H+B\gamma+O(\log (T+2)),\qquad g_t=H'+\log_2 P_t\ge0.
\]
Indeed \(x_{j,t}=P_t A_{j,t} x_{j,0}\) times the exponential of the
accumulated correction, in base two, and \(x_{j,t}\ge1\).

For \(h>0\) consider the components C of the set of dates with
\(g_t\ge h\) in the integer interval \([0,T]\). In each C take
the leading vectors of the chronological basis elements whose
dates are in C. Compute the rank \(R_C\) of these vectors modulo
the span of all \(K_i\) for \(i\in I\) whose stretches, including
their final endpoint, meet C. Here we can use all the exact
zero forms even if \(i\notin J\). Then
\[
                      \sum_{i\in J} k_i l_i
                   \le \int_0^\infty\sum_C R_C\,dh + o(T).         \tag{3}
\]

To prove (3), write \(Z_{j,t}=x_{j,t}/(P_t A_{j,t})\).
Within one component C any two values of \(Z_{j,t}\) differ by
\(O(T 2^{H'-h})\). This follows immediately from the affine
recurrence, since each increment is at most \(1/P_{t+1}\).
Any leading-vector relation within C modulo the indicated
kernel vectors therefore gives a real linear form of size
\(O(T2^{H'-h})\) in the observations, using the exact
zeros at their dates in C. Take rational bases of these
relation spaces. All coefficients come from a fixed finite list
after the subsequence choices, with the implicit constants now
allowed to depend on those choices. Relations in distinct C use
disjoint coordinates. Hence the number of independent such
forms is at least
\[
             \sum_{i\in J:\ g_{t_i}\ge h} E_i-\sum_C R_C .
\]
Choose a full independent set greedily by decreasing h, adjoining
coordinate forms of size \(O(T2^{H'})\) at zero to complete it.
Only finitely many candidate forms and subsets of those forms
occur, uniformly in T. For each h the number chosen with threshold
at least h is at least the displayed count, by the basis algorithm.
Integrating the count and using \(g_{t_i}=H'+\log_2 P_{t_i}\)
bounds the binary log of the product of real forms by
\[
             -\sum_{i\in J} E_i\log_2 P_{t_i}
                   +\int_0^\infty\sum_C R_C\,dh+O(\log T).
\]
Combine this with the two nonarchimedean bases in (2), exactly as
in THREE. The coordinates are integral away from two and three,
with log heights \(O(T)\). A violation of (3) by a fixed proportion
would give a recurring rational relation in a basis by the
rational Subspace Theorem. For an empty basis the assertion is
immediate.

## 3. Two leading configurations are necessary

First apply (3) with \(J=I\). The component containing date zero,
when present, contributes at most \(mH'\) to the integral.
Every other component starts with an upward crossing of h.
Only a unanimous odd step can make such a crossing and it covers
c units of height. In a stretch i of I the crossing component has
\(R_C\le k_i+1\), since it includes an endpoint of that step and
\(\dim K_i=m-1-k_i\). Using the bound m on the remaining
\(o(T)\) crossings gives
\[
               \sum_I \big((1-c)k_i-c\big)l_i\le mH'+o(T).
\]
Write \(L_1=\sum_{k_i=1} l_i\), summing over I. Since
\(\sum_I l_i=T-o(T)\), this gives
\[
                   (2-3c)T-(1-c)L_1\le mH'+o(T).                 \tag{4}
\]

Next restrict to \(J=\{i\in I:k_i=1\}\).
Suppose no two of these stretches have the same \(K_i\)
and different projective \(a_i\). Then every component has
\(R_C\le1\). Indeed, if two different kernels among the selected
observations occur, their span has dimension at least \(m-1\).
Otherwise all the selected leading vectors in that component
belong to one \(U_i\) of dimension \(m-1\), with the same
kernel of dimension \(m-2\). Thus by (3)
\[
                             L_1\le H'+cT+o(T).
\]
Together with (4) this implies
\[
                (2-4c+c^2)T\le (m+1-c)H'+o(T),
\]
contradicting (1), since \(c<0.585\) and
\(2-4c+c^2>0.002\).

Consequently two stretches \(i<k\) have the same kernel of
dimension \(m-2\), with independent \(a_i,a_k\). At every date
of either stretch the vector \((x_{j,t}/A_{j,t})_j\) lies in
the common orthogonal complement \(\langle a_i,a_k\rangle\).
Multiplying back by \(A_{j,t}\) gives exactly the two asserted
forms, since the relative changes in these factors are
\(3^{e_j}\) up to a common factor. Distinctness gives nonzero
second coefficients and distinct exponents. Also \(|e_j|\le B\).
Both lengths have positive limiting ratios to T. If the uniform
claim for some \(\eta>0\) failed, we could have chosen the
sequence with no such pair of lengths even for ratios tending to
zero, a contradiction. This proves the local statement.

## 4. The count pattern on a cycle

As in THREE §3 the m paths from the minimum and its translates by
D have initial log heights \(O_{C,m}(\log N)\) and together have
\(O_{C,m}(\log N)\) exceptional dates on \([0,D)\). Take disjoint
intervals \([L,RL)\subset [N^{1/3},N^{2/3}]\) from powers of
the fixed integer \(R=10^5 m\). There are \(\gg_m\log N\)
intervals. At least half have at most a fixed number B of
exceptional dates. Since their initial logarithms are at most
\(cL+O_{C,m}(\log N)\), (1) holds for all of them for large N.
Apply the local result to each.

On any such interval choose the two stretches i,k. We have
\[
    r_j(t_k)=r_j(t_i)+e_j,\qquad
    x_{jD+t}/x_t=3^{r_j(t)}(1+o(1)),
\]
using the start dates in the original cycle coordinates. The
ratio estimate is uniform by \(N-p\gamma=o(1)\), as shown in
THREE. After taking subsequences we can fix all \(e_j\).
Normalize the vector of states at \(t_i\) by its largest entry and
pass to a limit. The limit is nonnegative, has largest entry one,
has all nonzero entry ratios powers of three, and has the form
\((a+b3^{-e_j})_j\).

Here is the elementary rigidity used at this step. For at least
three distinct integer exponents \(f_j\), a nonnegative nonzero
vector \((a+b3^{f_j})_j\) with all nonzero entry ratios powers
of three is constant or proportional to \((3^{f_j})_j\).
Indeed take three exponents in increasing order with gaps from
the first \(0<u<v\). If \(b\ne0\), the ratio of last-minus-first
to middle-minus-first is
\[
                              (3^v-1)/(3^u-1).
\]
It is a 3-adic unit, and after subtracting one it has 3-order u.
For positive decreasing entries with ratios powers of three
the ratio has negative 3-order. With a zero first entry it
would be a power of three greater than one, and with a zero last
entry it would be \(1/(1-3^{-w})\) for some positive w, also
not a unit. For positive increasing entries, comparison after
subtracting one recovers the first gap u in their exponents
and then the last gap v. Hence \(a=0\).

It follows that the limiting vector is either constant or
proportional to \((3^{-e_j})_j\). Both are strictly positive,
so discreteness of powers of three makes the corresponding
integer offsets \(r_j(t_i)\) exactly zero or exactly \(-e_j\),
respectively, for all sufficiently late samples. This fixes the
offsets at k as well. Each is constant throughout its stretch by
unanimity. We obtain the assertions with \(d=e\) in the first
case and \(d=-e\) in the second. The subsequence argument rules
out even one failing interval on a sequence of growing cycles.
