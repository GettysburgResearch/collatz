# How much of an ordinary trajectory can consist of long binary runs?

**PROPOSED written results.** Work on **positive ordinary odd
states** with \(2^{a_i}x_{i+1}=3x_i+1,\ a_i=v_2(3x_i+1)\).
For m consecutive odd states with
\(\sum_{j<m-1}a_j\le\lfloor\log_2 x_0\rfloor\), read the
first approximately \(i\log_2 3\) leading binary digits of the
i-th state, \(0\le i<m\). Even the first and last run in each
row count. For every fixed \(\delta>0\), the fraction of this
board occupied by runs of identical digits of length at least
\(\delta m\log_2 3\) is at most
\[
                             \boxed{1/2+o(1)} .
\]
The half is sharp for \(0<\delta\le1/2\). We give the full curve
for all \(\delta\), and exact exponential counts when starting
high enough to prescribe **every** halving exponent separately.

The run geometry comes from PR 230 at
f5fd2bf15543c05146dcfd4d0561eea82cfcb07b, under
`research/ordinary-rigidity-20261212/`, especially
[TRIANGLES §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/TRIANGLES.md)
and [QUADRATIC §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md).
We use the rational S-adic Subspace Theorem as in QUADRATIC,
Poisson summation, and the rank and counting arguments of
[REALIZATION](../gates/REALIZATION.md) and
[CROSSOVER §2](CROSSOVER.md). We give the changes for **real**
rather than binary approximation. No December 11 preprint input
is needed.

This is a statement about the leading digits. The remaining
half need not have bounded run lengths. Nothing here controls
the trailing digits that determine the halving exponents.

## 1. The sharp bounds

Write \(\gamma=\log_2 3,\ E_i=\sum_{j<i}a_j\),
\(L=\lfloor\log_2 x_0\rfloor\). On row i use the ordinary binary
expansion without leading zeros of
\[
                        N_i=\lfloor 2^{E_i-L} x_i\rfloor .
\]
Assume \(E_{m-1}\le L\). Define the common mantissa
\[
 X=2^{-L}x_0+\sum_{j=0}^{m-2} 2^{E_j-L}3^{-j-1}.
\]
Expanding the odd-step equations gives
\[
     2^{E_i-L}x_i=3^i X-\sum_{j=i}^{m-2}2^{E_j-L}3^{i-j-1}
                          \in[3^i X-1/4,3^i X].                    \tag{1}
\]
Indeed \(E_j-L\le-(m-1-j)\), giving the error bound and
\(1\le X<2+2^{1-m}\). The row has
\(\gamma i+O(1)\) digits. Using the first
\(\lfloor\gamma i\rfloor\) instead is discussed below.
The clock hypothesis includes all paths with the first m states
at least \(2^{4m}\) for large m, since then
\(2^{E_i}x_i=3^i x_0(1+O(m2^{-4m}))\).

For \(0<\delta<1\), let
\[
     U_\delta=\frac{2}{\gamma m^2}
         \sum_{i<m}\sum_{\text{runs on row }i}
                        l\,1_{\{l\ge\delta\gamma m\}}
\]
where l is the number of digits in the run. The exact total
number of digits differs from \(\gamma m^2/2\) by \(O(m)\).
Define for \(0\le d\le1\)
\[
 B_\delta(d)=
 \begin{cases}
  0,&d\le\delta,\\
  d^2-\delta^2-(2d-1-\delta)_+^2,
                    &\delta<d\le 1/2+\delta,\\
  d^2-2(d-1/2)^2,&d>1/2+\delta .
 \end{cases}                                                       \tag{2}
\]

**G19.** Uniformly over all positive starts with \(E_{m-1}\le L\),
\[
     U_\delta\le B_\delta(1)+o(1)
       =\begin{cases}
             1/2+o(1),&\delta\le1/2,\\
             2\delta(1-\delta)+o(1),&\delta>1/2 .
         \end{cases}                                               \tag{3}
\]

**G20.** Prescribe any m positive halving exponents, choosing
the integer L with \(L\ge E_m+\lceil\gamma m\rceil\).
Draw \(x_0\) uniformly
from odd integers in \([2^L,2^{L+1})\) realizing those exponents.
They all satisfy the clock condition. For
\(0<u<B_\delta(1)\) let \(d\in(\delta,1)\) be the unique
solution of \(B_\delta(d)=u\). Then
\[
                   \Pr(U_\delta\ge u)=3^{-md+o(m)} .             \tag{4}
\]
The exponent is uniform in the word and L and also valid with
a strict threshold. Along sequences it suffices that
\(L-E_m\ge\gamma m-o(m)\). In particular the upper bound (3) can be
approached with **any** such prescribed words. These are
changing high starts with a prescribed finite prefix.

The same statements hold for the first \(\lfloor\gamma i\rfloor\)
digits alone, with an empty row allowed. Shortening by a bounded
amount sandwiches the counts between thresholds
\(\delta\pm O(1/m)\), up to \(O(m)\) lost digits in total.
Use (2) and continuity, taking fixed slightly different
thresholds first.

## 2. Rational centers and the limiting run geometry

For the moment take arbitrary \(1\le X<5/2\). For integers
\(0\le B<m,\ H\ge0,\ u>0,\ \gcd(u,6)=1\), put
\[
 \begin{split}
      Y&=2^H3^{-B}u,\qquad b=B/m,\qquad
      h=\min(b,H/(\gamma m)),\\
      p&=\min(1,-m^{-1}\log_3|X-Y|),\qquad
      r=b-h,\qquad d=p-r .
 \end{split}
\]
Use \(p=1\) at equality. Keep the labels with \(d>0\), using
the list \((b,h,p)\) on \(0\le h\le b\le1,\ 0\le p\le1,\ d>0\).
The raw value \(H/(\gamma m)\) differs from h by at most \(2/m\)
since \(Y\le4\). Each center has a unique representation by its
orders at two and three.

There are uniformly boundedly many labels on each window
\(d\ge\epsilon>0\). Indeed two labels satisfy
\[
        3^{m(\min(h_i,h_j)-\max(b_i,b_j))}
        \le |Y_i-Y_j|
        \le 2\cdot 3^{-m\min(p_i,p_j)}.                            \tag{5}
\]
The lower bound follows by clearing denominators and extracting
the common two-power. Thus the open triangles
\[
                    v<p_i,\quad w<h_i,\quad v+w>b_i
\]
are disjoint after each inequality is tightened by \(2/m\).
For \(d_i\ge\epsilon\) and large m these shrunken triangles
have area bounded below in terms of \(\epsilon\) inside a fixed
bounded region of the plane. Here the triangles are taken in
full, even at negative w. Extract limiting lists by local
convergence on \(d>0\), as in REALIZATION §2. This retains
every positive-height subsequential limit and approximates
every finite sublist simultaneously. The limiting triangles
have disjoint interiors.

For a label and a physical row of time \(t=i/m\), its predicted
normalized run length, in units of \(\gamma m\), is
\[
           W(t)=1_{\{t\ge b\}}\min\{h,(h+p-t)_+\}.                \tag{6}
\]
We justify this description on every row satisfying (1) and
also for \(N_i=\lfloor 3^iX\rfloor\). The additive error in the
real number before flooring is at most \(1/4\), uniformly in i.
A run of length l with upper endpoint at digit position H,
meaning its positions end at \(H-1\) with positions starting
at zero, gives an odd multiple \(2^H C\) within \(2^{H-l}\)
of the number before flooring. For zeros take the lower
boundary of the \(2^H\) block, for ones the upper. C is positive,
allowing an all-ones leading run. When \(l<H\), the preceding
opposite bit also gives a lower bound \(2^{H-l-1}\) on
that distance. This is the elementary run argument of TRIANGLES.

For \(l\ge\epsilon\gamma m\) we have \(C\le3^i\) for large m
by (1). Strip the powers of three in C, setting
\(B=i-v_3(C),\ u=C/3^{v_3(C)}\).
The preceding distance bounds give a retained label with
\[
                l/(\gamma m)=W(i/m)+O(1/m).
\]
Indeed when \(l<H\), \(\log_2|3^iX-2^HC|=H-l+O(1)\),
and when \(l=H\) that distance is bounded. Capping p at one
does not change the formula beyond the rounding error, since
\(i\le m\).

Conversely if \(W(i/m)\ge\epsilon>0\), the real number before
flooring is within \(3^{i-mp}+1/4\) of
\(2^H3^{i-B}u\), an odd multiple of \(2^H\).
This distance is \(o(2^H)\). There is a digit change at H
including a possible leading padding bit, giving the run on
the appropriate side of the boundary. Its normalized length
is \(W(i/m)+O(1/m)\) by the same distance bounds. Different
such labels give distinct runs on this row by uniqueness of
the relevant odd multiple and normalization at three.
In particular every macroscopic run comes from this list.

For a limit list along any sequence of boards, (6) now gives
\[
     \limsup U_\delta
            \le\sum_j 2\int_{b_j}^1
                   W_j(t)1_{\{W_j(t)\ge\delta\}}\,dt .            \tag{7}
\]
Only boundedly many labels with \(d_j\ge\delta/2\) need
be considered. This follows from the row bounds by representing
the row sums as integrals of step functions, using upper limits
away from the finitely many birth times. The lower bound with
a strict length threshold holds for each converging finite
collection of labels, by the same reasoning with lower limits.

## 3. The exact arithmetic constraints

We show that every nonempty finite sublist I of a limiting
list satisfies
\[
 \boxed{\quad
     \sum_{i\in I} d_i\le P,\qquad
     \sum_{i\in I} d_i\le P+\max_I h_i-\min_I b_i,\qquad
                       P=\max_I p_i .
       \quad}                                                      \tag{8}
\]
The singleton case follows from \(d_i=p_i+h_i-b_i\)
and \(h_i\le b_i\). Use actual approximating labels and the
vector of centers \(Y_i\). It is integral outside three and
multiplication by \(3^m\) gives integers of size \(O(3^m)\).
The local data in base-three logs, normalized by m, are
\[
 \log_3|Y_i|_2/m\to-h_i,\qquad
 \log_3|Y_i|_3/m\to b_i,\qquad
 |Y_i|_\infty=O(1),\quad
 |Y_i-Y_j|_\infty\le 3^{-m\min(p_i,p_j)+o(m)} .
\]

For the first bound take a rational subspace W of least
dimension containing these vectors along an infinite subsequence
and pass to it. For the second require W also to contain the
all-ones direction and work on the quotient by that direction,
as in REALIZATION §2. For at least two indices the projected
vectors are nonzero by the distinctness of the centers. In
both applications no fixed proper rational subspace of the
space in use can contain infinitely many of its vectors.

A basis L consists of coordinates independent on W of full
rank there. At two take a basis minimizing the sum of
\(-h_i\), and at three one minimizing the sum of \(b_i\).
At infinity take a basis maximizing the sum of \(p_i\),
including an index with \(p_i=P\) as anchor. Use differences
from this anchor, keeping the anchor coordinate as well
in the first application. For the second application use
differences also at two and three within the selected bases,
anchoring respectively at a largest h and a smallest b in I.
Greedy selection allows these anchors. The differences form
bases on the quotient because every coordinate takes value one
on the all-ones vector.

Apply the rational S-adic Subspace Theorem in the product
form spelled out in REALIZATION §2. In the quotient use any
one basis of differences as coordinates. The same clearing
factor \(3^m\) works. The product bound implies
\[
       \max_L\sum_{i\in L}p_i-P
            \le \min_L\sum_{i\in L}r_i+C,\qquad
       C=0\quad\text{or}\quad C=\max_I h_i-\min_I b_i              \tag{9}
\]
respectively. Indeed the two separate minima of sums at two
and three add to at most the minimum of the sums of
\(b_i-h_i\) on one basis. Omitting the anchors in the quotient
adds precisely the stated correction. A fixed positive violation
would force an exponentially small product infinitely often.

Finally the coordinate forms on W at active indices
\(b_i-h_i<s<p_i\) are independent. At this s their h's are
distinct by (5), so the orders at two separate linearly in m.
No fixed rational dependence can have a unique term of minimal
binary order. Hence the greedy rank comparison of CROSSOVER §2
applies with \(r_i=b_i-h_i\). Explicitly for
\(L_s=\{p_i>s\}, H_s=\{r_i>s\}\), relations on \(L_s\)
restrict injectively to coefficients on \(H_s\) almost everywhere.
With ranks on W this gives
\[
       |L_s|-\operatorname{rk}(L_s)
            \le |H_s|-\dim W+\operatorname{rk}(H_s^c).
\]
Integration from zero to one and greedy bases in decreasing p
and increasing r give
\[
         \sum_i p_i-\max_L\sum_{i\in L}p_i
              \le\sum_i r_i-\min_L\sum_{i\in L}r_i .
\]
Combining with (9) proves (8). In particular
\(\sum_i d_i\le1\) for the whole limiting list.

## 4. A real counting and realization theorem

For uniform real \(X\in[1,2)\) the lists of §2 satisfy a large
deviation principle with speed m in **base three**. The rate
function is \(\sum_i d_i\) for lists satisfying (8) on every
finite sublist and \(+\infty\) otherwise. This also identifies
all attainable lists. We give details since the varying
exponents now control a real interval.

Call a finite target list strict if the first inequality in
(8) is strict on every nonempty sublist and the second is
strict on sublists of size at least two. A finite admissible
list can be approximated by strict ones with \(0<h_i<b_i<1\),
\(p_i<1\). First take a common small convex combination of each
triple with the degenerate triple
\((b,h,p)=(3/4,1/4,1/2)\). This scales all heights by the
same factor and makes the first inequality strict while
preserving the second. Decrease all p by a sufficiently small
common amount, making every nonsingleton second inequality
strict. The heights stay positive.

Fix a nonempty finite admissible list with n labels. For
exponent choices \(H_i,B_i\) as in §2 tending to the targets
in the sense
\[
       H_i/(\gamma m)\to h_i,\quad B_i/m\to b_i,
       \qquad c_i=2^{H_i}3^{-B_i},
\]
also take real precision parameters \(p_i^{(m)}\to p_i\)
and put \(D_i=3^{m p_i^{(m)}}\). For a fixed positive integer
q and residue classes \(e_i\bmod q\), consider
\[
 \mathcal I=\int_{\mathbb R} f(X)
       \prod_i\sum_{u_i\equiv e_i\bmod q}
               \Phi_i(D_i(X-c_i u_i))\,dX,                        \tag{10}
\]
where \(f,\Phi_i\) are fixed smooth compactly supported
nonnegative functions with positive integrals. Poisson summation
in each progression gives the prefactor
\[
            \prod_i(qc_iD_i)^{-1}
                        =3^{-m\sum_i d_i+o(m)}
\]
times a sum over \(\ell\in\mathbb Z^n\) of Fourier values of f
and the \(\Phi_i\) at the respective coordinates of
\[
        \frac1q\left(-\sum_i\frac{\ell_i}{c_i},\
                      \left(\frac{\ell_i}{c_iD_i}\right)_i\right).
                                                                    \tag{11}
\]
Each term has a phase of absolute value one, equal to one at
the origin. Use Fourier kernel \(e^{-2\pi i x\xi}\).

**Dual estimate.** For a strict target the shortest nonzero
vector in (11) tends to infinity. For any admissible target
its length is at least \(3^{-o(m)}\), in the sense that it is
eventually larger than \(3^{-\epsilon m}\) for each fixed
\(\epsilon>0\).

For the first claim suppose there are bounded vectors along
an infinite subsequence, and for the second suppose the lengths
are at most \(3^{-\epsilon m}\). Write \(\epsilon=0\) in the
first case. Pass to fixed nonempty support I and put
\(Z_i=\ell_i/c_i\) there. We have
\[
 \begin{array}{c|ccc}
   v&\infty&2&3\\ \hline
   m^{-1}\log_3 |Z_i|_v
          &\le p_i-\epsilon+o(1)&\le h_i+o(1)&\le -b_i+o(1).
 \end{array}
\]
Also \(|\sum_i Z_i|\le 3^{-\epsilon m+o(m)}\).
The vector is integral after multiplying by \(2^{\max H_i}\)
and has cleared height \(3^{O(m)}\).

If no fixed rational relation holds infinitely often, use all
coordinates at two and three, and at infinity replace a
coordinate of largest p by their sum. The normalized log of
the product is at most
\[
                \sum_{i\in I} d_i-P-|I|\epsilon+o(1),
\]
strictly negative by hypothesis, contradicting the same
Subspace Theorem. As usual dimension one uses the product
formula. Otherwise take a smallest sublist J admitting a fixed
rational dependence along a subsequence. On its hyperplane
any \(|J|-1\) coordinates give a basis. There is no further
independent fixed relation on a subsequence since elimination
would contradict minimality. Omit a coordinate of largest p
at infinity, largest h at two, smallest b at three. The
normalized log product is then bounded by
\[
       \sum_{i\in J}d_i-\max_J p_i-\max_J h_i+\min_J b_i
                       -(|J|-1)\epsilon+o(1),
\]
again strictly negative because \(|J|\ge2\). This proves
the dual estimate.

By packing balls at the minimum spacing in \(\mathbb R^{n+1}\)
and using rapid Fourier decay, the sum in (11) is bounded
in absolute value by \(3^{o(m)}\), and in the strict case
the nonzero terms sum to \(o(1)\). For example a ball of
radius R contains at most \((1+2R/\rho)^{n+1}\) points if
\(\rho\) is the minimum spacing. Use dyadic shells starting
at radius one, or at \(\rho\) when \(\rho\to\infty\).
Thus (10) is at most \(3^{-m\sum d_i+o(m)}\), with matching
exponent for strict targets by the positive term at zero.

For an upper bound on the probability of capturing specified
labels, take \(q=1\), and majorants for \([1,2]\) and
\([-1,1]\) in (10). Use precision parameters tending to the
limiting p from below the actual precision, including at
\(p=1\). There are only polynomially many choices of the
\(H_i,B_i\) for a fixed number of retained labels. It follows
that families in which distinct labels converge uniformly to
any prescribed finite sublist have probability at most
\(3^{-m\sum d_i+o(m)}\). Indeed pass to a largest exponent
class and take the infimum of each actual precision in that
class. Nonadmissible captures are impossible eventually by §3.

For a strict target with \(0<h_i<b_i<1\) take rounded H,B,
\(p_i^{(m)}=p_i,\ q=6,\ e_i=1\), and minorants supported in
\((1,2)\) for f and \((1/3,2/3)\) for each \(\Phi_i\).
Choose the functions bounded by one. For each i at most one
term contributes for each X since \(c_iD_i\to\infty\).
The resulting \(u_i\) are positive and prime to six.
The actual precisions converge to the desired ones, giving
the lower capture exponent \( -\sum d_i\). Distinct desired
labels remain distinct since repeated positive triples would
violate (8).

Finally use the compactness argument of REALIZATION §§4–5.
To be explicit, the local count bound of §2 gives compact
closure of the lists in the vague topology. Admissibility
is closed by (8), and the rate is lower semicontinuous by
finite sublists. Shrinking neighborhoods of any list invoke
the upper capture bound on any finite sublist. A finite subcover
gives the upper bound on a closed set. For a strict finite
target inside an open set, failure to be in the open set despite
the prescribed captures requires some extra label of height
at least a fixed \(\epsilon>0\). Otherwise an escaping sequence
would converge to the prescribed list. Capture of such extra
labels costs at least \(\epsilon\) more in the exponent by
the upper bound, using compactness to cover their possible
locations by finitely many neighborhoods. This also works
for the empty target. Discarding these cases preserves the lower
exponent inside the open set. Finite truncations followed by
the strict perturbation above give the open lower bound at
every admissible list. This proves the claimed rate and the
realization assertion by taking shrinking neighborhoods.

## 5. Optimizing the visible area

For one label of height \(d>\delta\), write \(t=b+y\).
Its predicted width for \(0\le y\le1-b\) is
\[
                   \min(h,(d-y)_+)\le\min(b,(d-y)_+).
\]
If \(b<\delta\) the contribution in (7) vanishes. For
\(b\ge\delta\), replacing h by b and integrating gives
\[
  2\int_b^1 W(t)1_{\{W(t)\ge\delta\}}\,dt
      \le d^2-(d-b)_+^2-\max(\delta,d+b-1)^2 .                    \tag{12}
\]
Indeed in the triangular integral \(2\int_0^d(d-y)\,dy\),
cut the width off above b and discard widths below
\(\max(\delta,d+b-1)\) at the end. These losses have disjoint
interiors since \(d\le1,\ b\ge\delta\). At \(d\le\delta\)
the contribution is zero even for the weak threshold, since
the equality \(d-y=\delta\) occurs at most at one date.

The maximum in (12) over b is \(B_\delta(d)\). For
\(2d-1\le\delta\) one can take \(b=d\), losing just
\(\delta^2\). For \(\delta<2d-1\le2\delta\) take
\(b=1-d+\delta\). For \(2d-1>2\delta\) take \(b=1/2\).
These minimize the sum of the two squares, as seen by
balancing \(d-b,d+b-1\) whose sum is \(2d-1\), subject
to the stated cutoffs. All are achieved with \(h=b,\ p=d\).
For \(d\in(\delta,1)\) these maximizers have \(b>\delta\),
so a strict run-length threshold gives the same integral.

The function in (2) is continuous and strictly increasing on
\([\delta,1]\), by direct differentiation in the interiors.
It is superadditive on total lengths at most one. To check this,
let \(B_0(d)=d^2-2(d-1/2)_+^2\).
For \(x+y\le1/2\) superadditivity of \(B_0\) is immediate.
For \(x\ge1/2\) and \(x+y\le1\) the surplus is
\(2y(1-x-y)\). If \(x,y<1/2\) but \(x+y>1/2\), maximize
\(x^2+y^2\) at a boundary value \(1/2\) and use the same
calculation. Now \(B_0(d)-B_\delta(d)\) is nonincreasing for
\(d\ge\delta\): it is constant up to \(1/2\) if that range
occurs, then decreases to zero or to the right endpoint,
as follows from (2). Thus the same superadditivity holds
for \(B_\delta\) when both arguments exceed \(\delta\).
If one is smaller, use monotonicity.

By (7)–(8) and superadditivity,
\[
                 \limsup U_\delta\le B_\delta\Big(\sum_i d_i\Big)
                                      \le B_\delta(1) .            \tag{13}
\]
Every sequence admits this extraction, proving the uniform G19.

## 6. Counts with prescribed halving exponents

The chosen exponents impose exactly one odd residue class
modulo \(2^{E_m+1}\). Indeed start at the last odd state
modulo two and successively solve
\(3x_i+1=2^{a_i}x_{i+1}\) backwards, gaining \(a_i\) digits
and keeping the predecessor odd. Conversely this residue
forces each prescribed odd quotient. There are
\(2^{L-E_m-1}\) starts in the specified octave. The clock
condition in (1) holds.

The resulting uniform law of \(2^{-L}x_0\) can be coupled with
the continuous uniform law on \([1,2)\) at distance at most
\(2^{E_m+1-L}\) by using the individual grid cells.
The further correction to X is at most \(2^{E_m-L}/2\).
This changes every capped precision p in §2 by \(o(1)\)
uniformly, since for a perturbation of magnitude z the capped
log changes by at most \(m^{-1}\log_3(1+3^m z)\), and here
\(z\le3^{-m+o(m)}\). Thus the two lists have identical limits
along any converging subsequence. In detail, the same labels
occur in both away from the vanishing-height boundary up to
this error, with uniformly bounded counts on each compact
window. The open and closed probability bounds in §4 therefore
transfer with the same rate. For the upper bound take shrinking
closed neighborhoods in the compact closure of lists, and for
the lower bound use a smaller open neighborhood whose closure
lies in the given open set.

For the threshold \(u=B_\delta(d)\) of (4), every limiting
list of paths exceeding u or attaining it has cost at least d
by (13). In applying the closed upper bound it suffices to
take the compact set of **limits of these paths' lists** as
m tends to infinity. Every neighborhood of this set contains
all the corresponding lists for sufficiently large m, by
compactness. Taking shrinking closed neighborhoods proves the
upper exponent \(-d\).

Conversely choose any \(d<d'<1\) and use a maximizing singleton
of height \(d'\) from §5. It is admissible, with cost \(d'\).
Its integral with strict length threshold exceeds u. Every
sufficiently close list for sufficiently large m then gives
\(U_\delta>u\) by the lower row argument following (7).
Otherwise a sequence approaching the singleton would violate
that lower bound. The open lower bound gives exponent at least
\(-d'\). Send \(d'\downarrow d\) to obtain (4). All arguments
allow arbitrary changing exponents and L subject to the specified
size condition, proving uniformity.

The spare bits in G20 separate the prescribed low residue from
the leading digits. Removing that separation, or extracting
a restriction on the actual halving word of a fixed high
trajectory, remains open.
