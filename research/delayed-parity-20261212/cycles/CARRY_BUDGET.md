# Partial covers by sparse carry relations

**PROPOSED written proof.** We give a joint bound for finitely many
arcs of a cycle. A selected arc can have a sparse arithmetic relation
on its entire affine numerator, even if its word has no known short
period. Different arcs may use different relations. The intervening
words are unrestricted.

There are two versions.

* The **classical** version uses the [rational S-adic Subspace
  Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
  Its thresholds are ineffective.
* The **effective, truncated** version assumes the short logarithmic
  tangent theorem used in [TANGENT §3](TANGENT.md). This is an
  unverified external preprint assumption. All constants below are
  computable in this version. No practical magnitude is claimed.

The starting points are [PR 229, BINARY_BASES](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/BINARY_BASES.md)
and [PR 232, PERIODS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/periods/PERIODS.md).
We keep the two bases of the first argument. To treat sparse errors we
insert extra columns at their own ternary dates. To obtain effective
thresholds we use finite boxes of multipliers and descend on spaces
of their formal relations.

## 1. Cycle bounds

Write \(\gamma=\log_2 3,\ \beta=\gamma-1\), and use binary logs.
For nonzero integers u define
\[
 b_k(u)=\gamma v_3(u)+
             \sum_{\ell>3\ {\rm prime}}\min(k,v_\ell(u))\log\ell .
\]
In the classical version put \(b=b_\infty=\log|u|-v_2(u)\).
In the truncated version put \(b=b_1\).
In both versions powers of two cost nothing.

Consider a primitive positive cycle with p odd steps and binary clock
\(P=\sum a_i\), where \(2^{a_i}x_{i+1}=3x_i+1\) on odd states.
Take m copies of this cycle, aligned by odd dates with arbitrary
cyclic shifts. Select at most K pairwise disjoint cyclic intervals
of odd departures. For each selected interval of length L write
\[
                 2^{A_t}X'_t=3^L X_t+C_t,\qquad 1\le t\le m ,
\]
where \(X_t,X'_t\) are its initial and final states on track t,
\(A_t\) the binary clock and \(C_t\) its affine numerator or carry.

A permitted relation on this interval has the form
\[
      \sum_{t=1}^m Q_t C_t=\sum_{\nu}3^{L-d_\nu}z_\nu ,
             \qquad 0\le d_\nu\le L .                              \tag{1}
\]
The dates are integers. The right side may be empty. Each \(Q_t\)
is a sum of signed integers q, possibly empty. Use at most K terms
on the right and at most K summands in each \(Q_t\). All individual
q and z are nonzero with log magnitude at most Bp. Choose one
**pivot** track \(\pi\) with \(Q_\pi\ne0\). Require
\[
 W(j)=3^L\sum_t Q_t X_t+\sum_{d_\nu<j}3^{L-d_\nu}z_\nu\ne0
                    \qquad (1\le j\le L).                          \tag{2}
\]
Equal-date terms enter together. This condition prevents a relation
that has already reduced the transformed state to zero.

For fixed positive integers m,K, rational \(B\ge1\) and rational
\(\epsilon>0\), there are \(\delta>0,p_0\) such that if \(p\ge p_0\)
and \(b(q),b(z)\le\delta p\) throughout, then
\[
 \boxed{\displaystyle
        \sum_{\rm selected}(A_\pi+\beta L)
                      \le m\beta p+\epsilon p .}                   \tag{3}
\]
One may choose the pivot separately on each interval. In the truncated
version all the constants can be computed from these parameters.

For example, as \(p\to\infty\) with the individual costs \(o(p)\),

* on one track, a bounded number of arcs with positive carries
  \(C=\sum_\nu 3^{L-d_\nu}z_\nu\) of bounded term count and positive
  coefficients can cover at most \(\beta/\gamma+o(1)\), about 36.91%,
  of the odd dates. This includes a carry of low radical outside
  2 and 3 as a single term in the truncated version, since a nonempty
  odd block has \(3\nmid C\) by its last term.
* on two distinct shifts, \(C_1-2^e C_2=z\) with
  \(0\le e=O(p)\) and \(b(z)=o(p)\), or \(z=0\), qualifies
  by putting the possible term at \(d=L\). Distinct odd initial
  states give (2). The bound on total coverage is
  \(2\beta/\gamma+o(1)\), about 73.81%, and the clock charged on
  each arc can be the **larger** one. The equal-carry case at
  \(e=0\) recovers the principal agreement estimate of PR 229.

These are restrictions on collections of arcs with a bounded
description of the stated kind. Existence of such a cover of a
general cycle is open.

## 2. Open paths and partial vanishing

Use the shortcut map \(T(2u)=u,\ T(2u+1)=3u+2\). Allow m positive
integer tracks, each split into s blocks. In block i require a common
number \(L_i\ge0\) of odd departures. The numbers \(A_{ti}\)
of shortcut steps need not agree. Write
\[
           2^{A_{ti}}X_{ti}=3^{L_i}X_{t,i-1}+C_{ti}.
\]
Some blocks are marked, with relations (1) and pivots as above.
Here (2) is optional. Let G be the total number of pairs \((i,j)\)
in the marked blocks with \(1\le j\le L_i\) and \(W_i(j)\ne0\).

Fix m,s,K,B and positive rational \(\eta\). Suppose all total
clocks per track, log state sizes and log sizes of individual q,z
are at most Bn for a positive integer n. There are
\(\delta>0,n_0\) and a truncation index k such that for \(n\ge n_0\)
and \(b(q)\le\delta n\) for all q,
\[
 \boxed{\displaystyle
 \gamma G \le \sum_t b_k(X_{ts})
     +\sum_{\substack{t,i\ {\rm paid}\\ C_{ti}\ne0}}
                (b_k(C_{ti})-\gamma L_i)^+
     +\sum_{i,\nu} b_k(z_{\nu i})+\eta n .}                        \tag{4}
\]
Here \(u^+=\max(u,0)\). All track-block pairs are paid except
the pivot of each marked block. The last sum is over all right-side
summands. In the classical version take \(k=\infty\), in the
effective version k is a computable positive integer. In particular
\(b_k(z)\le k b_1(z)\) for finite k. There is no smallness
hypothesis on z in (4).

To bound a paid term explicitly, let \(E_j\) count the shortcut steps
preceding odd departure j in its block, numbering from zero. Then
\[
 C=\sum_{0\le j<L}2^{E_j}3^{L-1-j},\qquad
 (b_k(C)-\gamma L)^+\le
       \max_{0\le j<L}(E_j-\gamma j)+\log(L+1)
       \le A-L+\log(L+1)                                         \tag{5}
\]
for \(L>0\). At \(L=0\) the carry vanishes.

### From (4) to (3)

Cut the lap at the interval boundaries and repeat this finite
partition M times with the same marks. First fix M large in terms of
\(m,\epsilon\), then apply (4) at \(n=p\), increasing the fixed size
bound B as necessary. Indeed \(P\le2p\) by multiplying the odd-step
equations. The full lap equation \(x=C/(2^P-3^p)\) and (5) give
\(\log x\le 4p\) at every odd state. Also
\[
 P-\gamma p=\sum_i\log(1+1/(3x_i))=O(\log(p+1))
\]
effectively by distinctness and the harmonic sum.

The sum of the \(A-L\) costs in (5) over all paid blocks is
\(M(m(P-p)-\sum_{\rm selected}(A_\pi-L))\). The total endpoint
charge is at most \(4mp\), independent of M. As every marked date
is nonvanishing, divide (4) by M. Taking \(4m/M<\epsilon/4\),
choosing \(\eta/M<\epsilon/4\), then decreasing \(\delta\) to
absorb all z costs using the resulting k, and finally increasing
\(p_0\) to absorb logarithmic terms proves (3). One can take extrema
over the finitely many partition sizes.

## 3. Dated columns for (4)

Put \(r_i=L_1+\cdots+L_i,\ r_0=0,\ R=r_s\).
The following integer columns, each a single number on the given
instance, have the indicated dates.
\[
\begin{array}{ll}
  Z_{ti}=3^{R-r_i}X_{ti},\quad 0\le i\le s & r_i\\
  D_{ti}=3^{R-r_i}C_{ti}                  & r_{i-1}\\
  Y_{\nu i}=3^{R-r_{i-1}-d_{\nu i}} z_{\nu i}
                                           & r_{i-1}+d_{\nu i}.
\end{array}
\]
These are called the basic columns. Omit zero columns throughout.
A D column has its **start** date for accounting, even though it
may have much less ternary divisibility than this date suggests.
The first identity below is needed to handle that difference.
\[
 \begin{split}
 Z_{t,i-1}&=2^{A_{ti}}Z_{ti}-D_{ti},\\
 P_i:= Q_{\pi i}D_{\pi i}
     &=\sum_\nu Y_{\nu i}-\sum_{t\ne\pi}Q_{ti}D_{ti},\\
 V_{ij}:=3^{R-r_i}W_i(j)
     &=\sum_t Q_{ti}2^{A_{ti}}Z_{ti}
               -\sum_{d_{\nu i}\ge j}Y_{\nu i}.                   \tag{6}
 \end{split}
\]
The last two identities are for marked blocks. Include the nonzero
P and V as auxiliary columns. There are at most \(K+1\) different
expressions for V per block, since the subset of included terms
changes only at the indicated dates. For \(h=r_{i-1}+j\) the last
expression uses only basic columns of dates at least h. But the
definition in terms of the *earlier* summands gives
\[
                            v_3(V_{ij})\ge R-h+1                   \tag{7}
\]
whenever nonzero. It is this extra order, aggregated across dates,
that pays for the left side of (4).

## 4. Finite boxes and rational dependencies

Here is the finite construction used to exploit (6). Let \(u_1,\ldots,u_l\)
list all multipliers \(2^{A_{ti}}\) and all individual summands q in
the \(Q_{ti}\). Fixed bounds on l and on the total number f of
columns depend only on m,s,K. Write \(u^\alpha=\prod u_a^{\alpha_a}\).
Use an array of coordinates
\[
                  u^\alpha F,\quad 0\le\alpha_a\le J
\]
for each nonzero basic or auxiliary column F. J will be fixed
independently of n. The index ranges include all integer tuples
in the box. Use only the finitely many possible patterns of marks,
vanishings, order and equality of dates, and subsets in (6).
Although n varies, the lengths between consecutive dates enter
only as weights.

Work on rational linear subspaces W of the array space starting
with the relations (6) and all their monomial multiples that fit
inside the box. Include **both** expressions for \(P_i\) in (6).
Only the rightmost expression there for V is needed as a formal
relation. Multiplication by a generator is an index shift. After
expanding Q, these relations use shifts of size at most two.
Actual arrays satisfy them.

Close the equations by the following rule. Whenever for any one F
a rational linear combination \(\sum c_\alpha u^\alpha F\)
vanishes identically on W, impose the same relation for every
other nonzero column. This preserves every actual array since
each F used is nonzero. A basis of the relations suffices each
time. Repeat until W stops shrinking. Discard W if a coordinate
vanishes identically. The resulting ranks of the coordinate forms
on W for the box of size a on a **single** column are the same
for every F. Denote this common rank by \(\rho(a)\). Thus
\[
                 1\le \rho(a)\le(a+1)^l .
\]

Fix a small rational \(0<\theta<1\). Choose an even J so large
that \((1-\theta)^{-J/2}>(J+1)^l\). There must be an even
\(2\le a\le J\) with
\[
                  \rho(a-2)\ge(1-\theta)\rho(a).
\]
Put \(\rho=\rho(a)\). Write \(F[c]\) for the span of the
coordinate forms of F with exponents in the box of size c,
viewed in \(W^*\). Replacing any one \(F[a]\) by \(F[a-2]\)
loses at most \(\theta\rho\) dimensions. This is enough even
when the actual integer multipliers satisfy many relations.

Let \(U_h\) be the span of \(F[a]\) for basic columns of dates
at least h, \(0\le h\le R+1\), and put
\[
      q_h=\dim U_h-\dim U_{h+1}\ (0\le h\le R),\qquad
      D=\dim U_0,\qquad
      B_*=\gamma\sum_{h=0}^{R}q_h(R-h).
\]
Thus \(1\le D\le f\rho\). These are ranks of **linear forms** on W.
No rational independence of an evaluated list of integers is being
assumed.

## 5. Two bases

### Low cost at infinity and two

Take a basis of \(U_0\) in decreasing order of date, extending from
\(U_{h+1}\) to \(U_h\) by \(q_h\) forms at h. Prefer the following
basic columns at any tied date, using all available shifts in the box.

* Terminal states \(Z_{ts}\).
* All Y and the paid D columns.

At most \(2f\theta\rho\) basis entries overall need come from
the other columns. Indeed for a marked pivot with \(D_{\pi i}\ne0\),
the space \(P_i[a-2]\) lies in \(D_{\pi i}[a]\) by the first
expression for \(P_i\), and is generated within the span of
preferred columns of the same or later dates by the second expression.
Its dimension is at least \((1-\theta)\rho\).
Hence a pivot D needs at most \(\theta\rho\) extra dimensions.
After adding these, process nonterminal Z in reverse block order,
also at tied dates. By the first line of (6) each
\(Z_{t,i-1}[a-2]\) is already spanned by \(Z_{ti}[a],D_{ti}[a]\).
This proves the stated bound.

Let S denote the first three sums on the right of (4).
For now take k at least D, or infinite. Both \(b_k\) versions
are subadditive on products. For an unshifted preferred column at
date h the cost \(b_k(F)\) is at most \(\gamma(R-h)\) plus its
contribution to S. Each such column contributes at most \(\rho\)
entries. For other columns a bound \(\gamma(R-h)+B_1n\) suffices,
with e.g. \(B_1=5B+2\) by (5). The shifts add at most
\(lJk\delta n\) per entry in the finite k case, and
\(lJ\delta n\) in the classical case. Write \(k'=k\) for finite
k and \(k'=1\) otherwise. Thus the low basis w satisfies
\[
 \sum_{w} b_k(w)
 \le B_*+\rho S+2f\theta\rho B_1 n
                            + f\rho lJ k'\delta n.                 \tag{8}
\]

### High ternary order

For each \(1\le h\le R\), list all shifted Z and Y basic columns
in the box of size a with dates **strictly before** h.
After projection to \(U_0/U_h\) these span at least
\(\dim U_0-\dim U_h-f\theta\rho\) dimensions. Indeed every earlier
D in the box of size \(a-2\) is expressed by the first line
of (6) in Z columns in the box of size a. All listed columns
have order at least \(R-h+1\).

If h is counted by G, also list \(V_{ij}\) with shifts in the
box of size \(a-2\) at this h. They belong to \(U_h\) by (6),
satisfy the same order bound by (7), and add at least
\((1-\theta)\rho\) dimensions to the projected lower bound.
Process the lists in increasing order of h retaining independent
forms, then complete from basic columns. All entries are integers,
and through stage h all entries retained have order at least
\(R-h+1\). Counting these layers of divisibility gives a basis v
with
\[
 \begin{split}
 \gamma\sum_{v}v_3(v)
 &\ge\gamma\sum_{h=1}^R(\dim U_0-\dim U_h-f\theta\rho)
                              +\gamma(1-\theta)\rho G\\
 &\ge B_*+\gamma\rho G-\gamma(f+1)\theta\rho R.                   \tag{9}
 \end{split}
\]
When R vanishes (4) is immediate.

## 6. Comparing the bases and finishing the descent

The low basis w gives independent coordinates on a quotient of W.
The high basis v is obtained from it by a fixed rational invertible
matrix. For \(D\ge2\), apply [TANGENT (7)](TANGENT.md#3-outside-primes-and-truncation)
to w, with its coordinate forms at infinity and two, the forms for
v at three, and just the coordinate basis outside. The vector is
integral. Its log max norm is at most \(B_2 n\) for a computable
\(B_2\) depending on J and the fixed parameters. With exponent
\(\eta/(4B_2)\), off a computable finite list of proper rational
linear subspaces this gives
\[
             \gamma\sum_v v_3(v)
                     \le \sum_w b_k(w)+\eta n/4                   \tag{10}
\]
for any \(k\ge D\), since the outside excess orders are subtracted
from \(\log|w|-v_2(w)\). In the classical case use the usual
S-adic Subspace Theorem and \(k=\infty\). For \(D=1\) the two
forms are fixed nonzero rational multiples of one another. Their
order difference is bounded and (10) holds for sufficiently large n.

The exceptional subspaces pull back to **proper** rational linear
subspaces of W because the low coordinate map is surjective.
Repeat the closure and basis construction on each of them.
Dimension decreases strictly. All choices of bases can be made
from the finite lists above, with ties resolved by a fixed ordering.
There are finitely many patterns of date ordering and subsets, so this
descent terminates without any dependence on the magnitudes of the
date gaps. Take the largest of the thresholds needed at the leaves.

Finally, one may first choose \(\theta\) with
\((2fB_1+\gamma(f+1)B)\theta<\eta/4\), then J, then take
\(k=f(J+1)^l\) for the truncated version, then choose
\(f l J k'\delta<\eta/4\). Use upper bounds for f and l
throughout. Combining (8)–(10), cancelling \(B_*\), using
\(R\le Bn,\rho\ge1\) and dividing by \(\rho\) proves (4).

## 7. Partial periodic covers with no exceptional scales

A direct consequence for simple shortcut paths clarifies the
quantifiers. Fix \(K\ge1,\ B\ge1,\epsilon>0\) with K integral and
the other parameters rational. There are \(\delta>0,n_0\) such that
for **every** \(n\ge n_0\), every positive start x with
\(\log(x+1)\le Bn\) and all states through step n distinct, the
following holds. Take at most K disjoint parity intervals in the
first n steps, each of any positive length with some period at most
\(\delta n\). Let A be their total length and U the number of odd
ticks **outside** them. Then
\[
            A\le\log x+\beta U+\epsilon n,\qquad
       \gamma A\le\log x+\beta n+\epsilon n.                      \tag{11}
\]
The constants are effective under the tangent input. The classical
claim makes no exception for lengths but gives no computable last
exceptional scale. Compare the explicit count of dyadic exceptions
in PR 232, PERIODS §5. Its permitted period size is quantitative.
We make no claim to retain that size.

Indeed shrink each period r to at most its interval length if
necessary. For the first r letters let l count the odd letters,
let u be the affine numerator, and set \(Q=2^r-3^l\ne0\). For
the rotation of this word beginning at the interval endpoint
let v be the corresponding numerator. The formal affine map
on the interval, with length a and L odd ticks, takes the periodic
rational \(u/Q\) to \(v/Q\). This follows by composing copies
of the word and then a prefix, which sends a fixed point of the
original composition to a fixed point of the cyclically shifted
composition. Therefore
\[
                      Q C=2^a v-3^L u .
\]
Use this as (1) with one q equal to Q and possible terms
\(z=2^a v,-u\) at \(d=L,0\) respectively. All charges, even
\(b_\infty\), are at most \(3r+1\) by (5) or the elementary
word bound \(0\le u,v\le3^r\). The word bound follows by
comparing the affine map at zero with the all-odd composition.
For \(1\le j\le L\), \(W(j)=3^L(QX-u)\ne0\) since equality
would make the actual initial state X return after r steps.

Apply (4) to the one track partitioned at the selected cuts, using
a fixed size bound increased in terms of B. Such a bound holds since
\(T(y)+1\le(3/2)(y+1)\). There are boundedly many blocks. Take
\(\eta<\epsilon/4\), then decrease \(\delta\) and increase \(n_0\)
to cover the q and z costs. Write H for the total number of odd
ticks. By multiplying the actual step equations and using distinctness,
\[
                 \log T^n(x)=\log x+\gamma H-n+O(\log(n+1)).
\]
Use this upper bound on the terminal charge. The gap charges in
(5) total at most \(n-A-U+O_K(\log(n+1))\), and \(G=H-U\).
This yields the first inequality of (11), and \(U\le n-A\)
gives the second.

On a primitive shortcut cycle the same argument for the relation,
then (4) on M laps as in §2, gives
\[
                       A+\beta G\le\beta p+\epsilon p,
\]
where p is the odd period, G the covered **odd** ticks and A the
covered **shortcut** ticks. Take at most K disjoint parity arcs of
periods at most \(\delta p\) with \(\delta<1\). A return after r
steps would contradict primitivity. The identity \(P\le2p\) and
the same lap argument apply for cuts at even states as well, by
using the shortcut composition on the full lap. Thus this statement
allows even-only marked arcs too.
