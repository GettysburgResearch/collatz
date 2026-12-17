# The sixth energy at critical weight, without a typicality assumption

**Proposed written theorem with the indicated analytic inputs.**
We use the dyadic moment estimate of [Six](../bands/SIX.md),
[PR 231, Finite §1 (3)][finite], and the conditional entropy argument of
[PR 243, Additive §§2–3][additive].
We extend its transfer proof. In the notation of that
proof we keep the cross-entropy at \(p=1/3\) even at grades
far from the mean. We use short excursions between records
to control carries. Logs are binary.

## 1. A uniform weighted estimate

Let \(T(X)=(3^b X+b)/2\) at parity b, on signed integers,
and put
\[
    \gamma=\log 3,\quad a=2/3,\quad\lambda=\log(3/2),\qquad
    q_i=\sum_{j<i}(T^jX\bmod2),\quad D_i=i-\gamma q_i .
\]
For length n, grade k and endpoint y define
\[
    \nu_{n,k,y}=a^{n-k}
               \sum_{T^n X=y,\ q_n(X)=k}\delta_X .
\]
Here is the sixth energy estimate, uniform in k and y.
\[
 \boxed{\displaystyle
       \int_0^1 |\widehat\nu_{n,k,y}(\theta)|^6\,d\theta
                           \le 2^{-(n-\gamma k)+o(n)} .}         \tag{1}
\]
The integral counts the sum of weights on ordered tuples
with equal sums of first and last three integers. No bound
on the size of y is required and there is **no record
assumption**. The exponent is useful when \(n-\gamma k\)
is positive.

As a consequence, let \(\nu_{g,y}^*\) be the weighted sum
of all record predecessors of y of scale in \([g-1,g+1]\),
as in [Ladders (1)](LADDERS.md), with integer \(g\ge0\).
Weights from multiple dates are added. Then
\[
    \int_0^1|\widehat\nu_{g,y}^*(\theta)|^6\,d\theta
                               \le 2^{-g+o(g)} .                 \tag{2}
\]
Indeed length \(n>C(g+1)\) for a sufficiently large fixed
C has total mass \(O(2^{-2g})\), by the elementary argument
in Ladders §1. For all other lengths there are only
\(O(g+1)\) choices of parameters, and restriction to
a subset can only lower the sixth integral by counting
equal sums. Use (1) and the triangle inequality.

For any six endpoints \(y_i\), coefficients
\(1\le|c_i|\le2\), and interval I of bounded length,
we will also use the following estimate uniform in I
and the coefficients.
\[
      (\otimes_{i=1}^6\nu^*_{g,y_i})
        \left\{(X_i):\sum_{i=1}^6 c_i X_i\in I\right\}
                                         \le 2^{-g+o(g)} .       \tag{3}
\]
Majorize the interval's indicator by a constant times a
translate of a fixed \((\sin(\pi u t)/(\pi u t))^2\)
with \(u>0\) sufficiently small, with constants allowed
to depend on the upper bound on its length. Its Fourier
transform is bounded and compactly supported. Use Fourier
inversion, Hölder and (2) on a bounded number of unit
periods. This proof applies to independent copies with
arbitrary signs and real rescalings as indicated.

## 2. The common clocks and carries

Fix a large block length L and split the words at the
common sequence of grades \(s_j\), \(0\le j<N\), of
their \(N=\lfloor n/L\rfloor\) full L-bit blocks in forward
order. Give the trailing bits as well. As in Additive,
the \(L^6\) triangle inequality costs at most
\(((L+1)^N2^L)^6\) on the sixth energy to work with one
maximizing class. The bits of each word and the endpoint
determine the launch uniquely.

Take a uniformly random additive tuple in this class,
writing \(w_{ij}\) for the word on block j of coordinate
i and \(\varepsilon=(1,1,1,-1,-1,-1)\). Use integer carries
\[
 \begin{split}
 C_j&=\sum_{i=1}^6\varepsilon_i T^{jL}X_i,\qquad C_0=0,\\
 C_{j+1}&=2^{-L}3^{s_j} C_j+
                 2^{-L}\sum_{i=1}^6\varepsilon_i d(w_{ij}),\\
 d(w)&=\sum_{r<L}w_r2^r3^{\sum_{r<h<L}w_h}.
 \end{split}                                                     \tag{4}
\]
The additive term is bounded by a constant depending on L.

## 3. Keeping the excursions with tight carries

Write \(B_j=jL-\gamma\sum_{r<j}s_r\) including \(j=N\).
For fixed \(0<\delta<1\), partition the block indices at
the successive strict records of \(B_j-\delta jL\), including
the starting point at zero. A completed piece ends at such
a record. There may also be an incomplete final piece after
the last one. A completed piece of length t in blocks has
increment of B between \(\delta t L\) and \(\delta t L+L\).
The incomplete piece has increment at most \(\delta t L\).
At every record boundary j the carry is bounded by
\(O_{L,\delta}(1)\), since all preceding intervals ending
there have B-growth at least \(\delta L\) times their block
length. Expand (4) and sum a geometric series.

Pass to any subsequence realizing a limsup of the normalized
log energy of the maximizing class plus \((n-\gamma k)/n\).
For each fixed length pass further so the proportion of
block positions in completed pieces of that length has
a limit. Retain the completed pieces of lengths at most
\(K_n\to\infty\) tending to infinity sufficiently slowly
that the retained proportion tends to the sum of the
fixed-length limits. The number of nonretained pieces
is \(o(N)\), since each omitted completed piece has length
above \(K_n\). On all omitted positions the **total**
B-increment is at most \(\delta n+o(n)\). Their total entropy cost is at most
\(6\delta n+o(n)\), even before subtracting the log
weights. To see this, expose the six coordinates one at
a time, each in reverse order given all preceding
coordinates. The preceding blocks in reverse order and y
give the current terminal. On any omitted piece of t blocks,
the log scale of each forward prefix of h blocks is at
most \(\delta hL+L\) by the first record rule. Thus every
bit prefix of that piece has log scale at most
\(\delta tL+2L\). Inverting the affine formula from
its terminal z at given total grade q, the starting
integer is
\[
       2^{tL}3^{-q}z-\sum_{j<tL}b_j2^j3^{-q_{j+1}},
\]
where \(b_j\) are the bits of this piece and \(q_i\) its
prefix grades. The nonzero summands are each at most
\(2^{\delta tL+2L}\). The start thus has at most
\(O((tL+1)2^{\delta tL+2L})\) possibilities, and determines
the word. Summing the log support bounds gives the
claimed cost because there are \(o(N)\) omitted pieces
and the sum of their log lengths is \(o(N)\) by concavity.
The trailing bits were fixed. For the sixth coordinate
we may omit the entire entropy term since the integer is
known from the others.

If the retained proportion tends to zero, its cost is
trivially \(o(n)\) and the log weighted energy plus
\(n-\gamma k\) is at most \(7\delta n+o(n)\). Otherwise
take the two-sided limit from a uniform retained block
position, recording all the word coordinates, grades,
carries and marks giving completed piece lengths and
positions. Such marks may use a dummy value outside the
retained stretches. The retained piece lengths are tight
by the choice of \(K_n\). The carries are tight because
they are bounded at each piece entrance and the multipliers
and additive terms in (4) are bounded. These assertions
hold also on any fixed window by the \(o(N)\) boundaries.
Extract the stationary limit by a diagonal subsequence.
All its positions lie in finite completed pieces almost
surely.

In each limiting ergodic component, the mean B-increment
per block is at least \(\delta L\). Indeed, send the
bounded signed increment at a site equally to all positions
of its piece and use stationarity to equate expected sent
and received amounts. This identity follows by summing
over offsets, with absolute integrability from bounded
increments. The received amount is at least \(\delta L\)
everywhere. Thus in (4) the product of the preceding m
multipliers tends to zero almost surely as m grows.
By stationarity its product with \(C_{-m}\) tends to zero
in probability. Consequently \(C_0\) is determined by
the past words in the stationary limit. Here \(C_0\) in
the stationary limit denotes the carry at the sampled
position, which need not be the zero carry at the original
entrance.

## 4. The entropy inequalities on the retained positions

Include the piece marks in the clock data, or drop them
when conditioning. We take only the grade sequence as
clock. Work in each stationary ergodic component, and
write
\[
    b=\mathbb E s_0/L,\qquad
    r=\gamma b,\qquad
    \rho=\lambda(1-b)+r.
\]
Let \(h_i\) be the entropy rate in bits per block of
coordinate i relative to the full sequence of clocks
and all earlier word coordinates. This is
\[
   h_i=H(w_{i0}\mid\text{all clocks, all coordinates before i},
                                \ w_{ij}:j>0).
\]
The sum of these six numbers is the joint word entropy
rate relative to the grade sequence, equally computable
in forward order. These finite alphabet chain rule facts
follow by sandwiching rates with full and then increasing
finite-window conditioning as in Additive §3. Each
\(h_i\le\rho L\) by cross-entropy with independent
Bernoulli-\(1/3\) bits.

For the joint rate take a forward block given all words
in the past and all clocks. This includes \(C_0\).
Each coordinate's binary starting residue modulo \(2^L\)
is \(-3^{-s_0}d(w_{i0})\). Their signed sum must equal
\(C_0\bmod2^L\). Under six independent Bernoulli-\(1/3\)
parity tapes the probability of a specified such sum is
at most \(2^{-L} M_{6,L}\) by Fourier inversion, where
\(M_{6,L}\) is the full dyadic sixth moment in Additive.
The input of Six gives \(\log M_{6,L}=o(L)\).
Every tuple with the common grade s has identical
probability \(a^{6(L-s)}3^{-6s}\). Bounding the conditional
entropy by the log of the support size gives
\[
                  \sum_i h_i\le 6\rho L-L+\log M_{6,L}.         \tag{5}
\]

The upper limit of the finite tuple entropy from retained
blocks per retained position is at most the component
average of
\[
                           \sum_{i<6}(h_i-rL)_+.                \tag{6}
\]
We recall the argument to specify how the retained subset
is handled. In the finite reverse chain rule used in §3,
at any block the known terminal determines its residue
modulo the product of the grade powers of three of the
next m blocks in reverse order, starting with this block.
That residue is determined by the m blocks alone as the
intercept of the composition modulo that product. At all
positions at distance at least m from a boundary the
conditional entropy is therefore at most that using just
the previous m blocks in reverse order, the grade and
earlier coordinate windows of radius m, and this residue.
This follows by dropping conditioning, since the terminal
was known and all original grade clocks were fixed. Combining
these entropies at a uniform retained position can only
increase the bound. The remaining positions have negligible
proportion for fixed m. Pass to the stationary limit using
finite alphabets, then increase m to infinity.

If the component has positive mean grade, the trit residue
thus becomes the whole ternary address. The digit
\(d(w)\) at a given grade is distinct modulo \(2^L\)
over those words by the parity bijection, and at grade
zero there is just zero. Apply Finite (3) to obtain each
summand in (6). If the mean grade is zero the words are
all zero and the same formula holds directly. The
conditional entropies average across components because
the backward averages of finite tests recover the ergodic
component of each projected process from the conditioning.
The projected components are ergodic. This is exactly
the component argument of Additive §3.

If \(h_i\ge rL\) for all \(i<6\), (5) bounds (6) by
\[
              6\lambda(1-b)L-(1-r)L+\log M_{6,L}.
\]
Otherwise at most four summands can be positive, each
at most \(\lambda(1-b)L\). Use
\[
               2\lambda(1-b)\ge1-\gamma b\qquad(0\le b\le1),
\]
which follows at the two endpoints, to obtain the same
bound. Subtracting the log weight cost
\(6\lambda(1-b)L\) leaves at most
\(-(1-r)L+\log M_{6,L}\). The retained B-increment per
position has component average \((1-r)L\).
Consequently the log weighted energy plus \(n-\gamma k\),
divided by n, has upper limit at most
\[
         7\delta+\frac{\log M_{6,L}+6\log(L+1)}{L},
\]
where the last term includes restoring the classes in
§2. Let L increase and \(\delta\) decrease to prove (1).

[finite]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[additive]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ADDITIVE.md

## 5. Sixth moments on sparse frequency sets

Use a finite family of records \(\mathcal X\), weights
\(\nu\), length m, endpoint y, modulus Q and
\(N=\lfloor\log Q\rfloor\) as in [Ladders](LADDERS.md), with
\(D_m(X)\ge N\) on the family. Let
\[
                 \omega=\nu*\nu*\nu*\check\nu*\check\nu*\check\nu,
\]
where reflection uses \(\check\nu(A)=\nu(-A)\).
The bound (2) of Ladders holds for this \(\omega\) with
**coefficient 1 in place of \(\lambda\)**, and a factor six
on the two \(\Lambda\) terms. Consequently the following
bound is valid under the same extra hypothesis
\(L(g)\le C_0(g+2)^{C_0}\) as Ladders (3).
For its frequency sets E, interval list \(I_j\), parameter
B and block size b,
\[
  \boxed{\displaystyle
     \sum_{v\in E}|\widehat\nu(v/Q)|^6
         \le (m+2)^C 2^{\epsilon B+C_\epsilon(1+l)}
                         \prod_j(1+b|I_j|)^C.}                   \tag{7}
\]
Without that polynomial hypothesis the entropy bound here
retains the explicit \(\Lambda\) terms as stated above.
For example at \(l=0\), \(E=\mathbb Z/Q\), one gets
a bound of \(2^{o(m)}\) on the full sixth moment using
the subexponential record estimate of
[PR 243, Atoms (7)][atoms]. Indeed
\(\Lambda(m)=o(m)\) follows by this estimate and the
exponentially small tail in Ladders §1.

To see the improvement, run the decoding proof of Ladders
§2 with a random tuple \((V_i)_{i=1}^6\). Its law is given
by the individual product weights conditioned on
\[
                       V=\sum_i\varepsilon_i V_i
                                   \in h+P-P\pmod Q .
\]
Thus the log mass of the test is the tuple entropy minus
\(\lambda\) times the expected total even count. Use Fisher
for the single **sum** V. Supply the side data from
Ladders (5) for all six paths separately at the same
selected scales. Expose the six paths together in reverse
order, one segment per coordinate at each step.

As before the complementary gaps and final segments use
just the bound from Ladders, separately for each
coordinate. On a selected component \([s,t)\) of length
\(g=t-s\), give the grid cell of V of width \(2^t\)
and then that of width \(2^s\). These cost at most
\(O(1)+\sum_{s\le j<t}e_j(V)\) in conditional entropy,
since the six known terminals at the crossing of t
confine V to an interval of length \(O(2^t)\). Let
\(Y_i=T^{\tau_s(V_i)} V_i\) be the individual starting
integers of these segments. Then
\[
    V/2^s=\sum_i c_i(Y_i-\beta_{\tau_s(V_i)}(V_i)),
        \qquad c_i=\varepsilon_i2^{D_{\tau_s(V_i)}(V_i)-s}.
\]
The coefficients are known and \(1\le|c_i|\le2\).
Thus the given fine cell and integer parts of the
intercepts confine \(\sum_i c_iY_i\) to a known interval
of bounded length.

Apply the entropy variational bound on the possible joint
segments, using the product of their weights times fixed
powers of each segment length plus two to pay for the
side data. Given the data, lengths, grades, terminals
and coefficients are fixed. Enlarging the sum in the
variational bound, keep the coefficients and the interval
fixed while allowing all record segments of scales
\([g-1,g+1]\). The bound (3) applies with these same
polynomial length factors, by the exponential tail
argument of §1. It gives log cost at most
\[
                  -(1-\eta)g+O_\eta(1)
\]
for arbitrary \(\eta>0\). The costs of the given cells
sum as in Ladders (6). Applying Fisher (1) and decreasing
its parameters proves the claimed test bound for
\(\omega\).

Finally use the same progression and box law as in Ladders
§3. Here we apply orthogonality directly to
\(\widehat\omega=|\widehat\nu|^6\), multiplying by the
shifted squared Fourier magnitude of the box law as there.
This gives
\[
       \sum_{v\in E}|\widehat\nu(v/Q)|^6\le
               2^{3l}\frac{Q}{|P|}\,\omega(P-P).
\]
The factor \(Q/|P|\) cancels the main exponent of the
new test bound, leaving (7).

[atoms]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ATOMS.md

## 6. Subpolynomial gap costs

Here and below the additional hypothesis is
\[
                 \Lambda(m)=o(\log(m+2)) .                        \tag{8}
\]
Equivalently \(L(g)\le(g+2)^{o(1)}\) at large g. This is
a hypothesis on the inverse record count of Ladders (1).
For each \(\eta>0\), with \(D=\log(Q/|P|)\) from the
progression of the kernel proof, we claim the refinement
\[
 \log\sum_{v\in E}|\widehat\nu(v/Q)|^6
   \le \eta\left(D+\sum_j\log(1+b|I_j|)\right)
                         +C_\eta(1+l+\log(m+2)).                \tag{9}
\]
The coefficient can be small on both D and the sum of
log lengths at once.

We change how side information is given in §5.
First record each path's total grade at log cost \(O(\log(m+2))\).
Give lengths and grades for the selected segments only,
at cost \(O(\log(t+2))\) for a segment of t steps. The
lengths and grades of the other segments will be learned
when decoding their words. Thus \(D_{\tau_j}\) at the upper
end j of a selected component is known when beginning to
decode it, by subtracting already decoded later steps
from the total. The corresponding grade and length of
the segment give \(D_{\tau_i}\) at its lower end i.
All coefficients used in (3) are therefore known at
the point of that application.

Give the integer parts of all the intercepts at the selected
scale boundaries directly, including both ends of each gap.
For a segment \([i,j)\), put \(g=j-i\),
\(t_d=\tau_{i+d}-\tau_{i+d-1}\), \(1\le d\le g\), and
\[
                   W=2\sum_{d=1}^g 2^{d-g} t_d.
\]
The segment's own affine intercept is at most W, by
summing the individual corrections over these unit
crossings and using \(D_{\tau_{i+d}}\le i+d+1\).
At a boundary j, \(\beta_{\tau_j}\) is thus bounded by a
sum of the preceding segment quantities W, each weighted
by \(2^{1-u}\) where u is the integer scale distance
from the end of that segment to j. Therefore
\[
   \sum_{\text{boundaries } j}\log(2+\beta_{\tau_j})
                         \ll 1+\sum_{\text{segments}}\log^2(2+W). \tag{10}
\]
Indeed use \(1+\sum x_i\le\prod(1+x_i)\) for nonnegative
terms and
\(\sum_{u\ge0}\log(1+2^{1-u}W)\ll\log^2(2+W)\).
The intercepts only through \(\tau_N\) are needed, so
the last segment from \(\tau_N\) to m requires no extra
charges. On selected segments the right side costs
\(O(\log^2(t+2))\), absorbed exactly as in (3) by
truncating lengths past a sufficiently large multiple
of g and using the exponential tails. This gives the
same \(-(1-\epsilon)g+O_\epsilon(1)\) entropy bound for
the selected windows.

For a complementary gap, include
\(2^{C\log^2(2+W)}\) in the weights in the variational
bound. We claim the total so weighted, uniformly in the
known terminal at that gap, is \(O_\epsilon((g+2)^\epsilon)\)
for each \(\epsilon>0\). Here the allowed trajectories
use the individual unit crossings above, which are
well-defined relative to the original entrance phase
\(D_{\tau_i}-i\). This phase may be unknown in the
decoding. For an upper bound take the **maximum** W
over the allowed choices of unit crossing dates on
each word. To bound tails for its d-th unit crossing
length exceeding r, sum over decompositions before,
during and after that crossing. The three parts are
each records, with scale respectively in the unit
neighborhoods of \(d-1,1,g-d\). Summing from the fixed
terminal by (1) of Ladders and its exponential tail
at scale one gives the bound
\[
                    C 2^{-c r+2\Lambda(g)}
\]
on the original mass of such words, uniformly in d.
Each word contributes its own product weight, and
the sum over decompositions only enlarges the bound.
If \(W>R\), some \(t_d>c' R 2^{(g-d)/2}\) for small
absolute \(c'>0\), by the geometric series. Therefore
the corresponding tail mass for \(R\ge1\) is bounded by
\(C 2^{-c''R+2\Lambda(g)}\), by summing over d.
This absorbs every factor \(2^{C\log^2(2+W)}\) and
proves the claim by (8).

The final segment still costs \(O(\log(m+2))\) in log
weight by the sum over scales. We have reduced the
cost of the other gaps to
\(\epsilon\sum\log(g+2)+O_\epsilon(1+l)\) with arbitrary
\(\epsilon>0\). Use Fisher (1) as before and note that
the coefficient of the generator log lengths there is
absolute. Applying the positive kernel proves (9).
