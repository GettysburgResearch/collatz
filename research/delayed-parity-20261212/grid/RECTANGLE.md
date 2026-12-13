# Long runs across a fixed number of leading digits

**PROPOSED written results G21 and G22.** Use positive ordinary
odd trajectories \(2^{a_i}x_{i+1}=3x_i+1\) and
\(\gamma=\log_2 3\). Here all rows have the same width L.
We use the real-center argument of [LONG_RUNS](LONG_RUNS.md)
with signed exponents and its classical inputs. The conclusions
are deterministic for G21. The thresholds are ineffective.
No December 11 preprint is used.

## 1. Deterministic bound

Take N consecutive odd states with \(x_i\ge2^L\) for \(0\le i<N\).
Let l range over all run lengths of identical binary digits
in the first L digits of each of these states. Count every
maximal run, including those at both ends of the row.
For any \(0<\delta<1\) define
\[
           R_L(\delta)=\frac{\gamma}{L}
                     \#\{l:l\ge\delta L\}.
\]

**G21.** For every fixed \(C>0\), uniformly over \(N\le CL\)
and all these trajectories as \(L\to\infty\),
\[
     \boxed{\quad
        R_L(\delta)\le1-\delta+o(1),\qquad
        \frac{\gamma}{L^2}\sum_{l\ge\delta L}l
                            \le\frac{1-\delta^2}{2}+o(1).
          \quad}                                                  \tag{1}
\]
The errors can be taken uniform on \(\delta\ge\delta_0\) for
any fixed \(\delta_0>0\). The leading constants are independent
of C, even for arbitrarily large fixed multiples of L. In
particular if \(N/L\to\infty\), then for each \(\delta>0\)
the fraction of dates with **any** run of length at least
\(\delta L\) in these L digits tends to zero. Divide into
blocks of length at most CL and let C tend to infinity.
This last conclusion permits arbitrarily long paths and
repeated states.

For example, on any family of paths with
\(L\le\log_2 x_i\le L+o(L)\) and \(N/L\to\infty\), the longest
run in the **entire** expansion divided by its length tends to
zero in density over the dates. Indeed the omitted suffix has
length \(o(L)\). This is a restriction on long runs. It does
not assert equidistribution of words.

**Fixed-orbit consequence.** On every nonrepeating positive
ordinary odd orbit the longest run in the first
\(\lfloor\log_2 i\rfloor\) digits of \(x_i\), using all
available digits on shorter rows, is \(o(\log i)\) in density
over dates i. To see this, through date N use
\[
               L=\lfloor\log_2 N-3\log_2\log_2 N\rfloor .
\]
Partition into intervals of length \(\lfloor CL\rfloor\)
and a possible shorter one. Discard any containing a state
below \(2^L\). There are at most \(2^L\) such intervals by
distinctness, costing \(O(CL2^L)=o(N)\) dates for fixed C.
For \(\epsilon N\le i\le N\), the additional digits beyond
the first L are \(o(\log N)\) uniformly for fixed
\(\epsilon>0\). Apply (1) at half the desired fractional
threshold to the remaining intervals. Then take C large
and \(\epsilon\) small. The same reasoning works for
\(\lfloor B\log_2 i\rfloor\) digits with any \(0<B\le1\).

## 2. Matching exponential counts

Suppose \(L/\gamma\le N\le CL\). Prescribe any N positive halving
exponents and put \(E_i=\sum_{j<i}a_j\). Take an integer
\(L_0\ge E_N+L\) and draw \(x_0\) uniformly from the odd starts
in \([2^{L_0},2^{L_0+1})\) realizing the word. Every resulting
path is high enough by \(x_i\ge2^{L_0-E_i}\).

**G22.** Fix \(0<\delta_0\le\delta_1<d<1\). The probability
that simultaneously for all \(\delta\in[\delta_0,\delta_1]\)
\[
                          R_L(\delta)\ge d-\delta
\]
is \(2^{-dL+o(L)}\), uniformly over the words and \(L_0\).
The same exponent holds for strict inequalities and, for any
fixed \(0<\delta<d<1\), for the single event
\[
          \frac{\gamma}{L^2}\sum_{l\ge\delta L}l
                               \ge\frac{d^2-\delta^2}{2}.         \tag{2}
\]
In both results the upper probability bound also holds without
a prescribed word when sampling all odd starts on **any** octave
\(L_0\ge L\), counting only paths that stay above the given
floor through the observed rows. In that case the probability
is unconditional, including the floor event in the numerator.

## 3. Capturing all the long runs

Use \(L_0=\lfloor\log_2 x_0\rfloor,\ X=2^{-L_0}x_0\).
Write \(n_i=\lfloor\log_2 x_i\rfloor+1\) and
\(J_i=L_0-E_i-n_i+L\). By multiplying the odd-step equations,
\[
   \frac{x_i}{2^{n_i-L}}= 2^{J_i}3^i X(1+O_C(L2^{-L})),
                \qquad J_i=L-\gamma i+O(1).
\]
The first L digits are the floor of this real quantity.
The additive error relative to \(2^{J_i}3^i X\) is \(O_C(L)\).

For a run of length \(l\ge\delta_0 L\) with upper endpoint H
in the L-bit integer, use the positive odd multiple \(2^H c\)
within \(2^{H-l}\) before flooring, as in LONG_RUNS §2.
Write \(e=v_3(c)\), \(u=3^{-e}c\). Define
\[
 \begin{split}
   F&=H-J_i,\qquad B=i-e,\qquad Y=2^F3^{-B}u,\quad t=\gamma i/L,\\
   b&=\gamma B/L,\quad h=\min(b,F/L),\qquad
   p=\min(1,-L^{-1}\log_2|X-Y|),\\
   r&=b-h,\qquad d=p-r .
 \end{split}                                                       \tag{3}
\]
Use \(p=1\) at equality. Both F and B can be negative. Their
magnitudes are \(O_C(L)\) since c is at most \(2^L\).
We have
\[
     |X-Y|\ll_C (2^{H-l}+L)2^{-L}.
\]
In particular \(Y\le3\) for large L, so clipping h costs
\(O(1/L)\) by \(u\ge1\). Since \(h=t-1+H/L+O(1/L)\)
and \(H\ge l\), these estimates give
\[
            b\le t,\qquad
            l/L\le p+h-t+O_C(\log L/L)
                   =d-(t-b)+O_C(\log L/L).                        \tag{4}
\]
This is an upper bound even when the run reaches the bottom
and the additive error exceeds one unit there.

For each X retain all labels (3) with \(d>0\), positive integer
u prime to six, and signed integral F,B bounded in magnitude by
\(10(C+1)L\). Every run as above gives one such label for large L.
At a given date distinct runs give different labels since H is
different. Local extraction on \(d>0\) gives limiting lists as
in LONG_RUNS §§2–3, satisfying
\[
                      D=\sum_i d_i\le1 .                           \tag{5}
\]
We specify why the signed powers cause no problem. The lower
bound on the difference of distinct centers is still
\(2^{\min F_i-\gamma\max B_i}\), including signed exponents,
by factoring these common powers to leave a nonzero integer.
Thus the same triangle packing on compact windows holds,
and simultaneously active h values in the limit are distinct.
For the product comparison clear the center vector by a common
\(2^{O_C(L)}3^{O_C(L)}\) with nonnegative integer exponents.
Heights remain \(2^{O_C(L)}\) and the three-place product is
unchanged. The normalized log sizes at two and three, in
base two divided by L, still tend to \(-h_i,b_i\).
The rank proof of LONG_RUNS (8) only needs \(r_i\ge0\),
\(p_i\le1\) and these properties. It gives both inequalities
there unchanged.

On any such convergent subsequence (4) limits each contributing
label to dates in
\[
              [b_i,b_i+d_i-\delta]
\]
up to vanishing errors, in units of \(\gamma/L\). Even if
different labels contribute at one date the counts add.
Only boundedly many labels of height at least \(\delta_0/2\)
matter, so uniformly in \(\delta_0\le\delta\le1\)
\[
         R_L(\delta)\le\sum_i(d_i-\delta)_++o(1)
                                   \le(D-\delta)_++o(1).          \tag{6}
\]
For the digit count use
\[
   \frac{\gamma}{L^2}\sum_{l\ge\delta L}l
              =\delta R_L(\delta)+\int_\delta^1 R_L(v)\,dv
              \le\frac{(D^2-\delta^2)_+}2+o(1).
\]
Extraction from arbitrary sequences proves (1).

## 4. Counting and a common extremizer

For uniform real \(X\in[1,2)\) the upper capture bound of
LONG_RUNS §4 holds here with base two and parameter L. In
detail use the factors \(c_i=2^{F_i}3^{-B_i}\) in its Poisson
calculation, and \(D_i=2^{L p_i^{(L)}}\) for precisions
approaching \(p_i\). In the dual argument the numbers
\(\ell_i/c_i\) now need both two- and three-power clearing
factors, still of binary log \(O_C(L)\). Their size exponents
at infinity, two and three are respectively at most
\(p_i-\epsilon,h_i,-b_i\) up to vanishing errors if a dual
vector has length at most \(2^{-\epsilon L}\). Thus the same
two product contradictions from LONG_RUNS (8) give the weak
dual spacing there. The number of exponent choices per label
is \(O_C(L^2)\). It follows that capturing any finite list of
limiting labels costs exponent at least their total height,
and the same upper bound on closed sets follows by compactness.
We need no sufficiency result for signed labels.

For prescribed words the mantissa grid has mesh
\(2^{E_N+1-L_0}\le 2^{1-L}\), and for uniform odd inputs without
a word the mesh is \(2^{1-L_0}\le2^{1-L}\). Coupling with the
continuous law changes every capped p by \(O(1/L)\) as at the
end of LONG_RUNS. This transfers the upper bound. Every limiting
list from either threshold event has \(D\ge d\) by (6) and the
digit bound following it. As in LONG_RUNS §6 take shrinking
closed neighborhoods of the compact set of the possible limits
of these events. This proves the upper exponent \(-d\) in G22.

For the lower bound with prescribed exponents, take
\(d<d'<1\) and use the single mantissa interval
\[
                         1\le X\le1+2^{-d'L}.
\]
Its probability on the grid is \(2^{-d'L+o(L)}\).
For \(0\le\gamma i/L\le d'-\delta_0/2\) the real quantity
before flooring in §3 is at least \(2^{J_i}3^i\) and exceeds
it by at most \(O_C(2^{(1-d')L})\). In this range \(J_i>0\)
for large L. Thus the digits from position
\(\lceil(1-d')L\rceil+O_C(1)\) through \(J_i-1\) are all
zero and the digit at \(J_i\) is one. In particular there is
a run of length at least
\[
                            d'L-\gamma i-O_C(1).
\]
All the needed dates exist since \(N\ge L/\gamma\).
This gives \(R_L(\delta)\ge(d'-\delta)_+-o(1)\)
uniformly on \([\delta_0,1]\). Integrating as above gives
the analogous lower bound for (2). Send \(d'\downarrow d\)
to obtain the asserted exponents.

This construction uses the freedom to prescribe high digits
after specifying a finite halving word. The discrepancy bounds
alone do not settle whether an ordinary trajectory can remain
high indefinitely.
