# Power separation on a single set of density one

**Proposed written consequence.** Use the hypotheses of the indicated
counting results. For the odd orbit from X write
\(2^{A_n}x_n=3^nX+C_n\). For a nonempty finite set I of distinct
positive dates, \(N=\max I\), define the test weight
\[
 W(I,k,b)=\sum_{\substack{q\ {\rm prime},\ q\nmid6X\\
              k\nmid\sum_{n\in I} b_n v_q(C_n)}}\log_2 q ,
       \qquad k\ge2,\quad b_n\in\mathbb Z,\quad k\nmid b_N .
\]

There is a **single set D of dates**, omitting only
\(O_X(1+\log T)\) dates through T, with
\[
                W(I,k,b)\ge cN
            \quad(\varnothing\ne I\subset D,\ |I|\le s)          \tag{1}
\]
simultaneously for all these moduli and coefficients. We have two
versions.

* **Six dates outside finitely many launches.** Take \(s=6\),
  using [Sparse](SPARSE.md) and the five-date conclusion of
  [Six Square §1](SIXSQUARE.md). The positive c is absolute.
  For square tests alone, with \(k=2\) and all coefficients 1,
  the square version of Sparse suffices.
* **Four dates at every fixed launch.** Take \(s=4\), using
  [Four Power](FOURPOWER.md) and [Coefficients](COEFFICIENTS.md).
  Here c may depend on X. For square tests alone use
  [Lacunary](LACUNARY.md) and [Triples](../offsets/TRIPLES.md).

In both settings the number of omitted dates in each sufficiently
late doubling interval \([R,2R)\) is bounded by a constant J.
For the six-date setting J can be taken absolute. In particular
D contains an interval of at least \(R/(2(J+1))\) consecutive dates
inside every such interval for sufficiently large integer R.

## 1. Terminal deletions

Choose a common positive weight constant for lists of at most
\(s-1\) dates and for the exceptional-list count at length s. In
the four-date case the count per doubling interval follows because
Four Power confines exceptions to exact squares and Lacunary covers
them by finitely many lists with successive terminal ratios greater
than \(7/5\). Omitting primes of \(6X\) in the shorter estimates
costs bounded weight at a fixed X, so we may decrease c.

Remove a finite starting interval to pass all required thresholds.
Delete also the terminal date of every exceptional list of length s.
The number of these additional deletions in each late doubling
interval is bounded by the count of exceptional lists there. Summing
over dyadic intervals gives the stated total. A remaining terminal
date satisfies (1) even when the earlier dates **need not belong
to D**. Within a block of R dates losing at most J, the \(R-J\)
or more remaining dates lie in at most \(J+1\) runs, giving the
interval assertion.

## 2. Extra early terms

For sufficiently large \(N\in D\), one may add arbitrary coefficients
at every date up to \(\sqrt{cN}/2\) to a test with at most s dates
ending at N, retaining the bound \(cN/2\). In fact with
\(L=\lfloor\sqrt{cN}/2\rfloor\), the new terms can affect only
primes of total weight at most
\[
                \sum_{i\le L}\log_2 C_i
                    \le L(L+1)+L\log_2 X\le cN/2
\]
by the elementary offset bound of [Count](COUNT.md).

## 3. If there is no length limit

[Window Set](WINDOWSET.md) gives a complementary conclusion under
rational abc alone at **every** launch. Allowing a thinner set,
one can separate every finite list on it with constant \(1/4\)
regardless of length. The set has at least a constant times
\(\sqrt T\) dates through every sufficiently large T. It can be
chosen inside D, or even inside its intersection with any prescribed
set of positive lower density, since deleting the complement of D
preserves positive lower density.
