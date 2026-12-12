# How many compact dyadic outputs can M integer seeds produce?

**PROPOSED written theorem, source-qualified.**
Fix \(I=[a,b)\subset(0,\infty)\), \(a<b\).
Use \(F_0(z)=z/2\) and \(F_1(z)=(3z+1)/2\), and write \(T\)
for the ordinary shortcut map choosing the parity branch.
Let \(N_k(A)\) be the number of distinct outputs in I of exact
denominator \(2^k\), obtained from a member of A in exactly k
steps with arbitrary branches. Throughout A consists of positive
integers. Put \(\gamma=\log_2 3\), \(\mu=1-\gamma/2\).

For integers \(M\ge1\), uniformly as \(k\to\infty\),
\[
         \boxed{\displaystyle
        \max_{\#A\le M} N_k(A)
            \asymp_I 2^k\min\left(1,\left(\frac M{\sqrt k}\right)^{1/3}\right).}
                                                                    \tag{1}
\]
Thus **a single seed**, chosen as a function of k, can have
order \(2^k k^{-1/6}\) outputs. This compares with order
\(2^k k^{-1/2}\) for any fixed seed when \(c_I>0\), by
[DYADIC_CORES](DYADIC_CORES.md). There is no upper cutoff on
the seeds in (1).

Here are two versions of the lower bound in (1). Set
\(V=\lfloor2^{\mu k}\rfloor\). For any \(\epsilon>0\), with
probability at least \(1-\epsilon\) the indicated set gives the
lower bound, with constant allowed to depend on I and \(\epsilon\).

* Take M independent uniform seeds in \([V,2V)\).
* For \(1\le M\le k^{1/5}\), take one uniform v in
  \([V,2V)\) and its **actual** first M shortcut states
  \(v,Tv,\ldots,T^{M-1}v\).

For example, \(\lfloor k^{1/5}\rfloor\) states on one such
trajectory can give \(\gg_I 2^k k^{-1/10}\) outputs together.
The second assertion holds also for v uniform on **any**
integer subinterval there of length at least
\(V2^{-n}\), where \(n=\lceil(\sqrt k/M)^{2/3}\rceil\).
It does not estimate a prescribed crossing state on an escape.

The upper bound uses the common dyadic supports in DYADIC_CORES.
For the lower bound our inputs are the uniform count for strict
records in [PR 231, RECORD_CONES (2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and the scalar counted-fusion estimate in
[PR 222, Mixed affine families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
All uses include their stated dependencies.
We use the common binary input observation of [BRIDGES §1](BRIDGES.md)
and average the center of its two affine inputs.

## 1. Upper bound by the date of a crossing

It suffices to treat \(M\le\sqrt k\). Use n as above, so
\(1\le n\ll k^{1/3}\) and
\[
          1/\sqrt n\asymp M n/\sqrt k
                            \asymp (M/\sqrt k)^{1/3}.
\]
For large fixed H, the outputs from words visiting \([0,H)\)
by date \(k-n\), including date zero, cost
\(O(2^k/\sqrt n)\) by DYADIC_CORES (3), (6). With bounded n
one may also use the trivial compact grid bound.

For each seed v and a fresh fair word, let \(Z_j\) be its
state, \(Q_j\) the grade through j chronological bits and
\(A_j=3^{Q_j}2^{-j}\). Let \(\tau\) be the first date with
\(v A_j\le b\). Any output in I requires \(\tau\le k\).
For \(j\ge1\), \(\tau=j\) forces \(b/2<vA_j\le b\)
so has probability \(O((1+j)^{-1/2})\) by the binomial bound.
Thus \(k-n\le\tau\le k\) costs \(O((n+1)/\sqrt k)\).

For earlier crossings use
\[
                  \mathbb E[1_{\tau=j}\sqrt{Z_j}]
                            \ll_I(1+j)^{-1/2}.                     \tag{2}
\]
This is [GRID_WINDOW (5)](GRID_WINDOW.md) with the same proof
at bias \(1/2\), crossing level b and power \(1/2\).
Indeed \(Z_j=A_jv+\sum_{i=1}^j b_i A_j/(3A_i)\) with bits
\(b_i\), and each ratio on the crossing event is at most one.
For \(l=j-i\), condition on the last l bits and keep just
the final grade restriction, of conditional probability at most
\(C/\sqrt{1+j-l}\). The mean of \(\sqrt{A_j/A_i}\) is
\(((1+\sqrt3)/(2\sqrt2))^l\). Summing after subadditivity gives
(2), including the separate date zero where \(v\le b\).

From a state z the chance of staying at least H through h more
steps, including the current one, is at most
\(\sqrt{z/H}\,\xi^h\), where
\(\xi=(1+\sqrt{3+1/H})/(2\sqrt2)<1\).
Use (2) and sum \(\xi^{k-n-j}/\sqrt{1+j}\) over
\(0\le j<k-n\), giving \(O(1/\sqrt k)\).
Multiplying by \(M2^k\) and adding the earlier low visits
proves the upper bound.

## 2. A family of grades for each seed

Again take \(M\le\sqrt k\). In the true segment case we have
\(M\le n\). In either construction all seeds v under
consideration satisfy
\[
                    1\le v\le 2^{\mu k+n+1},                     \tag{3}
\]
since each shortcut update increases by at most a factor two.
Choose a large integer B depending only on I and take the n grades
\[
       q=\lfloor k/2\rfloor-Bn-j,\qquad 0\le j<n.
\]
Let \(r=C n\), \(t=k-r\), for a sufficiently large fixed integer
C specified below. A length-t chronological word is called strict
when every nonempty suffix of length l has fewer than
\(22l/35\) ones.

For each seed v and grade q keep only k-bit words with all
of the following properties.

* The first bit is wrong for v.
* The first t bits form a strict word. Their grade u satisfies
  \(|u-(q-r/2)|\le K\sqrt r\) with a fixed K.
* The total grade is q and the output belongs to I.

Write \(A(v,q)\) for the set of resulting outputs. Then
\[
                 |A(v,q)|\asymp_I 2^k/\sqrt k .                  \tag{4}
\]
At fixed grade different words have different offsets, by the
least differing binary exponent in the affine formula as in
GRID_BRIDGE. The first bit gives the exact denominator.
The upper bound follows from the maximal binomial atom.

Here are details for the lower bound. Write the map of a word
as \(z\mapsto A z+E\). A strict word has \(E\le C_0\)
for an absolute constant, since the slope of every suffix of
length l is at most \((3^{22/35}/2)^l\), and this ratio is
strictly below one. For any prescribed initial bit and
\(|u-t/2|=O_I(n)\) there are \(\gg 2^t/\sqrt k\) strict
t-bit words of grade u with that bit. To see this, omit the
initial bit and choose the remaining \(t-1\) at the required
weight, reading from the outer end. The chance of strictness
is bounded below. One elementary argument is to prescribe L
outer zeros with L a sufficiently large fixed number. After
that, the remaining ones fraction is eventually at most 0.55.
For any prefix of length l of the remainder, its grade U
satisfies \(\mathbb E e^{s U}\le(1+0.55(e^s-1))^l\) at \(s>0\)
by expanding the product and sampling without replacement.
A violation needs \(U\ge22(l+L)/35\), so a small fixed s
makes their total probability less than half. The omitted
initial bit preserves the full length inequality. The local
binomial lower bound applies since \(n=o(\sqrt k)\).

In the last r bits first leave free all but a fixed outer word.
For the free part the intercept has uniformly bounded expected
square root, and the slope has expected square root at most
one. Thus with probability bounded below the image of
\([0,C_0]\) lies in a fixed \([0,C_1]\), and its grade lies
within a fixed multiple of \(\sqrt r\) of its mean, by Markov
and the binomial variance. There exists a fixed outer word
mapping \([0,C_1]\) into a closed subinterval of the interior
of I. Indeed the values \(2^{-d}((3/2)^e-1)\) for nonnegative
integers d,e are dense in the positive reals by irrationality
of \(\log_2(3/2)\), and additional inner zeros reduce the
slope arbitrarily without changing this intercept.
Choose B so large that adding \(3^q 2^{-k}v\), bounded by
\(2^{n+1}3^{-Bn}\) in (3), preserves membership in I.
Choose K to include the bounded change of grade caused by
the outer word, then take C sufficiently large. We have
\(\gg_I 2^r\) choices of the final r bits and the required
first grade u lies within \(O_I(n)\) of \(t/2\). This proves (4).

We fix C also so large that for every allowed u
\[
          R_u=2^t3^{-u}\le 2^{\mu k-5n}.                           \tag{5}
\]
Indeed \(\log_2 R_u\le\mu k-\mu Cn+
\gamma((B+1)n+1+K\sqrt{Cn})\). All these constant choices
are independent of k, M and the actual states.

## 3. Smoothing a progression in the second binary input

For \(X\in\mathbb Z_2\), let \(Q_l(X)\) be the number of
odd departures through l ordinary steps. The parities are an
iid fair tape under Haar probability, by the bijection of length-l
parity words with residues modulo \(2^l\).
Write \(G_q(X)\) for strictness of the first t bits and the
window condition on u in §2, for the indicated grade q.

**Interval estimate.** If X ranges uniformly through a translated
interval of consecutive integers of length at least
\(2^{\mu k-4n}\), then
\[
                       \Pr(G_q(X))\ll_I\sqrt{n/k}.                \tag{6}
\]
One can translate the entire interval by any binary integer.
Indeed lift it modulo \(2^t\) to an interval of positive integers
as far out as desired, making every t-step image at least three.
For fixed u the possible endpoints lie in an interval of
length at most the input length divided by \(R_u\), plus
\(C_0\) by strictness. At each such endpoint y the number
of starts is \(O(R_u/\sqrt t)\), by the uniform record count
RECORD_CONES (2) with test \(g(z)=z\).
This test counts each start with weight \(1/R_u\).
Now use (5), \(t\asymp k\) and the \(O_I(\sqrt n)\) grades.

**Progression estimate.** Let X be Haar binary, and J uniform
and independent on an interval of consecutive integers of
length at least \(2^{\mu k-4n}\).
Let
\[
             X'=3^d X+\lambda J+e,\qquad
 d\ge0,\quad e\in\mathbb Z_2,\quad
          0<|\lambda|\le2^{C_2 n},\quad \lambda\in\mathbb Z ,
\]
where \(C_2\) is fixed. For any two chosen grades
\[
             \Pr(G_q(X),G_{q'}(X'))\ll_{I,C_2} n/k .             \tag{7}
\]

Take H uniform on \(\{0,\ldots,|\lambda|-1\}\), independent,
and perturb the second input to \(X''=X'+H\).
Conditional on X the latter ranges uniformly through an interval
as in (6), since the blocks with successive J are adjacent.
Thus \(\Pr(G_q(X),G_{q'}(X''))\ll n/k\) by (6) and the
Haar binomial window bound for X.

Set \(m=\lfloor k/10\rfloor\). Let failure mean that
\(X',X''\) have not reached the same state with the same grade
by m. At fixed J,H the input \(X'\) is Haar. The scalar
counted-fusion estimate cited above gives failure probability
\[
                    \ll\sqrt{\log(2+H)/(1+m)}\ll\sqrt{n/k}.
\]
This failure is determined by \(X\bmod2^m\) and J,H.
Indeed the first m grades use only those digits, and given
equal grades the difference of the two endpoints depends
only on their words and H. Conditional on these data the
remaining \(t-m\) bits of X are fresh. In particular
\(\Pr(G_q(X)\mid X\bmod2^m,J,H)\ll\sqrt{n/k}\).
This bounds the probability of failure together with
\(G_q(X)\) by \(O(n/k)\).

On success the t-grades on the perturbed and unperturbed
second input agree, and so do all suffixes of length at most
\(t-m\). The probability of violating strictness on any
longer suffix for \(X''\) is exponentially small by the fair
binomial upper tail, since \(X''\) is marginally Haar.
Thus (7) follows. No independence between the two original
parity tapes is required.

## 4. Intersections and the lower bound

For two distinct labels (seed index, chosen grade) let their
seeds be v and w and their grades q and \(q'\), exchanging
the labels to have \(q\ge q'\).
For Haar binary U independent of the seeds put
\[
       X=v+3^{-q}U,\qquad
       X'=w+3^{-q'}U=3^{q-q'} X+w-3^{q-q'}v .
\]
A common output \(c/2^k\) gives the two prescribed words as
the actual parity words on the cylinder
\(U\equiv-c\bmod2^k\), exactly as in BRIDGES (2). In fact
the numerator under the shifted input is \(c+U\) in both
formulas, so divisibility by \(2^k\) forces every branch by
peeling from the innermost one. Different outputs give
different cylinders because the first word determines the
output from v. Hence at each fixed pair of seeds
\[
 2^{-k}|A(v,q)\cap A(w,q')|
  \le \Pr_U\big(G_q(X),G_{q'}(X'),Q_k(X)=q,Q_k(X')=q'\big).       \tag{8}
\]
The first two events use only the low t bits of U. The
remaining r bits on the first arm give its required final
grade with probability \(O(1/\sqrt n)\) conditionally.
It suffices to apply (7) to the first two events, now
averaging the seeds.

For two different independent seed indices, use J equal to
w, condition on v and take \(\lambda=1\). For the same
index at distinct grades, J is v and
\(\lambda=1-3^{q-q'}\ne0\). In either case X is Haar
independent of the seed choices.

In the actual segment case put \(l=M-1\) and condition on
the residue z of the anchor modulo \(2^l\). Write the anchor
as \(z+2^l J\), so J ranges over an integer interval of
length at least \(2^{\mu k-4n}\) for large k, even with
the shorter interval hypothesis. At index \(0\le i\le l\)
the seed is
\[
               T^i z+2^{l-i}3^{Q_i(z)} J .
\]
Call the coefficient \(u_i\). For indices i and j the
progression step is \(\lambda=u_j-3^{q-q'}u_i\).
It is nonzero for different indices by its two distinct
binary valuations, and for equal indices by different grades.
Its magnitude is at most \(2^{C_2 n}\) for an absolute
\(C_2\), since \(l\le n\) and \(q-q'<n\).
Again X is Haar independent of J. This proves in both models
\[
             \mathbb E |A(v,q)\cap A(w,q')|
                            \ll_I 2^k\sqrt n/k.                   \tag{9}
\]

There are \(L=M n\) labels. Sum (9) and (4) over all
ordered pairs including the diagonal to bound the expected
sum of squared multiplicities by
\[
               O_I\big(2^k(L/\sqrt k+L^2\sqrt n/k)\big)
                                  =O_I(2^k L/\sqrt k),
\]
since \(M n^{3/2}\ll\sqrt k\).
The sum of multiplicities is at least
\(c'_I 2^k L/\sqrt k\) deterministically by (4).
Markov's inequality and Cauchy–Schwarz give the claimed lower
bounds with the stated probabilities. In the independent
case \(M>\sqrt k\), retain just \(\lfloor\sqrt k\rfloor\)
seeds.

## 5. What is still missing for a prescribed orbit?

A hypothetical escape supplies a first crossing in the
required octave for each large k. It supplies only **one**
such prescribed anchor per crossing. The progression proof
averages the anchor, and its interval length is still
exponential in k. The upper bound in (1) applies to every
finite segment but does not suffice after taking the union
over all possible launch dates. In particular neither
the stated lower bound for typical anchors nor the cardinal
upper bound excludes an escaping orbit.

[GradeSmoothing.lean](GradeSmoothing.lean) verifies the adjacent-block
summation, the finite smoothing inequality with the failure event
depending on the low digits, the common affine comparison after
clearing denominators, and nonvanishing of the true segment's
progression step. The probability estimates and asymptotics above
are written proofs.
