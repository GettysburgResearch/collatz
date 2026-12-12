# The Syracuse cylinder densities converge at every ternary point

**PROPOSED written theorem, source-qualified.** Fix the iid fair
binary word read from the outermost map inward, with
\[
               F_0(z)=z/2,\qquad F_1(z)=(3z+1)/2 .
\]
Its affine series has a simultaneous real and ternary value
\((B,Z)\) in \([0,\infty)\times\mathbb Z_3\). The equivalent coding
by the successive distances to a 1 uses iid gaps with law
\(\Pr(G=e)=2^{-e}\), \(e\ge1\). For \(a\in\mathbb Z_3\) define the
**unnormalized** real fibre and its total mass by
\[
 \mathcal F_j^a(dv)=3^j\Pr\{B\in dv,\ Z\in a+3^j\mathbb Z_3\},
 \qquad \rho_j(a)=\mathcal F_j^a(1).
\]
We use \(\|\cdot\|_*\) for the bounded Lipschitz norm on measures,
testing by functions with supremum norm and Lipschitz constant at
most one. In particular the norm detects the total mass of a
positive measure.

## Statements

* At **every** \(a\in\mathbb Z_3\), the sequence \(\rho_j(a)\)
  converges in \([0,\infty]\). Its limit H is the greatest
  nonnegative lower semicontinuous density of the ternary law with
  respect to full additive Haar probability.
* Where H is finite, \(\mathcal F_j^a\) converges weakly to a
  finite positive measure \(\mathcal F^a\), with the pointwise
  estimate
  \[
    \sum_{j\ge0}\|\mathcal F_{j+1}^a-\mathcal F_j^a\|_*
                 \ll(1+H(a))\log(2+H(a)).                         \tag{1}
  \]
  For just the scalar masses the logarithm can be removed.
  Thus the real-fibre law at every positive integer exists through
  individual depths.
* There are explicit nonnegative functions \(G_d(a)\) of the
  first d trits alone such that for every unit a and \(j\ge0\)
  \[
       \rho_j(a)\asymp \sum_{d=0}^jG_d(a),\qquad
       H(a)\asymp\sum_{d\ge0}G_d(a).                                \tag{2}
  \]
  Constants are absolute. The series has an exponentially small
  mean tail. Section 3 gives exact formulae as well.
* For \(a=p/q\) in lowest terms with q positive and coprime to
  six, \(H(a)=\infty\) holds **exactly** at the negative periodic
  points of the rational shortcut map with parity determined by p.
  In particular all positive integers have finite H. For even
  denominators §5 gives the classification by finitely many
  rational branches, without assuming that rational orbits
  always become periodic.

The [spectrum calculation](TRIT_SPECTRUM.md) gives the Hausdorff
dimension of the infinity set and the growth exponents there.
The existence and size of the limit at individual positive
integers do not bound \(H(n)/n\) by a quantity tending to zero.
No universal Collatz convergence claim is made.

### Inputs and comparison

The analytic input is the localized signed trit estimate cited and
applied in [RECORD_CONES.md, §§1–4](RECORD_CONES.md). We need its
uniformity in translated intervals. The new use is disintegration
by the **last** minimum of a walk of positive drift. All convergence
arguments below are on individual trit cylinders, including those
of zero limiting frequency under the stationary law.

The lower semicontinuous envelope and its integer values are
already studied in [Valbuena, positive stationary density and
integer traces](https://github.com/x1xhlol/collatz-two-coordinate-obstruction#positive-stationary-density-and-integer-traces).
See also [rStation 176, Theorem 2](https://rstation.ai/problems/collatz/papers/176)
for ordinary scalar convergence at positive odd integers,
[rStation 19, §9.2](https://rstation.ai/problems/collatz/papers/19)
for the averaged real fibres at positive odd integers, and
[rStation 12](https://rstation.ai/problems/collatz/papers/12)
for the associated inverse laws. None of the convergence results
in those references is an input to the argument here.

## 1. Prefixes and the strict kernel

Write \(a_0=\log2,\ b_0=\log3,\ \gamma=a_0-(22/35)b_0>0\).
For a finite word w of t bits and j ones set
\[
  F_w=F_{w_1}\circ\cdots\circ F_{w_t},\qquad
  F_w(v)=\beta_w+A_w v,\qquad
  A_w=3^j 2^{-t},\qquad D(w)=22t-35j.
\]
The empty word has \(\beta=0,A=1,D=0\). A word is legal at a if
\(a\in\beta_w+3^j\mathbb Z_3\), equivalently if
\(a_w=(a-\beta_w)/A_w\) is a trit integer. A legal word can
be decoded successively by the integral inverse branches
\(v\mapsto2v\) and \(v\mapsto(2v-1)/3\). Appending a word v
multiplies the A's, adds the D's, and maps its real intercept s
to \(F_w(s)\). For the infinite word the ternary series converges
since the number of ones tends to infinity. In the real place
\(\mathbb E B^{1/2}<\infty\), by subadditivity of the square root
and \(\mathbb E A_{\rm bit}^{1/2}=(1+\sqrt3)/(2\sqrt2)<1\).

Call w strict if D is positive at every nonempty prefix, allowing
the empty word. Define
\[
 U_a(t,j)=\sum_{\substack{w\ {\rm strict,\ legal\ at}\ a\\
                   |w|=t,\ \#1(w)=j}} A_w\delta_{\beta_w}.
\]
The mark lies in \([0,C_0]\) for an absolute constant, since
\(A_v\le e^{-\gamma |v|}\) on strict prefixes v and each bit
increases the intercept by at most \(A_v/2\). For the error
\[
 J_a(t,j)=U_a(t,j)-\tfrac12 U_a(t-1,j)
                         -\tfrac12 U_a(t-1,j-1),
\]
with the usual zero extension outside the domain, we have
\[
  \sup_{a\in\mathbb Z_3}\sum_{t,j}(1+t)^L\|J_a(t,j)\|_*<\infty
                   \quad\text{for every }L>0.                     \tag{3}
\]

Here are details of the change of mark from the record-cone
argument. At a finite pair of rows choose any ordinary
representative \(y\ge3\) of all the trits needed. The legal words
at this target give the actual positive integer sources
\(x=(y-\beta_w)/A_w\), and strictness gives the record cone.
Appending zero contributes half the old weight. Appending one
is allowed exactly when \(x\equiv2\bmod3\) and the new total
score is positive. On an old cell the translation of the mark
is at most \(A_w/2\), exponentially small in the old length.
Its cost is exponentially small because the old unsigned cell
mass is uniformly bounded. Removing this translation leaves
the mean-zero trit \(1_{x=2\bmod3}-1/3\), with weight \(A_w\).
To use (4) of the record note multiply the old weight \(y/x\)
by
\[
               (A_w x/y)\,g(y-A_w x).
\]
The factor before g lies in \([0,1]\), and g is tested over
a bounded interval. Thus for our tests the product has
uniformly bounded supremum and variation within the cell.
The unsigned small-score bound of that note handles a killed
extension from score at most 13. This proves (3), choosing a
single representative for any finite truncation.

Let \(K(t,j)=2^{-t}\binom tj\). The convolution \(U=K*J\)
holds on the two nonnegative indices. The elementary identities
\[
            \sum_j K(t,j)=1,\qquad
            \tfrac12\sum_t K(t,j)=1
\]
follow from the binomial and negative binomial formulae. Hence
the two sequences
\[
             \sum_j U_a(t,j),\qquad
             S_j^a=\tfrac12\sum_t U_a(t,j)
\]
have the same positive measure limit \(\mu_a\), of mass
\(\Lambda(a)\), with
\[
  \Big\|\sum_j U_a(t,j)-\mu_a\Big\|_*\ll_L(1+t)^{-L},\qquad
       \|S_j^a-\mu_a\|_*\ll_L(1+j)^{-L}.                            \tag{4}
\]
Indeed the two sums are just the cumulative sums of J over
the corresponding dates or grades. Absolute convergence on
each test follows from (3), also giving the two error bounds.
Compact support and the positive bounded masses yield a positive
measure. Each \(S_j^a\) uses the strict words stopped at the
j-th 1 exactly, since trailing zeros contribute the geometric
factor two and have no effect on \(\beta\) or legality. At
\(j=0\) use the empty word only, with \(S_0^a=\delta_0\).

The measure \(\mu_a\) is continuous in a, with modulus
\(O_L((1+k)^{-L})\) on cylinders of depth k, by (4).
The scalar argument in §4 of the record note gives
\[
       c\,1_{a\ {\rm unit}}\le\Lambda(a)\le C\,1_{a\ {\rm unit}}.
\]
In fact \(S_j^a(1)\ge c'>0\) for **all** unit a and all grades.
For large grades use (4). For each smaller positive grade concatenate
a bounded number of legal strict words each with one 1 that preserve
a unit output \(a_w\), using the exponent choice of that same §4.

## 2. The last minimum

Let \(\mathcal N\) consist of the words whose final D is a weak
global minimum over all prefixes including the empty prefix.
Include the empty word. A nonempty member necessarily ends in 1.
Write
\[
 \begin{split}
  G_d(a)&=\sum_{\substack{w\in\mathcal N\ {\rm legal\ at}\ a\\
                    \#1(w)=d}} A_w,\qquad
  G(a)=\sum_{d\ge0}G_d(a),\\
  H(a)&=\sum_{w\in\mathcal N\ {\rm legal\ at}\ a}
                      A_w\Lambda(a_w).                             \tag{5}
 \end{split}
\]
Each \(G_d\) is finite and locally constant since
\(22|w|\le35d\). Let \(G^+(a)\) denote the same sum as G keeping
only the words with \(a_w\) a unit. Use subscripts for grades.

For a unit a, uniformly at all truncations,
\[
         \sum_{d\le j}G_d^+(a)\le\sum_{d\le j}G_d(a)
                         \ll\sum_{d\le j}G_d^+(a).                  \tag{6}
\]
To verify the upper bound, remove the last block of a nonempty
word in \(\mathcal N\). This block starts just after the last
prefix in \(\mathcal N\) strictly shorter than the given word.
Its proper nonempty prefixes have strictly positive relative
scores, and its final score is nonpositive. Its initial state
is a unit, since the block includes a 1. The sum of the A's
of all such legal blocks from any single state is bounded.
Indeed removing the final 1 leaves a strict word of score at
most 13. At length t the total weight of these is \(O(e^{-c t})\)
by the unsigned small-score estimate of [the record note, §2](RECORD_CONES.md),
applied at an ordinary representative. The last bit multiplies
the weight by \(3/2\). This proves (6) by summing over the
remaining shorter prefixes. For a nonunit only the empty word
in \(\mathcal N\) is legal. In particular
\[
                    G(a)\asymp 1+H(a)                              \tag{7}
\]
at all points, including the infinite values.

Let \(W_j^a\) be the prefix-intercept measure at the j-th 1,
summing \(A_w\delta_{\beta_w}\) over **all** legal words stopped
there. It has total mass \(\rho_j(a)\): the probability of each
such raw prefix is \(2^{-|w|}\), and trit legality decides the
cylinder independently of the remaining bits. Cut each prefix
at the last place attaining its minimum D. The part before the
cut belongs to \(\mathcal N\), and the remaining part is strict.
Conversely these two conditions determine that exact cut.
Therefore with \(d=\#1(w)\) in each term,
\[
   W_j^a=\sum_{\substack{w\in\mathcal N\ {\rm legal\ at}\ a\\d\le j}}
                 A_w(F_w)_*S_{j-d}^{a_w}.                          \tag{8}
\]
Taking masses and using (6) and the uniform strict bounds proves
(2), including the finite-depth comparison.

The mean of \(G_d\) for \(d\ge1\) is exponentially small.
Indeed its Haar integral assigns weight \(2^{-|w|}\) per
word and is bounded by the fair probability that the d-th 1
occurs by \(\lfloor35d/22\rfloor\), exponentially small by
the binomial upper tail. In particular \(G<\infty\) Haar almost
everywhere. Also for \(G(a)=\infty\), (2) gives
\(\rho_j(a)\to\infty\). At finite points, (4) and dominated
convergence in the scalar version of (8) give
\(\rho_j(a)\to H(a)\). In fact, extending the strict input by
zero to negative grades, (4) yields
\[
    \sum_{j\ge0}|\rho_{j+1}(a)-\rho_j(a)|\ll G(a).
\]
The same domination \(\rho_j\ll G\) gives convergence in Haar
\(L^1\). The limit is a density by the exact cylinder averages.
It is lower semicontinuous by (5) since all summands are
nonnegative and continuous, the legality sets being clopen.
Any lower semicontinuous density is bounded at every point by
the lower limit of its averages over the shrinking cylinders.
These equal \(\rho_j(a)\), proving the greatest-density assertion.

## 3. Genuine real fibres and bounded variation

Define at every finite point
\[
        \mathcal F^a=\sum_{w\in\mathcal N\ {\rm legal\ at}\ a}
                  A_w(F_w)_*\mu_{a_w}.                             \tag{9}
\]
This has mass H. To prove (1) without a power loss when \(A_w\)
is large, first note a stronger version of the strict-column bound
after an arbitrary affine transformation \(L(v)=u+A v\), \(A>0\).
Specifically
\[
  \sum_{j\ge0}\|L_*(S_{j+1}^a-S_j^a)\|_*
            \ll 1+\log^+ A .                                       \tag{10}
\]
The scalar estimate (4) alone in the bounded Lipschitz norm
would give the weaker factor \(1+A\). We verify (10) directly.
By the column convolution the differences are sums over the
appropriate column of J. For each row of input date t,
the proof of (3) works unchanged with \(g\circ L\) except for
the variation of the inserted test and the exponentially small
translation. To avoid a linear factor A, cut the strict word
first, as follows.

On a large-score old cell of date t replace \(\beta_w\) in the
test by the intercept of the first \(\lfloor t/2\rfloor\)
reverse bits. The resulting cost is \(O(Ae^{-\gamma t/2})\)
from strictness, with uniform old cell mass. This truncated
test is a bounded function of the **same** pair
\((Q_{r'},T^{r'}x)\) used in the large-score case of §2 of the
record note: from that state all the final \(\lfloor t/2\rfloor\)
physical updates can be read, since \(r'<t/2\). The signed
estimate on the enclosing interval there, before inserting
the reciprocal weight, therefore gives \(O_M((1+t)^{-M})\)
after multiplying by the constant old weight \(A_w\) of the
cell. Small-score cells already have an exponential unsigned
bound. Thus for \(t>C\log(2+A)\), with suitable absolute C,
the transformed error bound in (3) still holds with arbitrary
powers of t and constants independent of L. For grades up to
\(C\log(2+A)+2\) use the uniform masses of \(S_j^a\) to bound
each difference directly. For all higher grades the input dates
in the column are at least the grades. Summing the transformed
error proves (10).

In (8) the contribution from one w, as the grade j varies, has
total variation in the indicated norm at most
\(C A_w(1+\log^+ A_w)\), including its first appearance.
Each \(A_w\le G(a)\). Thus summing (10) over w gives (1)
for \(W_j^a\), and its limit is (9) by (4) and the summability
in (7).

Finally, the full conditional law after each finite prefix v
has real mark \(\beta_v+A_v B'\), with \(B'\) an independent
copy of B. The bounded Lipschitz error of replacing it by the
prefix mark is \(O(\min(1,A_v^{1/2}))\) on a probability scale.
In the cut \(v=wz\) of (8), \(A_z\le e^{-\gamma(j-d)}\).
By the uniform strict masses we obtain
\[
 \sum_{j\ge0}\|\mathcal F_j^a-W_j^a\|_*
    \ll\sum_w A_w \sum_{l\ge0}
                    \min(1,A_w^{1/2}e^{-\gamma l/2})
    \ll G(a)\log(2+G(a)).
\]
This supplies both the claimed convergence and (1). In particular
(9) gives the genuine limiting fibre through the whole sequence.

## 4. At ordinary integers

Here is a direct estimate using no predecessor-density theorem.
Suppose first that y is a positive integer. For each legal w
write \(x=(y-\beta_w)/A_w\), a positive integer with
\(T^t x=y\) and \(A_w\le y/x\). The membership \(w\in\mathcal N\)
is equivalent to
\[
              22s-35Q_s(x)\le0\quad(0\le s\le t).                 \tag{11}
\]
This follows by subtracting the reverse scores from their
terminal value. If y is nonperiodic, each x appears at most
once. If y is periodic, all visits from x have multipliers
bounded in total by \(y/[x(1-\Delta_y)]\), with \(\Delta_y<1\)
the multiplier A for a full lap. Indeed a cycle forces
\(y=\beta+\Delta_y y\) with \(\beta>0\). Take \(\Delta_y=0\)
in the nonperiodic case.

Uniformly in y, the distinct x admitting at least one such
date satisfy
\[
                        \sum_x 1/x\ll1.                            \tag{12}
\]
To see this, consider \(X\le x<2X\) on each dyadic octave.
The date must satisfy \(t\ge c|\log(X/y)|-C\) by the bounds
\(x/2\le T x\le2x\). We can test (11) at
\(m=\max(0,\lfloor\min(\log_2 X,c|\log(X/y)|-C)\rfloor)\).
Since each m-bit parity word specifies one class modulo \(2^m\),
the count is \(\ll X e^{-c'm}\) by the binomial upper tail.
Summing the octave contributions proves (12), using
\(e^{-a\min(u,v)}\le e^{-au}+e^{-av}\).
It follows that
\[
                     G(y)\ll\frac y{1-\Delta_y}.                   \tag{13}
\]
This includes every positive integer and does not presuppose
which cycles exist.

## 5. Rational classification

Let \(a=p/q\) be reduced with q positive and prime to six.
The map on numerators is
\[
      T_q(n)=\begin{cases}n/2&n\text{ even},\\
                     (3n+q)/2&n\text{ odd}.\end{cases}
\]
Every legal reverse word gives an integer numerator x with
\(T_q^t x=p\) and the indicated parities, since q is odd.
For \(p=0\) the cylinders have zero density at all positive
depths. For \(p\ne0\), zero cannot occur on such a path.

On any simple segment of this integer dynamics we have
\(\sum_i 1/|x_i|\ll_q1\) for the nonzero visited states.
Indeed the packing proof in [the record note, §1](RECORD_CONES.md)
applies to absolute values with the intercept bound multiplied
by q. The binary parity dictionary is unchanged since both
linear coefficients before division by two are odd. Explicitly,
at depth \(m=\lfloor\log_2 Z\rfloor\), any two inputs differing
by \(2^m k\) have identical m-bit parities and final states
differing by \(3^j k\), so splitting each class by its next
bit is exact. The count on \([-Z,Z]\) with more than \(.60m\)
ones is \(O(Z^\alpha)\) for \(\alpha<1\). All the other inputs
go after m updates to absolute value at most
\(Z(3^{.60}/2)^m+q(3/2)^m<Z/2\) for \(Z\) large in terms of q.
Injectivity of the shift on a simple segment and dyadic summation
give the assertion.

Consequently on a simple segment
\[
        A_w=\frac{|p|}{|x|}
            \prod_{i:\,x_i\ {\rm odd}}\frac{|3x_i|}{|3x_i+q|}
                   \ll_q\frac{|p|}{|x|}.                           \tag{14}
\]
For \(|x_i|\ge q\) take logarithms and apply the reciprocal bound.
The finitely many smaller nonzero states contribute a bounded
factor depending only on q. For nonperiodic p all paths ending
at p are simple. The sum in (12) with \(1/|x|\) still converges
by (11), testing on large octaves with
\(t\ge\log_2(|x|/(|p|+q))\). For this last inequality, the inverse
branches satisfy \(|x_i|+q\le2(|x_{i+1}|+q)\).
Thus \(G(a)<\infty\).

If p is positive periodic, the first segment to p is simple
and later visits multiply A by a ratio less than one, again by
the affine fixed point equation. The same sum over distinct x
converges, giving finite G. At a negative periodic point the
lap equation gives \(\Delta=1-\beta/a>1\). The repeated lap
therefore forces \(\rho_{kd}(a)\ge\Delta^k\) if d is the number
of ones per lap. Any final zeros can be dropped before applying
the prefix formula, which only increases the weight. This
establishes the rational dichotomy for odd q.

For a general rational trit point with reduced denominator
\(2^s q\) and \((q,6)=1\), perform s reverse bits in every legal
way. The resulting rational points have denominators dividing q.
By the exact prefix identity
\[
                 \rho_j(a)=
          \sum_{\substack{|w|=s\\w\ {\rm legal\ at}\ a}}
                         A_w\,\rho_{j-\#1(w)}(a_w)
                      \qquad (j\ge s),
\]
H is infinite exactly when at least one of these branches gives
a negative periodic point. This is a mathematical classification.
Deciding that a given rational never returns to itself can still
require an unbounded check.

## Boundaries

All formulae here use the shortcut parity convention. The trit
cylinder is normalized by \(3^j\), without a unit-group factor.
The law of a first-minimum mark in [RECORD_CONES.md](RECORD_CONES.md)
and the unrestricted fibre (9) are different measures. Ordinary
integer finiteness in (13) allows large spikes along a sequence of
targets. In particular it leaves escaping trajectories and
additional positive cycles open.

## Finite scope and replay

[TritTrace.lean](TritTrace.lean) verifies affine concatenation,
the separation of distinct legal intercept numerators at fixed
counts in the spectrum proof, the existence and uniqueness of
the last-minimum cut, and its finite grade bound. Lists in the
Lean file are in physical order. [check_ternary_trace.py](check_ternary_trace.py)
independently checks the finite word geometry and the cylinder
identity (8) for mass and first prefix moment. It sums the
unbounded geometric-gap tails exactly by periodicity through
trit depth five. These checks do not certify the asymptotic
estimates, analytic inputs or dimensions.

From this directory, with Lean 4.36 and Mathlib available, run

~~~sh
lean -DwarningAsError=true TritTrace.lean
python -X utf8 -B check_ternary_trace.py
~~~
