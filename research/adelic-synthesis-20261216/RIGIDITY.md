# Polynomial slice rigidity on one escape, with arbitrary erasures

**PROPOSED theorem.** We combine the sparse-support test of [Sparse](rotation/SPARSE.md), the normalization of shifts used in [Alignment](rank/ALIGN.md) and [Continuation](powers/CONTINUATION.md). A refinement of the triangular test keeps the quantitative loss polynomial. The argument is elementary. It does not rely on the analytic assertions from other branches or on a tensor comparison law.

## 1. Statement

Let $x_0,\ldots,x_{3n-1}$ be distinct consecutive positive shortcut states,
$$
     2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
     \log_2 x_0\le n/16.
$$
For $0\le i,j,k<n$ put $A_{ijk}=x_{i+j+k}$. There are absolute constants $C,c>0$ with the following property. Suppose r is an integer with $r\ge1$, $n\ge C r^2$, and a tensor of slice rank at most r over any field of characteristic zero differs from A in at most $c r^{-6} n^3$ arbitrary cells. Then **a periodic tail of the actual orbit starts by time $n/6+r$**, with primitive period at most $2^r$. The first repetition may be later than the displayed segment. In particular this is impossible if $2^r\le n$ or if the orbit escapes.

Consequently on every hypothetical fixed escape, a fit with error fraction $0\le\epsilon<1$ requires
$$
       \operatorname{slice\,rank}\ \gg\
                   \min\{\sqrt n,\epsilon^{-1/6}\}.                 \tag{1}
$$
For $\epsilon=0$ omit the second term. For distinct segments without any future hypothesis one may replace $\sqrt n$ by $\log n$. These are asymptotic bounds with absolute constants. For comparison, a prefix of ones of length L can be prescribed by a launch congruent to $-1\bmod 2^L$. A restriction on launch size matters here.

## 2. An approximate linear recurrence becomes one common trajectory

This part works for an arbitrary scalar word x over **any field**. Extend scalars to an infinite field if necessary. Assume the same fit with error fraction $\epsilon\le c r^{-6}$ and $n\ge C r^2$. Write $I=[n/8,3n/4]$ with endpoints rounded inward. We will produce a two-sided linear recurrence y with invertible shift of dimension at most r, possibly identically zero, such that
$$
                  \#\{t\in I:x_t\ne y_t\}\ll r^4\epsilon n.       \tag{2}
$$
All implicit constants in this proof are absolute. The argument also works if the fit exists only **locally** in the following sense. On every Cartesian subarray contained in the set of successful cells the true entries have slice rank at most r. Only this weaker fact is used.

Take lists of length $l=r+1$ of consecutive indices on the i and j legs, choosing each starting offset uniformly in $[0,n/64]$. By averaging, for some offsets at most $O(l^2\epsilon n)$ values of k have an error anywhere on the list square. Indeed each pair of list positions is translated injectively by the offsets into the full lag square. Delete those k. On this box let the numbers of slices singled out on the three legs be $r_1,r_2,r_3$ with sum at most r. The $2l-1$ rows across the retained k indexed by the sum of the list positions span dimension at most **r**. To see this, multiply the two polynomial spaces of coefficient lists annihilating the first and second singled-out vectors. Their products span dimension at least $2l-1-r_1-r_2$ by the successive leading degrees in [Binary §1](BINARY.md). The image of that span in the k register has dimension at most $r_3$. This proves the bound by codimension.

A dependence of the first $r+1$ rows, trimmed to nonzero first and last coefficients, yields
$$
          \sum_{a=0}^d b_a x_{t+a}=0,\quad b_0b_d\ne0,\quad d\le r
$$
off $O(r^2\epsilon n)$ dates throughout $[n/10,9n/10]$. The offset sum and trimming consume at most $n/32+r$ dates at the start. If $d=0$ take $y=0$. Otherwise use the invertible companion T, the state $F_t=(x_t,\ldots,x_{t+d-1})^t$ and $Y_t=T^{-t}F_t$. Then $Y_{t+1}=Y_t$ except at the stated exceptional dates.

## 3. A quantitative gap in the number of changes

For every integer $0\le h\le n/32$ put
$$
             U(h)=\#\{t\in I:Y_{t+h}\ne Y_t\}.
$$
Its successive increments in absolute value are $O(r^2\epsilon n)$. We prove that for absolute $c_1,C_1>0$ the following range is impossible:
$$
           C_1 r^4\epsilon n < U(h)\le c_1 n/r^2 .                 \tag{3}
$$
Choose a linear functional nonzero on every nonzero $F_{t+h}-T^h F_t$ for $t\in I$, possible over the infinite field. Apply it to obtain a scalar sequence $f(t)$ with exactly U nonzeros in I, writing $U=U(h)$. Its table on a cube of side $\lfloor 4n/5\rfloor$ is a single linear operation **on the k leg alone** of the original table, using at most $2d$ shifts between zero and $h+d-1$. Mark a derived cell bad if any contributing original cell is bad. There are at most $2r\epsilon n^3$ such cells. On any clean list box the derived tensor has slice rank at most r. Indeed the first two lists together with the union of all contributing k indices form a clean original box, and the operation is linear on the third register.

Suppose (3) holds. Pick t uniformly among the U nonzeros. Choose sign s toward the longer side of I from t and an integer q uniformly in
$[n/(1000l),2n/(1000l)]$. Independently conditional on t, take a uniform triple $(i_0,j_0,k_0)$ of sum t in the smaller cube, each coordinate at distance at least $n/50$ from its faces. There are $\gg n^2$ choices by taking each of the first two coordinates within $n/500$ of $t/3$ and compensating in the third. Restrict to
$$
    i_a=i_0+sqa,\qquad j_b=j_0+sqb,\qquad k_e=k_0-2sqe,
                     \qquad 0\le a,b,e<l.
$$
All indices are in range. Whenever $D=a+b-2e>0$ the date $t+sqD$ lies in I. There are at most $2l$ **distinct positive** values of D. For each, conditional on t, the probability that this date is nonzero is $O(lU/n)$ by injectivity in q. The union bound is $O(l^2 U/n)$, made less than $1/3$ by $c_1$.

For fixed q and fixed positions a,b,e a specified derived cell comes from at most two possible original triples and dates, one for each sign. The probability of hitting any bad cell anywhere on the lists is therefore
$$
           O\left(\frac{l^3\cdot 2r\epsilon n^3}{U n^2}\right)
            = O(r^4\epsilon n/U)<1/3
$$
by $C_1$. Choose lists avoiding both events. The resulting tensor has nonzero diagonal and vanishes for $a+b>2e$. Such a tensor has slice rank at least l. Otherwise the annihilators of the singled-out vectors have codimensions summing to less than l. Take echelon bases with least-index pivots on the first two legs and greatest-index pivots on the third. A common pivot z exists. On the product of the three supports, $a,b\ge z$ and $e\le z$, so only $(z,z,z)$ can contribute. Contraction gives a nonzero scalar despite killing every slice. This proves (3). Other cells with $a+b=2e$ never enter this argument.

Taking c sufficiently small, the increment bound cannot jump across (3). Since $U(0)=0$, we obtain $U(h)\le C_1r^4\epsilon n$ throughout the tested range. Split longer positive lags inside I into at most 40 such increments and telescope. There are $O(r^4\epsilon n^2)$ unequal pairs in I. Some single value V of $Y_t$ therefore agrees off $O(r^4\epsilon n)$ dates, by averaging over the first date. The first coordinate of $T^t V$ gives (2).

## 4. Integer rigidity

Return to characteristic zero and the shortcut map. The zero solution in (2) is impossible. Taking C large and c small, the $O(c n/r^2)$ missed dates leave a consecutive interval of at least $(r+1)(r+2)/2+1$ agreements. This follows by splitting I at the missed dates. Hence
$$
                 (2y_{t+1}-y_t)(2y_{t+1}-3y_t-1)
$$
vanishes identically. Its shift span has dimension at most $(r+1)(r+2)/2$ by taking the symmetric square with the constant sequence adjoined, and the shift is invertible.

Let s and e be the first and last agreements in I. We can require $s\le n/6$ and $e\ge 2n/3$. Beginning at the integer $x_s$, either algebraic branch gives a dyadic rational. An incorrect branch at an integer gives an odd numerator over two, and each subsequent branch increases the reduced denominator. Since $y_e$ is an integer, there can be no incorrect branch. Thus $x_t=y_t$ on the entire intervening interval.

This interval of length $M=e-s+1\ge n/2$ has a rank-deficient Hankel table with $R=r+1$ columns, also over the rationals by its integer minors. Since $\log_2 x_s\le n/16+s$, the inequalities $M-R\ge R(R+1)/2$ and $M>\log_2 x_s+7R$ hold for large absolute C. The proof of [Continuation §§1–2](powers/CONTINUATION.md) up to its final contradiction now gives a **periodic actual tail** from time $s+h$ with $0\le h<R$. Specifically the shift there is annihilated by a monic integral divisor Q of $z^P-1$ with degree at most r. That proof derives this before using nonrepetition of the future.

Reducing Q modulo two gives a periodic parity stream of period at most $2^r$ by the invertible update on binary blocks. Two ordinary positive integers with the same infinite parity itinerary coincide, since subtraction through L matched departures gives divisibility of their difference by $2^L$ for every L. Thus the same bound applies to the actual period. This proves §1.

## Boundary

The polynomial lower bound concerns exact agreement after arbitrary erasures, including fits of growing rank. To rule out a counterexample this way still requires forcing such a fit from arithmetic or from failure of descent. An upper bound for a different height or a norm approximation cannot be substituted.
