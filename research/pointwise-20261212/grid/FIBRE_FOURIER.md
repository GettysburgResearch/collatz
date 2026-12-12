# Fourier decay on every strict ternary fibre

**Proposed written theorem, source-qualified.**
Use the real marks and strict kernels in
[STRICT_ENTROPY](STRICT_ENTROPY.md). Write \(e(x)=\exp(2\pi i x)\).
For every trit root \(y\in\mathbb Z_3\), uniformly in that root,
\[
       \boxed{\displaystyle
       |\widehat\mu_y(\xi)|\ll (\log(2+|\xi|))^{-1/2}.}              \tag{1}
\]
The same bound holds for
\[
           \int g(v)e(\xi\phi(v))\,d\mu_y(v),
\]
with a uniform constant when g has bounded supremum and Lipschitz
constant and \(\phi\) has derivative of constant sign with
\(0<c\le |\phi'|\le C\) and Lipschitz constant of \(\phi'\) at
most C on the real mark interval. In particular one can use the
scaled log correction \(-Y\log(1-v/Y)\) uniformly for
\(Y\ge 2C_0+2\), where \([0,C_0]\) contains the strict marks.

For the **unrestricted** real law \(\mathcal F^y\) of
[PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md),
at every root with finite mass \(H(y)\), we obtain
\[
  \widehat{\mathcal F^y}(\xi)\longrightarrow0
      \quad (|\xi|\to\infty).
\]
At every such **rational** root,
\[
  \boxed{\displaystyle
    |\widehat{\mathcal F^y}(\xi)|\ll_y
                     (\log(2+|\xi|))^{-1/2}.}                     \tag{2}
\]
There is also a mean version at arbitrary roots in §5.

Compare
[PR 215, LOCAL_TRIT_AND_RAJCHMAN](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)
for ordinary terminal correction laws. Here we cut the signed trit
recursion across the actual slope of the affine words, accepting
both signs at the boundary. To obtain the exponent in (1) without
a loss, we keep the cancellation of a signed local trit test
*inside* a count-fusion failure estimate.

## 1. A whole octave with any low-bit test

Read words on \(F_0(x)=x/2,\ F_1(x)=(3x+1)/2\) outermost first.
At length t and grade q (number of ones) write
\[
 F_w(x)=B_w+A x,\quad A=3^q2^{-t}=2^{-\lambda},
 \quad\lambda=t-\gamma q,\quad\gamma=\log_2 3.
\]
The strict condition is \(22l-35j>0\) at every nonempty prefix
of length l and grade j. Legality means
\((y-B_w)/A\in\mathbb Z_3\). We write \(U_y(t,q)\) for the sum
of \(A\delta_{B_w}\) over these words. A strict word has
\(\lambda\ge c_0 t\) for \(c_0=1-22\gamma/35>0\), and all
its marks lie in a fixed \([0,C_0]\).

Use an ordinary positive representative Y of sufficiently many
trits of y, as large as desired. Any finite collection of cells
\((t,q)\) can be treated this way. Each relevant word gives
an integer \(x=(Y-B_w)/A\) with \(T^t x=Y\), where T is the
parity shortcut. Conversely these integer sources, with grade
q and positive score on every nonempty chronological suffix,
give precisely the legal strict words. Denote their set by
\(E_{t,q}\). We take Y large enough that all these sources
are positive.

Write \(L=\log_2|\xi|\), assumed large, and consider the strip
\[
      L+l\le\lambda<L+l+1,\qquad l\ge 3\text{ an integer}.
\]
Call a cell central when \(.46t\le q\le.54t\).
For \(3\le l\le\epsilon L\) with a sufficiently small fixed
\(\epsilon>0\), use \(m=\lfloor c_1 L\rfloor\), with a small
fixed \(c_1>0\) chosen first. For every function
\(0\le P\le1\) of \(x\bmod 2^m\) one has
\[
    \sum_{\text{central cells in strip}}
           A\sum_{x\in E_{t,q}}P(x)
        \ll \mathbb E P(X)+ O(L^{-3}) ,                           \tag{3}
\]
where X is Haar binary. The *same* test P is used throughout
the strip.

Here are the details refining [STRICT_ENTROPY §1](STRICT_ENTROPY.md).
Fix one residue, with first m parities of grade p.
The restart state \(T^m x\) runs injectively in one class
modulo \(3^p\). With \(s=t-m,\ h=q-p,\ R=2^s3^{-h}\), the
remaining strict paths come from the integer interval between
\((Y-C_0)R\) and \(YR\), of length \(H\asymp R\) allowing
rounding. We have \(0\le h\le.55s\) and \(\log H\gg L\).
Use
[PR 225, translated progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
at error \(O(L^{-6})\), with \(c_1\) sufficiently small for
its modulus range. The test of the remaining strict cell depends
only on state and grade at date
\(d=\lfloor(\log_2 H)/4\rfloor\) from this restart. Indeed
\(s-d\ge(3s+\gamma h)/4-O(1)\) and
\(h<(22/35)(s-d)\), so all longer suffixes pass on the
required grade. The weighted count on the original residue is
at most
\[
   C 2^{-m}\big(U_y(s,h)(1)+L^{-6}\big).
\]
In this display a measure evaluated at 1 denotes total mass.
By (3) of STRICT_ENTROPY, the mass is bounded by
\[
   \frac C{\sqrt L}
      \left(1+\frac{|q-t/2-(p-m/2)|}{\sqrt L}\right)^{-4}.
\]
There are \(O(L)\) possible dates, with at most one grade per
date. In the strip,
\[
          q-t/2=(1/\gamma-1/2)t-(L+l)/\gamma+O(1),
\]
so the sum of this last bound is \(O(1)\) uniformly in p.
Sum over residues to obtain (3).

At any \(l\ge3\), the total mass in noncentral cells of the
strip is \(O_B((L+l)^{-B})\) for every fixed B by the same
row estimate. We use \(L+l\le t\ll L+l\), which follows
from strictness, and the estimate is unchanged by bounded shifts
of the cell indices.

## 2. Local trit cancellation that survives a fusion test

Take a central strip as in (3), put
\[
       \theta=|\xi| A\in(2^{-l-1},2^{-l}],\qquad
       h_l=3\cdot 2^{l-d_0},
\]
with a fixed sufficiently large integer \(d_0\ge3\).
In this and the following small-strip calculations use
\(l\ge l_0\), with \(l_0\) fixed sufficiently large in terms
of \(d_0,c,C\). Consider
\[
      A\sum_{x\in E_{t,q}} e(ax/3)
            g_{t,q}(Y-Ax)\,e(\xi\phi(Y-Ax)),\qquad a=0,1,2,         \tag{4}
\]
where the supremum and Lipschitz bounds of \(g_{t,q}\) are
at most one. Also allow either sign of the frequency.
We prove that the **sum of absolute values of (4)** over
central cells of this strip is bounded by
\[
       C\sqrt{\frac{1+l}{L}}
          \begin{cases}
              1 & a=0,\\
              (1+l)^{-4}& a=1,2
          \end{cases}
                  + O(L^{-3}).                                    \tag{5}
\]

Extend \(\phi\) linearly outside the mark interval at both ends
and g constantly at each end. Write \(h=h_l\),
\(v=Y-Ax\) and
\[
    b(v)=\frac{g_{t,q}(v)}
       {1-e(\xi(\phi(v+Ah)-\phi(v)))} .
\]
The denominator is bounded away from zero by choosing \(d_0\)
so that the phase has absolute value between
\(3c2^{-d_0-1}\) and \(3C2^{-d_0}<1/2\). Thus b has bounded
supremum and Lipschitz constant, using the bound on the
Lipschitz constant of \(\phi'\) and \(|\xi|Ah\ll1\).

Expand the denominator and translate x by h in the second term.
Since \(3\mid h\), (4) becomes, up to an error
\(O(Ah)\) times the cell mass,
\[
 A\sum_{x\in\mathbb Z} e(ax/3)b(Y-Ax)e(\xi\phi(Y-Ax))
            \big(1_{E_{t,q}}(x)-1_{E_{t,q}}(x+h)\big).             \tag{6}
\]
Indeed the exact coefficient on the shifted indicator uses
\(b(Y-Ax-Ah)\) in place of \(b(Y-Ax)\). Its replacement
costs \(O(Ah)\) per unit mass by the Lipschitz bound.
By (3) with \(P=1\) the error summed on the strip is
\(O(1/|\xi|)\).

The difference vanishes if x and \(x+h\) have fused by m,
meaning that they have the same state and same cumulative grade
at that date. The suffixes of length greater than \(t-m\) pass
automatically on grade q, since \(q<(22/35)(t-m)\). All other
tests agree after fusion. Its failure is a low m-bit test,
since at equal grades the endpoint difference is unchanged on
adding any multiple of \(2^m\) to both starts.

To retain local trit cancellation, let \(s=\lfloor l/2\rfloor\)
and partition the integers into aligned blocks of length \(2^s\).
Write \(r=\lfloor s/4\rfloor\). Increase \(l_0\) so that
\(2^s\mid h\), and take \(\epsilon\) small enough that
\(s\le m/2\). Partition each block further according to the
pair \((Q_r(x),T^r x)\), with \(Q_r\) the ordinary odd count.
The difference in (6) is constant within every part. Indeed
membership of x is determined by this pair by the same suffix
test, and the shifted pair is
\[
               (Q_r(x), T^r x+3^{Q_r(x)}h/2^r).
\]

On a part let \(D_a(x)\) be the absolute mean of \(e(ax/3)\)
on that part, constant there. This depends only on
\(x\bmod2^s\). Translating the whole block by a multiple of
\(2^s\) preserves the equivalence relation, since the endpoint
changes by a common amount for equal grades, and multiplies
the phases by a common unit. For \(a=0\) we have \(D_a=1\).
For \(a=1,2\), the translated progression law with modulus
three gives
\[
                   \mathbb E D_a(X)\ll(1+l)^{-4}.                 \tag{7}
\]
In fact this expectation is the normalized sum over all parts
of the absolute trit sums in one block. Apply the law to any
positive block, comparing the distributions of the pair on
each trit class to the full distribution, and use the
\(O(2^{-s})\) imbalance of the three input proportions.

The other complex factor in (6) varies by \(O(2^{s-l})\)
within a block. Thus we can bound the absolute sum using
\(C(D_a(x)+2^{s-l})\) multiplied by the absolute indicator
difference. For this majorant restore the fusion failure test.
Bound the absolute indicator difference by the sum of the two
indicators, and in the shifted part change back to the source
in \(E_{t,q}\). The test on that source is now failure for
the shift \(-h\), with the same \(D_a\) since \(2^s\mid h\).

We have two nonnegative m-bit tests of the type required in
(3), up to absolute normalization. For either shift condition
on the first s bits of X. At that time the arms have equal
grades and differ by \(\pm3^{Q_s} h/2^s\), an integer of
logarithmic size \(O(l)\). The first state is conditionally
Haar. By
[PR 222, mixed affine families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
the conditional probability of failure by m is
\(O(\sqrt{(1+l)/L})\), uniformly in these first s bits.
Multiply by the low s-bit weight \(D_a+2^{s-l}\), take
expectations using (7), and apply (3). This proves (5).

## 3. Summing across a tilted boundary

Test the signed recursion of TERNARY_TRACE §1 against
\(f=g\,e(\xi\phi)\). With negative indices zero, write
\[
    J(t,q)= U_y(t,q)(f)
       -\tfrac12 U_y(t-1,q)(f)-\tfrac12 U_y(t-1,q-1)(f).
\]
For fixed frequency the sum is absolutely convergent by
TERNARY_TRACE (3), and \(\mu_y(f)=\sum_{t,q}J(t,q)\)
by its (4). Choose \(D=L+l_0+3\). The sum over
\(t-\gamma q<D\) is a combination of the unsigned cells
in \(|t-\gamma q-D|\le1\), with coefficients of magnitude
at most one. Indeed in the recursion the two successor
positions are \(\lambda+1\) and \(\lambda+1-\gamma\).
There are only finitely many contributing cells below D.
By (5) with \(a=0\) and the noncentral bound this costs
\(O(L^{-1/2})\).

For the remaining J, subtract the zero extension of the
old word, which cancels exactly, and use the old cell
\((t-1,q-1)\). Appending one is legal when its source
\(x\equiv2\bmod3\) and the old score exceeds 13.
In central old cells the score test is automatic.
With A the **old** slope, \(v=Y-Ax\), their contribution is
\[
       \frac A2\sum_{x\in E_{t-1,q-1}}
        \big(3\,1_{x\equiv2\ (3)} f(v+A/2)-f(v)\big).              \tag{8}
\]
Outside central old cells use their unsigned total mass,
summable here at cost \(O(L^{-3})\).
The old \(\lambda\) in (8) is at least D. Split the trit
factor into its mean one and the two nonconstant characters.
After factoring out \(e(\xi\phi(v))\), the amplitudes for
the two characters have bounded supremum and Lipschitz
constant. The amplitude from the constant character has
supremum \(O(2^{-l})\) in strip l. Its Lipschitz constant
also has this bound if g has Lipschitz derivative.
For general Lipschitz g first replace \(g(v+A/2)\) by
\(g(v)\) throughout, at cost \(O(A)\) times the cell mass.
The sum of these errors is exponentially small in L.
Now the Lipschitz estimate for the constant mode follows
from the Lipschitz derivative of \(\phi\), as in §2.
Thus summing (5) for \(l\le\epsilon L\) costs
\(O(L^{-1/2})\) altogether.

For \(l>\epsilon L\), so \(t\ll_\epsilon l\), the constant
mode costs exponentially little by the unsigned cell bound.
For the nonconstant characters use blocks as in §2 with
\(s=\lfloor l/2\rfloor\) and \(r=\lfloor s/4\rfloor\).
Here \(r\le(t-1)/8\) for the old cell and
\(.54<(22/35)(7/8)\), so the cell test depends only on
the pair at r. The interval containing all its sources
has length \(O(1/A)\), and the whole blocks meeting it
have total length \(O(1/A)\) too. The same part averages
as in (7), with arbitrary inverse powers by the progression
law, give \(O_B((1+l)^{-B})\) per cell after multiplying by
A. The within-block phase and amplitude variation costs
\(O(2^{s-l})\). There are \(O_\epsilon(l)\) cells per strip.
Summing proves (1).

## 4. The unrestricted law

Use TERNARY_TRACE (5), (7), (9). Write \(\mathcal N\) for
the words legal at y with final score a weak global minimum
including comparison with the empty prefix. Let \(y_w\)
denote the residual trit root. Then
\[
       \mathcal F^y=\sum_{w\in\mathcal N}
                     A_w (F_w)_*\mu_{y_w},\qquad
       \sum_{w\in\mathcal N} A_w\ll1+H(y).
\]
At any finite point, dominated convergence and (1) prove
the qualitative assertion.

Here is a tail bound for a fixed rational root y of finite
mass, first with denominator q coprime to six in lowest terms.
We can suppose \(y\ne0\), since the law is zero at zero.
For a word in \(\mathcal N\), its rational residual x now
lies in \(q^{-1}\mathbb Z\). It follows the ordinary shortcut
on this lattice, with branch prescribed by the parity of
the integer numerator in denominator q. Indeed each inverse
branch is integral at three by legality, and forward parity
follows from oddness of q. A starting x has a unique forward
word at each date.

We claim that
\[
        \sum_{w\in\mathcal N:\, A_w\le2^{-J}} A_w
                           \ll_y 2^{-c_y J}\qquad(J\ge1) .         \tag{9}
\]
We give details controlling the number and size of the
possible rational starts. On any simple segment of this
lattice orbit ending at y, the sum of reciprocal absolute
values of the nonzero states is \(O_q(1)\). To see this,
scale the states by q to integers, with shortcut branches
\(n/2,(3n+q)/2\). The zero state cannot occur since
\(y\ne0\). The parity word of length m is bijective on
residues modulo \(2^m\) by oddness of q. Among visits to
\(0<|n|\le Z\), omit the final
\(m=\lfloor\log_2 Z\rfloor\) dates. Those with over
\(.60m\) odd departures in the next m steps number
\(O(Z^\alpha)\) for some fixed \(\alpha<1\), by counting
residues and the binomial upper tail. All others go m
dates later to \(|n'|\le Z/2\) for large Z, since
\[
    |n'|\le (3^{.60}/2)^m Z+q(3/2)^m .
\]
These dates are distinct on the simple segment.
Iterating the resulting inequality for the supremal
number of visits on such segments gives \(O_q(Z^\alpha)\)
after enlarging \(\alpha<1\) if needed. Summing reciprocal
weights over dyadic Z proves the claim. This is the signed
lattice version of the packing in
[PR 231, RECORD_CONES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).

At an odd step the correction to the multiplicative factor
is \(1+1/(3x)\), nonzero on this lattice because
\(3\nmid q\). Its absolute logarithmic correction
\(\big|\log|1+1/(3x)|\big|\) is \(O_q(1/|x|)\), including
the finitely many small values. Thus the slope A of the
first arrival at y satisfies \(A|x|\asymp_q |y|\).
If y is periodic the only further arrivals follow whole
laps. Their common multiplicative ratio is strictly below
one. Indeed a periodic point cannot be zero here, and a
negative periodic point has infinite H by TERNARY_TRACE §4.
For a positive cycle the odd corrections are all greater
than one and at least one odd step occurs, so the slope
over a lap is less than one. Therefore in each octave
\(2^{-j-1}<A\le2^{-j}\) there are \(O_y(1)\) possible
arrivals from each x, and \(|qx|\ll_y 2^j\).

Every suffix of a word in \(\mathcal N\) has nonpositive
score in the outermost-first reading. Thus the **first j**
chronological departures from x have odd count at least
\(22j/35\), since the total word length is at least j.
The parity bijection and another binomial upper tail bound
show that only \(O_y(2^{(1-c)j})\) such integer numerators
are possible, for an absolute c positive. Multiplying by
the octave weight and summing proves (9).
For (2) split at \(A=|\xi|^{-1/2}\), using (9) below the
cut and (1) at frequency \(A\xi\) above it.

Finally a rational y in \(\mathbb Z_3\) can have a power
of two in its denominator. Expose that many outer bits,
meaning the 2-adic order of its reduced denominator.
The legal residuals have denominator coprime to six.
At finite trit depth j greater than this fixed number of
bits the conditional laws split into the finite sum over w
of \(A_w(F_w)_*\mathcal F_{j-\#1(w)}^{y_w}\), by conditioning
on the exposed prefix. All residual masses stay bounded
if \(H(y)<\infty\) by positivity and convergence of the
individual masses. Thus the limits exist at all legal
residuals, and the finite sum gives (2) here as well.

## 5. Mean version and scope

For Haar probability \(m_3\), normalize the unrestricted
law by its mass at points where \(0<H(y)<\infty\), and
use the zero measure elsewhere. Denote the result by
\(P_y\). For each fixed \(0<p<\infty\),
\[
     \left(\int |\widehat P_y(\xi)|^p\,dm_3(y)\right)^{1/p}
                       \ll_p (\log(2+|\xi|))^{-1/2}.             \tag{10}
\]
In fact the total weight of \(w\in\mathcal N\) of length
at least J has exponentially small Haar mean. Each word
integrates to \(2^{-|w|}\), and its grade is at least
\(22|w|/35\). On units the mass H has a positive floor and
\(\sum A_w\ll H\), and the normalized law is zero on
nonunits. The normalized contribution of these long words
is bounded, with exponentially small mean, hence exponentially
small in each finite positive moment. For all shorter words
take \(J=\lfloor\tfrac12\log_2|\xi|\rfloor\) and use
\(A_w\ge 2^{-J}\) in (1).

The decay is logarithmic. In particular this gives no
power Fourier bound on any fibre and by itself does not
control the integral in [MOVING_GRID](MOVING_GRID.md)
at the frequencies needed for a general escape.

[FibreFourier.lean](FibreFourier.lean) checks the finite weighted
cut identity, the unit-band bound with an external endpoint,
the common-grade affine update, the suffix inequality and the
conditional score multiplication. It does not formalize the
analytic inputs or the limiting Fourier estimates.
