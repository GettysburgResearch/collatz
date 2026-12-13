# A restriction on equality in the flat multiplicity bound

**Proposed written theorem.** This gives an obstruction to the
second branch of [BINARY](BINARY.md) being sharp. It also gives
a ternary version of the recovery result of
[JOINT](../curves/JOINT.md) with a separate budget at each cut.

Use binary logarithms and write \(h\) for binary entropy in bits.
Set \(\gamma=\log_2 3\) and take
\[
       1/2<r<1/\gamma,\qquad \rho=3^{-r}<r,\qquad
       p=(1-r)/(1-\rho),\qquad \tau=\gamma r .
\]
Both p and \(\tau\) are strictly between zero and one.
In particular \(\rho>1/2\).
The claim is conditional on equality
\[
 \frac{\beta(r)}{\ln 2}
              =(1-r)\log_2(1/(3^r-1))=p[h(\rho)-\tau] .           \tag{1}
\]
Here \(\beta\) is still defined in natural units in BINARY.

If (1) holds, there is a sequence of binary masks
\(A\subset[0,n)\) at lengths tending to infinity with the following
properties. Write \(A(I)=|A\cap I|\), and use \(P\preceq I\)
for a prefix including the empty and full prefixes.

* The mask consists of \(o(n)\) runs, with
  \(A([0,j))=p j+o(n)\) uniformly in j.
* Take **any** partitions into \(o(n)\) contiguous nonempty blocks B.
  For every fixed positive integer J, put
  \[
  \begin{split}
   K_J(B)&=\min_{U}\big\{|(A\cap B)\setminus U|+
                                      \gamma|U\setminus A|\big\},\\
   E(B)&=\max_{P\preceq B}\{A(P)-p|P|\}.
  \end{split}
  \]
  The minimum uses unions U of at most J intervals inside B, with
  the empty union allowed. Then
  \[
   \boxed{\displaystyle
     \liminf\frac1n\sum_B\left[K_J(B)
                   +(1+\gamma(1-\rho)) E(B)\right]
                    \ge\min(p,\tau)-p\tau>0 .}                   \tag{2}
  \]

Thus the activation schedules arising in the proof cannot be
uniform alternations of long runs of the prescribed proportions.
For example, suppose the mask repeats \(a_n\) active dates and
\(b_n\) inactive dates in order, up to edits on \(o(n)\) dates,
where \(a_n+b_n\to\infty\), \(a_n+b_n=o(n)\) and
\(a_n/(a_n+b_n)\to p\). Use J periods per block, ignoring the last
incomplete block. Then \(\sum K_J=o(n)\), and
\(\limsup\sum E/n\le1/J\), which contradicts (2) for sufficiently
large fixed J. More generally (2) tests approximations by runs
on arbitrary, possibly very different, block lengths. It leaves
open schedules with variation over many scales.

## 1. Recovery from trits at nested precisions

Here is the arithmetic input. Work in one block of length m with q
ones. Consider J disjoint pieces of lengths \(l_i\) beginning at
\(s_i\) in physical order. Fix integer grades through their ends
\(0\le r_1\le\cdots\le r_J\le q\). Nothing in the argument requires
these grades to be distinct. For arbitrary integer lists \(D_i\)
with diameters at most \(2^{d_i+o(m)}\), take
\(0\le u_i\le\min(d_i,l_i)\) and put
\[
      M=\max\left(0,\ \max_{1\le j\le J}
                   \left\{\sum_{i\le j}u_i-\gamma r_j\right\}\right).
\]
Assume q and the bounds \(d_i\) are \(O(m)\). The number of distinct
vectors \((D_i)_i\) above any one value of
\[
             \sum_i 2^{s_i}3^{q-r_i}D_i\bmod 3^q
\]
is at most
\[
                         2^{\sum_i(d_i-u_i)+M+o(m)} .            \tag{3}
\]
The error is uniform for fixed J and the indicated bounds.

To see this, reduce the widths \(u_i\) by a total M, taking
the reductions in order from the left. The resulting \(v_i\)
satisfy \(\sum_{i\le j}v_i\le\gamma r_j\) at every j.
Bin the integers in each list into intervals of length
\(2^{(v_i-\epsilon m)_+}\), where \(\epsilon>0\) is fixed.
Within the bins suppose two vectors give the same observation.
Let I be the nonempty support of their differences and define
\[
             T_i=2^{s_i}3^{q-r_i}\Delta D_i,\quad i\in I.
\]
Then \(3^q\) divides \(\sum_{i\in I}T_i\). Each changed
coordinate has \(v_i>\epsilon m\). At infinity and 2 use the
coordinate forms, and at 3 replace the last coordinate j in I
by the sum. These are fixed independent forms in dimension
\(|I|\), after taking a subsequence with fixed I. Their product
of local absolute values is at most
\[
                2^{\sum_{i\in I}(v_i-\epsilon m)-\gamma r_j}
                 \le 2^{-\epsilon m}.
\]
Indeed \(|T_i|_\infty|T_i|_2\le
3^{q-r_i}|\Delta D_i|\), and all but the last ternary
factor cancel those powers of three.

Dimension one is impossible by the integer product formula.
In higher dimension use the rational Subspace Theorem as stated
and reduced to integer vectors in JOINT §2, citing
[Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
The coordinates are bounded by \(2^{O(m)}\). Thus if these
collisions occur for arbitrarily large m, a fixed nontrivial
integer relation holds on a subsequence. Take its **earliest**
nonzero coefficient a on \(T_i\). All later terms are divisible
by \(2^{s_i+l_i}\), so \(2^{l_i}\mid a\Delta D_i\), impossible
for fixed a since \(|\Delta D_i|<2^{l_i-\epsilon m}\).
The bins cost \(\sum_i(d_i-v_i)+J\epsilon m+o(m)\) bits.
Letting \(\epsilon\) decrease proves (3).
This proof works for sums of any fixed number of independent
or dependent numerator choices by using their integer sums
as the lists.

## 2. What equality implies in BINARY

Use the construction through (9) of BINARY and write n for
the length there called m. The strict maximum in the last
optimization of BINARY and equality (1) force its parameter
p to be the p above and its raw word entropy per bit to be
\(p h(\rho)\). We obtain sets of flat words W, each of a
single grade q, with
\[
   \log |\mathcal W|=p h(\rho)n+o(n),\qquad
   \log |K\mathcal D|\le p n+o(n),
              \quad \mathcal D=\{D(W):W\in\mathcal W\} .          \tag{4}
\]
Here and below K is any fixed positive integer and the
sumset in (4) is in the ordinary integers.

We need also the stronger projected bound
\[
              \log |K\mathcal D\bmod3^q|\le p\tau n+o(n).        \tag{5}
\]
For this use the set \(\mathcal A\) of trits of I in
BINARY (8). It has size \(2^{pn+o(n)}\) and all fixed-order
sumsets have at most that exponential rate. Its projection
modulo \(3^q\) consists of trits of the final word V there,
so has size at most \(2^{p\tau n+o(n)}\), by regularity,
(3) and the linear profile there. In particular some fiber
has size at least \(2^{pn-p\tau n-o(n)}\). Adding that fiber
to one representative of each projected residue of
\(K\mathcal A\) gives disjoint translates inside
\((K+1)\mathcal A\). This proves the projected bound for
\(\mathcal A\), and hence (5) by the formula for \(D(V)\)
in BINARY §4. All these uses involve the same fixed cuts
and diagonal choices as there.

Choose W uniformly on the set in (4). For the conditional
one probabilities \(x_i\) of BINARY §5 put
\(t_i=\mathbb E\min(x_i,1-x_i)\). By (10) there, choose
thresholds decreasing to zero slowly enough that
\(A=\{i:t_i\text{ is at least the threshold}\}\)
has size at most \(pn+o(n)\). The sum of the conditional
entropies off A is \(o(n)\). With \(1-r=p(1-\rho)\)
the overall proportion of zeros, equality in the entropy
bound of BINARY forces
\[
    |A|=pn+o(n),\qquad
    \sum_{i\notin A}\Pr(W_i=0)=o(n),\qquad
    \sum_{i\in A}\mathbb E(x_i-\rho)^2=o(n).                     \tag{6}
\]
Indeed the bound \(f h(\min(1/2,(1-r)/f))\) increases
strictly with f in a neighborhood below p. At f equal
to p there is strict loss if a positive fraction of the
zeros is outside A, since \(1-\rho<1/2\). The last
conclusion follows from strict concavity with
\(h''\le-4/\ln2\).

The same estimates show that the mask has \(o(n)\) runs.
For two independent collections of K copies take the sum
of the first K numerators plus **twice** the sum of the
other K. This takes values in \(3K\mathcal D\).
At bit i, condition on all individual earlier bits of the
first K words and all bits strictly before \(i-1\) of the
other K, with the second term absent at bit zero.
This fixes all lower digits of the sum. The current
digit is an XOR up to a known flip. If \(i\in A\) or
\(i-1\in A\), its entropy with that conditioning is at
least \(1-(2\rho-1)^K\) up to errors summing to \(o(n)\),
by (6), independence between copies and
\(h(x)\ge1-|1-2x|\). Summing and using (4), then sending
K to infinity, gives \(|(A+1)\setminus A|=o(n)\).
Finally flatness and (6) give \(A([0,j))=p j+o(n)\)
uniformly, by taking the expected odd count on each prefix.

## 3. Computing the capacity of a partition

Fix a sequence of partitions as in the theorem and choose the
minimizing unions U. Divide each B into the chosen intervals
and the intervening gaps, including the end gaps. There are
\(o(n)\) pieces in total. In the next steps we may restrict
\(\mathcal W\) at a cost \(2^{o(n)}\) in size. This preserves
both upper bounds (4), (5).

First fix the bits off A. By (6) one may keep words with only
\(o(n)\) zeros there, and there are \(2^{o(n)}\) such
patterns. Next fix the grade of each piece. The total cost
in bits is \(o(n)\) by summing \(\log(l+1)\) over the piece
lengths l and using concavity.

For a piece I let \(\Delta_I\) be the maximum over prefixes P
of the absolute discrepancy of the one count from
\[
                    \rho A(P)+|P\setminus A|.
\]
We can ensure that \(\sum_I\Delta_I=o(n)\) uniformly by a
further restriction. To verify this, use the product reference
with independent Bernoulli-\(\rho\) choices on A and the
already fixed bits elsewhere. Every retained word has the same
reference probability \(2^{-p h(\rho)n+o(n)}\), by (6) and
the total grade. Hence under the uniform retained law the
relative entropy to the reference is \(o(n)\).
By its chain rule the conditional one probabilities on A in
any fixed reveal order satisfy the last estimate of (6).
For the physical order, the expected sum of the absolute
bias errors on A is therefore \(o(n)\). The centered
martingale increments on each piece have expected maximum
absolute partial sum at most \(2\sqrt l\) by the \(L^2\)
maximal inequality. Their total is again \(o(n)\).
There are only \(o(n)\) exceptional fixed zero bits off A.
This proves \(\mathbb E\sum_I\Delta_I=o(n)\).
Keep words with the asserted bound and fix the ceilings of
these discrepancies, again at logarithmic cost per piece.
The resulting law still has relative entropy \(o(n)\)
against that same reference.

For one chosen piece I of length l, the formula for the
numerator gives the upper bound
\[
  \log_2(1+D_I)
      \le l+\max_{S\text{ suffix of }I}
              (\gamma Q(S)-|S|)+O(\log(l+1)),
\]
where \(Q(S)\) counts ones in S. Since \(\gamma\rho<1\),
a diameter bound for sums of K numerators is \(2^{d_I}\) with
\[
   d_I=l+(\gamma-1)|I\setminus A|
          +2\gamma\lceil\Delta_I\rceil+O_K(\log(l+1)).
\]
Take the constant in the last term sufficiently large and
positive. Use \(u_I=A(I)\) in (3).
On each B the loss M there is bounded by
\[
 \begin{split}
    M_B
      &\le\max_{P\preceq B}\{A(P)-\gamma Q(P)\}\\
      &\le (p-\tau)_+ |B|+
            (1+\gamma(1-\rho)) E(B)+\gamma\sum_{I\subset B}
                                                    \lceil\Delta_I\rceil .
 \end{split}                                                       \tag{7}
\]
Here the first maximum may be over all prefixes of any one
retained word, since the grades at the piece boundaries are
fixed. The sum in the last line includes the gaps.

## 4. Paying the losses jointly

Use K independent copies under the last retained law. Reveal
all their bits in the gaps, and let \(\mathcal G\) denote
this information. For each chosen I let \(S_I\) be the
ordinary sum of their K local numerators on I. We have
\[
 H((S_I)_I\mid\mathcal G)
    \ \ge\ [1-(2\rho-1)^K]\sum_{I\text{ chosen}} A(I)-o(n).       \tag{8}
\]
Indeed in the raw word reveal order with gaps first, followed
by the chosen intervals in order, the same relative entropy
estimate applies. For the low l bits of each sum on each
chosen interval I, condition on all individual earlier bits
in that order, also conditioning on the fixed bits off A.
They determine all the earlier sum digits, since the grades
are fixed. The XOR estimate of §2 applies on each active date,
giving (8) by the chain rule.

Given \(\mathcal G\) and the sum of the full numerators modulo
\(3^q\), decode the blocks starting from the right. In B,
the observation, with the already decoded contributions
subtracted, gives the sum of the local numerators of B
modulo \(3^{q_B}\), where \(q_B\) is its grade. Indeed one
divides out the later power of three and removes a common
unit power of two. The known gaps can now be subtracted
in B. Formula (3) bounds the log number of choices of
its vector of \(S_I\)'s by
\(\sum_{I\text{ chosen in }B}(d_I-u_I)+M_B+o(|B|)\).
Every such choice also determines the ordinary numerator sum
of B, as needed at the next step. The total error is \(o(n)\),
since J and K are fixed and the bounded-size blocks have
total length \(o(n)\). Thus by (5)
\[
 H((S_I)_I\mid\mathcal G)
    \ \le\ p\tau n+\gamma\!\!\sum_{I\text{ chosen}} |I\setminus A|
                          +\sum_B M_B+o(n).                       \tag{9}
\]
The gap data need not be given any entropy price here. They
are conditioned upon on both sides.

Combine (7)–(9), using \(\sum_I A(I)\) on the chosen pieces
equal to \(pn+o(n)\) minus the number of missed active dates.
Send n to infinity before K. Moving the missed dates and
the included inactive dates to the same side gives (2),
since \(p-(p-\tau)_+=\min(p,\tau)\).

The stronger test obtained by keeping the first line of (7)
is sometimes useful. In particular, if every chosen interval
is wholly active and the chosen intervals cover all but
\(o(n)\) active dates, then for the given partitions
\[
      \liminf\frac1n\sum_B\max_{P\preceq B}
          \big[(1+\gamma(1-\rho)) A(P)-\gamma |P|\big]
                                  \ \ge\ p(1-\tau).               \tag{10}
\]
The inequalities are necessary conditions. They do not show
that all masks are impossible.

[RunCapacity.lean](RunCapacity.lean) checks the prefix trimming
inequality over rational widths, the arithmetic exclusion of the
earliest nonzero coefficient and the identity in (7).
[check_runs.py](check_runs.py) tests the finite mask optimization,
prefix budgets and removal of blocks from the right. Neither check
formalizes the entropy limits or the Subspace Theorem.
