# Almost maximal entropy from a single high difference

**Proposed written theorems with finite checks.** Take a primitive
positive odd cycle, with
\[
  2^{a_i}x_{i+1}=3x_i+1,\qquad s=\min_i x_i,\qquad x_i<4s,
  \qquad p=\text{least odd period}.
\]
Write \(c_i=2\) if \(x_i<2s\), and \(c_i=1\) otherwise. Use
\(Y_i=c_ix_i\in[2s,4s)\), \(\gamma=\log_2 3\), and
\(2^{b_i}Y_{i+1}=3Y_i+c_i\). Let \(I\) be uniform modulo p.

**Theorem A.** For every \(0<\epsilon<1/2\), on any sequence as above
with \(s\to\infty\), there are a **fixed** positive integer d and time
lags \(1\ll h\le p^\epsilon\), with \(h\to\infty\) and
\(\{h\gamma\}\to0\), giving the following property. Use the *ordinary*
d-th difference
\[
   V_i=\sum_{j=0}^d(-1)^{d-j}\binom dj c_{i+jh}.
\]
For every fixed \(m\ge1\), form its integer carry over m departures,
\[
 D_i(m)=\sum_{t=0}^{m-1}3^{m-1-t}2^{B_{i,t}}V_{i+t},
       \qquad B_{i,t}=\sum_{k=0}^{t-1}b_{i+k}.
\]
Then, in bits,
\[
 \boxed{\qquad
 \liminf\frac{H(D_I(m)\mid b_I,\ldots,b_{I+m-1})}{m}
                           \ \ge\ \frac{\gamma}{1+\epsilon}.\qquad}      \tag{1}
\]
In particular every stationary limit of the joint calendar and
projected tags has this bound for its asymptotic carry entropy per
date. The universal upper bound on that rate for any bounded integer
tags on these calendars is \(\gamma\).

[ProjectedTags](ProjectedTags.md) forces positive tag entropy at
arbitrary nonvanishing fixed filters of two lags. The comparison here
uses **selected** lags and large d. Even after compression to one
integer per block the lower rate can be as close to the upper bound
as desired. There is no assertion that every lag has this property.

Compare also [PR 235, Difference](https://github.com/GettysburgResearch/collatz/blob/2afd0c294da4464481592de4910168cf8a9ca3c6/research/orbit-arithmetic-20261212/curvature/DIFFERENCE.md),
which makes a growing-order difference subpolynomial and uses a word
of individual residues modulo three. Here the real multiplier is
placed at a prescribed larger scale and we use aggregate integer carries.

**Theorem B.** Allow the order of the difference to grow, taking
\(d=\lceil\sqrt{\log_2 p}\rceil\). There are lags \(h=p^{o(1)}\) with
\(h/\log p\to\infty\), \(\{h\gamma\}\to0\), giving the following
concentration estimate. Use the lifted version
\[
 V_i^*=\sum_{j=0}^d(-1)^{d-j}\binom dj
                   2^{B_{i,jh}-\lfloor jh\gamma\rfloor}c_{i+jh}
\]
and let \(D_i^*(m)\) denote its integer carry by the same formula.
Fix \(0<\beta\le1\), a positive constant C and integer J. Select any
at most J disjoint intervals \([t_l,t_l+m_l)\) of integer dates
inside \([0,C\log_3 p]\). Write \(n=\sum_l m_l\). In **any** packet
of \(\lceil p^\beta\rceil\) consecutive ranks of the sorted \(Y_i\),
the number of launches i with prescribed values of
\[
       \big(D_{i+t_l}^*(m_l)\bmod 3^{m_l}\big)_l
       \quad\text{is at most}\quad
        p^{o(1)}\max(1,p^\beta 3^{-n}).                             \tag{2}
\]
The estimate is uniform over the packets, dates and residues.
The power of three in any component may be replaced by
\(2^{B_{i+t_l,m_l}}\). Thus, for a uniform launch in the packet,
the joint min-entropy is at least
\(\min(\beta\log_2 p,\gamma n)-o(\log p)\).
This also holds for exact carries. A launch law with largest atom
\(p^{-\beta+o(1)}\) on that same packet gives the same conclusion.

Section 5 gives a different integer filter with (2) on long
near-constant-height segments. It works at superpolylogarithmic
sample sizes without assuming a cycle or a polynomial height bound.

## 1. Geometry and an integral measurement

The cycle inputs are the folded order and strict convexity from
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
and finite Diophantine type
\[
            \|l\gamma\|\ge c\,l^{-B}\quad(l\ge1),                  \tag{3}
\]
with fixed \(c>0,B\ge1\), from
[Baker–Wüstholz as stated in Beukers, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf#page=2).
Indeed the linear form with logs of 3 and 2 and coefficients l and
minus the nearest integer to \(l\gamma\) is nonzero by unique
factorization. The cycle product gives
\[
        0<\sum_{i<p}a_i-p\gamma\ll p/s .
\]
Thus \(p\to\infty\), and \(s\le p^A\) for some fixed A by (3).
We need no sharp upper bound for A.

By ORDER, for large s the successive gaps in the sorted folded list,
extended by doubling one period later, increase strictly, including
the comparison between the last gap and twice the first. The gaps
sum to \(2s\) over one lap and are positive integers. Thus each gap
is between \(s/p\) and \(4s/p\), and \(s\gg p^2\).
In particular the angles \(\phi_i=\log_2(Y_i/(2s))\) on the unit
circle are separated by \(\gg1/p\), and any packet in (2) lies in
a union of at most two intervals of lengths \(O(p^{\beta-1})\).

The calculation of the measurement will also be used with a segment
of length q in place of p. Write \(X=2s\) on the cycle and
\(Y_i=c_i x_i\in[X,2X)\), where the positive integer \(c_i\)
is a power of two. Let \(x_i\ge S\) with \(S=s\) on the cycle.
The angles \(\phi_i=\log_2(Y_i/X)\) satisfy
\[
 B_{i,t}=\left\lfloor\phi_i+t\gamma+
        \sum_{l=0}^{t-1}\log_2(1+1/(3x_{i+l}))\right\rfloor .
\]
On horizons \(t=o(S)\) the correction is \(O(t/S)\).
For \(F_j=\lfloor j\gamma\rfloor\), define
\[
   Z_{i,j}=2^{B_{i,j}-F_j}Y_{i+j},\qquad
   U_{i,j}=2^{B_{i,j}-F_j}c_{i+j},\qquad
   \lambda_j=3^j2^{-F_j}.
\]
The exponents are in \(\{0,1,2\}\) on these horizons.
Since \(B_{i+1,j}-B_{i,j}=b_{i+j}-b_i\),
\[
  2^{b_i} Z_{i+1,j}=3Z_{i,j}+U_{i,j},\qquad
  Z_{i,j}=\lambda_jY_i+O(jX/S).                                    \tag{4}
\]
The estimate follows by taking the product of the actual
multiplicative corrections; \(1\le\lambda_j<2\).

Take integer coefficients \(u_j\) supported on \(0\le j\le R=o(S)\).
For \(L=\sum|u_j|\), put
\[
  M_i=\sum_j u_j Z_{i,j},\qquad V_i^*=\sum_j u_j U_{i,j},\qquad
  \alpha=\sum_j u_j\lambda_j.
\]
These are integer measurements and tags, with real multiplier
\(\alpha\), satisfying
\[
 \begin{split}
    2^{b_i}M_{i+1}&=3M_i+V_i^*,\qquad |V_i^*|\le 8LX/S,\\
    M_i&=\alpha Y_i+O(LRX/S),\\
    2^{B_{i,m}} M_{i+m}&=3^m M_i+D_i^*(m).
 \end{split}                                                        \tag{5}
\]
In particular \(|D_i^*(m)|\ll m 3^m LX/S\) for \(m=o(S)\).

## 2. Placing the high difference at a chosen scale

Take a number \(T\) with \(p\le T\le p^{3/2}\) and
\(\theta=(T/X)^{1/d}\). We use either of the following choices.

* For A use \(T=p^{1+\epsilon}\) and choose d fixed and large enough
  that \(A(B+1)/d<\epsilon/2\).
* For B use \(T=p\) and \(d=\lceil\sqrt{\log_2 p}\rceil\).

Here \(\theta\to0\), \(d\theta\to0\). Find h with
\[
 \log_2(1+\theta)\le \{h\gamma\}\le
               \log_2(1+\theta(1+1/d)).                            \tag{6}
\]
The interval has length \(\gg\theta/d\).
For completeness, for any interval of length w in the unit circle
pigeonholing gives \(1\le l\ll1/w\) with
\(0<\|l\gamma\|<w/2\). Its first \(O(1/\|l\gamma\|)\) positive
multiples supply a net of mesh at most \(w/2\), and (3) bounds
their indices in the original sequence by \(O(w^{-B-1})\).
Thus \(h\ll(d/\theta)^{B+1}\). Also \(h\gg\theta^{-1/B}\)
by (3), so \(h/\log p\to\infty\) in both cases, using \(X\gg p^2\).

Take \(u_{jh}=(-1)^{d-j}\binom dj\), \(0\le j\le d\), and zero
elsewhere. Since \(d\{h\gamma\}<1\), we have \(F_{jh}=jF_h\)
and \(\lambda_{jh}=\lambda_h^j\), giving
\[
         \alpha=(\lambda_h-1)^d,\qquad
              T\le \alpha X\le (1+1/d)^d T\le eT .                 \tag{7}
\]
Here e is the base of the natural logarithm. This placement is useful
because each measurement estimates an angular coordinate to precision
\(p^{-1+o(1)}\). In A, \(L=2^d\) is fixed and \(R=dh\ll
p^{\epsilon/2}\). Thus (5)–(7) and the gap bound show that all
\(M_i\) are distinct for sufficiently large p, with \(|M_i|\ll T\).
In B, \(LR=p^{o(1)}\), so
\[
    M_i=\alpha Y_i+p^{o(1)}O(1),\qquad
             M_i=M_j\ \Longrightarrow\
                     \|\phi_i-\phi_j\|\le p^{-1+o(1)} .             \tag{8}
\]
For \(0\le t\le C'\log p\), with any fixed \(C'\), equality
\(M_{i+t}=M_{j+t}\) gives the same conclusion for the initial
angles since angle differences modulo one change by \(O(t/s)\).


## 3. Proof of Theorem A

Take \(m_0=\lceil\log_3 T\rceil+C_0\), with \(C_0\) a large
enough constant that \(2^{B_{i,m_0}}\) exceeds the diameter of
the measurements. This is possible by (5)–(7) and
\(2^{B_{i,m}}\ge 3^m/2\). By (5) the calendar and
\(D_i^*(m_0)\) determine \(M_i\bmod 2^{B_{i,m_0}}\), since the
multiplier \(3^{m_0}\) is odd. Thus they determine i.

There are at most \(m_0+1\) such calendars by the rank rotation
from ORDER. More generally the log of the number of all calendars
on a horizon \(l=O(\log p)\) is \(o(\log p)\). To see this from
the angle formula alone, uncorrected words change at the \(l+1\)
thresholds \(-j\gamma\bmod1\). Corrections can only change the
floors within \(O(l/s)\) of a threshold. At most one is this
close by (3), and there are \(O(l+1)\) possible words.

Consequently
\[
 H(D_I^*(m_0)\mid (b_{I+t})_{t<m_0})
                    \ge\log_2 p-o(\log p).
\]
For two successive blocks of lengths m and l their combined
carry is \(3^l D_I^*(m)+2^{B_{I,m}}D_{I+m}^*(l)\). Conditional
entropy is therefore subadditive for these blocks, using the
entire calendar for the combined block and just the local calendar
for each separate term. Uniformity of I makes the terms stationary.
Tiling by blocks of any fixed length m and one bounded remainder
shows that the liminf in (1) for the lifted carry is at least
\(\gamma/(1+\epsilon)\). The remainder has bounded cost for
fixed d and m.

For this fixed m, the lifted and ordinary projected tags agree
on every one of its dates except on an event of probability
\(o(1)\). Indeed \(0\le j\le d\) gives
\(\{jh\gamma\}\le d\{h\gamma\}=o(1)\), so any extra wrap requires
the current phase to be within \(o(1)\) of the top of the octave,
a set of probability \(o(1)\) by the gap bound. The tag and carry
alphabets for fixed m are bounded independently of p. Entropy
continuity gives (1) as stated. The same argument passes (1) to
each stationary limit on fixed windows. The limit of the conditional
carry entropy divided by m exists by the same subadditivity; the
upper bound follows from \(|D_I(m)|\ll_d m3^m\), also valid for
every fixed m in these limits.

## 4. Scattered carries and min-entropy

We spell out the extension of
[SHORT_BLOCKS §1](SHORT_BLOCKS.md) to homogeneous relations just
at **pairs of endpoints**. It uses the same greedy choice of
bases as there and in [INTERIOR](../bands/INTERIOR.md).

Put \(q\to\infty\), \(N=\log_3 q\), and let \(H=O(N)\) be
a nonnegative integer. On \(0\le t\le H\) suppose integers \(y_t\)
satisfy
\[
  2^{b_t}y_{t+1}=3y_t+e_t,\qquad
  |y_0|\le q^{\beta+o(1)},\quad |e_t|\le q^{o(1)},\quad
  B_t=\sum_{j<t}b_j=\gamma t+O(1),\quad b_t\ge1 ,
\]
with the recurrence imposed up to \(H-1\). Suppose a bounded
number of disjoint intervals \([t_i,t_i+l_i)\), in increasing
order, have \(y_{t_i}\ne0\) and
\[
             2^{B_{t_i+l_i}-B_{t_i}}y_{t_i+l_i}
                           =3^{l_i}y_{t_i}.                        \tag{9}
\]
For every fixed \(\delta>0\), eventually
\(\sum l_i<(\beta+\delta)N\).

Suppose the contrary and fix the number of intervals along a
violating sequence. Form the nonzero coordinates
\[
 z_i=2^{B_{t_i}}3^{H-t_i}y_{t_i}
      =3^H y_0+\sum_{j<t_i}2^{B_j}3^{H-1-j}e_j .
\]
By (9), \(2^{B_{t_i+l_i}-B_{t_i}}\mid y_{t_i}\), even when the
individual errors inside the interval have not vanished. Hence
\[
 \begin{split}
    |z_i|&\le 3^H q^{\beta+o(1)},&
    |z_i-z_j|&\le3^H q^{o(1)},\\
    |z_i|_2&\le 2^{-B_{t_i+l_i}},&
    |z_i|_3&\le 3^{-(H-t_i)}.
 \end{split}
\]
Restrict to a fixed rational subspace of minimum dimension v
containing infinitely many vectors z. The coordinate restrictions
are all nonzero linear forms. Choose greedy bases E and F of these
forms from left to right and right to left, respectively. Then
\[
           \sum_{i\in F}(t_i+l_i)-\sum_{i\in E}t_i
                         \ge\sum_i l_i .                          \tag{10}
\]
Indeed the excess number of F indices over E indices to the right
of a cut just after i is the dimension of the intersection of the
prefix and suffix spans, by the rank formula. It is at least one
if \(i\notin F\) because that nonzero form belongs to both spans.
Multiply by the distance to the next start, at least \(l_i\),
and sum, noting the last index belongs to F.

Use the E coordinates as integral variables. Use F at 2, E at 3,
and one E coordinate and all differences from it at infinity.
These are three fixed bases of rational forms. By (10) their
product of absolute values is at most
\[
    3^{vH} q^{\beta+o(1)} 3^{-vH-\sum_i l_i+O(1)}
                                \le q^{-\delta+o(1)}.
\]
In dimension one this contradicts the product formula for the
integral variable, allowing fixed rational factors. In larger
dimension the heights are bounded by a fixed power of q, and
primitive division can only decrease the displayed product.
The [Subspace Theorem, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
places these variables on finitely many proper rational subspaces.
This contradicts minimality and proves the assertion.

Apply the assertion with \(q=p\). Given the intervals of Theorem B,
append, if necessary, a disjoint interval after the whole horizon
so the total observed length reaches \(\lceil(\beta+\delta)N\rceil\).
The extra length is
\(l=\max(0,\lceil(\beta+\delta)N\rceil-n)\).
Split the packet at the octave boundary if necessary. Record also
the entire calendar through the padded horizon, at cost \(q^{o(1)}\)
possibilities as in Section 3. Each prescribed residue has
\(q^{o(1)}\) possible lifts to its integer carry by (5) and the
balance of the calendar. The extra interval has at most
\(3^l q^{o(1)}\) possible integer carries.

In any resulting class, compare starts i and j by setting
\(y_t=M_{i+t}-M_{j+t}\). Its initial size is at most
\(q^{\beta+o(1)}\) by the gap bound and (5)–(8), and its errors
are \(q^{o(1)}\) by (5). Equal carries give (9) on the observed
intervals, including the extra interval if used. The assertion
forces at least one of the measured differences at the interval
starts to vanish. Therefore i and j have angular distance
\(q^{-1+o(1)}\) or smaller at the initial date by (8), leaving
only \(q^{o(1)}\) possible j per i. The total number of launches
in the prescribed residues is at most \(3^l q^{o(1)}\).
Letting \(\delta\) decrease proves (2), with uniformity by the
same argument on any violating subsequence.

## 5. A filter without any power law for the height

The following segment version uses q consecutive launch dates
and q in place of p in (2). Take \(q\to\infty\) such that
\[
  |q\gamma-a|\le1/q,\qquad \gcd(a,q)=1
\]
for some integer a. Consecutive positive odd states obey
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), at every needed date.
Assume
\[
   x_i\in[S,X],\qquad q^2\le S,\qquad
                X/S=q^{o(1)},\qquad \log X=q^{o(1)} .              \tag{11}
\]
Fold each by the unique power of two \(c_i\) giving
\(Y_i\in[X,2X)\); then \(c_i\) is integral and positive.
Use \(i=0,\ldots,q-1\) as launches. Enough states are needed
to compute (5) through the padded horizon; for example
\(q+\lceil (C+4)\log_3 q\rceil+R+1\) consecutive states suffice
with R below. For any interval of angles \(\phi_i\) of length
\(q^{\beta-1}\) we claim (2) for the filter specified next.
The interval contains \(q^\beta+O(1)\) launches.

Take R minimal with \(2^{F_R}\ge X/q\). Then
\(R=O(\log X)=q^{o(1)}\) and \(q/4\le 2^{-F_R}X\le q\).
There exist integers \(u_j\), \(0\le j\le R\), with
\[
  |u_j|\le1\ (j<R),\qquad |u_R|\le1+2R,\qquad
        \sum_{j=0}^R u_j3^j2^{F_R-F_j}=1 .                         \tag{12}
\]
Start with \(w_0=1\), choose \(u_j\in\{-1,0,1\}\) making
\(w_{j+1}=(w_j-u_j2^{F_R-F_j})/3\) integral, and set \(u_R=w_R\).
Unrolling gives (12); each term before the last is bounded by
\(2\cdot3^R\), proving the last coefficient bound.

For this choice (5) gives \(\alpha=2^{-F_R}\), \(LRX/S=q^{o(1)}\).
The q starting angles are each within \(O(1/q)\) modulo one
of the shifted grid \(\phi_0+ia/q\), by the angle formula,
the rational approximation, and \(q/S\le1/q\).
This proves the interval count and ensures every ball of radius
\(q^{-1+o(1)}\) contains at most \(q^{o(1)}\) launches.
Equality of measurements at a date through the padded horizon
again implies initial angular distance at most \(q^{-1+o(1)}\)
by (5). The calendar bound and Section 4 now apply unchanged,
proving (2) as claimed. Even the finite type estimate for counting
calendars can be omitted here. For each fixed D, among any D
consecutive thresholds at most one can lie within
\(O((\log q)/S)\) of a prescribed phase, by irrationality.
Thus only \(o(\log q)\) floors can change. Partitioning the
starting phase at the thresholds and the endpoints of their
uncertainty intervals takes \(O(\log q)\) pieces.

## Scope and replay

The entropy in (1) is for a high difference selected at a
near return. Individual tags can still have much lower entropy.
None of these results forbids a fourfold cycle, and (11) does
not describe every possible orbit.

[Projectors.lean](Projectors.lean) and
[check_projectors.py](check_projectors.py) cover finite steps.
The entropy arguments, asymptotic comparisons and external
Diophantine inputs remain on paper.


The Lean file proves the signed construction (12) under its
elementary power comparison, the common lifted recurrence, its
weighted sum, the exact block equation and divisibility from
equal aggregate carries. Run
`lean -DwarningAsError=true Projectors.lean` under Lean 4.36.0 with
Mathlib. The displayed axioms are only
`propext`, `Classical.choice` and `Quot.sound`.
The Python command `python3 -OB check_projectors.py` tests 401 signed
filters and 73 differences, then checks the finite block equations
and modular readout on 1,045,240 windows of actual finite positive
odd trajectories. The large-height hypotheses are not inferred
from these finite examples.
