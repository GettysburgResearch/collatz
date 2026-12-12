# One terminal parity bit and a test for the full conjecture

**Proposed written equivalence.** For the positive shortcut
\(T(2u)=u,\ T(2u+1)=3u+2\), let
\[
 b_n(x)=T^n x\bmod2,\qquad
 B_n=\frac{\sum_{x=1}^{2^{n+1}}(2b_n(x)-1)/x}
            {\sum_{x=1}^{2^{n+1}}1/x}.
\]
Each table has equally many zeros and ones. The question is whether
the **harmonically weighted** fraction of ones approaches one half.
No other bit of the path enters this statistic. We propose
\[
 \boxed{\begin{aligned}
 \text{Every positive integer visits 1}\quad &\Longrightarrow\quad B_n\to0,\\
 \text{Some positive integer avoids 1}\quad &\Longrightarrow\quad
                                           \liminf_n B_n>0.
 \end{aligned}}                                                     \tag{1}
\]
In particular an upper bound \(B_{n_i}\le o(1)\) on any unbounded
sequence of depths would suffice, including to exclude **all**
additional cycles. We have not proved that bound.

More precisely let \(h\) be the logarithmic density of starts never
visiting 1, and put \(\gamma=\log_2 3,\ c=\ln 2-\tfrac12\ln 3\).
Then
\[
       (1-\gamma/2)h/7\ \le\ \liminf B_n
               \le\limsup B_n\ \le\ (1-\gamma/2)h.                   \tag{2}
\]
The density exists by the argument below. No assumption is made that
every escaping path has a limiting odd frequency.

The inputs are [cancellation in the first few steps](../pointwise/Pointwise63Atoms.md#2-cancellation-before-a-short-prefix)
from the [ternary transfer estimate](../symbolic/Symbolic63Transfer.md),
and [Mazur's theorem on positive predecessor density](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/).
The test was motivated by [the fixed-residue criterion for escape](../pointwise/Pointwise63Trace.md).
The difference here is that **no survival multiplier** is attached to
a path. This retains persistent terms also on finite cycles. The
averaging in time will arise by telescoping, with the displayed
statistic itself using only the specified final time.

## 1. Moving the harmonic sum by one step

Set \(a_n(x)=2b_n(x)-1\). Adding \(2^n\) to x flips \(b_n(x)\):
the same first n parities translate the endpoint by the odd integer
\(3^{Q_n(x)}\), with \(Q_n\) the odd count. [Lean verifies this
directly](OneBit.lean). Thus \(a_n\) has period \(2^{n+1}\) and
mean zero. For each fixed n put
\[
                      L_n=\sum_{x\ge1} a_n(x)/x
\]
in natural order. Periodicity and summation by parts give convergence
and an error \(O(1)\), **uniform in n**, on stopping after the first
period. Write
\[
 \begin{split}
 e(y)&=\sum_{Tx=y}1/x-1/y
       =-\frac{1}{2y}+\mathbf1_{y\equiv2\bmod3}\frac3{2y-1},\\
 d(y)&=-\tfrac12+\tfrac32\mathbf1_{y\equiv2\bmod3},\qquad
 e(y)=d(y)/y+O(1/y^2).
 \end{split}
\]
The inverse branches are \(2y\) and, where defined, \((2y-1)/3\).
The residual on the indicated class is exactly \(3/(2y(2y-1))\).
We have
\[
                         L_{n+1}-L_n=\sum_y e(y)a_n(y).             \tag{3}
\]
Indeed truncate by \(y\le Z\). The two inverse branches in the
source variable then give the even and odd parts of \(L_{n+1}\)
truncated at \(2Z\) and \((2Z-1)/3\), respectively. Each part
converges separately because the shift \(2^{n+1}\) preserves source
parity and flips \(a_{n+1}\).

The following uniform cutoff will allow many such steps to be averaged:
\[
       \sup_{n\ge0}\left|\sum_{y>X}e(y)a_n(y)\right|
                             \ll_A (1+\ln X)^{-A}                  \tag{4}
\]
for every fixed A. In an octave \([2^m,2^{m+1})\), suppose first
\(n\ge\lfloor m/4\rfloor\). Then \(a_n(y)\) is a bounded test of
the state after \(\lfloor m/4\rfloor\) steps. Apply
[the short-prefix estimate, (6)](../pointwise/Pointwise63Atoms.md)
to \(d(y)/y\) with this test on any subinterval of the octave.
The residual costs \(O(2^{-m})\). If \(n<\lfloor m/4\rfloor\),
the product \(d(y)a_n(y)\) has period \(3\cdot 2^{n+1}\) and
mean zero by coprimality. Summation by parts costs \(O(2^{n-m})\)
instead. Sum over octaves with an extra two powers in the first
bound. This proves (4).

## 2. Exact positive mass of each component

Partition all positives into components C by eventual meeting, with
different elapsed times allowed. For any union V of components put
\(e(V)=\sum_{y\in V}e(y)\) in natural order. The sum converges, with
the cutoff error of (4), because membership is known at every positive
time. More strongly, for any interval of y above X, take the absolute
value of each component sum over that interval, then sum over components.
This still costs \(O_A((1+\ln X)^{-A})\). Indeed assign to each component
the sign of its partial sum and apply the short-prefix estimate with
this invariant test on every octave. Taking limits gives
\[
      \sum_C|e(C)|<\infty,\qquad e(V)=\sum_{C\subset V}e(C).
\]

To evaluate \(e(V)\), let \(H_V(Z)=\sum_{y\le Z,y\in V}1/y\).
The identity of inverse branches gives
\[
 \sum_{y\le Z,\ y\in V} e(y)
   =\tfrac12 H_V(Z)+
      H_V((2Z-1)/3)-\tfrac12 H_V((2Z-1)/6)-H_V(Z).
\]
Here we used \(x\in V\) if and only if \(Tx\in V\), and \(2x\)
has the same membership as x. In particular for all positives
this tends to c. For arbitrary V, replacing the last two shifted
arguments by \(2Z/3,Z/3\) costs \(O(1/Z)\).

Average this last identity with \(Z=e^u\) over \(0\le u\le D\).
For each fixed real shift t,
\[
 \int_0^D (H_V(e^{u+t})-H_V(e^u))\,du
                       = t H_V(e^D)+O_t(1)
\]
by cancellation of the common interval, since a fixed log-width
interval has bounded harmonic sum. The coefficients of the unshifted
\(H_V\) cancel. The other coefficient is
\(\ln(2/3)-\tfrac12\ln(1/3)=c\). Consequently
\[
       e(V)=c\lim_{D\to\infty} H_V(e^D)/D = c\,h_V .                \tag{5}
\]
The limit exists because the left side has a limit and \(c>0\).
In particular every component mass is nonnegative. Every nonempty
component contains a member prime to three, by taking an odd step
after any initial halvings. The positive lower density theorem
applied at such a member gives \(h_C>0\). An ordinary visit also
places the start in the same shortcut component, since a skipped
even state is connected to its half. The \(h_C\) sum to one by
absolute convergence and (5).

## 3. The component profile of the last bit

Choose a representative \(z_C\) of each component. For \(n\ge1\)
write
\[
           R_n(z)=\frac1n\sum_{i=0}^{n-1}a_i(z)
                      =2Q_n(z)/n-1 .
\]
We claim the asymptotic identity
\[
             B_n=(1-\gamma/2)\sum_C h_C R_n(z_C)+o(1).              \tag{6}
\]
Indeed, telescope (3), divide by n and apply (4). This gives
\[
    L_n/n=L_0/n+\sum_{y\le X} e(y)R_n(y)+O_A((1+\ln X)^{-A}).
\]
For fixed X one may replace each \(R_n(y)\) by \(R_n(z_{C(y)})\)
at cost \(o_X(1)\) as \(n\to\infty\), since the two sequences agree
after respective finite initial segments. The component cutoff
of §2 now permits replacing the finite coefficients by \(e(C)\),
at another cost \(O_A((1+\ln X)^{-A})\). First let n grow and
then let X grow. Use (5), the uniform first-period error and
\(\sum_{x\le 2^{n+1}}1/x=n\ln 2+O(1)\) to conclude (6).

Take \(z_C=1\) on the component of 1. Its alternating word has
\(R_n(1)\to0\). On every other component all states are at least
two and odd states are at least three. For such an odd state x,
\((3x+1)^4\le(10/3)^4x^4<2^7x^4\). Iteration, including the
exact even rule, gives
\[
             2^{4n}(T^n z)^4\le 2^{7Q_n(z)}z^4,\qquad
             \liminf_n R_n(z)\ge 1/7 .
\]
[Lean checks the product and its exponent form](OneBit.lean).
Now use \(|R_n|\le1\) and the summable nonnegative weights in (6),
first on any finite set and then on all components. This proves
(2), hence (1). The crude \(1/7\) can be improved if desired by
retaining \(\log_2(10/3)\) in the product estimate.

## 4. A finite congruence formulation

Equivalently, for each subset \(J=\{j_1<\cdots<j_q\}\) of
\(\{0,\ldots,n\}\), take \(x_J\in[1,2^{n+1}]\) given by
\[
                 x_J\equiv-\sum_{i=1}^q 2^{j_i}3^{-i}
                                      \pmod{2^{n+1}} .
\]
Then the numerator of \(B_n\) is
\[
                      \sum_J (2\mathbf1_{n\in J}-1)/x_J .
\]
Indeed the affine equation for a word with ones at J gives this
residue. Each parity word occurs exactly once per period, inductively
by the half-period flip. The target is to show this signed sum
is \(o(n)\), or even has normalized limit inferior at most zero.
Counting words alone does not control the locations of small positive
representatives.

The [Lean file](OneBit.lean) verifies the half-period flip,
the all-prefix growth restriction, the bias inequality and the
cleared residual. The signed summation, transfer estimate, density
input and asymptotic equivalence are written mathematics.
