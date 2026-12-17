# Short affine prefixes span the launch values at almost all low dates

**PROPOSED written theorem.** This uses the elementary estimate
of [Dilations](DILATIONS.md). It applies to unrelated positive
integer paths as well as to any shifts on a single cycle. In
particular there is no hypothesis on the maximum value of a cycle.

Use binary logarithms and \(\gamma=\log 3\). Fix a positive odd
integer c, a positive integer m and constants \(D\ge1,\ \sigma>0\).
Consider m paths of positive integers with at least \(M\ge s^\sigma\)
steps, all states at least s, using either of the following clocks.

* On the odd clock
  \(2^{a_{\nu,i}}x_{\nu,i+1}=3x_{\nu,i}+c\), with odd states
  and \(a_{\nu,i}\ge1\). Use
  \(A_{\nu,i,t}=\sum_{u<t}a_{\nu,i+u}\) for the next t valuations.
* On the shortcut clock
  \(2x_{\nu,i+1}=3^{e_{\nu,i}}x_{\nu,i}+ce_{\nu,i}\), with
  \(e_{\nu,i}=x_{\nu,i}\bmod 2\).
  Put \(n_{\nu,i,t}=\sum_{u<t}e_{\nu,i+u}\).

The sums start at \(u=0\), and \(1\le\nu\le m\) indexes paths.
At a launch date i put \(X_i=(x_{\nu,i})_\nu\). Call i low if
every entry of \(X_i\) is at most \(Ds\). Use the following
rational rows, one for each offset \(t\ge0\) with \(i+t<M\),
\[
   C_{i,t}=
   \begin{cases}
       (2^{A_{\nu,i,t}})_\nu &\text{odd},\\
       (e_{\nu,i+t}3^{-n_{\nu,i,t+1}})_\nu &\text{shortcut}.
   \end{cases}
\]
Up to a scalar common to the columns, these are the terms of the
affine translations in the recurrence normalized back to the
launch.

**Theorem.** As \(s\to\infty\) and the integer \(K\to\infty\),
uniformly over these paths,
\[
   \boxed{\quad
      \#\{0\le i\le M-K:\ i\text{ low},\
           X_i\notin\operatorname{span}_{\mathbb Q}
                          (C_{i,t}:0\le t<K)\}=o(M).
   \quad}                                                        \tag{1}
\]
Thus on almost all low dates the linear relations annihilating
the first K rows must annihilate the actual launch values as well.
All coefficients are allowed, even if chosen after seeing the
paths. The exceptional count is relative to M. We assert no
bound relative to the low dates when they have vanishing density.

## Consequences for positive cycles

Take any two paths as above. Outside \(o(M)\) dates, two **distinct**
low states cannot agree over the next K valuations, or the next K
shortcut bits on the other clock. Indeed the rows would all lie on
the line spanned by \((1,1)\). Thus for any fixed positive proportion
there is a *fixed* common-word length for which fewer than that
proportion of all sufficiently large launches can have such a match.

This applies to every nonzero shift h on a primitive cycle, with
s its minimum. On the odd clock the period is at least
\(s^{1/60}\) by [Lags §1](LAGS.md), and the shortcut period is
at least as large. One can repeat the list as needed. Write M
for the period on the chosen clock and \(w_i\) for its valuations
or shortcut bits. In particular, for any fixed \(\alpha>0\),
\[
   \#\{i:x_i,x_{i+h}\le Ds\}\ge\alpha M
          \quad\Longrightarrow\quad
   \#\{i:w_i\ne w_{i+h}\}\gg_{D,c,\alpha} M                       \tag{2}
\]
uniformly for sufficiently large s. Use a fixed K giving at most
\(\alpha M/2\) matched starts, and charge the other starts to a
mismatch within K dates. This holds at **all** shifts whenever
a fixed proportion greater than \(1/2\) of the states belongs to
\([s,Ds]\), in particular at every fixed spread D.

More generally if a fraction at least \(\alpha>0\) lies there,
then every h of order at least \(\lceil 2/\alpha\rceil\) costs
\(\gg_{D,c,\alpha}M\) mismatches. For \(J=\lceil2/\alpha\rceil\)
take the J translates of the low dates by \(0,h,\ldots,(J-1)h\).
The sum of their indicators has mean at least two. The mean
number of pairs covering a date is at least one by convexity.
Some nonzero multiple \(jh,\ 1\le j<J\) therefore satisfies
(2) with fraction \(1/\binom J2\). Apply the Hamming triangle
inequality.

For comparison, [Eight shifts][eight] proves the valuation
distance conclusion for spread below eight using a stronger
irrationality input. Here D is arbitrary and (1) controls even
the mass of long matched runs. These restrictions do not show
that the remaining words cannot give an extra positive cycle.

## 1. A fixed linear relation

First fix \(r\in\mathbb Z^m\). We prove that the number of low
starts i with
\[
          Z_i=r\cdot X_i\ne0,\qquad
          r\cdot C_{i,t}=0\quad(0\le t<K)                        \tag{3}
\]
is \(o(M)\). Call them hits. The normalized recurrences are
\[
 \begin{aligned}
    2^{A_{\nu,i,l}}3^{-l}x_{\nu,i+l}
       &=x_{\nu,i}+c\sum_{t<l}3^{-t-1}2^{A_{\nu,i,t}},\\
    2^l3^{-n_{\nu,i,l}}x_{\nu,i+l}
       &=x_{\nu,i}+c\sum_{t<l}2^t e_{\nu,i+t}3^{-n_{\nu,i,t+1}} .
 \end{aligned}                                                   \tag{4}
\]
Thus \(2^K\mid Z_i\) at every hit. In particular a hit requires
\(K\le \log s+O_{r,D}(1)\).

Suppose the conclusion fails along a sequence with at least
\(\alpha M\) hits for fixed \(\alpha>0\). Choose
\(0<\sigma_0<\min(\sigma,1)\). In some interval of length
\(M_0=\lfloor s^{\sigma_0}\rfloor\) at least \(\alpha M_0/2\)
dates are hits, by splitting off a final incomplete interval.
Start numbering at the first hit of this interval. For the
remaining hits j in it, every path satisfies
\[
   \begin{cases}
    A_{\nu,0,j}=\lfloor \gamma j\rfloor+O_{D,c}(1) &\text{odd},\\
    n_{\nu,0,j}=\lfloor j/\gamma\rfloor+O_{D,c}(1)
                                                    &\text{shortcut}.
   \end{cases}                                                    \tag{5}
\]
Indeed the logarithmic correction is \(O_c(M_0/s)=o(1)\)
and the two endpoints of each path are low.

Keep a set J of hits, of size at least \(\alpha_1 M_0\)
with \(\alpha_1>0\) fixed, on which the m integer errors in
(5) are fixed. For any two dates \(i<j\) in J, the counts
between them are therefore the **same in every column**,
equal to \(v_j-v_i\), where \(v_j=\lfloor\gamma j\rfloor\)
on the odd clock and \(v_j=\lfloor j/\gamma\rfloor\) on
the shortcut clock.

## 2. Many samples of comparable differences

There is a date \(i\in J\) with at least \(\alpha_1 M_0/2\)
dates remaining in the interval and
\[
                |J\cap[i,i+t)|\ge \alpha_1 t/2
\]
for every positive integer t fitting in the remainder. In fact
minimize the cumulative count of J minus \(\alpha_1/2\) times
the elapsed length over the interval from the new origin. Its
final value is at least \(\alpha_1 M_0/2\), so a minimizer
has the stated remaining length and the next date is in J.

Write \(H=\lfloor\log|Z_i|\rfloor\). Then
\(K\le H\le\log s+O(1)\). For \(t\ge0\) with \(i+t\in J\),
we have, using the corresponding \((\lambda,\omega)\) of
[Dilations](DILATIONS.md),
\[
          z_t=\lambda^{b_t} Z_{i+t}
              =\lambda^{\{\omega t\}} Z_i+O_{r,c,D}(t),
                           \qquad b_t\in\{0,1\}.                 \tag{6}
\]
Indeed the common multiplier on the odd clock is
\(3^t2^{-(v_{i+t}-v_i)}\), and on the shortcut clock it is
\(3^{v_{i+t}-v_i}2^{-t}\). Each has log to base \(\lambda\)
in \((-1,1)\) congruent to \(\omega t\) modulo one, giving
the stated choice of \(b_t\). The cumulative relative error
on each path is \(O_c(t/s)\), and the endpoints at i are at
most \(Ds\), so the absolute error is \(O_{r,c,D}(t)\).

Let \(\tau=\gamma\) on the odd clock, \(\tau=1\) on the
shortcut clock. Fix a small positive \(\eta<\min(1/10,\sigma_0/2)\)
to be reduced below in terms of \(\alpha_1\). Set
\[
              W=\lfloor2^{\eta H}\rfloor,\qquad
              n=\lfloor H/\tau\rfloor .
\]
Thus \(n=o(W)\), \(W=o(M_0)\). Among \(t\in[0,W)\) with
\(i+t\in J\) we can retain \(\gg_{\alpha_1} W\) such that
there are at least \(\beta n\) members of J in
\([i+t,i+t+n]\), where \(\beta>0\) depends only on \(\alpha_1\).
For instance divide \([i,i+W)\) into pieces of length \(n+1\)
and a last fragment. Cauchy–Schwarz gives
\(\gg\alpha_1^2 Wn\) pairs of J in a common piece, ordered
earlier first, and each earlier date accounts for at most n
later dates. This choice of \(\beta\) is independent of \(\eta\).
Fix \(2\eta<\beta/2\).

## 3. Keep just the ends of covered stretches

For any retained start \(j=i+t\) consider the offsets
\[
              \{0\le u\le n:j+u\in J\}.
\]
Divide the ordered list into groups by putting a cut at each
successive gap greater than K. Write their first and last
members as
\[
       0=a_1\le b_1<a_2\le b_2<\cdots<a_q\le b_q\le n .
\]
Here the \(b_l\) are endpoints, separate from the binary choice
in (6). We have
\[
          q\le 1+n/K,\qquad
            \sum_{l=1}^q(b_l-a_l)\ge\beta n-q .                  \tag{7}
\]
On every \([a_l,b_l)\) the relation \(r\cdot C_{j,u}=0\)
holds throughout. In fact each u there is within the next K
terms from a hit \(j+u'\) in that group. Prefix counts between
j and \(j+u'\) are common to all columns by (5), so its row at
\(u-u'\) is a common nonzero multiple of the row at u from j.

Record all these first and last members and the common prefix
counts from j up to each of them. The endpoints are two
increasing lists in \([0,n]\). The counts are at most \(2n+2\)
and weakly increasing in their respective lists. Thus there
are \(2^{o(H)}\) records, since \(q=o(H)\) by \(K\to\infty\)
and the binomial bound gives log cost
\(O(q\log(2H/q)+\log H)\). Keep a largest class of equal records.
The resulting set T of t has
\[
                           |T|\ge W2^{-o(H)} .                   \tag{8}
\]
In particular the record has not frozen any of the internal
digits of the active intervals \([b_l,a_{l+1})\).

## 4. Two counts of the same sums

For each fixed k we bound the number of distinct sums of at most
k signed terms \(z_t\), \(t\in T\). By (6) every sum has size
\(O_k(2^H)\), allowing dependence also on the original fixed
parameters.

In (4) take the interval from \(j=i+t\) to \(j+b_q\).
The signed combination with coefficients r gives \(Z_j\)
modulo \(2^B\) from the translations, where
\[
   B=A_{\nu,j,b_q}\ \text{on the odd clock},\qquad
   B=b_q\ \text{on the shortcut clock}.
\]
This is independent of t and \(\nu\) by the record, and
\(B=\tau b_q+O(1)\). Rational numbers of odd denominator are
reduced in the same congruence. By §3 the only contributions
come from the active intervals.

Consider one such interval \([u,v)\) of length l. On the odd
clock its contribution, apart from c and a sign, is
\[
    2^{A_{\nu,j,u}}3^{-v}
          \sum_{\nu'=1}^m r_{\nu'}
          \sum_{w=u}^{v-1}
                  3^{v-w-1}2^{A_{\nu',j,w}-A_{\nu',j,u}} .
\]
The outside factor is fixed across the class. The remaining
integer has size \(O(l3^l)\). Indeed from the low start at
\(j+u\), the minimum s and the logarithmic correction
\(O_c(n/s)\), we have
\(A_{\nu',j,w}-A_{\nu',j,u}\le\gamma(w-u)+O_{D,c}(1)\).

On the shortcut clock use instead
\[
    2^u3^{-n_{\nu,j,v}}
          \sum_{\nu'=1}^m r_{\nu'}
          \sum_{w=u}^{v-1}e_{\nu',j+w}
              2^{w-u}3^{n_{\nu',j,v}-n_{\nu',j,w+1}} .
\]
Again the factor is fixed. Here the integer has size
\(O(l2^l)\) by the low end at \(j+v\), since the remaining
multiplicative growth from \(j+w+1\) to that end is at most
the state ratio, at most D.

The additional \(\lambda^{b_t}\) from (6) is an integer at
most three. Thus in a sum with at most k terms the entire
interval can still be encoded, after its fixed factor, by one
integer of size \(O_k(l2^{\tau l})\). The cost in bits is
\(\tau l+O_k(\log(l+1))\). The overhead sums to \(o(H)\)
by concavity and \(q=o(H)\). Given these integers the sum
is specified modulo \(2^B\). Its size leaves at most
\(2^{H-B+O_k(1)}\) possible lifts, since \(B\le H+O(1)\).
Using (7), the log cardinality of the whole signed sumset is
at most
\[
      H-B+\tau\sum_{l=1}^{q-1}(a_{l+1}-b_l)+o(H)
            = H-\tau\sum_{l=1}^q(b_l-a_l)+o(H)
            \le (1-\beta)H+o(H).                                 \tag{9}
\]

Now choose a fixed \(d\ge1024/\eta\) and take \(k=2^d-1\).
By (6), (8) and Dilations with \(a=0\), the same sumset has
log cardinality at least \((1-2\eta)H-o(H)\). This contradicts
(9), finishing the fixed-relation proof.

## 5. All relations at once

Suppose (1) fails along a sequence. Sample a date uniformly
among the failures, of which there are at least a fixed positive
proportion. Pass to a subsequence where the expected rank of
the first l rows has a limit for each fixed l. These limiting
expectations are nondecreasing and at most m. Choose a fixed
\(l_0\) so their increase after \(l_0\) is below \(1/4\).
For any fixed \(l>l_0\), on at least half of the failures the
span through l equals the span through \(l_0\) eventually.
Indeed a strict increase costs at least one rank. By a diagonal
choice this still holds for some \(l\to\infty\) with \(l\le K\).

At a low date the \(l_0\) rows have only finitely many
possibilities. On the odd clock each state grows by at most
a factor of two per step for large s, and the lower bound s
then bounds each valuation in that fixed prefix. The shortcut
alphabet is already finite. For each possible span choose an
integer basis over the rationals of its orthogonal complement.
On the selected failures the launch is outside that span, so
one basis vector r has nonzero pairing with it. Some fixed r
thus gives (3) with length l at a positive proportion of starts
on a subsequence. This contradicts §4 and proves (1).

[eight]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/EightShifts.md
