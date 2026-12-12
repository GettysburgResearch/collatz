# The composition operator on the odd integer trace

**Proposed written theorem, source-qualified.** The polar isometry
has a bilateral shift for each escaping component. The growth of
the unweighted composition operator detects periodic sites in a
trace-class limit, and the remaining Schatten moments recover a
relative loss for each escaping component. The same relative losses
can be recovered from a finite array of rational numbers without
computing a limiting trit density or testing which sites are periodic.
The vanishing estimate that would prove convergence is open.

## 1. A finite test

Use the next-odd map \(Sx=(3x+1)/2^{v_2(3x+1)}\) and
\[
 c(x)=3x/(3x+1),\qquad C_n(x)=\prod_{0\le i<n}c(S^i x),
       \qquad C_\infty(x)=\lim_n C_n(x).
\]
Write \(\mathcal U\) for the positive odd integers prime to three.
For \(N\ge1\) and \(y\in\mathcal U\), take all vectors
\((g_1,\ldots,g_N)\in\{1,\ldots,3N\}^N\) for which the recursion
\[
 z_0=y,\qquad z_i=(2^{g_i}z_{i-1}-1)/3
\]
is integral throughout. Every \(z_i\) is then odd and positive.
Write \(A=3^N2^{-\sum g_i}\) and define the rational quantity
\[
         K_N(y)=\frac{\sum 1/z_N}{\sum A/y}-1 .                  \tag{1}
\]
The sums use the **same** legal vectors. A legal continuation of
arbitrary length exists. At a unit z, one parity of g gives
\(2^g z\equiv1\bmod3\), and among the first three choices of this
parity just one has \(2^g z\equiv1\bmod9\). For \(N\ge2\) this
gives a unit-preserving choice in range. For \(N=1\) mere legality
suffices. Also \(A/y=C_N(z_N)/z_N\), so (1) is nonnegative.

A component consists of starts whose forward trajectories meet,
allowing different dates. Each component either reaches a cycle or
escapes to infinity. In a component E of the latter kind set
\[
 a_E=\nu d(1_E),\qquad w_E=\nu d(C_\infty 1_E),\qquad
 r_E=\frac{a_E}{w_E}-1,\qquad \nu=\tfrac12\log(4/3).                \tag{2}
\]
The ordinary means \(d\) use all positive starts, ignoring initial
halvings in the definition of \(C_\infty\). We also use \(a_E\)
in the periodic case. Positivity and existence of these means on
the stated components come from §2. Strict positivity of \(r_E\)
is proved in §4.

For every real \(p>1\), we obtain
\[
 \boxed{\displaystyle
 \lim_{N\to\infty}\frac1N
       \sum_{\substack{y\in\mathcal U\\1<y\le 2^N}} K_N(y)^p
    =
 \begin{cases}
   +\infty,&\text{if a positive cycle other than 1 exists},\\[2mm]
   \displaystyle\sum_{E\ {\rm escaping}}r_E^p,&\text{otherwise}.
 \end{cases}}                                                     \tag{3}
\]
The sum in the second line is finite. In particular a lower limit
of zero at \(p=2\) is equivalent to convergence from every positive
integer. The weights in (2) are ratios of ordinary means. A very
small component is measured by its **relative** correction.
This differs from measuring a power of its density.

## 2. Trace inputs and an elementary estimate

Use \(F_0(x)=1/x\) on all positive odd x and
\[
 \begin{split}
  F_n(y)&=\sum_{S^n x=y} C_n(x)/x,\qquad
  R_n(y)=\sum_{S^n x=y}1/x,\\
  F(y)&=\lim_{n\to\infty}F_n(y).
 \end{split}
\]
From now on inverse sums include all positive odds except where a
restriction is given. In the notation of the trit trace papers,
\(yF_n(y)\) is the normalized trit cylinder density and
\(yF(y)=H(y)\). Our inputs are the following proposed results
at the indicated pins, including their analytic dependencies.

* [FLUX, (1), (3) and (6)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md)
  and [TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
  give finiteness of F, \(F_n\ll F\) for \(n\ge1\),
  \(F(y)\gg 1/y\) on \(\mathcal U\), zero off \(\mathcal U\),
  and
  \[
    F(y)=\sum_{Sx=y}c(x)F(x),\qquad
    \sum_x(1-c(x))F(x)<\infty .                                    \tag{4}
  \]
  Along any escaping path in E we have \(F(S^i x)\to w_E>0\).
* [UNCORRECTED §§1–3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md)
  gives the component densities and, for every nonperiodic y,
  \(R_n(y)\to J(y)\), where J equals \(\nu\) times the density
  of reaching y. Thus \(J(S^i x)\to a_E\) along an escaping path.
  If \(\mathcal P_E\) is the odd cycle in a bounded component E,
  of size \(P_E\), the entry identity is
  \[
         \sum_{v\in\mathcal P_E}
         \sum_{\substack{Sz=v\\z\ {\rm nonperiodic}}} J(z)=a_E.
                                                                    \tag{5}
  \]
  In particular \(R_n(y)/n\to a_E/P_E\) on its cycle.

We record the elementary bound used below. For some \(\delta>0\)
the sum of \(x^{-1+\delta}\) is bounded uniformly on any simple
path, and also on the set of all periodic sites taken together.
This is the packing argument of
[RECORD_CONES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and UNCORRECTED §3. For clarity use the shortcut map T, halving
even x and taking \((3x+1)/2\) at odd x. On an octave
\([X,2X)\) take \(m=\lfloor\tfrac12\log_2 X\rfloor\).
The number of starts with at least \(0.6m\) odd departures in
m steps is \(O(Xe^{-cm})\) by the parity bijection modulo \(2^m\)
and the binomial bound. The rest have
\[
                T^m x\le 2X(3^{0.6}/2)^m+(3/2)^m
                              \ll X^{1-c'}
\]
by the affine formula. On a simple shortcut segment these images
are distinct after dropping its last m sites, and on the union of
shortcut cycles they are distinct without any deletion. Summing
over octaves proves the bound. A path ending at a nonperiodic odd
site is simple including its intervening even steps. A simple path
into a cycle may be cut just before its last odd step, or at its
first periodic shortcut site. In particular \(C_n(x)\ge c_0>0\)
whenever \(S^n x\) is nonperiodic, by taking logarithms.

## 3. The operator and its periodic part

On the Hilbert space \(\mathscr H=\ell^2(\mathcal U,F)\), with
squared norm \(\sum_{y\in\mathcal U}F(y)|f(y)|^2\), put
\[
                    Vf(x)=f(Sx).
\]
The image of S is contained in \(\mathcal U\). A direct summation
gives \(V^*V=I+D\) where D is diagonal,
\[
 d(y)=\frac{\sum_{Sx=y}(1-c(x))F(x)}{F(y)}
     \quad\text{satisfies}\quad
           0<d(y)\le\frac1{2y-1}.                                  \tag{6}
\]
In fact \(d(y)\) averages \(1/(3x)\) with the probabilities
\(c(x)F(x)/F(y)\), and \(3x\ge 2y-1\). Thus V is bounded and
bounded below, and D is compact in every Schatten class
\(\mathcal S_p\), \(p>1\). For a diagonal operator B we use
\(\|B\|_{\mathcal S_p}^p=\sum_y|B(y)|^p\), with the natural
orthonormal basis obtained by normalizing the point masses.
Write \(B_N=V^{*N}V^N-I\), another positive diagonal operator. Then
\[
 B_N(y)=\frac{\sum_{S^N x=y}F(x)}{F(y)}-1
        =\sum_{i<N}\sum_{S^i z=y} d(z)\frac{F(z)}{F(y)}.            \tag{7}
\]
In the last formula \(z\in\mathcal U\). The second equality follows
by telescoping the operator identity.

For nonperiodic \(y\in\mathcal U\),
\[
            1+B_N(y)\ \uparrow\ J(y)/F(y)\le c_0^{-1}.             \tag{8}
\]
The upper bound follows by iterating (4). To identify the limit
put \(L_n(z)=(1-c(z))F_n(z)\) for all odd z. Telescoping
\(R_{n+1}-F_{n+1}\) along S gives
\[
        R_n(y)-F_n(y)=
             \sum_{i=1}^n\sum_{S^i z=y}L_{n-i}(z).                 \tag{9}
\]
All \(L_n\) are dominated by a common summable sequence by (4)
and \((1-c(z))/z\ll z^{-2}\). For fixed nonperiodic y the
ancestor sets in (9) are disjoint over i. Dominated convergence
therefore gives
\[
        J(y)-F(y)=\sum_{i\ge1}\sum_{S^i z=y}(1-c(z))F(z).
                                                                    \tag{10}
\]
This equals \(F(y)\lim_N B_N(y)\) by (6)–(7).

Let \(\mathcal P\) be the set of all periodic odd sites. We claim
that \(B_N/N\) restricted to \(\mathcal P\) converges in trace norm
to the diagonal
\[
                   A(y)=a_E/(P_E F(y)),\quad y\in\mathcal P_E .
                                                                    \tag{11}
\]
For \(y\in\mathcal P_E\) label its odd cycle predecessors by
\(y_{-i}\) with \(y_0=y\), continuing periodically. Write
\(T_n(z)=\sum_{S^n x=z}F(x)\). Decomposition by entrance gives
\[
  T_N(y)=F(y_{-N})+
    \sum_{i=0}^{N-1}
      \sum_{\substack{Sz=y_{-i}\\ z\notin\mathcal P}} T_{N-1-i}(z).
                                                                    \tag{12}
\]
The convergence in (8), the bound \(T_n(z)\ll F(z)\) and
summability over the predecessors by (4) give the pointwise limit
(11) by averaging over the finitely many phases and using (5).

For the trace norm, all F values on a given cycle are comparable
with absolute constants. Indeed \(F(Sx)\ge c(x)F(x)\) and the sum
of reciprocals around a single circuit is bounded uniformly.
Set \(u(v)=\sum_{Sz=v,\ z\notin\mathcal P}F(z)/F(v)\) for
periodic v. By summing (4) around the cycle,
\[
         \sum_{v\in\mathcal P_E}u(v)
           \ll \sum_{v\in\mathcal P_E}(1-c(v))
           \ll \sum_{v\in\mathcal P_E}1/v .                       \tag{13}
\]
Here \(c(z)\ge3/4\) and we used the comparability just proved.
The ratio \(F(y_{-N})/F(y)\) is at most the reciprocal product of
c over the final \(N\bmod P_E\) predecessors. This product differs
from one by \(O(\sum_{i=1}^{N}1/y_{-i})\), by the same uniform
bound on one circuit. Equations (8) and (12) thus imply
\[
  0\le B_N(y)\ll \sum_{i=1}^{N}\frac{1}{y_{-i}}
                            +\sum_{i=0}^{N-1}u(y_{-i}).
\]
Sum over a cycle and divide by N. By (13) the result is bounded by
a constant times that cycle's reciprocal sum, summable over all
cycles by §2. This proves trace-norm convergence on \(\mathcal P\).

## 4. The nonperiodic part and the relative loss

For \(p>1\) the complementary limit is
\[
       \boxed{\displaystyle
       \lim_{N\to\infty}\frac1N
            \sum_{y\in\mathcal U\setminus\mathcal P}B_N(y)^p
                      =\sum_{E\ {\rm escaping}} r_E^p<\infty .}    \tag{14}
\]
In particular \(B_N/N\to A\) on the full space in every
\(\mathcal S_p,\ p>1\), hence in operator norm, using zero
extension of A off \(\mathcal P\). The limit is trace class by
§3. It has rank one exactly if the standard cycle is the only
positive cycle.

We prove (14) together with its counterpart for the finite-depth
ratios
\[
                b_N(y)=R_N(y)/F_N(y)-1 .
\]
The denominators are positive on the units. For (7) use its
equivalent form
\[
          B_N(y)=\sum_{i=1}^N\sum_{S^i z=y}
                         (1-c(z))\, F(z)/F(y),                    \tag{15}
\]
and for \(b_N\) divide (9) by \(F_N(y)\).

**Uniform tail estimate.** In either sum keep only terms \(z>M\),
and denote the result at a nonperiodic y by \(T_{N,M}^*(y)\).
For \(q=1+\delta(p-1)>1\), with the exponent from §2, we have
\[
          \sum_{y\in\mathcal U\setminus\mathcal P}
                  T_{N,M}^*(y)^p
             \ll_p N\sum_{z>M}z^{-q}.                            \tag{16}
\]
To see this, sample an inverse path from y of length N, using
transition probabilities \(c(z)F(z)/F(v)\) from v to z with
\(Sz=v\). For the finite-depth version replace these by
\(c(z)F_{N-i}(z)/F_{N-i+1}(v)\) at step i. These are probability
vectors by (4) or the finite recursion. Conditional transitions
are used only at states of positive mass. The probability of
reaching z at step i is \(C_i(z)F(z)/F(y)\), or the version
with \(F_{N-i}(z)/F_N(y)\). Since \(C_i(z)\ge c_0\) for these
paths, the tail is at most a fixed constant times the expected
sum of \(1/z\) over the sampled dates \(1\le i\le N\) with \(z>M\).
For each path Jensen's inequality with weights \(z^{-1+\delta}\)
and the uniform bound of §2 gives
\[
     \left(\sum_{z>M\ {\rm on\ path}} z^{-1}\right)^p
        \ll_p\sum_{z>M\ {\rm on\ path}} z^{-1-\delta(p-1)}.
\]
Apply Jensen also to the expectation and sum over y. At any fixed
i each z can lead to just one y and its probability is at most one.
This proves (16).

**Fixed sites.** First keep only \(z\le M\). A site reaching a
cycle contributes at only finitely many nonperiodic targets.
Within any one escaping component the finitely many forward paths
coalesce up to their date offsets. Thus, apart from a bounded number
of targets at both ends, the truncated sums are supported on a
common segment of length \(N+O_M(1)\), with one term per retained z
of that component. For (15) the denominator tends to \(w_E\)
along the segment. For (9) the numerator uses
\(F_{N-i}(z)\to F(z)\) when the distance from the final end grows.

We check the moving denominator in (9). With \(y_i=S^i x\) on
an escaping path,
\[
          F_N(y_i)\longrightarrow w_E
                 \quad\text{if } i\to\infty,\quad N-i\to\infty .    \tag{17}
\]
For any fixed k and \(i\ge k\), one term in the recursion to
\(y_i\) is \(C_{i-k}(y_k) F_{N-i+k}(y_k)\).
When \(N-i+k\ge1\) the remaining sum is bounded by a constant
times
\[
                 F(y_i)-C_{i-k}(y_k)F(y_k)
\]
by \(F_n\ll F\) for \(n\ge1\). This tends uniformly to zero for
\(i\ge k\) as \(k\to\infty\), since the reciprocal sum on the
tail of a simple infinite path tends to zero and \(F(y_i)\to w_E\).
The retained term has the required limit by first fixing k.
All truncated sums are uniformly bounded by the simple-path
argument of (16), so the bounded end segments have no effect.

It follows that each truncated \(p\)-th power sum divided by N
has limit
\[
       \sum_{E\ {\rm escaping}}
         \left(\frac{\sum_{z\le M,\ z\in E}(1-c(z))F(z)}{w_E}
                     \right)^p .
\]
Here z denotes odd sites. Now use (16) and the triangle inequality
after taking \(p\)-th roots, with the factor \(N^{-1/p}\).
This also proves finiteness of the limiting sum. Finally let y tend
forward in E in (10). The strict ancestor sets increase to the
whole component on odd sites, so
\[
                 a_E-w_E=\sum_{z\in E}(1-c(z))F(z)>0 .            \tag{18}
\]
At least one unit belongs to E, with positive F. This proves (14)
and the identical limit for \(b_N\).

## 5. Finite truncation

If another positive cycle exists, choose a fixed site \(y>1\)
on it. The untruncated \(b_N(y)\) grows linearly by §2, with
positive leading coefficient. We show that the truncation in (1)
preserves this and also preserves the nonperiodic limit.

The total omitted denominator multiplied by y is at most
\(3^N N2^{-3N}\) by a union bound on N independent fair gaps.
The full denominator multiplied by y is at least the weight of
one legal prefix. It is in fact bounded below uniformly by a
positive constant on all units, by the strict-column lower bound
in [TERNARY_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
Each individual numerator-to-denominator ratio is
\(C_N(z_N)^{-1}\le (4/3)^N\). Comparing the weighted averages
before and after truncation therefore gives
\[
                    |K_N(y)-b_N(y)|\ll N\,2^{-N}.
\]
Its \(\ell^p\) error on \(y\le2^N\), even before normalization,
tends to zero for every \(p>1\).

For \(y>2^N\), all ancestors z at depth \(i\le N\) satisfy
\(z+1\ge(2/3)^i(y+1)>(4/3)^N\), by the one-step growth bound.
Thus (16) removes all such nonperiodic targets with vanishing
normalized error. When there is no other cycle the remaining
sites are exactly the ones tested in (3). A fixed extra periodic
site contributes a quantity of order \(N^{p-1}\) to (3).
This completes the proof of the finite test.

## 6. The polar isometry

There is also an exact description of the unitary part that
does not use a moment exponent. Let
\[
    Q=V(I+D)^{-1/2},\quad h(x)=(1+d(Sx))^{-1},\quad
    h_\infty(x)=\prod_{i\ge0}h(S^i x).
\]
Then \(Qf(x)=\sqrt{h(x)}f(Sx)\). It is an isometry.
The product is zero on every bounded component by (6), and
positive on every escaping one by the simple reciprocal bound.

In an escaping component, call two odd units synchronous if
their forward paths agree at some **equal** date. Its classes
are indexed by \(\mathbb Z\), with S increasing the index by one.
Indeed on fixing \(x_0\) in the component, give x the index
\(b-a\) when \(S^a x=S^b x_0\). This is independent of the meeting
because there are no repetitions. Each unit has a unit predecessor.
For each class L in E set
\[
     e_L(x)=w_E^{-1/2}\,1_L(x)\sqrt{h_\infty(x)}.
\]
These form an orthonormal basis of
\(\bigcap_{n\ge0}Q^n\mathscr H\), and Q shifts the classes back
by one. Thus Q has one bilateral shift for each escaping component.
In particular Q is pure exactly if no positive orbit escapes.

Here is a direct proof. For \(y_i=S^i x_0\), the sets
\(\{x:S^i x=y_i\}\) on the units increase to the class of \(x_0\).
By the isometry identity their total \(h_\infty F\)-mass equals
\(h_\infty(y_i)F(y_i)\), tending to \(w_E\) since the tail product
tends to one. This gives the norms for all classes by changing
the base point. The shift property follows from
\(h_\infty(x)=h(x)h_\infty(Sx)\). Conversely, if \(f=Q^n f_n\)
for every n, then \(\|f_n\|=\|f\|\). At an eventually periodic x,
\[
   |f(x)|^2\le
       \frac{\|f\|^2}{F(S^n x)}
                     \prod_{i<n}h(S^i x)\longrightarrow0.
\]
For synchronous escaping x and z, applying their common meeting
date gives \(f(x)/\sqrt{h_\infty(x)}=f(z)/\sqrt{h_\infty(z)}\).
This proves completeness.

The operator analysis leaves two specific tasks. One must show
that (11) has rank one and that the unitary part in §6 vanishes.
Equivalently it would suffice to prove the zero lower-limit bound
in (3) directly. Neither the Schatten estimates nor the trace
inputs used here give that bound.
