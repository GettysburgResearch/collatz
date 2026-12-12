# A compressed mask with both short moments below the rank thresholds

**Proposed written theorem.** In the fourfold cycle setting of
[RANK_MASK](RANK_MASK.md), the diagonal alternative in its incidence
test can be removed by changing the mask. Moreover the **first
absolute moment on the actual short interval** is small for the
new mask. A close-ratio correlation, with no zero rank shift,
is still required for a cycle. This uses [two-norm compression](COMPRESS.md),
a choice of atom pairs extending the elementary centered split,
and a weighted estimate on any four separated blocks.

Let \(2^{a_i}x_{i+1}=3x_i+1\) be a primitive positive odd cycle
of period p, with \(a_i\ge1,\ s=\min x_i,\ x_i<4s\).
Consider any growing sequence satisfying
\[
                p^2\ll s\le p^{3+o(1)}.                            \tag{1}
\]
As in [RankPacking](RankPacking.md), these bounds for large
fourfold cycles follow from the written strict convexity and the
external bound \(\mu(\log_2 3)\le3\) stated in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
We have not replayed the reported formalization of that external
input. Assuming (1) directly, the proof needs no irrationality
exponent. We do use the three-place Subspace Theorem via
[SHORT_BLOCKS §§1–2](SHORT_BLOCKS.md).

Take
\[
 n=\lceil3\log_3 p\rceil,\quad Q=3^n,\quad
 K=\lfloor Q/(200p)\rfloor,\quad \Delta=Q/s ,
\]
and let
\[
 \mathcal R=\{(l,k,k')\in\mathbb Z^3:
      0<|l|<p,\ 1\le k,k'<K,\ |k-2^{l/p}k'|\le\Delta\}.
\]
There are a winding calendar on n departures and a nonnegative
mask m on \(\mathbb Z/Q\) constructed in §§1–2, with Fourier
magnitude \(W(k)=|\widehat m(k)|\), satisfying
\[
 \begin{split}
     \sum_y m(y)&\le p^{1.873},\\
      K^{-1}\sum_{1\le k<K}W(k)&\le p^{0.491},\\
      K^{-1}\sum_{1\le k<K}W(k)^2&\le p^{1.992},                  \tag{2}\\
      |\mathcal R|^{-1}\sum_{(l,k,k')\in\mathcal R}W(k)W(k')
                            &\gg p/(\log p)^3 .                  \tag{3}
 \end{split}
\]
Here and below logarithms not explicitly based are binary and
the bounds are for sufficiently large p. In particular the
independent-frequency mean of \(W(k)W(k')\) on the same interval
is at most \(p^{0.982}\). Equation (3) requires a power excess
over this value. The estimates (2) hold for every choice of
centers and every balanced calendar of the specified type.
The argument gives no contradiction for the weighted near ratios
in (3).

## 1. An additive split of the letters

Write \(\gamma=\log_2 3\) and \(e(t)=\exp(2\pi\mathrm it)\).
Use the winding calendar \(B_i=\sum_{j<i} b_j\) of RANK_MASK §1,
so \(B_i=\gamma i+O(1)\) on these n dates, with \(b_i\in\{1,2\}\)
and no adjacent ones. Pair each winding one with the next date
if available. For a letter at i of length \(l_i\) use
\[
                 d_i=3^{n-i-l_i}2^{B_i-B_n}\pmod Q .
\]
An endpoint lift \(Y\in[2s,4s)\) coming from this calendar satisfies
\[
         Y\equiv y_*+\sum_i d_i z_i\pmod Q,\qquad
           z_i\in D_1=\{0,1\}\text{ or }D_2=\{0,2,5\}.             \tag{4}
\]
The sum is over letter starts. Here \(y_*\) is the contribution
of the all-one tag word. The two variable alphabets follow by
writing the tag \(c=Y/x\) as \(1+w\), and using \(00,01,11\)
for the two bits in a pair. The proportions of singles and pairs
per date are \(2\gamma-3+O(1/n)\) and \(2-\gamma+O(1/n)\).

At each letter choose a center c in D and order the other symbols
arbitrarily. Relabel by subtracting c. Write A for the first
nonzero label and B for the second when present. Here c denotes
only a center, and B without a subscript only a relabeled symbol.
For the centered target Z choose random \(X,Y\) with \(X+Y=Z\).
The table gives unordered outcomes. At an unequal outcome use
the two orders with equal probability.

| Letter | Z | Outcomes and probabilities |
|---|---|---|
| single | 0 | \((0,0)\) with \(24/25\), \((A,-A)\) with \(1/25\) |
| single | A | \((0,A)\) with 1 |
| pair | 0 | \((0,0)\) with \(249/250\), \((A-B,B-A)\) with \(1/250\) |
| pair | A | \((0,A)\) with \(19/20\), \((A-B,B)\) with \(1/20\) |
| pair | B | \((0,B)\) with \(19/20\), \((B-A,A)\) with \(1/20\) |

With Z uniform on its labels, X and Y have the same law q.
The atom alphabets, probabilities and weights u for a later bound
are as follows, in matching order.
\[
\begin{array}{c|c|c|c}
 l &\text{atom alphabet}&q_l&u_l\\ \hline
 1&(-A,0,A)&(1/100,73/100,26/100)&(.016,1,.393)\\
 2&(0,A,B,A-B,B-A)&(973/1500,1/6,1/6,.009,.009)&
                                      (1,1/3,1/3,.028,.028)
\end{array}
\]
All decimals are exact. The atoms at each letter are distinct
modulo \(3^l\), in every center and order. For the pair this
follows from the distinct residues of \(0,\pm2,\pm3,\pm5\)
modulo nine. Consequently atom words map injectively to
\(\sum_i d_i X_i\bmod Q\) by reading the last letter first.

Write \(h_l=H(q_l)\), \(t_l=H(X\mid Z)\) with the uniform
label and the ordered draw just described. For any letter costs
f use
\[
               [f]=\frac{(2\gamma-3)f_1+(2-\gamma)f_2}{\gamma}.
\]
In particular \(\sum_i t_{l_i}=[t]\log Q+O(1)\).
The numerical inequalities used first are
\[
              3([h]-[t])<0.491,\qquad
              3(2[h]-[t])<1.873.                                 \tag{5}
\]
The complete rational verification is given in §6.

## 2. The mask and the short first moment

Keep atom words whose empirical symbol counts on singles and on
pairs differ from the respective expected counts under q by at
most \(n^{3/4}\) in each coordinate. Here symbols refer to their
roles in the table, even when the centers differ. At the residue
of each such word put mass
\[
                          2^{-\sum_i t_{l_i}/2+n^{4/5}},
\]
forming a function a. There are at most \(Q^{[h]+o(1)}\) such
words, for instance by their probabilities under independent q.

For any fixed target word in (4), choose independent uniform
orderings of each D, including its center. Then the relabeled
target roles are independent uniforms. With the ordered draws
of §1, both atom words are retained with probability \(1-o(1)\).
Also the negative log conditional probability of this pair of
words given those orderings is within \(n^{3/4}\) of
\(\sum_i t_{l_i}\), with probability \(1-o(1)\). Both claims
follow by Chebyshev since all the summands are independent
across letters and bounded. Consequently for all but \(o(1)\)
of the orderings in probability, at least half the conditional
mass is on such retained pairs. For these orderings the convolution
\(a*a\) has mass at least one at the centered target residue,
by the bound on the individual pair probabilities and the
definition of a.

Partition the residues \(0,\ldots,Q-1\) into consecutive bins of
width p, shortening the final bin if needed. At the left end of
each bin put mass
\[
                         b_C=\left(\sum_{x\in C}a(x)^2\right)^{1/2}
\]
and write b for this function on the circle. Use as m the
convolution \(b*b\) translated by \(y_*+\sum_i d_i c_i\),
where the \(c_i\) here are the chosen centers. Every target
having the preceding unit-mass property receives total m-mass
at least one within circular distance \(2p\). Indeed the
pairs representing a fixed exact sum form a matching. On each
bin pair C,D their total contribution is bounded by \(b_C b_D\)
by Cauchy. Sum over all relevant bin pairs. This is the
compression argument of [COMPRESS](COMPRESS.md).

We have \(\sum b_C\le\sum a\) and \(\sum b_C^2=\sum a^2\).
The mass bound follows from (5). With the unnormalized Fourier
transform, \(W(k)=|\widehat b(k)|^2\). On **any** interval of
K integer frequencies,
\[
 \begin{split}
 K^{-1}\sum W(k)&\ll \sum_C b_C^2,\\
 K^{-1}\sum W(k)^2&\ll
       \sum_{\substack{x_1,\ldots,x_4\bmod Q\\
             |x_1+x_2-x_3-x_4|_Q\le 110p}}
                     a(x_1)a(x_2)a(x_3)a(x_4),                    \tag{6}
 \end{split}
\]
where \(|\cdot|_Q\) is centered distance modulo Q. To see both
bounds, dominate the interval by a constant times the squared
sinc \(\psi((k-v)/K)\) of SHORT_BLOCKS §3 at the interval
center v. Summation over all integer k against one harmonic
has size \(O(K)\) and vanishes for centered distance greater
than \(Q/(2K)\), by the Fourier support there. For the first
line expand in b. Each bin representative has only \(O(1)\)
others within this distance, and \(2uv\le u^2+v^2\) suffices.
For the second line expand in four copies of b and bound each
\(b_C\) by the sum of a on C. Expanding the sums changes the
distance bound by at most \(4p\), covered by the displayed
constant for large p. The first line and (5) prove the first
moment in (2).

## 3. A weighted estimate for short residues

Here is the general estimate used on the right of (6). At each
letter start i take a nonnegative, symmetric weight \(w_i(d)\)
on integer digits d of bounded size, from a fixed finite list
of such weights. Let \(m_i=3^{l_i}\) and set
\[
 \omega_i(r)=\sum_{d\equiv r\bmod m_i}w_i(d),\qquad
 \mathcal M_i(v)=
    \sum_{r_1+r_2=r_3+r_4\bmod m_i}\prod_{j=1}^4 \omega_i(r_j)^v .
\]
For any fixed \(C>0\) we claim
\[
 \sum_{\substack{(d^{*}_i)_i\\|\sum_i d_i d^{*}_i|_Q\le Cp}}
              \prod_i w_i(d^{*}_i)
       \ \le\ Q^{o(1)}\prod_i \mathcal M_i(9/4)^{1/9}.             \tag{7}
\]
Here \(d_i\) are the multipliers of (4), and asterisks mark
the variable digit choices. Zero weights are allowed.

First choose independent random representatives \(D_i(r)\) of
each residue r with probabilities \(w_i(d)/\omega_i(r)\)
within its class. At zero weight use any bounded representative.
For a fixed table of choices every residue y modulo Q has one
word of representatives with sum y, by successive reduction as
for the atoms. Write \(r_i(y)\) for the corresponding residues.
Then the left side of (7) is exactly the expectation of
\[
                 \sum_{|y|_Q\le Cp}\prod_i\omega_i(r_i(y)).       \tag{8}
\]
Indeed a digit word with positive product is selected with
probability \(\prod_i w_i(d^{*}_i)/\omega_i(r_i)\).
This avoids any assumption of uniqueness for the original digits.

Fix a table. Take a rational \(\theta=4k/D\) slightly larger
than \(4/9\) and below one. Partition the letters cyclically into
D consecutive groups of date lengths \(n/D+O(1)\), with cuts
only between letters. Take all D cyclic rotations of a selection
of four successive groups of k groups each, marking the four
parts separately as \(S_1,\ldots,S_4\). Each part consists of
at most two ordinary intervals. Every letter is selected in a
fraction \(\theta\) of rotations. By Hölder, (8) is bounded by the
geometric mean, over rotations, of
\[
                \sum_{|y|_Q\le Cp}
                    \prod_{i\ \mathrm{selected}}
                                \omega_i(r_i(y))^{1/\theta}.     \tag{9}
\]

For a fixed rotation, bound (9) by convolution on \(\mathbb Z/Q\).
For each \(S_j\) take the measure of its digit sums with weights
\(\omega_i(r)^{1/\theta}\) on representatives \(D_i(r)\).
For each gap of unselected letters use an auxiliary measure,
described next, and also use one for \(-y\). These auxiliary
measures have nonnegative Fourier transforms.

For an ordinary interval of dates \([t,t+g)\) define its integer
carry for date errors \(e_i\) to be
\[
             C_{t,g}=\sum_{a=0}^{g-1}
                        3^{g-1-a}2^{B_{t+a}-B_t} e_{t+a}.
\]
Its contribution to the final sum is
\(3^{n-t-g}2^{B_t-B_n} C_{t,g}\). Letter digits are realizable
by bounded date errors. On a pair the two coefficients in its
carry are 3 and 2, which are coprime. By balance the carry is
\(O(n3^g)\) on any gap. For each gap use all integer carries
with symmetric triangular weights supported on
\([-R,R]\), with R a sufficiently large integer multiple, up
to rounding, of \(n3^g\). Thus every needed carry gets weight
at least \(1/2\). For \(-y\) use the same construction with
\(R\ge 2Cp\) and \(R=O(p)\). Explicitly the weights are
\((1-|u|/(R+1))_+\), the autocorrelation of an interval divided
by its length. Pushing them to the group by the indicated
multipliers preserves nonnegativity of the Fourier transforms.
The convolution at zero now dominates (9) up to a fixed factor,
since each distinct y uses a different indexed term for \(-y\).

By Fourier inversion and Hölder with exponent four on the
nonnegative auxiliary Fourier weight, this convolution is at
most the geometric mean of the four corresponding fourth
moments. Each moment uses two positive and two negative copies
of a single part \(S_j\) and all the auxiliary measures.
We next show that each such moment is bounded by
\[
                         Q^{o(1)}
                 \prod_{i\in S_j} \mathcal M_i(1/\theta).        \tag{10}
\]

In a contributing term the other three parts are absent.
Their combined length is \(3kn/D+O(1)>n/3+c_\theta n\)
for some fixed \(c_\theta>0\) and all sufficiently large n.
The gap carries of the auxiliary measures can be written with
date errors bounded by \(O(n)\). In fact, for a prescribed
integer carry of size \(O(n3^g)\), choose the first \(g-1\)
digits successively modulo the next \(2^{b_i}\), with digits
between 0 and 3, using invertibility of the powers of three.
The final coefficient is \(2^{B_{t+g-1}-B_t}\asymp 3^{g-1}\),
and the remaining required digit is therefore \(O(n)\).
All other used digits are bounded. Thus the terminal residue y,
of magnitude \(O(p)=O(Q^{1/3})\), is made from a bounded number
of intervals with at least \(n/3+c_\theta n\) positions unused.
[SHORT_BLOCKS §2, (6)](SHORT_BLOCKS.md) gives
\(|y|=n^{O(1)}\), allowing a change of the constant in this bound.
The same calculation there recovers integer states throughout by
backward iteration, now all of magnitude \(n^{O(1)}\) by balance.
Hence there are only polynomially many possibilities for all
the states at the bounded number of boundaries of the gaps and
used intervals. They fix y, all gap carries, and the combined
carry of the four copies on each ordinary interval in the chosen
part.

For a fixed combined carry use its last letter first. Reduction
modulo \(m_i\) specifies the signed sum of the four residues
up to multiplication by a known unit. At every prescribed result
the sum of weights is at most \(\mathcal M_i(1/\theta)\), by
Cauchy on two copies of the pair-sum histogram. After making a
choice subtract that letter and divide by \(m_i\). Multiplying
the bounds gives (10). This is the fourth moment step of
[AXES §2](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md)
with separated intervals and possibly nonunique original digits.

Combining (9) and (10) and averaging the rotations gives
\(Q^{o(1)}\prod_i\mathcal M_i(1/\theta)^{\theta/4}\).
For every fixed \(\theta>4/9\) of the stated form this holds
uniformly over the representative tables. Let \(\theta\)
decrease to \(4/9\), using continuity on the finite list of
letter weights. Identically zero weights make the result
immediate. This proves (7) by (8).

## 4. Applying the weighted estimate

At letter i take
\[
                w_i=u_i*u_i*\widetilde u_i*\widetilde u_i
\]
on the integers, with the weights of §1 at the actual atom
symbols, and \(\widetilde u_i(d)=u_i(-d)\).
Write \(\langle q_l,\log u_l\rangle\) for the mean of the log
weight under the atom law. For every retained atom word,
\[
          \prod_i u_i(X_i)
             =2^{\sum_i\langle q_{l_i},\log u_{l_i}\rangle+o(n)}
\]
uniformly. Use this equality on the four words in (6), then
sum without the empirical count restrictions after inserting
the weights. Equation (7) applies, so the second moment on
the short interval is at most
\[
  2^{o(n)}\prod_i
      2^{-2t_{l_i}-4\langle q_{l_i},\log u_{l_i}\rangle}
                               \mathcal M_i(9/4)^{1/9} .
\]
For a letter of length l define the cost
\[
   J_l=\max_{\text{center and order}}
       \left(\tfrac13\log\mathcal M_i(9/4)
              -12\langle q_l,\log u_l\rangle-6t_l\right).
\]
The displayed upper bound is \(p^{[J]+o(1)}\), and §6 checks
\[
                              [J]<1.992 .                          \tag{11}
\]
This proves all of (2).

## 5. The remaining near-ratio test

We give the reduction so that its use of the coarse mask and
the case \(\Delta\ge1\) are explicit. As in RANK_MASK §1, there
is a calendar for at least \(p/(n+1)\) endpoint ranks. Apply
the random ordering argument of §2 by averaging over these
ranks, fixing one ordering with the unit-mass property at
at least half of them. Write I for the retained rank set.
By the rank approximation in that note, for every \(r\in I\),
\[
                    |Y_r-2s\,2^{r/p}|\le4p .
\]
Let \(F_K(t)=K^{-1}|\sum_{j<K}e(jt)|^2\). Set
\[
      f(x)=\frac2K\sum_{y\bmod Q}m(y) F_K((x-y)/Q),\qquad
      g(v)=p^{-1}\sum_{r=0}^{p-1} f(v2^{r/p}).
\]
Then \(f\ge1\) within distance \(6p\) of a retained endpoint.
Indeed at least one unit of mass is within distance \(8p\)
of the query and \(8pK/Q<1/8\). Its constant term is
\(m_0=2\sum m/K=o(1/n)\) by (2).

On the intervals of radius p around \(2s\,2^{j/p}\), \(|j|<p\),
the term indexed r in g is at least \(1/p\) if \(r+j\in I\).
These intervals have bounded overlap by (1) and the grid spacing.
The counts of such terms sum to \(p|I|\) over j and are each
at most \(|I|\). Thus on \(\gg p\) of the intervals
\(g-m_0\gg1/n\). Testing the square against the squared sinc
\(\varphi(v/s)\) of RANK_MASK §2 gives
\[
       \int |g(v)-m_0|^2\varphi(v/s)\,\frac{dv}{s}
                                    \gg p^2/(s n^2).
\]
By compact Fourier support the contributing frequency pairs
must have \(|k2^{r/p}-k'2^{r'/p}|\le Q/(16s)\).
Taking absolute values of the frequencies only relaxes this
necessary condition, so opposite signs cause at most a constant
factor also when \(\Delta\ge1\). Each difference of ranks arises
at most p times. By the Fejér coefficients the integral is
\[
 \ll \frac{1}{p K^2}
      \left((1+\Delta)\sum_{1\le k<K}W(k)^2+
                  \sum_{(l,k,k')\in\mathcal R}W(k)W(k')\right).
\]
For the first term, with rank difference zero, use
\(2uv\le u^2+v^2\) for the \(O(1+\Delta)\) neighbors of each k.
By (2) it contributes \(o(p^2/(s n^2))\), since
\(K\asymp Q/p\) and \(1+1/\Delta\le p^{o(1)}\).
The sum over \(\mathcal R\) must therefore be
\(\gg p^2 K\Delta/n^2\).
For \(\Delta\ge1\), the elementary count
\(|\mathcal R|\ll p K\Delta\) suffices. For \(\Delta<1\)
use the lattice upper bound of RANK_MASK §3,
\(|\mathcal R|\ll p K\Delta\log p\). Its proof needs only
\(K\Delta\gg1\) and \(p\Delta^2\gg1\) in this range, both
following from (1). This proves (3).

## 6. Finite verification

[test_pair_coupling.py](test_pair_coupling.py) verifies (5) and
(11) using exact rational bounds for all two and six possible
orientations. It builds the ordered tables directly. The predicted
distribution q and distinctness modulo the letter modulus are
tested for each orientation. To bound \(\mathcal M_i(9/4)\)
it forms the cyclic convolution giving \(\omega_i\), rounds
each fourth root upwards by integer square roots checked by
fourth powers, and sums the squares of the pair convolution.
All logarithms are enclosed by reducing to \([1,2]\) and using
the first 13 terms of the atanh series with a geometric tail.
The certified upper bounds, rounded up again, are \(0.490866\),
\(1.872555\) and \(1.991154\) respectively. Run `python -OB test_pair_coupling.py`.

[PairCoupling.lean](PairCoupling.lean) checks the product-table
change of weights word by word, the shifted histogram inequality,
the triangle and gap digit arithmetic, and the limiting power
comparisons. Under Lean 4.36.0 with Mathlib and warnings as
errors, the reported axioms are only the standard logical ones.
See [Compress.lean](Compress.lean) for the separate bin matching
lemma. The entropy, Fourier and Subspace Theorem arguments here
are written proofs.
