# How often must neighboring integers have different invariant labels?

**PROPOSED written theorem.** Use \(T(2x)=x,\ T(2x+1)=3x+2\).
Let \(f\) on the positive integers take values in \(\{0,1\}\) and satisfy
\(f(Tx)=f(x)\). Write
\[
 V_m=2^{-m}\#\{2^m\le x<2^{m+1}:f(x)\ne f(x+1)\}.
\]
If \(f\) is nonconstant then
\[
                 \sum_{i\ge1}\ \min_{2^i\le m<2^{i+1}}
                              \sqrt m\,V_m=\infty .                     \tag{1}
\]
The [counted synchronization estimate](../arithmetic/TUBES.md) gives
\(V_m\ll m^{-1/2}\), since agreement by that clock forces equal labels.
Thus for a nonconstant invariant label
\[
                \limsup_{m\to\infty}\frac{\log V_m}{\log m}=-1/2 .       \tag{2}
\]
Use \(\log 0=-\infty\) in (2). More strongly, for every \(\epsilon>0\)
there are infinitely many \(i\) for which **every** index
\(2^i\le m<2^{i+1}\) has
\[
              V_m\ge\frac{1}{\sqrt m\,\log m\,(\log\log m)^{1+\epsilon}} .
\]
Otherwise the series in (1) would converge. Also
\(\sum_m V_m/\sqrt m=\infty\) by summing the dyadic lower bounds
in (1) with weight \(1/m\). Logs in this note are base two.

One can take \(f\) to indicate reaching 1. Then (1) is forced by **any**
positive counterexample, whether cyclic or escaping. Thus it would suffice
for convergence to improve the upper exponent for this particular label
or even to find one suitably small boundary count per dyadic range of
octave indices. No such improvement is proved. Arbitrarily late meetings
preserve \(f\), which distinguishes this question from the clock mismatch
problem in [JUMPS](../arithmetic/JUMPS.md).

## 1. Binary labels on angular intervals

On the circle with coordinate \(u\in[0,1)\) use
\[
       F_m(u)=f(\lfloor 2^{m+u}\rfloor),\qquad
       R u=\{u+\gamma\},\qquad \gamma=\log 3 .
\]
Here and below norms on the circle use Lebesgue measure. The main estimate
is that for every \(A>0\), uniformly in \(M\ge m\) with \(m\) large,
\[
 \left\|F_M-F_m\circ R^{q_0}\right\|_1
   \ll_A\left(\sqrt{M-m+1}+m^{1/4}\right)V_m+(\log m)^{-A},
       \qquad q_0=\left\lfloor\frac{M-m}{2-\gamma}\right\rfloor .      \tag{3}
\]
We first prove the rotation estimate
\[
                         \|F_m-F_m\circ R\|_1\ll V_m+2^{-m}.           \tag{4}
\]
Indeed \(x=2^{m+u}\) goes to \(y=(3/2)x\) or \(y=(3/4)x\),
whichever lies in the same octave. In the first case set
\(k=\lfloor x/2\rfloor\). The two comparison integers \(2k+1,3k+2\)
have the same label. In the second case set \(k=\lfloor x/4\rfloor\)
and use \(4k+2,3k+2\), again with the same label. The comparison
integers are within four units of \(x,y\), respectively. A difference
therefore requires one point near an octave endpoint or near a jump
of the label. The density of each of \(x,y\) on this octave is
\(O(2^{-m})\), which gives (4).

## 2. Moving an average to a prescribed width

For \(k\ge1\) and real \(s\ge1\) let
\[
       a(s,k)=2^{-s}\int_{2^s k}^{2^s(k+1)} f(\lfloor v\rfloor)\,dv.
\]
For each \(B>0\), uniformly in \(k\) and \(s\ge2\),
\[
       a(s,k)=\tfrac12 a(s-1,k)+\tfrac12 a(s+\gamma-1,k)
                                                    +O_B(s^{-B}).      \tag{5}
\]
Indeed the continuous and integer averages differ by \(O(2^{-s})\)
at this scale. The even inputs map to a full interval scaled by \(1/2\).
The odd inputs map into one residue modulo three in the interval scaled
by \(3/2\), with an endpoint adjustment of at most one. Apply
[the arithmetic progression estimate (4)](../symbolic/Symbolic63Transfer.md)
with ternary depth one and label \(f\). That estimate and its external
inputs are used only for (5).

Fix an integer \(D\ge2\). Start a real walk at \(s_0=M-m+D\) with
independent steps \(-1,\gamma-1\), equally likely. Write \(q_t\) for
the number of the latter steps and let \(\tau\) be the first time
\(s_t=s_0-t+\gamma q_t\le D\). Then \(D-1<s_\tau\le D\).
The law of the walk is the same at every \(k\).

We record the error and fluctuation bounds
\[
 \begin{split}
       a(s_0,k)&=\mathbb E\,a(s_\tau,k)+O_A(D^{-A}),\\
       \mathbb E|q_\tau-q_0|&\ll\sqrt{M-m+1}.
 \end{split}                                                        \tag{6}
\]
To see the first, the drift is \(-\mu=-(1-\gamma/2)<0\), so for some
\(c>0\), \(\rho=\mathbb E e^{c(s_1-s_0)}<1\). After first entering
a given unit strip \((D+j,D+j+1]\), the expected number of visits
including the first is at most \(\sum_{h\ge0}e^c\rho^h\), since another
visit after \(h\) steps requires displacement at least \(-1\).
This bound applies also before stopping. The walk stops almost surely
and has finite mean stopping time by
\(\Pr(\tau>t)\le e^{c(M-m)}\rho^t\). Iterating (5) up to
\(\min(t,\tau)\), then letting \(t\to\infty\), costs at most a constant
times \(\sum_{j\ge0}(D+j)^{-B}\). Choose \(B>A+1\).

For the second, the centered walk \(U_t=q_t-t/2\) has increments of
mean zero and variance \(1/4\). Thus \(\mathbb E U_\tau=0\),
\(\mathbb E U_\tau^2=\mathbb E\tau/4\), by stopping first at finite
times and using the exponential tail. Also
\[
      \mathbb E\tau\le(M-m+1)/\mu,\qquad
      2U_\tau=(2-\gamma)q_\tau-(M-m)-(D-s_\tau).
\]
These follow from the endpoint equation and imply (6).

## 3. From a cell average to a binary comparison

Set \(D=\lfloor(\log m)/4\rfloor\). Use the coordinate
\(z=2^{m-D+u}\) on \(2^{m-D}\le z<2^{m-D+1}\). Partition this interval
into cells \([k,k+1)\) with integer \(k\). During this calculation average
uniformly in \(z\), with normalized measure denoted by \(\nu\).
Its density in \(u\) is between two absolute positive constants, so
all final \(L^1\) bounds also hold in \(u\).

Let \(G\) be the binary function taking on each cell the value of
\(F_m\circ R^{q_0}\) at its left endpoint. Each cell has angular length
\(O(2^{D-m})\). Since \(F_m\) on the circle has at most \(2^m V_m\)
jumps, including the wrap at \(u=0\) by \(f(2^{m+1})=f(2^m)\), we have
\[
                 \|G-F_m\circ R^{q_0}\|_{L^1(\nu)}
                                       \ll 2^D V_m .                  \tag{7}
\]

The cell mean of \(F_M\) is \(a(s_0,k)\). Conditional on any stopped
walk, the cell mean of
\[
                   B_\tau(z)=f(\lfloor 2^{s_\tau}z\rfloor)
\]
is \(a(s_\tau,k)\). For \(g\in\{0,1\}\), the map \(w\mapsto |w-g|\)
is affine on \([0,1]\). Apply (6) with this test and the **constant**
\(g=G\) on each cell, and average. This gives
\[
            \|F_M-G\|_{L^1(\nu)}
             \le \mathbb E \|B_\tau-G\|_{L^1(\nu)}+O_A(D^{-A}).         \tag{8}
\]
Only the cell means in (6) were needed. The test does not depend on the
random walk.

Put \(y=2^{s_\tau}z\). Then \(2^{m-1}<y<2^{m+1}\), and the point of
octave \(m\) representing \(R^{q_\tau}u\) is \(y\) or \(2y\), since
\(s_\tau-D=M-m-\tau+\gamma q_\tau\). In the latter case
\(f(\lfloor y\rfloor)=f(2\lfloor y\rfloor)\), and \(\lfloor 2y\rfloor\)
is that integer or its successor. Thus uniformly in the stopped walk
\[
             \|B_\tau-F_m\circ R^{q_\tau}\|_{L^1(\nu)}
                                                   \ll V_m ,
\]
by the density bound on the normalized octave. By (4), the triangle
inequality and rotation invariance of circle measure,
\[
    \|F_m\circ R^{q_\tau}-F_m\circ R^{q_0}\|_{L^1(\nu)}
                              \ll |q_\tau-q_0|(V_m+2^{-m}).
\]
For (3) as stated uniformly in \(M\), remove the harmless endpoint term
in (4) as follows. If \(V_m=0\), \(F_m\) is constant so (4) holds with
zero on the right. Otherwise \(2^{-m}\le V_m\). Combining (6)–(8) now
proves (3).

## 4. Compactness versus invariant labels

Suppose the series (1) converges. Choose \(m_i\in[2^i,2^{i+1})\)
attaining each minimum. Then \(m_{i+1}<4m_i\), and (3) with \(A=2\)
gives integers \(q_i\) with
\[
                 \sum_i \|F_{m_{i+1}}-F_{m_i}\circ R^{q_i}\|_1<\infty .
\]
Composing the \(i\)-th profile with the rotation by exponent
\(-\sum_{h<i}q_h\) gives a Cauchy sequence in \(L^1\). The limit is
binary almost everywhere, for instance by an almost everywhere
convergent subsequence. By (4) it is invariant under \(R\). This rotation
is irrational since powers of two and three cannot coincide. Its
invariant integrable functions are constant almost everywhere, as can
also be seen by taking Fourier coefficients.

If \(f\) is nonconstant, each of its two classes contains a positive
integer coprime to three. To find one, start with any member, halve to
an odd number, and take one odd shortcut step. By
[Mazur's positive lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)
the predecessors of each chosen target have positive lower density.
An ordinary Collatz step also preserves \(f\), since for an odd start the
extra doubling preserves it. Thus below every large \(X=2^m\) each
class has at least \(cX\) members for some common \(c>0\). Retain those
in \([cX/2,X)\) and double them into \([X,2X)\). Each resulting member
has bounded multiplicity depending on \(c\). Both labels consequently
have proportions bounded away from zero on every sufficiently large
octave, also for circle measure. This contradicts convergence after
rotation to a binary constant. It proves (1).

## Verification boundary

[Pointwise63Boundary.lean](Pointwise63Boundary.lean) uses Lean 4.36.0 and
Std. All four axiom reports use only standard Lean axioms. It checks
the integer rotation test of §1, the normalization of the terminal
floor, the binary-test inequality on finite cell samples with cleared
denominators, and the coprime representative for any odd label.
The cell integrals, transfer, stopped walk, rotation and density
arguments are written mathematics.
