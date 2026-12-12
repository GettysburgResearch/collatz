# A bound for the period at exactly fourfold spread

**Proposed written theorem.** Suppose all odd states on a primitive
positive cycle are below \(4s\), where s is their minimum. Write p
for the odd period. As \(s\to\infty\) through such cycles,
\[
         \boxed{ p\le s^{2\delta/(1+\delta)+o(1)}
                         \le s^{0.48451} \quad\text{eventually}. }    \tag{1}
\]
Here \(\delta=0.3197044778\ldots\) is the exponent from
[Prefix spread, §1](../descent/PREFIX_SPREAD.md). In particular
\(p^2=o(s)\). This is stricter than the quadratic size bound
from [the convexity proof](../orbit/ORDER.md). Its inputs are
that proof, including the lower bound for two logarithms there,
and the elementary entropy estimate of Prefix spread. There is
no need for a particular irrationality exponent in (1).
The result leaves a range of possible periods.

**Comparison with earlier work.** [Counting repeated differences](../descent/DIRECTIONS.md)
already proposes a stronger exponent below 0.397 under a weaker spread
hypothesis using the p-adic Subspace Theorem. The purpose of the present
argument is to obtain a bound below one half by ordered ranks without
that theorem. Its external arithmetic input is the two-logarithm estimate
in [Order](../orbit/ORDER.md).

## A short interval with unique positive differences

Use the increasing lift Y and gaps \(D_i=Y_{i+1}-Y_i\) of the
convexity proof. For a sufficiently large minimum, the gaps are
strictly increasing through \(D_p=2D_0\). Since they sum to
\(Y_p-Y_0=2s\) over \(0\le i<p\), we have \(D_0\le 2s/p\).
Choose \(h=\lfloor\sqrt p/2\rfloor\). Among the first \(h+1\)
consecutive intervals of h gaps there is one with left endpoint r
satisfying
\[
                h(D_{r+h}-D_r)<D_0 .                             \tag{2}
\]
Otherwise telescoping gives a total increase larger than \(D_0\)
since \(h(h+1)\le p\).

Every positive difference between two of the labels with ranks
\(r,\ldots,r+h\) determines its pair of ranks. Indeed for k
consecutive gaps the difference is between \(kD_r\) and
\(kD_{r+h}\), and by (2) these intervals are disjoint for
\(1\le k\le h\). At fixed k the differences strictly increase
with their starting rank. Also all the differences are at most
\(2hD_0\le4sh/p\). We may discard the last rank if it equals p.
The resulting set is a Sidon set in the sense of distinct positive
differences. We need this property only on this short interval.

## A shorter tag code

Let \(\gamma=\log_2 3\) and put
\(N=\lceil\log_3(32sh/p)\rceil\). This tends to infinity
since \(p=O(\sqrt s)\). As in [Order](../orbit/ORDER.md), the
rank rotates by \(e=A-p\) modulo p with
\(A/p=\gamma+O(1/s)>\gamma\). During N steps from rank i,
the winding at step t is
\[
        b_t=1+\left\lfloor(i+(t+1)e)/p\right\rfloor
                 -\left\lfloor(i+te)/p\right\rfloor .
\]
There are at most \(N+1\) different schedules, by the breakpoints
in \(i/p\). Take one shared by \(M\ge h/(N+1)\) of the labels.
Their tag words of length N are distinct and every nonzero
ordered difference of such words has a unique ordered representation.

In fact if two pairs have the same tag differences the difference
of their label differences, denoted by J at the start, satisfies
\[
                        2^{\sum b_t}\mid 3^N J .
\]
This follows by subtracting the four recurrences, since the tag
contribution vanishes at every step. The divisor is at least
\(3^N/2\), and \(|J|\le8sh/p\) is smaller. Thus \(J=0\).
Taking one pair with identical entries also proves distinctness
of words. For nonzero differences, the result just proved for
the ranks applies, reversing the pairs if necessary.
[The Lean file](LocalSidon.lean) proves the existence of (2),
the difference assertion and the corresponding tag implication
for two positive rank lengths under the finite lifted hypotheses.

Whenever \(b_t=1\), the tags \(2,1\) cannot occur consecutively,
since the actual odd gap \(b_t+\log_2 c_{t+1}-\log_2 c_t\) is
positive. These positions are isolated since \(e/p>1/2\).
Pair them with the next positions when present. We have
\((2-\gamma)N+O(1)\) ternary letters and
\((2\gamma-3)N+O(1)\) remaining binary letters. Hence the
[ordered difference bound](../descent/PREFIX_SPREAD.md) gives
\[
       \log_2 M\le \delta\gamma N+o(N),\qquad
       \delta=\frac{3}{8\gamma}
          \big((2-\gamma)\tfrac53\gamma+(2\gamma-3)\tfrac32\big).
\]
The key saving is the span \(O(sh/p)\) in the choice of N.
Substitute \(M\ge h/(N+1)\) and \(h\asymp\sqrt p\). This yields
\[
         \tfrac12\log p\le\delta(\log s-\tfrac12\log p)+o(\log s)
\]
and proves (1).

In particular such a cycle would require the reduced approximation
\(A/p\) to \(\gamma\) with
\(0<A/p-\gamma\le p^{-(1+\delta)/(2\delta)+o(1)}\).
The exponent is about \(2.064\). Excluding this quality of
one-sided approximation would exclude the cycles considered here.
The general upper bound of three used in
[Parity rank](../descent/PARITY_RANK.md) does not supply that conclusion.
