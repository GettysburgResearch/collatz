# Two integer clocks, a real correction and the full critical profile

**PROPOSED written theorem.** In any escaping component, a fixed
number of terminal parity bits in the critical window has the
explicit profile (3) below. It combines the bits on one ordinary
path with the real correction law of that component. The underlying
estimate (9) is in a sum of norms over **both integer clocks**,
including the positions of the actual starts in their clock cells.

The [unweighted parity test](Pointwise63Critical.md) follows with a
second proof of its strict escape bound. The quantitative lower bound
(4) uses just one Fourier coefficient of the correction law.
This proof of strictness does not require
[the simultaneous local arrivals](../arithmetic/LOCAL.md).
Neither approach proves the upper bound that would resolve Collatz.

## 1. Profile and quantitative consequence

Use \(T(2k)=k,\ T(2k+1)=3k+2\), counting odd departures by
\(Q_m(x)\) in m steps. Write
\[
        a=\ln2,\qquad d=\ln3,\qquad c=a-d/2,\qquad \alpha=a/d.
\]
Fix an escaping component B and \(z\in B\). Thus all paths from B
meet that of z up to shifts and no state repeats. Write \(h_B>0\)
for the density of B, using [ONEBIT, §2](../arithmetic/ONEBIT.md)
and [the local density argument](Pointwise63Critical.md#2-transfer-for-bounded-local-tests).
Put
\[
    H_x=x\prod_{\substack{i\ge0\\ T^i x\ \mathrm{odd}}}
                            \left(1+\frac1{3T^i x}\right),\qquad
    v_x=\ln(x/H_x),\qquad \kappa=\ln H_z .                            \tag{1}
\]
All \(v_x\) lie in a common compact interval by
[the simple-path reciprocal estimate](../arithmetic/OCCUPATION.md).
Let \(\nu_B\) be the limiting law of \(v_x\) for a uniform x of B
up to a growing cap. We derive this law in §5. The mark is the negative
of the complete log correction in the
[prior correction-law work](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)
and is related by a change of variable and a density factor to
[the odd-clock defect measure](../symbolic/Symbolic63Defect.md).
The normalization here uses \(1/x\).

Take any fixed real u and \(s_n=\ln X_n=cn+u\sqrt n+O(1)\).
For the standard normal density \(\varphi\) put
\[
 W_u(t)=\frac{2c}{d}\varphi\left(\frac{2(u+ct)}d\right),\qquad
 p=\int_0^\infty W_u(t)\,dt=\Pr\{\mathcal N(0,1)>2u/d\}.
\]
For a compactly supported piecewise Lipschitz function \(\psi\)
with finitely many pieces, use the periodization
\[
         \Psi(t)=\sum_{q\in\mathbb Z}\psi(t-dq),\qquad
         \theta_n=\kappa+na-s_n .
\]
Let g be a fixed real function of a positive integer modulo
\(2^l\), with \(|g|\le1\), and write \(\bar g\) for its mean over
the residues. Equivalently g can test any l consecutive parities
beginning at its input, by the parity bijection. Define
\[
        R_n(\psi,g)=\sum_{x\in B}
                       \frac{\psi(\ln x-s_n)}x\,g(T^n x).            \tag{2}
\]
Then
\[
 \boxed{\begin{aligned}
 R_n(\psi,g)
  ={}& h_B\bar g\int_{\mathbb R}\psi(t)\,dt\\
    &+\frac{d h_B}{\sqrt n}\sum_{j\ge0} W_u(j/\sqrt n)
          \bigl(g(T^j z)-\bar g\bigr)
          \int\Psi(\theta_n-ja+v)\,d\nu_B(v)+o(1).
 \end{aligned}}                                                     \tag{3}
\]
In particular on a harmonic interval of log-width d the inner integral
is one. For a single angular Fourier mode on such an interval it is the
mode evaluated at \(\theta_n-ja\), times the corresponding coefficient
of \(\nu_B\). Thus the missing information about nonconstant angular
profiles includes the correlation of the ordinary path with multiples
of the irrational rotation \(a/d\).

For \(u\ge0\) take \(g(y)=2(y\bmod2)-1\) and write
\(\rho_B=|\int\exp(2\pi i v/d)\,d\nu_B(v)|\). We obtain
\[
 \boxed{\displaystyle
 \liminf_n \frac1{X_n}
           \sum_{\substack{X_n\le x<3X_n\\x\in B}}g(T^n x)
 \ \ge\ \frac{p h_B}{8}
       \left(\frac{2d}{\pi}\sin(\pi\alpha)\right)^2(1-\rho_B^2)>0 .
 }                                                                  \tag{4}
\]
The positive factors depend on the hypothetical component. The
proof uses neither a limiting odd frequency nor independence of
the bits of its path.

## 2. Signed clocks on all of B

If \(T^i x=T^j z\) put
\[
                   t(x)=i-j,\qquad q(x)=Q_i(x)-Q_j(z).
\]
These signed integers are well defined. Two meetings must have
the same shift since z never repeats, and the common continuation
adds equal counts. Both clocks vanish at z. Under T the time clock
decreases by one and the other by the parity of x. The exact product
in (1) gives
\[
   H_{Tx}=3^{x\bmod2}H_x/2,\qquad
   \ln H_x=\kappa+at(x)-dq(x),\qquad
   \ln x=\kappa+at(x)-dq(x)+v_x .                                  \tag{5}
\]
For given t and q the starts in that cell are a finite set, since
their \(H_x\) have one value and \(x\le H_x\). Write \(V=[-C,0]\)
for the common compact interval of marks. For each \((t,q)\in\mathbb Z^2\)
define the two measures by
\[
   M_{t,q}=\sum_{\substack{x\in B\\(t(x),q(x))=(t,q)}}
                  \frac{\delta_{v_x}}x,\qquad
   M^{g,n}_{t,q}=\sum_{\substack{x\in B\\(t(x),q(x))=(t,q)}}
                  g(T^n x)\frac{\delta_{v_x}}x .
\]
The masses of M are uniformly bounded by (5) and a harmonic sum over
a fixed ratio. On signed measures or on functionals on Lipschitz
functions on V use
\[
   \|A\|_*=\sup_{\|f\|_\infty+\operatorname{Lip}(f)\le1}|A(f)|.
\]
Put \(S_{r,j}M(t,q)=M_{t-r,q-j}\) and
\(P=(S_{1,0}+S_{1,1})/2\). Define
\[
       E=M-PM,\qquad E^{g,m}=M^{g,m}-P M^{g,m-1}\quad(m\ge1).
\]
The key summability is
\[
       \sum_{t,q}\left(\|E_{t,q}\|_*+
                       \sup_{m\ge1}\|E^{g,m}_{t,q}\|_*\right)<\infty.
                                                                         \tag{6}
\]

### Proof of (6)

In a cell \((t,q)\) the even predecessors give exactly half the
entry at \((t-1,q)\) one time earlier. For an odd predecessor
\(x=(2y-1)/3\) of y one has \(v_x=v_y+\ln(1-1/(2y))\).
Thus on a test f in the unit ball the remaining discrepancy is
\[
    \sum_{\substack{y\in B\\(t(y),q(y))=(t-1,q-1)}}
       \frac{\tfrac32\mathbf1_{y\equiv2\bmod3}-\tfrac12}{y}
                  f(v_y)g(T^{m-1}y)
        +O\left(\sum_{y\ \mathrm{in\ that\ cell}}y^{-2}\right).
\]
Dropping g gives the version for E. The displayed error is
summable over cells uniformly in m and f.

On the octave \([2^b,2^{b+1})\) we may choose the unit test f,
its sign and the time m separately in each cell. We show the
total discrepancy after these choices is \(O_A(b^{-A})\) for
every fixed A. This proves (6) by summing the separate octave
bounds, since each octave has only finitely many inputs.
We use the [exact-pair transfer](../symbolic/Symbolic63Transfer.md)
in the following form. On any block of length \(2^{\lfloor b/2\rfloor}\)
the distribution of the exact pair of odd count and landing after
\(\lfloor b/10\rfloor\) steps, conditional on a prescribed residue
of depth at most \(b/200\) in base three, is within
\(O_A(b^{-A})\) of the unrestricted distribution in total variation.
All margins are fixed. This holds uniformly in the starting
point of the block.

First consider the cells with \(m-1\ge\lfloor b/1000\rfloor\).
For these use the same estimate at time \(\lfloor b/1000\rfloor\)
and ternary depth one. The pair determines B membership and,
on B, the original grades by adding back the elapsed time and
odd count. Thus it also determines which cells to include and
which tests and m were chosen. It determines the required g.
One can replace \(v_y\) by the mark at the landing with error
\(O(b2^{-b+b/1000})\), since no state has lost more than a
factor two per step. This is a valid bounded test of the pair.
Freezing \(1/y\) on blocks incurs exponentially small error.
This covers the same case with g dropped.

For the other cells sum over the \(O(b)\) possible m, absorbing
this cost in A. For fixed m split by the first \(m-1+l\) parities,
so g is fixed. Write \(k=m-1+l\), and let i count the ones of
a split. The endpoint w after k steps runs in one progression
of stride \(3^i\) in an interval of length \(3^i2^{b-k}\).
This follows by varying the initial integer in its parity class
of stride \(2^k\). Fixing \(y\bmod3\) additionally gives stride
\(3^{i+1}\). On this image compare the unrestricted pair law
with the pair laws at both depths i and \(i+1\), using the
block estimate above. They are in range for large b. Through
\(k+\lfloor b/10\rfloor\) steps all states are still exponentially
large in b, so the original mark can again be replaced by the
last one with exponentially small error. From this last pair
and the prescribed split we recover the grades, B membership
and choice of test. The factor \(1/y\) can be frozen on each
image block since the corresponding variation of y is at most
\(2^k2^{b/2}\). Counts in each progression have exponentially
small relative rounding error on full blocks, and the partial
block at the end has exponentially small relative cost, also
on each of the progressions. This bounds the discrepancy on
each split by \(O_A(b^{-A})\) times its total harmonic input
mass. Sum the splits to prove (6).

We will also need an initial-word version. For a prescribed word w
of length l with i ones denote by \(M^w\) the restriction of M
to this initial word. Then
\[
                   M^w=2^{-l}S_{l,i}M+F^w,\qquad
                   \sum_{t,q}\|F^w_{t,q}\|_*<\infty.                \tag{7}
\]
Indeed the affine equation \(2^l y=3^i x+C_w\) has an integral
positive preimage for exactly one class of y modulo \(3^i\),
apart from bounded small exceptions. Such an integral preimage
has the prescribed parities by the parity bijection. On that
class \(1/x=3^i2^{-l}/y+O_l(y^{-2})\) and
\(v_x-v_y=\ln(1-C_w/(2^l y))=O_l(1/y)\) for large y.
This leaves a fixed-depth mean-zero discrepancy in y. Use the
first case of the preceding proof, now for the fixed depth i
in place of one. This proves (7).

## 3. A uniform estimate for the two-dimensional kernel

Use \(b_t(q)=2^{-t}\binom tq\) for \(0\le q\le t\),
and zero on the rest of \(\mathbb Z^2\), including \(t<0\).
Write \(K(t,q)=b_t(q)\). Let \(K_{<n},K_{\ge n}\) be its
restrictions on the indicated time ranges. For fixed \(L>0\) set
\[
    J(s)=\{(t,q):|\kappa+at-dq-s|\le L\}.
\]
For \(A=K,K_{<n},K_{\ge n}\) we have
\[
\begin{split}
   \sup_{s,r,j}\sum_{J(s)} S_{r,j}K&\ll_L 1,\\
   \sum_{J(s_n)} |S_{r,j}A-A|&\longrightarrow0
                       \qquad\text{for fixed integers }r,j .        \tag{8}
\end{split}
\]
We also have the second statement for the full kernel as
\(s\to\infty\) continuously. In the first line the sum is
expected occupation of an interval of length \(2L\) by a walk
of steps \(a,a-d\) equally likely. It has positive drift c.
After first entry a visit i steps later needs displacement at
most \(2L\), whose probability is bounded by \(C_L\rho^i\)
for some \(\rho<1\) by a small negative exponential moment.
This proves the uniform bound.

For the second statement each t admits only boundedly many q,
and \(q-t/2=(ct-s_n)/d+O_L(1)\) on the strip. Uniformly on its
support the binomial kernel satisfies
\[
      b_t(q)\le\frac{C'}{\sqrt{1+t}}
                 \exp\left(-c'\frac{(q-t/2)^2}{1+t}\right)
\]
for positive absolute constants. This follows from Stirling in
the middle half and a binomial tail bound off that half.
Consequently the total outside \(|t-n|\le A_0\sqrt n\)
is uniformly small as \(A_0\to\infty\), also for fixed translates.
For instance outside \([n/2,2n]\) it is exponentially small in
\(n+t\) termwise. In the remaining central window the local
binomial limit, uniformly at bounded standardized distance,
gives \(b_t(q)=(2/\sqrt t)\varphi(2(q-t/2)/\sqrt t)+o(n^{-1/2})\).
A fixed translation changes this by \(o(n^{-1/2})\).
Crossing the cutoff contributes only a bounded number of rows
of size \(O(n^{-1/2})\). This proves (8). For general s take
\(n=\lfloor s/c\rfloor\) in the full-kernel proof.
The mass on \(J(s)\) of a single row of \(S_{r,j}K\) at
time \(t=r+n\) is \(O_L((n+1)^{-1/2})\) uniformly in the shift.

## 4. The grid estimate

There is a positive finite measure \(\mathcal D\) on V with
\(\mathcal D(V)=ch_B\). The strongest form of the approximation is
\[
 \boxed{\displaystyle
 \sum_{(t,q)\in J(s_n)}
 \left\|M^{g,n}_{t,q}-
   b_t(q)\mathcal D
       \begin{cases}
          g(T^{n-t}z),&0\le t<n,\\
          \bar g,&t\ge n,\\
          0,&t<0
       \end{cases}\right\|_*\ \longrightarrow0 .
 }                                                                  \tag{9}
\]
The two integers t and q need not be recoverable as first hitting
clocks for an individual source. The estimate uses the signed
grades defined in §2 on the entire component.

First \(M=K*E\) by convolution on the integer lattice.
Indeed iterate \(M=PM+E\). The term \(P^kM(t,q)\) tends to
zero at every fixed index, since its sampled cell has log H
given by \(\kappa+at-dq-ck+O_{\rm prob}(\sqrt k)\), hence
negative with probability tending to one. Such a cell is empty,
and the masses are uniformly bounded. The series converges
absolutely in the dual norm by (6). Equivalently the stated
probability follows from the variance \(d^2 k/4\).
Let \(\mathcal D=\sum_{t,q}E_{t,q}\) initially as a Lipschitz
functional. It is positive since
\[
             \sum_q M_{t,q}=\sum_{r\le t,j}E_{r,j}
                       \ \longrightarrow\ \mathcal D .
\]
In this identity one sums each binomial row over q and uses (6)
to justify the interchange. Positivity bounds the functional
by its mass times the supremum norm. By uniform approximation
and the representation of positive functionals it is a finite
measure on V. Its mass is \(ch_B\), since evaluating E at one
sums exactly the inverse discrepancy e of
[ONEBIT, §2](../arithmetic/ONEBIT.md) over B. The summable
octave estimates in the proof of (6) justify this rearrangement.

Applying (8) to the summable sources E gives
\[
          \sum_{J(s)}\|M_{t,q}-b_t(q)\mathcal D\|_*\to0
                  \quad(s\to\infty).
\]
For this and other such applications, truncate the source grid
to finitely many cells, use translation stability on these, and
bound the rest by the first line of (8) times the sum of source
norms in the omitted cells.

To treat a terminal test, the exact identity is
\[
          M^{g,n}=P^nM^{g,0}
                    +\sum_{k=0}^{n-1}P^k E^{g,n-k}.                \tag{10}
\]
In the initial term expand g as a function of the first l bits.
Formula (7) and \(P^n M=K_{\ge n}*E\) show that this term is
approximated on the strip in the sum of norms by
\(\bar g K_{\ge n}\mathcal D\). Indeed the finitely many shifts
in (7) disappear by (8), and each \(P^n F^w\) costs
\(O_L(n^{-1/2})\) times its summed norm by the single-row bound.

For the sum in (10) first truncate to finitely many source
cells \((r,j)\) by (6) and (8). At each fixed source cell
\[
                 E^{g,m}_{r,j}=g(T^{m-r}z)\,E_{r,j}
                           \quad\text{for all sufficiently large m}.
\]
To verify this, each of the finitely many relevant starts in
grades \(r,r-1\) meets z after a fixed shift, with the precise
time difference given by that grade. The terminal sign or
other g value in the defining difference is consequently the
same at all these starts. This assertion uses only finite cells,
so it requires no bound on meeting times in terms of grades.
The excluded bounded values of m cost \(O(n^{-1/2})\) by the
single-row bound. For every remaining term the output time is
\(t=r+k\) and \(m=n-k\), so \(m-r=n-t\).
Take the common \(g(T^{n-t}z)\) outside the sum of sources,
extending this bounded factor arbitrarily at indices where
\(n-t<0\). The remaining kernel at a source is
\(S_{r,j}K_{<n}\), which can be replaced by \(K_{<n}\) by
(8). The extension then drops out. Removing the truncation proves
(9). The [Lean file](Pointwise63Profile.lean) checks the finite
shift identity, the expansion with cleared denominators and
the binomial kernel recursion.

## 5. Reading off the continuous variables

For compactly supported Lipschitz \(\psi\), take L large enough
that all cells contributing to (2) lie in \(J(s_n)\). In each
cell apply (9) to \(v\mapsto\psi(\kappa+at-dq+v-s_n)\).
The test norms are bounded uniformly. We first identify \(\mathcal D\)
with the density law and then handle the terminal factor.

In the constant-test case \(g=1\) one may include an additional
Lipschitz factor \(f(v_x)\). On the central rows
\(|t-n|\le A_0\sqrt n\), for every q in the strip, we have
\[
       b_t(q)=\frac2{\sqrt n}\,
          \varphi\left(\frac{2(c(t-n)/\sqrt n-u)}d\right)
                          +o_{A_0}(n^{-1/2}).
\]
Consequently the q sum becomes the periodization
\(\Psi(\kappa+at-s_n+v)\) times the displayed leading term.
The remaining t sum averages over an irrational rotation with
slowly varying weights. Explicitly, the constant Fourier mode
averages to the integral of the weights by a Riemann sum.
For each other fixed mode the geometric sums are uniformly
bounded independently of the initial phase, and summation by
parts gives a vanishing contribution. Uniform trigonometric
approximation applies since \(\Psi\) is continuous. Removing
the central cutoff by the tail bound in §3, the total integral
of these weights is \(d/c\). We get
\[
            \lim_{s\to\infty}\sum_{x\in B}
                   \psi(\ln x-s) f(v_x)/x
                =\frac{\mathcal D(f)}c\int\psi.                   \tag{11}
\]
Here we may take \(n=\lfloor s/c\rfloor\) and \(u=0\).
One may approximate interval indicators by Lipschitz functions
from above and below, since the unrestricted harmonic mass of
any fixed endpoint neighborhood is bounded by its length plus
\(o(1)\). In particular take \(\psi(t)=e^t\mathbf1_{[-A,0)}(t)\)
and let A increase, bounding the omitted normalized count by
\(e^{-A}\). This identifies \(\mathcal D=ch_B\nu_B\) with the
claimed ordinary correction distribution.

Now subtract \(\bar g\) from g in (9). In the remaining rows
\(t<n\) put \(j=n-t\). The preceding binomial formula, with
evenness of \(\varphi\), gives exactly (3), since
\(2c\varphi(2(u+cj/\sqrt n)/d)=d W_u(j/\sqrt n)\).
The row \(j=0\) costs \(O(n^{-1/2})\). Both tails are uniformly
negligible on sending the central cutoff to infinity. For
piecewise Lipschitz tests the endpoint approximation just used
also works on the proposed right side. The absolute contribution
from a deleted neighborhood is bounded using \(|g-\bar g|\le2\)
and the same irrational-rotation average with weights \(W_u\)
and a continuous upper approximation. This proves (3) with the
stated endpoint conventions.

## 6. The support contains more than one phase

Every \(x\in B\) prime to three has \(v_x\in\operatorname{supp}\nu_B\).
Fix a threshold N. The path of each start below N visits only
finitely many members of \(\{2^k x:k\ge1\}\). Indeed visiting any
one of them forces a later visit to x, and a path reaching x has
a unique such time since B is escaping. There are only finitely
many states before it. Choose k large enough that no path from
below N visits \(2^k x\). Every start y reaching this chosen
target therefore stays at least N until that arrival, including
when y itself is the target. By the [reciprocal bound on
simple paths](../arithmetic/OCCUPATION.md) the part above N
of the reciprocal sum tends to zero uniformly. Thus
\[
                |v_y-v_x|=|v_y-v_{2^k x}|=o_{N\to\infty}(1)
\]
uniformly over the entire predecessor set. The equality uses
the k even steps. Every such y belongs to B. The target is
a ternary unit, so [Mazur's positive lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)
gives positive lower density for this set with k fixed. If an
ordinary visit reaches a skipped even value, the shortcut reaches
its half instead. To ensure an actual shortcut visit to the
specified target, apply the ordinary theorem at \(2^{k+1}x\),
whose ordinary visit forces a shortcut visit at \(2^k x\) or
an earlier visit to that same state. This retains positive
lower density. Apply (11) to a continuous cutoff equal to one
on the resulting small neighborhood of \(v_x\). This proves
the support assertion.

Choose x odd and prime to three on the path, so that \(Tx\)
is also a unit. Then \(v_{Tx}-v_x=\ln(1+1/(3x))\in(0,d)\).
The two phases are distinct modulo d, so \(\rho_B<1\).

## 7. Quantitative strictness for counts

Let \(g(y)=2(y\bmod2)-1\), which has mean zero. On the circle
of length d consider the signed measures
\[
           \frac1{\sqrt n}\sum_{j\ge0} W_u(j/\sqrt n)
                   g(T^j z)\,\delta_{\theta_n-ja}.
\]
The same measures with all signs replaced by one converge weakly
to \(p\,dt/d\) by the rotation argument of §5. Hence along any
subsequence one may pass to a further weak limit
\(p G(t)\,dt/d\), \(|G|\le1\). For \(u\ge0\) the weights decrease
in j. The log-growth identity and simplicity of the path give
\(\liminf_{J\to\infty}J^{-1}\sum_{j<J}g(T^j z)\ge2\alpha-1\).
Partial summation, absorbing each fixed initial segment at
\(O(n^{-1/2})\) cost, yields
\[
                      \int_0^d G(t)\,dt\ge 2a-d .
\]
Let \([s]_d\) denote reduction to \([0,d)\), and set
\(G_v^*(t)=1\) on \([t+v]_d<a\), and \(-1\) elsewhere.
For \(\psi(t)=e^t\mathbf1_{[0,d)}(t)\) equation (3) gives along
this subsequence the limit
\[
             p h_B \int\!\int_0^d e^{[t+v]_d}G(t)\,dt\,d\nu_B(v).
\]
For each v the single discontinuity in t is harmless by domination
by the unsigned measures and their continuous limiting density.
One can then integrate in v by bounded convergence.

Fix v and put \(w=e^{[t+v]_d}-2\). The function \(G_v^*\) has
integral \(2a-d\), and its integral with weight \(e^{[t+v]_d}\)
is zero. Therefore
\[
 \int_0^d e^{[t+v]_d}G(t)\,dt
     \ge\int_0^d |w|\,|G-G_v^*|\,dt
     \ge\frac18\left(\int_0^d |G-G_v^*|\,dt\right)^2.                \tag{12}
\]
The first inequality uses
\(w(G-G_v^*)=|w|\,|G-G_v^*|\), also
[checked after clearing denominators](Pointwise63Profile.lean).
For the second, \(|w|\ge|[t+v]_d-a|\), so the part of the
\(L^1\) discrepancy inside \(\{|w|\le r\}\) is at most \(4r\),
since the integrand there is at most two. Integrate the remaining
lower bound \((\int|G-G_v^*|-4r)_+\) over \(r\ge0\).

Finally define \(A=\int_0^d e^{2\pi i t/d}G(t)\,dt\) and let
\(A_*\) be the same integral for \(G_0^*\). The squared term
in (12) is at least \(|A-e^{-2\pi i v/d} A_*|^2\).
Its integral in v is at least the variance
\(|A_*|^2(1-\rho_B^2)\). Direct integration gives
\(|A_*|=2d\sin(\pi\alpha)/\pi\). This proves (4) on every
subsequence. To combine escaping components, retain finitely
many and use their individual bounds, then control the remaining
union by its density as in [the unweighted
test](Pointwise63Critical.md#3-the-two-parts-of-the-critical-window).

## Verification boundary

[Pointwise63Profile.lean](Pointwise63Profile.lean) uses Lean 4.36.0
and Std. The grid expansion, shift rule, kernel recursion and
finite sign identity are checked there. The analytic, probabilistic,
density and support arguments above are written mathematics.
