# A restriction on the residues of nonzero carries

**Proposed written theorem, elementary.** The deterministic question in
[CARRIES §4](CARRIES.md) involves
\[
   A_j=\operatorname{nint}(C(4/3)^j),\qquad e_j=3 A_{j+1}-4 A_j,
     \qquad 1\le C<4/3.
\]
Ties can be chosen either way. Use base-two logarithms and put
\(\gamma=\log 3,\ c=2-\gamma,\ \mu=c/2\).
We show that even in a long **suffix** of the list, the active indices
cannot be too concentrated in a few arcs modulo a common step.
The proof uses simultaneous sums of translates of the same sequence.

## 1. Modular covers

Let N tend to infinity, \(a/N\to\alpha\) with
\(0\le\alpha<\gamma/2\), and let the positive integer d satisfy
\[
             \log N=o(d),\qquad d=o(N).
\]
Here \(0\le a<N\) is integral. Suppose the residues modulo d of all
indices of nonzero carries on \([a,N)\) are covered by q cyclic arcs
of total cardinality w, with q fixed. An arc is a set of consecutive
residues in cyclic order. Then, uniformly in C,
\[
              \boxed{\quad 2w/d+qc\ge \gamma-2\alpha-o(1).\quad}      \tag{1}
\]
In particular, on the last half of the list, the residues cannot
all be in an arc of size less than \((\gamma-3/2-o(1))d\).
After discarding the first quarter, two arcs must have combined
size at least \(((3\gamma-9/2)/2-o(1))d\).
Both constants are positive. The assertion about suffixes permits
\(a/d\to\infty\), so a gap between adjacent arcs can be very
short compared with the elapsed time since the start.

This does not settle the sharp lower bound on displacement capacity.
A sparse set of unsynchronized dates can pass the test at a given
step. Nor is a lower density asserted.

## 2. Arbitrary offsets and their actual costs

The following finite estimate is useful also without a modular pattern.
Take any nonempty set T of nonnegative integer offsets, any
integer \(D\ge2\), and assume that the sums
\[
               B=\sum_{t\in T} b_t A_t,\qquad 0\le b_t<D
\]
are distinct over all choices of integer digits. Let M be an upper
bound on B and put \(k=|T|\). For a positive integer L cover
\[
       \{0\le l<L:\exists t\in T,\ e_{t+l}\ne0\}
\]
by intervals of integer lengths \(w_1,\ldots,w_r\). Then
\[
 \boxed{\displaystyle
     D^k\le (1+M/3^L)\prod_{i=1}^r (1+6 kD\,4^{w_i}).}              \tag{2}
\]
One can use disjoint intervals by taking the components of their
union. Joining two touching or overlapping intervals does not
increase the right side.

Indeed put \(B_l=\sum b_t A_{t+l}\) and
\(d_l=\sum b_t e_{t+l}\). Then
\[
  3B_{l+1}=4B_l+d_l,\qquad
  3^L B_L=4^L B+\sum_{0\le l<L}3^l4^{L-1-l}d_l.
\]
Since \(|e_j|\le3\), one has \(|d_l|\le3kD\).
An interval of length w starting at j contributes
\(3^j4^{L-j-w}\) times an integer of absolute value at most
\[
              3kD\sum_{u=0}^{w-1} 3^u4^{w-1-u}
                          \le 3kD\,4^w .
\]
Thus only the product in (2) many sums need be specified to recover
\(4^L B\) modulo \(3^L\), hence B modulo \(3^L\).
There are at most \(1+M/3^L\) eligible values per residue.
The key point in (2) is that all taps contributing to the same
offset l use just one aggregate coefficient.

## 3. Applying the finite estimate

Write \(\beta=4/3\). Take
\[
  L=\lfloor\mu N\rfloor,\qquad
  k=1+\left\lfloor\frac{N-L-a}{d}\right\rfloor,\qquad
  T=\{a+id:0\le i<k\},\qquad D=\lfloor\beta^d/8\rfloor .
\]
Use sufficiently large N. The elementary bounds
\(\tfrac12\beta^t\le A_t\le2\beta^t\) show that, at any
index t of T, the total possible contribution of all earlier
digits is at most
\[
       2D\beta^t/(\beta^d-1)<\tfrac12\beta^t.
\]
Comparing at the last differing digit proves injectivity. The same
geometric sum gives \(B\le\beta^{a+kd}\). In particular
\[
      k\log D=c(N-L-a)+o(N),\qquad
      \log(1+\beta^{a+kd}/3^L)=o(N),
\]
since \(c(N-L)-\gamma L=O(1)\) and \(d=o(N)\).

All indices \(t+l\) occur in the given suffix. The offsets l of
§2 fall in the prescribed arcs translated by \(-a\) modulo d.
Repeating each arc along the integers and cutting at 0 and L gives
at most \(q(L/d+2)\) intervals of total length at most
\((L/d+2)w\), even for arcs crossing zero. Therefore the logarithm
of the product in (2) is at most
\[
    (L/d+2)\big(q(cd+O(\log N))+2w\big)
                          \le L(qc+2w/d)+o(N).
\]
Taking logarithms in (2) gives (1) since
\(c(N-L-a)/L=\gamma-2\alpha+o(1)\).

The argument is independent of any assumptions about Collatz paths,
the Subspace Theorem or the capacity equivalence. Its role is a
necessary arithmetic condition on one possible obstruction to the
capacity bound.

## 4. Formal scope

[CarryResidues.lean](CarryResidues.lean) checks the aggregate recurrence,
telescoping, interval magnitude bound, joining of consecutive intervals,
and the implication from equal codes to equal residues. The counting,
application to the nearest integers and asymptotic estimate above are
written arguments.
