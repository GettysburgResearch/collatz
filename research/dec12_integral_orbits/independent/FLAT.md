# A small-sumset alternative for all flat clocks

**Proposed written theorem.** An inverse path has a flat clock
of density r on a sequence of lengths n if its physical words
all satisfy
\[
            \max_{0\le j\le n}|Q_j-rj|=o(n)                       \tag{1}
\]
uniformly. Here \(Q_j\) counts odd departures among the first j
shortcut steps. There is no bound on the absolute size of the
discrepancy. A family at each n uses a common terminal trit and
one fixed total grade. Omitting the grade requirement changes
no supremal exponent below, by pigeonholing. One may lift each
trit to a sufficiently large positive integer in its class and
count the resulting ordinary sources.

Put \(a=\log 2,\ b=\log3,\ 0<r<a/b,\ c=a-br\).
Use natural logs and let h be binary entropy at r.
Let \(\beta\) be the supremum of upper limits of log cardinality
per step over flat families with a common terminal, allowing
arbitrary sequences of lengths tending to infinity.
Then
\[
                     (h-br)_+\le\beta\le c .
\]
For the lower bound, among the words with the nearest grade
to rn one may restrict to discrepancy \(o(n)\) while retaining
\(\exp(hn+o(n))\) words, by concentration for random fixed-grade
words, or by concatenating blocks of length about \(\sqrt n\)
with rounded proportional grades. Average over the \(3^{Q_n}\)
possible trit targets. At least one word is always possible
at some target. The upper bound follows from the physical
width formula (6) of [MIXTURES](MIXTURES.md).

The following is the alternative if **the lower bound fails
to be sharp**. Define \(L_*=c(h-\beta)/(br)\). If
\(\beta>(h-br)_+\), then a sequence of flat fixed-target
families can be chosen so its ordinary source sets S satisfy
\[
 \boxed{\displaystyle
       \log |S|=\beta n+o(n),\qquad
       \log |K S|\le L_* n+o(n)\quad
                                 \text{for every fixed }K\ge1 .} \tag{2}
\]
Here n is the length in the resulting sequence, K S means
K-fold addition and \(L_*<c\). In fact S can be placed
in an integer set H with
\[
             \log |H|\le L_* n+o(n),\qquad
             |H+H|\le e^{o(n)}|H| .                              \tag{3}
\]
This alternative does not itself exclude such sparse sets.
The obstruction obtained for the two-contact extremizers in
[MIXTURES §5](MIXTURES.md) uses additional control at *small*
real scales, which (1) alone does not supply.

The proof uses [Shmerkin, Annals 189 (2019), Theorem 3.2](https://annals.math.princeton.edu/wp-content/uploads/annals-v189-n2-p01-s.pdf#page=23),
the asymmetric Balog–Szemerédi–Gowers theorem. The trit
information inequalities below are finite. In particular
this reduction does not require a stationary law for the
local odd frequencies.

## 1. Choosing an interval of maximum trit information

Call a sequence extremal if its log size is \(\beta n+o(n)\).
It exists by diagonal choice in the definition of the supremum.
A subinterval of length bounded below by a fixed positive multiple
of n has (1) on its own scale. Thus at any fixed terminal the log
number of different words there is bounded by \(\beta\) times
its length plus \(o(n)\), uniformly over all possible terminals.
Otherwise we get a larger exponent in the definition. The error
can be taken uniform also for shorter subintervals, in the
absolute \(o(n)\) sense, since words of length \(o(n)\) cost
only \(o(n)\) in log count.

On a uniform word from an extremal sequence let \(X_i\) be
the positive state at time i. We use common integer lifts,
so the entire family has the same \(X_n\).
For any cut \(0\le i<j\le n\) let \(W_{ij}\) be its physical
substring. Then
\[
            H(W_{ij}\mid X_j)=\beta(j-i)+o(n).                   \tag{4}
\]
Indeed the upper bound is by the preceding count. The three
segments cut at i and j have these upper bounds, and in the
reverse chain rule the already exposed word fixes the current
endpoint. Their sum can lose only \(o(n)\), proving (4).

We use fixed grades at all endpoints to be considered.
This may be ensured at any fixed finite grid of dates by
pigeonholing before sampling. One may even fix the cumulative
grade at a grid of \(O(\sqrt n)\) dates. Equivalently, for
an interval with fixed grade, changing any cuts by \(o(n)\)
dates costs \(o(n)\) in substring entropy. We specify the
order of choices for further cuts below.

For fixed grade \(q_{ij}\), put \(Z_{ij}=X_j\bmod3^{q_{ij}}\).
This is determined by \(W_{ij}\), by the forward affine
formula. Thus
\[
             H(W_{ij}\mid Z_{ij})=\beta(j-i)+o(n),\qquad
             H(W_{ij})=H(Z_{ij})+\beta(j-i)+o(n).               \tag{5}
\]
Use (4) as a lower bound and the same fixed-terminal count
for the upper bound, lifting each trit class simultaneously
for the words in it.

Let \(\rho\) be the supremum of subsequential limits of
\[
                      H(Z_{ij})/(b q_{ij})                       \tag{6}
\]
over all extremal sequences and subintervals of fixed grade
with length at least a fixed positive multiple of n. The
multiple can depend on the sequence. By (5), fixed-grade
binomial counting and the strict hypothesis,
\[
                         \rho\le(h-\beta)/(br)<1 .               \tag{7}
\]
Choose intervals approaching this supremum, and split each
physical substring into P followed by V of lengths l and m
with
\[
        l=(c/a)(j-i)+O(1),\qquad m=j-i-l,\qquad
                  b q_P=cm+o(m).                              \tag{8}
\]
When inserting the new cut, restrict to a single grade of P
of sufficiently large class mass and retain the trit entropy
in (6) up to \(o(n)\). To verify this, the mean conditional
trit entropy given the new grade is at least its original
value minus \(\log(n+1)\). Grades of mass below \(n^{-3}\)
contribute \(o(1)\) to that mean, so some remaining grade
suffices. The restricted law is uniform and extremal.

Here and in the next section, use a diagonal sequence when
necessary. First fix an extremal sequence with the ratio in
(6) within \(\epsilon\) of its limiting supremum. Both lengths
in (8) are then bounded below proportionally to n. For all
large n the two child ratios are at most \(\rho+\epsilon\)
by the definition, all errors in (4), (5), (8) divided by
the parent interval length are small, and the parent ratio
is at least \(\rho-2\epsilon\) along the chosen subsequence.
Choose such a member, then decrease \(\epsilon\) to zero,
also making both child lengths tend to infinity. Henceforth
all little-oh errors are measured against m, which is
comparable to l.

## 2. Entropy cannot grow at that split

Put \(Q_P=3^{q_P}, Q_V=3^{q_V}\), \(z=X_j\bmod Q_V\)
in least representatives and \(M=2^m\). If the forward
formula for V has numerator D in its intercept, put
\[
       U=M(X_j-z)/Q_V\bmod Q_P,\qquad
       Y=(M z-D)/Q_V\bmod Q_P,\qquad
       Z=X_{j-m}\bmod Q_P .
\]
Thus \(Z=U+Y\) in the cyclic group, \(z=Z_{j-m,j}\),
and \(Z=Z_{i,j-m}\). The parent residue corresponds
bijectively to \((z,U)\).

Since V determines z, (4)–(5) give
\(I(V;X_j\mid z)=o(m)\), hence \(I(Y;U\mid z)=o(m)\).
For each z the possible V map to Y with multiplicity at
most \(e^{o(m)}\). Indeed the corresponding unwrapped
integers are translates of sources for a common lift, so
distinct words give distinct integers. By (1) and the affine
formula they are in an interval of length \(e^{cm+o(m)}\),
and \(\log Q_P=cm+o(m)\).
Consequently
\[
       H(Y\mid z)=\beta m+o(m),\qquad
        \log|\operatorname{supp}(Y\mid z)|\le\beta m+o(m)       \tag{9}
\]
with the entropy an average and the support bound uniform.

At the parent and children,
\[
 \begin{split}
  H(Z_{ij})&=H(z)+H(U\mid z),\\
  H(U\mid z)&\le H(U\mid z,Y)+o(m)
              =H(Z\mid z,Y)+o(m)\le H(Z)+o(m).
 \end{split}                                                     \tag{10}
\]
The upper bound on both child ratios and the lower bound on
the parent ratio in §1 force equality in (10) in rate. In
particular
\[
      H(Z)=\rho cm+o(m),\quad
      I(Z;Y,z)=o(m),\quad I(U;Y\mid z)=o(m).                      \tag{11}
\]
This is the reason for optimizing the **trit entropy** inside
a family already extremal for multiplicity. The same argument
with any finite subdivision of a maximizing interval makes
all child ratios approach \(\rho\). To see this for general
lengths use the displayed entropy comparison (10), which
itself requires no restriction on the ratio of lengths, and
fix all new grades at once at a logarithmic cost.

Choose one value of z such that in its conditional law
\[
  H(Y)\ge\beta m-o(m),\quad
  H(Z)\le\rho cm+o(m),\quad I(Z;Y)+I(U;Y)=o(m).                 \tag{12}
\]
Indeed the first and last requirements hold on a set of
probability tending to one by (9), (11) and nonnegativity
of the losses. On that set the second is possible by the
average bound on \(H(Z\mid z)\). We use this conditional
probability law in §3.

## 3. From the entropy equality to a set of integers

Use least representatives for U and Y. Write \(i_X=-\log p_X(X)\)
for the random information of a finite-valued variable. By
(9), (12) we have, with probability tending to one,
\[
      i_Y=\beta m+o(m),\qquad
      i_{U,Y}=i_U+i_Y+o(m),\qquad
      i_{Z,Y}=i_Z+i_Y+o(m).
\]
Indeed the log likelihood ratio of a distribution to a
reference has negative tail at most \(e^{-t}\) beyond t.
Thus expected ratio log \(o(m)\) implies its absolute value
is \(o(m)\) in probability. Apply this to Y against uniform
measure on its support, and to the pairs against products of
their marginals. Since \((Z,Y)\) is a bijective recoding of
\((U,Y)\), this gives \(i_U=i_Z+o(m)\) on the same event.

For any small fixed \(\epsilon>0\), a subset of probability
bounded below has \(i_Z\le(\rho c+\epsilon)m\) by (12) and
Markov's inequality. By decreasing \(\epsilon\) sufficiently
slowly and binning \(i_U\) into unit intervals, we have an
event of probability at least \(e^{-o(m)}\) on which all
the preceding relations hold and
\[
           i_U,i_Z=R_m+o(m),\qquad 0\le R_m\le\rho c m+o(m).
\]
Consequently for the U and Y vertices used on this event,
the number of distinct pairs is at least
\(\exp(R_m+\beta m-o(m))\), the vertex counts are at most
\(\exp(R_m+o(m))\) and \(\exp(\beta m+o(m))\) respectively,
and the number of distinct **ordinary integer** sums is at
most \(2\exp(R_m+o(m))\), allowing the one possible wrap
in the cyclic sums.

Cauchy–Schwarz gives additive energy of the vertex sets
\(\mathcal U,\mathcal Y\) at least
\[
                  e^{-o(m)}|\mathcal U|\,|\mathcal Y|^2.
\]
Scale both by \(2^{-d}\) with
\(d=\lceil\log_2 Q_P\rceil\asymp m\) into \([0,1]\).
By Shmerkin's Theorem 3.2 cited above, and then scaling back,
there is a set of integers H satisfying
\[
   |H+H|\le e^{o(m)}|H|,\qquad |H|\le e^{o(m)}|\mathcal U|,
       \qquad |H\cap\mathcal Y|\ge e^{-o(m)}|\mathcal Y| .
\]
Use the theorem with a fixed small positive parameter first,
then let it decrease sufficiently slowly. Its additional set
of translates is nonempty by part (i), so its bound in (i)
does imply the displayed upper bound on \(|H|\).

Choose one word V for each residue in \(H\cap\mathcal Y\).
The unwrapped carries lie in one interval of length
\(Q_P e^{o(m)}\) as in §2. Keep one common wrap number at
a loss \(e^{o(m)}\). They now lie in a common translate of H.
So do the sources for any one sufficiently large common
positive lift of z, after adjusting that translation. These
distinct sources are for m-bit words satisfying the flat
condition on this new scale, with log size \(\beta m+o(m)\).
By (7), their translated host H satisfies (3) with m in
place of n. The minimum-ratio argument in [SUMSETS §1](SUMSETS.md)
with \(X+H\) instead of \(X-S\) gives
\(|K H|\le e^{o(m)}|H|\) for each fixed K. This proves (2).

## 4. Consequences and remaining distinction of scales

At every fixed fractional binary resolution
\(0<d<c\), the extremal sources from §3 meet
\[
               \exp\{\beta (1-d/c)m+o(m)\}
\]
cells of side \(e^{dm}\) on a regular grid of the real line.
In fact every state after \(\lfloor dm/c\rfloor\) physical
steps corresponds to an interval of sources of length
\(e^{dm+o(m)}\), by flatness and (6) of MIXTURES.
Each cell conversely gives at most \(e^{o(m)}\) such integer
states. The number of states has the indicated log size by
the upper counts for the two segments and extremality.
Thus (2) would require small additive growth even as the
real entropy accumulates at a positive rate on every fixed
fractional interval of scales.

This condition still allows long alternating bands of nearly
full and nearly zero branching of lengths \(o(m)\). For
example, among the integers below \(2^{j^2}\) retain those
whose binary expansions in each successive j-bit block have
bottom \(\lfloor p j\rfloor\) bits arbitrary and top bits zero,
with \(0<p<1\) fixed. Every fixed fractional interval of
binary positions has a fraction \(p+o(1)\) of free bits.
Yet the K-fold sumset has size at most
\((K 2^{\lfloor p j\rfloor})^j\) by summing each block before
handling carries. This example is about sets of integers only.
A further argument would have to address the actual shortcut
constraints, or derive additional local regularity for those
hypothetical families, to prove sharp flat multiplicity.
