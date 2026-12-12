# A random clock obstruction with finite causal relative entropy

This strengthens [GEOMETRIC](GEOMETRIC.md) by retaining the average
over the count sequence r in (3). In addition to all the properties
of the final infinite-measure obstruction there, one can require
\[
 \int D_{\rm KL}\!\left(
    \mathcal L_\nu(r_0\mid (D_i)_{i\in\mathbb Z},
          (r_i)_{i<0},(x_i)_{i\le0})
         \ \middle\Vert\  \pi_{D_0}\right)\,d\nu<\infty,              \tag{1}
\]
where \(\pi_D\) is the original conditional block-count distribution
on \(\{D-1,D\}\). Both probabilities are uniformly positive. The
conditional laws in (1) are evaluated at the observed history.
The full two-sided sequence of r is still included when asserting
positive conditional next-carry entropy. We use natural logarithms.

## 1. Online forecasts

Use the traversal ordering of [VARIABLE](VARIABLE.md), starting
from a fixed known phase. Fix the entire iid environment D but
allow an arbitrary joint law of r and e along the path, obeying
\(0\le r_i\le D_i\). At each step reveal the count first and
the carry second. Let \(\sigma_i\) be the surprise of the carry
given everything revealed before it, including its current
count. **All the conclusions of VARIABLE still apply to this
causal surprise and its conditional entropy.**

The growth and deterministic estimates of VARIABLE are
unchanged. In its entropy estimates the variables \(l_i,T_i,m_i\)
are all known before the carry is revealed. We need only verify
the interval forecast bound [VISIT (3)](VISIT.md), since the
remaining argument of that note only uses this estimate and D.

Condition on the past at the start of J. In this paragraph use
chronological indices \(0,\ldots,h-1\) for J. Write
\(q_i=\sum_{s<i}r_s,\ P=2^t\), and
\[
       w_i=3^{q_i}x_i-P^i x_0\in\mathbb Z .
\]
Knowledge of \(w_h\) suffices to predict the carries in J as
the counts are revealed. Indeed
\[
                P^{h-i} w_i\equiv w_h\pmod{3^{q_i}} .
\]
This determines \(w_i\) given \(q_i,x_0\) by coprimality
and the centered half-open convention, and thus determines
\(x_i\). In particular the actual carry is known at the step
where its count is revealed. With data C determining \(w_h\),
the sum of expected carry surprises over J is at most the entropy
of C. At each step the carry entropy given the history equals its
information about C, and the count revelations use nonnegative
additional information in the chain rule. The same holds starting
at any intermediate history.

Let I be the following forecast interval of length L as in VISIT.
When it is nonempty in carries, one can specify \(w_h\) for
\(O_t(\log(2+L))\) bits per nonzero carry of I. Give \(q_h\)
and the positions, symbols and preceding cumulative counts in
I of each nonzero carry, with an end marker. These data specify
the partial sum for \(x_h\) coming from I by iterating the
recurrence backwards. The omitted tail has absolute value at
most \(\frac12\exp(-\sum_I a(D_i))\), which times \(3^{q_h}\)
is strictly less than \(1/2\) by the growth test, using
\(C_0=t\log3+1\) and \(h\ge1\). Hence rounding specifies \(w_h\).

When I is empty in carries the same rounding gives a **single**
integer \(w_h^*\) nearest to \(-P^h x_0\), independent of the
counts. Use a fixed tie rule. The associated predictions in J
are sequential functions of the revealed counts, using any
fixed symbol if a prefix is illegal. A first mismatch forces
I nonempty. Before that mismatch, at a history with predicted
symbol probability p, the expected surprise on continuing to
match is \(-p\log p\le1-p\), using zero at \(p=0\).
Thus the sum of expected charges on matching steps before any
mismatch is at most the probability of ever mismatching. A
first mismatch costs at most K in the truncated bound. After
it, condition through that revelation. The conditional expected
remaining charges are bounded by the expected length of the
nonempty code just given (times the fixed log conversion), by
the conditional information argument above. Averaging gives
VISIT (3), even without its lower surprise cutoff. This proves
the asserted extension.

## 2. The Gibbs law and the causal entropy budget

In GEOMETRIC, unbounded smoothed squared norms imply unbounded
**averages** of the partition sums in (3) there, for a D in the
full-measure set where the required iid estimates hold. At each
selected length remove the trivial path of averaged weight one
and use the normalized joint law of r and circle paths with
weights (3), including the product prior on r. The y path and r
determine the projected carries and conversely r and the carries
determine the y path from zero.

Use the notation \(S,B_n,c_r,\eta\) in GEOMETRIC, with S the
entropy of the carries given **all** counts. Write \(S'\) for
the sum of expected causal carry surprises of Section 1. Put
\[
 \begin{split}
 L &= D_{\rm KL}(\mathcal L(r)\Vert\textstyle\prod_i\pi_{D_i}),\\
 L'&=\sum_i\mathbb E D_{\rm KL}
    (\mathcal L(r_i\mid\text{earlier counts and carries})
                                                \Vert\pi_{D_i}).
 \end{split}
\]
Then for the averaged nontrivial partition sum Z,
\[
 S'-L'=S-L=\log Z+\eta B_n+\sum_i\mathbb E c_{r_i}(y_{\rm out}).
                                                                    \tag{2}
\]
The first equality is the entropy chain rule in two orders.
The second is the Gibbs identity. By Section 1 the proof in
GEOMETRIC of the linear entropy bound gives
\(S'\ll_D 1+B_n\), since \(b\ll_t B_n\) still holds. Hence
\(B_n\to\infty\) and \(L'\ll_D B_n\) as \(Z\to\infty\).

## 3. Inheritance

Repeat GEOMETRIC §§2–3 with these joint laws. For its lower
bound on entropy given the **entire** environment use S and
drop the nonnegative L in (2). All assertions of VARIABLE for
this entropy hold by conditioning on the full r list and
averaging. This includes the entropy-weighted selection of
typical D and the same positive excess over the c-cost. Keep
the same invariant vague limit.

The bound for \(L'/B_n\) passes to that limit. First localize
at a continuous weight \(0\le\chi(y_0)\le1\) supported away from
\(My_0=0\). On the finite weighted measure take finite continuity
partitions of the history through the current y, earlier r
and all D, including \(D_0\) exactly. Their integrated relative
entropies for the current count against \(\pi_{D_0}\) are
continuous under this convergence, using the entropy formula on
finite alphabets. They are bounded by \(L'/B_n\) before passage
to the limit by convexity, up to vanishing endpoint errors for
each fixed partition window. Indeed the current y and the
weight are known from the causal past at an interior site, and
D is fixed. The relative entropy per site is bounded by a
constant depending on the smallest prior probability. Increasing
the partitions to generate the whole indicated history yields
the same bound by conditional martingale convergence. The
weight being history-measurable, this is the original
conditional entropy integral with the cutoff. Increase the
cutoff to one away from \(My_0=0\).

The restriction to the good environments uses only D. The
infinite-return, infinite-mean part selected in GEOMETRIC is
measurable from the past projected states and past counts by
recurrence and backward visit frequency, up to null sets.
In more detail, finite-visit paths are recognized by having
only finitely many past visits, and on recurrent paths the
finite-mean components have positive past frequency while the
infinite-mean components have zero past frequency. Thus both
restrictions preserve the conditional law for the bound just
proved. On the selected part \(My_0\ne0\) almost everywhere.
Finally forgetting the lift and retaining just the past
projected states, the past counts and D decreases the
integrated relative entropy by convexity. Normalize by the
finite positive nonzero-carry mass. This proves (1).
