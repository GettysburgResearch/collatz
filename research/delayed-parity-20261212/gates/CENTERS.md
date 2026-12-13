# Which centers can admit a small visitor?

**PROPOSED, written proof.** Allow any positive odd center a in
[PRECISIONS §4](PRECISIONS.md), varying with h. For clarity the
test at a positive precision h uses some positive odd
\(x>a,\ 3^h\mid x-a\), some \(0\le i\le v_2(x+1)\) and
a positive visitor z with
\[
 z+1\le 2(x-a)/(a+1),\qquad T^t z=T^i x,\qquad
                    Q_t(z)-i-h\le J.                            \tag{1}
\]
Here \(Q_t\) counts odd shortcut departures and J is a positive integer.
We allow every t. Write \(S^h p\) for h odd-to-odd steps from an odd
positive p, and \(L_h(p)\) for their total shortcut length. Use
\(\gamma=\log_2 3\), \(\kappa=\gamma-1\). The following finite
classification is uniform in the center.

## The exact list

For each odd \(p<2(3/2)^J\) form \(b=S^h p\). Every possible a is
a binary prefix of some b, allowing the whole expansion. Here is a
complete filter.

1. Choose \(E\ge0\), put \(a=\lfloor b/2^E\rfloor\), and
   require a positive and odd. Set \(d=(a+1)2^E-b\).
2. Require the trajectory from \(-d\) to reach \(-1\) for the
   first time using exactly E even departures. The empty path is
   allowed. It suffices to test at most \(5E\) steps. Indeed in
   reverse the magnitude after leaving \(-1\) grows by a factor
   two at doublings, and shrinks by a factor at most \(5/6\)
   at O while it is at least two.
3. Require
\[
                   (b+d) 2^{L_h(p)}3^{-h}<2(3/2)^J.             \tag{2}
\]

The surviving a are precisely the centers in (1).
For necessity apply the two cuts of PRECISIONS after deleting common
final edges. The signed start d is odd, \(1\le d\le2^E\), and
\(b=(a+1)2^E-d\), which gives the floor formula. The second cut
gives p and (2). The positive affine correction gives
\(p\le b 2^{L_h(p)}3^{-h}\). These deductions use only that a is
positive odd and \(x>a\).

For sufficiency let i be the odd count of the signed path and choose
\(x=a+3^h u\), u positive even, with
\[
      2^i\mid x+1,\qquad p+2^{E+L_h(p)}u\equiv-1\pmod {3^J}.
\]
The requirements are compatible by CRT, since a is odd. At
\(T^i x\) undo the signed path and then the path from p to b,
using the two integral lifts of PRECISIONS. At the resulting point
\(p+2^{E+L_h(p)}u\), apply J more odd inversions. They are legal
and give
\[
            z+1=(2/3)^J(p+1+2^{E+L_h(p)}u).
\]
The strict inequality (2) makes (1) true for every sufficiently
large permitted u. Higher ternary divisibility of \(x-a\) is allowed.

## A criterion for the escape case only

The smallest J admitted at h over all centers is the first positive
integer with
\[
  2(3/2)^J>R_h,\qquad
  R_h=\min_{p>0\ {\rm odd}}(S^h p+1)2^{L_h(p)}3^{-h}.            \tag{3}
\]
Indeed each p has the choice \(E=0,d=1,a=b\), best in (2).
It suffices to minimize through \(p\le2(4/3)^h\) by using p=1.
The sequence \(R_h\) is nondecreasing, since for a gap of length g,
\((Sx+1)2^g/3=x+(2^g+1)/3\ge x+1\). It tends to infinity
exactly when there is no unbounded positive orbit.

To see this, a bounded subsequence requires one fixed p infinitely
often since the expression dominates p. It excludes a repeated
state, since the positive correction
\(C_h(p)=\sum_{j<h}\log_2(1+1/(3S^j p))\) would diverge in that
case. Conversely an escaping p has a finite reciprocal sum by the
simple-path estimate of
[PR 229, CLOCKS §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/CLOCKS.md).
Its expression in (3) is \(p2^{C_h(p)}(1+1/S^h p)\), bounded for
all h. Even starts may be reduced to their odd parts. Thus the
fixed-center rarity in PRECISIONS leaves an explicit possibility
of continually changing centers. This criterion does not address
additional cycles.

## How many changing centers?

For \(1\le J\le N\), the number of pairs \((h,a)\) satisfying
(1) with \(1\le h\le N\) is
\[
                         O(2^{\kappa J}N\log(2N)).              \tag{4}
\]
Fix p contributing at least once, and let H be its last contributing
index through N. By (2),
\(\log_2 p+C_H(p)\le1+\kappa J\). Thus every contributing
\(E\le\log_2 b\le1+\kappa(J+N)\le3N\).
Also \(L_{H+8N}(p)=O(N)\), by
\(L_t(p)=\gamma t+\log_2 p+C_t(p)-\log_2 S^t p\) and the
bound of one per added correction.

At fixed h consider two retained choices \(E'<E\).
Their signed magnitudes are distinct since each determines its
own first arrival. They are congruent modulo \(2^{E'}\), with
the earlier magnitude at most \(2^{E'}\), so the later one
exceeds \(2^{E'}\). By (2) of SHADOW this implies
\[
                  E-E'\ge\kappa i-O(1)\ge\kappa q-O(1),
\]
where q is the number of odd departures in the first E shortcut
steps from b. Indeed these steps agree with the signed path.
For \(Q\le q<2Q\), Q a power of two, the choices of E therefore
have spacing \(\gg Q\), using distinctness for bounded Q.
All such choices are bounded by \(L_{h+2Q}(p)-L_h(p)\).
Summing this last bound over h from 1 to H costs at most
\(2Q L_{H+2Q}(p)=O(QN)\) by counting appearances of each gap.
The spacing gives \(O(N)\) choices on the whole block of q.
There are \(O(\log(2N))\) blocks, and q zero requires E zero
since b is odd. The stated list size for p proves (4).
