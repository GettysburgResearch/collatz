# Every order in the guarded swap ensemble retains an exponential denominator

Use the two ordinary cells and the count rows in [the consecutive-phase construction](https://github.com/GettysburgResearch/collatz/blob/48305b9d8f6695ce89b0d5781b2a2b1ff2950d90/research/astra-closure-20261130/explorer_b/CONSECUTIVE_PHASES_CANCEL_THE_WHOLE_PLUS_FACTOR.md). Both sorted arms begin at \(z,z+1\). The new smaller input after a cell is
\[
 I(z)=(3z+1)/4,\qquad E(z)=(6561z+12994)/4096 .
\]
For \(a\) copies of \(I\) and \(b\) copies of \(E\), put \(s=2a+12b\), \(u=a+8b\), \(H=2^s-3^u\), and \(\delta=s\log2-u\log3\). On the stated count rows, \(\delta\asymp_S1/s\), the rational cycle minimum tends to infinity and \(a/b\to\gamma=\log(6561/4096)/\log(4/3)\). The full denominator \(q\) of the original cycle divides \(H\) as the plus factor cancels.

**Theorem.** Consider any cyclic order of the form \(E^r P I^\ell\), where \(P\) is an arbitrary concatenation of \(IE\) and \(EI\), \(r\ge1\). On these rows, for every sufficiently large \(s\),
\[
        \log_2 q\ \ge\ 12r-O_S(\log s).                                \tag{1}
\]
In particular B's guarded ensemble, including both leading orders and every choice of its independent pairs, satisfies
\[
        \log_2 q\ \ge\
        \left(\frac{11.4}{12+2\gamma}-o_S(1)\right)s
        >0.74s .                                                        \tag{2}
\]
Thus every member of that entire ensemble fails integer realization at the remaining minus factor. The adjacent-swap comparison in the cited source gives a separate conclusion for *arbitrary common suffixes*, including orders without these guards.

**Proof.** Write \(v=(z-1)/15459\), using \(15459=6561+12994-4096\). The two maps on this coordinate become
\[
       I(v)=3v/4,\qquad E(v)=(6561v+1)/4096 .
\]
All these boundary coordinates are positive on the late rows. At every boundary \(Qv\) is an integer for the single odd integer \(Q=15459q\). This follows directly from the common denominator \(q\) of the original two-arm cycle.

Let \(v_0\) be the coordinate just before the run \(E^r\). It is the least value at any cell boundary. Indeed \(E\) expands a positive value by more than \(6561/4096\). Both possible pair orders expand their input by more than \((3/4)(6561/4096)>1\). Even an intermediate \(I\) at the first position of a pair leaves the value above \(v_0\), since the initial run included at least one \(E\). Finally \(I^\ell\) decreases monotonically to \(v_0\). Empty pair strings and empty final runs need no extra assertion.

Multiplying the actual cell factors around the cycle gives exactly
\[
        \delta=\sum_{E\ {\rm starts}\ v}
                      \log(1+1/(6561v))
             \le b\log(1+1/(6561v_0)).
\]
Hence \(v_0\le[6561(\exp(\delta/b)-1)]^{-1}\le b/(6561\delta)=O_S(s^2)\).

The form \(2465v+1\) multiplies by \(6561/4096\) on each \(E\), since \(2465=6561-4096\). For \(v_r=E^r(v_0)\) we have
\[
    4096^r Q(2465v_r+1)=6561^r Q(2465v_0+1).
\]
Both \(Q(2465v_j+1)\) are positive integers. Coprimality yields
\[
    4096^r\le Q(2465v_0+1)\le15459q\,(1+2465b/(6561\delta)),
\]
which proves (1). Long repetitions giving a power-of-two divisibility are standard. Here the expanding guard starts at the least effective boundary, giving a polynomial-size real bound at that same cut. [Wren, Paper 216, repeated blocks](https://rstation.ai/problems/collatz/papers/216)

For the specific ensemble write \(R=\lfloor\min(a,b)/100\rfloor\). Its original order begins with one pair, four fixed pairs per fixed string, then \(R\) free pairs, then the unused \(I\)'s and \(E\)'s. Thus \(r=b-5R-1\ge0.95b-1\). For the strict numerical margin, \(\gamma<5/3\) follows by cubing \(6561/4096<(4/3)^{5/3}\), equivalently \(3^{29}<2^{46}\). Consequently \(11.4/(12+2\gamma)>171/230>0.74\). This proves (2).

**Remaining scope.** An unrestricted cell order can alternate short runs and place its longest expanding run far above its least boundary. The real and divisibility estimates can then concern different states. The argument gives no exclusion for all such orders, all native cycles, or an escaping ordinary orbit.

[Finite replay](check_guarded_swap_minimum.py) · [Verification report](../../../reports/astra-closure-20261130/explorer_c/GUARDED_SWAP_MINIMUM_CHECKS.md)
