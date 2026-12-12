# A finite digit inequality along odd Collatz orbits

Let \(X_0,X_1,\ldots\) be positive odd integers satisfying
\[
            2^{a_t}X_{t+1}=3X_t+1
\]
with natural \(a_t\). Let \(L(n)=1+\lfloor\log_2 n\rfloor\).
Write \(C(n)\) for the number of adjacent binary changes with a
zero at each end as in [README.md](README.md).

For every \(\eta>0\) there is a single \(D_\eta>0\) such that,
uniformly over these sequences and every \(N\ge0\),
\[
 \boxed{\sum_{t<N}\min(L(X_t),N-t)^{1-\eta}
           \le D_\eta\sum_{t<N} C(X_t).}                           \tag{1}
\]
Any consecutive segment can be used by shifting the sequence.
Two consequences are useful.

* Suppose \(0<\eta\le1\), \(H\ge1\) and the first \(H\) numbers
  have at least \(H\) binary digits each. Then
  \[
          H^{2-\eta}\le 4D_\eta\sum_{t<H} C(X_t).
  \]
* If the sequence has period \(p\ge1\), then for every \(\eta>0\),
  \[
        \sum_{t<p} L(X_t)^{1-\eta}
              \le D_\eta\sum_{t<p} C(X_t).
  \]

All three statements are proved together by PowerChanges.orbit
in [PowerOrbit.lean](PowerOrbit.lean). The proof imports
[PowerArithmetic.lean](PowerArithmetic.lean) and
[RunTransfer.lean](../RunTransfer.lean).
The replay instructions appear in [README.md](README.md).
These inequalities constrain a hypothetical divergent orbit
or nontrivial cycle without excluding either.

## Proof

Set \(A_t=\sum_{i<t}a_i\), \(Z_t=2^{A_t}X_t\). The unfolded
row \(Z_t\) has the changes of \(X_t\) shifted to the right by
\(A_t\) in increasing column order. All earlier columns are zero.
Let \(T\) consist of its change cells \((t,l)\) for \(t<N\).
In particular \(|T|\le\sum_{t<N} C(X_t)\).

Mark the cells \((t,b)\) with \(t<N,\ 0\le b<K_t\) in the
original rows, where \(K_t=\min(L(X_t),N-t)\). For such a cell
let \(v>b\) be the first position above \(b\) where the bit
differs from that at \(b\). It exists because \(b<L(X_t)\),
the leading bit is one, and the next higher bit is zero.
Set
\[
       d=v-b,\qquad
       m=\left\lceil\frac{\min(d,K_t)}{2}\right\rceil.
\]
Take \(s=2^r\) with \(s\le m<2s\). Thus \(s\le K_t\),
\(2s\le d+1\) and \(\min(d,K_t)<4s\).

Assign to the marked cell every change \((u,l)\in T\) with
\[
       t\le u<t+s,\qquad
       A_t+v\le l<A_t+v+s+3.                                     \tag{2}
\]

### Each mark receives many changes

For \(0\le i<s\) one has \(2i<d\). By Runs.orbit_transfer
there exists an odd positive integer \(k\) such that for all
these \(i\) and all \(j\ge2\), a change of \(3^ik\) at position
\(j\) gives a change in row \(Z_{t+i}\) at \(A_t+v+j\).

For clarity, the arithmetic behind this transfer is that the
constant block from \(b\) to \(v-1\) gives
\(X_t=k2^v+e\) with odd \(k\) and \(0<|e|\le2^b\).
The unfolded residual is multiplied by three and increased by
\(2^{A_{t+i}}\) at each step. As long as it has magnitude
strictly between 0 and \(2^{A_t+v}\), it is a nonzero multiple
of the current bottom power of two. Indeed, if the bottom
power were larger than \(2^{A_t+v}\) then the residual would
itself be divisible by \(2^{A_t+v}\), a contradiction. Thus
the residual keeps its sign and grows by at most fourfold.
It stays smaller than \(2^{A_t+v}\) for \(2i<d\).
The upper quotient at this power is \(3^ik\) or \(3^ik-1\).
Since \(3^ik\) is odd, subtracting one affects only the units
bit of this quotient. This proves the transfer for the
specified columns.

Write \(F\) for the total changes of the pure powers \(3^ik\)
in rows \(0\le i<s\) and columns \(2\le j<s+3\).
For \(s\ge2\), the change at position two alternates under
tripling every odd integer, as is verified modulo 8. Thus
\(s-1\le2F\), and
\[
                  \sum_{i<s} C_s(3^ik)\le 2s+F\le9F.
\]
With \(\epsilon=\eta/2\), the powers theorem gives
\(s^2\le 9C_\epsilon s^\epsilon F\), with
\(C_\epsilon\ge1\) a constant. All these \(F\) changes are
distinct and assigned by (2). When \(s=1\) the change at
\(A_t+v\) in the starting row itself suffices. In either case
at least \(s^{2-\epsilon}/(9C_\epsilon)\) changes are assigned.

### Each change is used few times at one scale

Fix \((u,l)\in T\) and a scale \(s\). There are at most \(s\)
possible starting rows \(t\). If \(K_t<4s\), there are at most
\(4s\) possible marked columns \(b\). Otherwise \(v-b<4s\),
so (2) gives
\[
                       0\le l-A_t-b<5s+3\le8s.
\]
Hence a change receives at most \(8s^2\) assignments at this
scale. Double counting shows that there are at most
\(72C_\epsilon s^\epsilon |T|\) marks of scale \(s\).

### Summing the assigned costs

Give each marked cell in row \(t\) weight \(K_t^{-\eta}\).
Its weight is at most \(s^{-\eta}\). The combined weight of
all marks is at most
\[
         72 C_\epsilon |T|\sum_{r\ge0}2^{-r\eta/2}
                  =\frac{72C_\epsilon |T|}{1-2^{-\eta/2}} .
\]
Since the row has \(K_t\) marks, this is (1).

For the first consequence take \(N=H\). In the first
\(M=\lceil H/2\rceil\) rows we have \(K_t\ge M\), so their
weight is at least \(M^{2-\eta}\ge H^{2-\eta}/4\).
For the second, choose an integer \(B\) with \(Bp\) at least
the maximum length in the period. Apply (1) at \(N=(q+B)p\).
The first \(q\) complete laps contribute \(q\) times the full
period weight. Divide by \(q\) and let \(q\) grow.
