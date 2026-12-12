# Exact sums of powers of states on one ordinary trajectory

**Proposed written theorem.** Let
\(T(2v)=v,\ T(2v+1)=3v+2\). Suppose a sequence of segments
of positive ordinary integers satisfies
\[
 y_i=T^i y_0,\quad 0\le i<N,\qquad
 N=2^{aL+o(L)},\quad 0<a<1,\qquad L\to\infty,
 \qquad 2^{L-o(L)}\le y_i\le2^{L+o(L)},                            \tag{1}
\]
uniformly, with all N states distinct. For fixed d define
\[
 V_d(x)=(x,x^2,\ldots,x^d),\qquad D_d=d(d+1)/2.
\]
With X a uniform random state of this segment and independent
copies \(X_1,\ldots,X_k\), we claim
\[
 \boxed{\displaystyle
   \lim_{k\to\infty}\liminf_{L\to\infty}
      \frac{H(\sum_{j=1}^k V_d(X_j))}{L}=D_d.}                    \tag{2}
\]
The sums are exact in \(\mathbb Z^d\), and entropy is in bits.
For example the sum of the squares needs essentially **two**
full lengths even given the sum of the states. The order k may
depend on the required accuracy and the fixed data. A single
sample has only \(aL+o(L)\) bits. There is no assumption of
independence between different powers on a given sample.

The same holds on every subset of fixed positive relative
density if the states lie in \([S,CS]\) for fixed C. More
generally one may use any such subsets whose limiting local
parity laws charge no periodic point. The uniform date within
the subset is used only to choose a starting state, with the
subsequent steps taken on the original trajectory. We specify
the scope of this condition below. Consequently for every
nonconstant fixed integral polynomial P of degree d,
\[
 \lim_{k\to\infty}\liminf_{L\to\infty}
      L^{-1}H\left(\sum_{j=1}^k P(X_j)\right)=d                    \tag{3}
\]
under the same hypotheses. Both assertions also give cardinality
bounds by exponentiation. These are Shannon entropy results.
We do not claim the corresponding bound on the largest atom.

The main input is the written
[SUMPRODUCT, PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md)
including the rotation discrepancy estimate used there. That
argument is about scalar additions. The point here is to obtain
**all the lower places simultaneously** for polynomial powers.
For example \(x^2\) moves by order \(2^L\) in a unit change of x.
Controlling only its value at resolution \(2^L\) leaves half the
desired exponent missing. We exploit the fact that the same
population returns under several *exact affine maps*, even
though the shifts supplying the large-scale estimate only need to
be approximate. The samples at two ends of such a return are
dependent. Section 2 handles this explicitly.

## 1. One length at the top of a polynomial

Let X be uniform on **any** subset of (1) of cardinality
\(2^{aL+o(L)}\). For a fixed nonconstant integral polynomial P
of degree d put \(M=\lceil2^{(d-1)L}\rceil\). We first show
\[
 \lim_{k\to\infty}\liminf_{L\to\infty}\frac1L
   H\left(\left\lfloor \frac{\sum_{j=1}^k P(X_j)}{M}\right\rfloor\right)
            =1.                                                    \tag{4}
\]
A choice of fixed denominator in P is harmless. For d one
this is already scalar SUMPRODUCT. We give the reduction for
general d to avoid assuming a nonlinear version of its theorem.

Put \(z(x)=\lfloor P(x)/M\rfloor\), changing the sign of P first
if necessary so its leading coefficient is positive. In an
interval containing (1), successive real values \(P(x)/M\)
are separated by at least \(2^{-o(L)}\). Thus each z has at
most \(2^{o(L)}\) preimages. All values z have size
\(2^{L+o(L)}\). For **every** subset A of these z-values
of size \(2^{aL+o(L)}\), we have for each \(\epsilon>0\)
a fixed j with
\[
                        |jA|\ge2^{(1-\epsilon)L}                 \tag{5}
\]
eventually. Here \(jA\) means j-fold addition. The proof of
SUMPRODUCT §§1–4 and 6 carries over with the following checks.

* Keep one state per z and restrict the original states to a
  most populated dyadic octave \([H,2H)\). Retain one per
  occupied grade \(g_i=\#\{l<i:y_l\textrm{ odd}\}\).
  These choices cost only \(2^{o(L)}\) in cardinality.
  Scale z by \(H^d/M=2^{L+o(L)}\) to obtain the set E.
  Its elements have the form
  \(b(x/H)^d+O(2^{-L+o(L)})\), where b is the leading coefficient.
  They stay in a fixed compact subinterval of the positive axis.
  The map on \([1,2]\) has derivative bounded away from zero.
  Hence the interval count (5) there follows from the same
  discrepancy argument on the **original** angles. The lattice
  spacing for (6) there is exactly \(M/H^d\).
* The pigeonhole count of pairs at grade distance
  \(q\le 2^{\beta L/3}\) is unchanged. On the pairs retained for
  each q the new slope is
  \(\lambda_q=(2^l2^{\{q\log_2 3\}})^d\) with a fixed l from
  a bounded list. The error after scaling is at most
  \(O((1+q)2^{-L+o(L)})=o(2^{-(1-\beta)L})\).
  The interval count on slopes used in §3 holds because taking
  a fixed positive power here is bi-Lipschitz.
* For precision, in the infimum and diagonal step of §6 one
  can work first with the integer z-values in a single original
  octave, with their representing dates of distinct grades fixed.
  Every further subset of full exponent still obeys the same
  estimates. Scaling all these sets by the same \(H^d/M\)
  leaves exact sum cardinalities unchanged. Averages of k
  elements have grid spacing at least \(M/(kH^d)\) and the
  translation packing in §6 uses only the interval counts
  already checked. Thus the proof by approximate closure of
  the dilations and the projection estimate apply verbatim.
  Replacing \([1,2]\) by a fixed bounded interval changes
  only the constants in the cover and separation estimates.

This proves (5). SUMPRODUCT §7 now applies to the law of z
whose point masses are at most \(2^{-aL+o(L)}\). In particular
for each \(\epsilon>0\) a fixed k gives maximum atom at
most \(2^{-(1-\epsilon)L}\) for the sum of k copies. Its
entropy is at least \((1-\epsilon)L\), and converting to the
floor of the sum instead of the sum of floors costs at most
\(\log(k+1)\) bits. Undoing a sign costs at most one bit.
Larger fixed k preserve the lower bound up to the same
rounding loss since convolution increases entropy.
The range gives the upper bound. This proves (4).

## 2. Transferring entropy from correlated sums

Let Z be a variable with finite support in \(\mathbb Z^l\).
Let \(S_j\) denote a sum of j independent copies with
\(S_0=0\). For an integer \(m\ge1\) suppose
\[
                   Y=\sum_{i=1}^m c_i Z_i'
\]
where each \(c_i\) is an integer and the marginals of
\(Z_i'\) are dominated by B times the law of Z. Their joint
dependence is arbitrary. Put \(R=\sum |c_i|>0\). Then for
every \(n\ge1\),
\[
       H(Y)\ \le\ 2H(S_{2Rn})-H(S_{Rn})+
             RB\,\frac{H(S_{n+1})}{n+1}.                          \tag{6}
\]
To see this, list the R terms separately as signed variables
\(\sigma_j U_j\), repeating the **same** variable when
\(|c_i|>1\). Take mutually independent noises \(W_j\) with
the law of \(S_n\), independent of all inputs. Pass each
\(U_j\) through the channel \(u\mapsto W_j+u\).

The information of this channel for a dominated input is
at most B times its information for input Z. This follows by
concavity of information in the input law, writing the law of
Z as a mixture containing the dominated law with weight \(1/B\).
For input Z the information is
\[
       \Delta_n=H(S_{n+1})-H(S_n)\le H(S_{n+1})/(n+1).
\]
The increments decrease by adding independent noise and data
processing. By subadditivity for the observations and conditional
independence of the channels given the inputs, the information
of all the inputs with the observations is at most \(RB\Delta_n\).

Take the signed sum of these observations. Its noise is
\(W=\sum\sigma_j W_j\). Hence
\[
     H(Y)\le H(Y+W)=H(W)+I(Y;Y+W)\le H(W)+RB\Delta_n.
\]
Adding independent noise to complete **each** sign to R copies
only increases the noise entropy. With \(A,B',C\) independent
of law \(S_{Rn}\),
\[
 H(W)\le H(A-C)\le H(A+B')+H(B'+C)-H(B').
\]
Indeed the pair of sums specifies \(A-C\) and given \(A-C\)
has entropy at least \(H(B')\), by further conditioning on A,C.
This proves (6).

In applications \(Z=Z_L\) with \(H(S_j)\le D L+o_j(L)\)
for all fixed j and D independent of j. Along any subsequence
we can pass further so that \(H(S_j)/L\) has a limit \(h_j\)
for each j. These increase to some \(h_\infty\le D\).
For any fixed R and B, (6) then gives
\[
                     \limsup H(Y)/L\le h_\infty                   \tag{7}
\]
by sending n to infinity **after** L. If a proposed lower bound
on \(h_\infty\) holds for every such sequence it holds for the
double limit with liminf as in (2). Otherwise a diagonal sequence
on which the growing orders \(j=1,2,\ldots\) violate it also
violates it for every fixed order eventually, by monotonicity.
This is why the fixed orders in the proof can depend on the
chosen subsequence.

## 3. Two exact return maps

Call a choice of subsets \(A_L\) admissible if they contain
at least \(\delta N\) dates for a fixed \(\delta>0\) and
every subsequential weak limit of the input parity tapes
starting at uniform dates of \(A_L\) gives zero mass to each
periodic tape. The tapes are continued past N by T.
Any further subsets of fixed positive relative density are
admissible, by domination after taking weak limits jointly.
If the height ratio is bounded then all positive-density
subsets are admissible. Indeed at any fixed length m the
odd count q on any m-step window away from the right endpoint
satisfies
\[
          |q\log_2 3-m|\le \log_2 C+o(1),
\]
by multiplying the actual step ratios. The limits satisfy
this for all m. No periodic tape does, by irrationality.

For an admissible choice, along a further subsequence there are
a fixed positive h and a fixed h-letter parity word such that
the dates i in \(A_L\) with \(i+h\in A_L\) and this word at
i still have positive relative density. Moreover for any one
prescribed rational number c we can require that the affine
branch
\[
            g(x)=T^h x=(a_0 x+w)/b_0,\qquad
          a_0=3^q,\quad b_0=2^h                                  \tag{8}
\]
on that word **does not fix c**. Here \(a_0\ne b_0\), even
for an all-even word.

For the version without c use consecutive dates in \(A_L\).
At most \(N/H\) gaps exceed H. Take \(H>4/\delta\), then
pass to a frequent gap and word. If there were no such
selection avoiding c along any further subsequence, for every
fixed H all but \(o_H(N)\) consecutive gaps of size at most H
would come from branches fixing c. Such a branch has fixed
point \(w/(b_0-a_0)\) in \(\mathbb Z_2\). Its word is the
actual parity prefix at that point since
\(a_0c+w\equiv0\bmod 2^h\) uniquely specifies the word's
starting residue. Consequently c would have a periodic parity
tape, and every such gap spells a full return along that tape.
For any fixed m, all but at most
\(mN/H+o_{m,H}(N)+m\) starting dates of \(A_L\) would have
m successive such gaps. Thus their first m letters would be
those of c. First take limits and then send H to infinity.
This contradicts admissibility.

Even under (1) without a fixed ratio, the full set has
an admissible subset of fixed positive density along a
further subsequence. Indeed take a weak limit of the full
parity law, stationary since the endpoint loss vanishes.
SUMPRODUCT §8, formula (16), gives mass at least
\(1/\log_2 3\) to the positive-entropy ergodic components.
In particular the complement of the countable collection
of periodic points has positive mass. Choose a compact
subset K of that complement with positive mass by regularity.
Take the dates whose initial m letters match the prefix
of some point of K, with m tending to infinity sufficiently
slowly to keep at least half this mass. All limits are
supported on K. By (7) any lower bound proved for these
subsets transfers to the full uniform law, using fixed
numbers of independent terms each dominated by a constant
times the full law.

## 4. Exact scalar powers

We prove (3) for every fixed polynomial P with rational
coefficients and positive degree d, by induction on d on
admissible subsets. Clearing denominators does not affect
entropy. At degree one use (4). Assume \(d\ge2\) and take a
subsequence on which the entropies for \(Z=P(X)\) have
limits as in §2. Write with \(p\ne0\)
\[
                  P(x)=p(x-c)^d+O_P(x^{d-2}).
\]
Here c is the rational center read from the first two
coefficients. Select (8) avoiding c and take \(X'\) uniform
on the resulting dates (meaning the state at that date).
Both \(X'\) and \(g(X')\) have laws dominated by B times
the law of X, for some fixed B, by injectivity of the shift
by h and distinctness. The polynomial
\[
                  Q(x)=b_0^d P(g(x))-a_0^d P(x)                  \tag{9}
\]
has degree exactly \(d-1\). Its coefficient at that degree
is \(dp a_0^{d-1}(w+(a_0-b_0)c)\ne0\).
The return subset is admissible.

Choose \(\epsilon>0\). By (4) choose a fixed k so that
\(U=\sum_{i=1}^k P(X_i)\) satisfies
\[
                  H(\lfloor U/M\rfloor)\ge(1-\epsilon)L
\]
eventually, with \(M=\lceil2^{(d-1)L}\rceil\).
By induction choose a fixed l so that
\(W=\sum_{j=1}^l Q(X'_j)\), independently of U, has
\(H(W)\ge(d-1-\epsilon)L\) eventually.
We have \(|W|\le M2^{o(L)}\). Therefore
\[
 \begin{split}
 H(U+W)&\ge H(\lfloor U/M\rfloor)
               +H(U+W\mid\lfloor U/M\rfloor)-o(L)\\
        &\ge H(\lfloor U/M\rfloor)+H(W)-o(L).
 \end{split}
\]
Indeed the sum leaves only \(2^{o(L)}\) possibilities for
that floor, and in the conditional entropy term we can
additionally condition on U. By (9), \(U+W\) is a fixed
integer combination of variables with laws dominated by
B times the law of Z. Apply (7) to get
\(h_\infty\ge d-2\epsilon\). The range of a fixed sum of
P-values gives the opposite bound d, so letting \(\epsilon\)
tend to zero proves (3).

## 5. All powers simultaneously

Induct on d once more on admissible subsets, this time for
\(Z=V_d(X)\) and with upper bound \(D_d\) by counting
possibilities separately in the d coordinates. The scalar
result handles degree one. In higher degree choose any one
return (8), on a further subsequence as before, with fixed
point \(c=w/(b_0-a_0)\). Use the vector
\[
             F(x)=b_0^d V_d(g(x))-a_0^d V_d(x).
\]
Its first \(d-1\) coordinates are polynomials of successive
degrees \(j=1,\ldots,d-1\), with nonzero leading coefficients
\(b_0^{d-j}a_0^j-a_0^d\). The last has degree at most \(d-1\).
For any fixed number l of summands, the sum of F therefore
determines the sum of \(V_{d-1}\) by a triangular inversion.
Define a nonzero linear form \(\ell\) by
\[
                \ell(V_d(x))=(x-c)^d-(-c)^d .
\]
Since \(g(x)-c=(a_0/b_0)(x-c)\), the value
\(\ell(F(x))\) is constant.

Choose independent sums \(U=\sum_{i=1}^k V_d(X_i)\),
\(W=\sum_{j=1}^l F(X'_j)\), with \(X'\) again uniform on
the return subset. By §4 take k large and fixed so that
\(H(\ell(U))\ge(d-\epsilon)L\), and by vector induction
take l large and fixed so that
\(H(W)\ge(D_{d-1}-\epsilon)L\) eventually. Then
\[
               H(U+W)\ge H(\ell(U))+H(W).
\]
Indeed the sum determines \(\ell(U)\), after which we can
condition additionally on all of U for the remaining entropy.
Applying (7) and \(D_{d-1}+d=D_d\) gives the claim. This
finishes the induction and, by the last paragraph of §3, proves
the full-segment statements under (1).

## 6. Consequences on intermediate integer scales

For each j put \(L_j=\lceil jL\rceil\). Choose any moduli
\(m_j\) with \(1\le m_j\le 2^{L_j}\), which can depend on
the segment. For every \(\epsilon>0\) there is a fixed k for
which, with \(Z_j=\sum_{i=1}^k X_i^j\),
\[
          H((Z_j\bmod m_j)_{1\le j\le d})
               \ge\sum_{j=1}^d\log_2 m_j-\epsilon L              \tag{10}
\]
eventually, simultaneously for all these choices. Indeed each
specified residue vector permits at most
\(2^{D_dL+o_k(L)}/\prod m_j\) lifts. The same is true
for any prescribed subset of the first \(L_j\) binary digits
on each coordinate, with the total bit count in place of the
sum of logs. Thus no macroscopic collection of such places
can be determined by the rest of the places up to \(o(L)\)
bits on these random sums if the order is taken sufficiently
large for that collection's relative size.

For a deterministic illustration, in the bounded-ratio case
one cannot have a fixed positive fraction of states whose
squares are within \(2^{(1-\epsilon)L}\) of a multiple of
\(\lceil2^L\rceil\), even if the interval is translated by an
arbitrary common offset. Otherwise sample that fraction.
Every fixed sum of k squares would have at most
\(O_k(2^{(1-\epsilon)L})\) possible residues, contradicting
(10) with a smaller tolerance. The corresponding statement
holds for every fixed nonconstant integer polynomial P with
any modulus \(m\le 2^{dL}\), degree d, and interval length
\(m2^{-\epsilon L}\), provided \(\log_2 m\gg L\), by (3)
and the same counting of lifts.

This proof does not force an unbiased single parity tape.
It controls addition of many independent samples from an
actual trajectory. In particular (2) is not an exclusion of
a long trajectory as in (1), and does not treat a trajectory
whose height is superpolynomial in its observed length.

### Formal scope

[PowerSums.lean](PowerSums.lean) proves the all-degree expansion
of the leading power after the cancellation in (9), and the
recovery and constant-direction statements in §5. It centers
the return at its actual fixed point and uses the binomial
theorem to undo the centering. The zeroth row in the Lean
statement is automatic for samples of the same size. Local
replay used Lean 4.36.0 and Mathlib with warnings as errors.
The additive growth, information inequalities and subsequence
arguments are written proofs.
