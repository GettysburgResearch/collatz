# Repayment of a normalized improvement and ordinary cyclic phases

Let \(U(x)=(3x+1)/2^{e(x)}\) on positive odd integers and \(E_i(x)=\sum_{j<i}e(U^jx)\). All optimizing sources are odd and prime to three, as in the [all-depth optimizer theorem](ORDINARY_OPTIMAL_REPRESENTATIVES.md). Write \(K(x)\) for the class under an actual merger at equal shortcut time and equal odd count.

## Every strict normalized improvement repays in ordinary integers

Suppose \(U^dv=U^dn\), and for \(0\le i\le d\) write
\[
 x_i=U^in,\quad y_i=U^iv,\quad
 a_i=E_{d-i}(y_i)-E_{d-i}(x_i),\quad D_i=2^{-a_i}y_i-x_i.
\]
Assume \(D_0<0\). If \(a_0\le0\), then \(2^{-a_0}v\) is already a strictly smaller ordinary member of \(K(n)\). Its initial even halvings exactly compensate the clock difference. If \(a_0>0\), some \(0<i<d\) satisfies
\[
       a_i<0,\qquad 2^{-a_i}y_i<x_i,\qquad
                         2^{-a_i}y_i\in K(x_i).                         \tag{1}
\]
Indeed \(a_{i+1}=a_i+e(x_i)-e(y_i)\) and the exact recurrence is
\[
                 D_{i+1}=2^{-e(x_i)}
                               (3D_i+2^{-a_i}-1).
\]
It preserves strict negativity whenever \(D_i<0\) and \(a_i\ge0\). As \(a_d=D_d=0\), the first index with \(a_i<0\) exists and still has \(D_i<0\). Its even multiple in (1) has precisely the same remaining raw clock and odd count as \(x_i\). The argument also applies to \(a_0=0\) if a later even witness is wanted. In the depth-two example \(n=19,v=37\), repayment occurs at \(x_1=29\) with the smaller member \(4\cdot7=28\).

Consequently, if every site of the odd future of \(n\) is least in its ordinary balanced class, then every such site is its own all-depth optimizer. A strict optimizer improvement would give (1) at that site or later. Each successor on this particular path must then be reached from its least positive unit inverse parent: already at depth one the largest intercept \(2^{-e}\) chooses that parent. In particular all its exponents are at most four. The result supplies a smaller ordinary integer at a later site. That integer can still exceed the original \(n\).

For fixed odd \(b\) there is also a direct source exclusion on the crests \(n_k=2^kb-1\), \(k\ge3\). Except for \(O(K/\sqrt{\log(2+K)})\) indices in any interval of \(K\) consecutive exponents, the adjusted crests at \(k-2,k-1,k\) share one counted class. On those indices \(4n_{k-2}=n_k-3\) belongs to \(K(n_k)\): follow the two initial halvings of the smaller member, both all-odd rises to their respective crests, then the common-clock counted meeting. If \(n_k\) is a unit so is \(n_{k-2}\), and \(n_k\) thereby fails the all-depth optimizer criterion. The uniform exception and finite classes are proved in the [crest theorem](FINITE_CREST_CLASSES.md).

## The complete cycle of permanent optimizers

Take an actual positive odd cycle \(c_i\), with primitive odd period \(q\), and cyclically index its \(q\) synchronous phases. Set \(f_i=e(c_i)\), \(S=\sum f_i\). Let \(u_i\) be the permanent optimizer of phase \(i\). Choose \(h\) large enough for \(U^hu_i=U^hc_i\) in every phase. Write
\[
 a_i=E_h(u_i)-E_h(c_i),\qquad r_i=2^{-a_i}u_i,\qquad
 e_i^*=f_i+a_i-a_{i+1}.
\]
The clock differences stabilize once the two paths meet, and \(\sum_i e_i^*=S\).

For every \(i\) one has precisely one of these two alternatives:
\[
 \begin{array}{ll}
 e_i^*\in\{1,2,3,4\}:&
      u_{i+1}=Uu_i,\quad 2^{e_i^*}u_{i+1}=3u_i+1,\\[2mm]
 e_i^*=-k<0:&
      u_{i+1}=3\,2^k u_i+d_i,\quad
                0<d_i<2^k,\quad (d_i,6)=1 .
 \end{array}                                                           \tag{2}
\]
In fact \(r_i\) is the minimum normalized representative of its phase, with reference \(c_i\). Testing the native successor and, conversely, all actual unit parents of \(u_{i+1}\) gives
\[
      0< 2^{f_i}r_{i+1}-3r_i\le2^{-a_i}.
\]
For the strict lower bound, the normalized parents of \(u_{i+1}\) are strictly below \(2^{f_i}r_{i+1}/3\) and each is at least \(r_i\). Multiplying by \(2^{a_i}\) gives (2) by integrality, parity and ternary-unit status. A native transition from a permanent optimizer uses the least unit parent at its endpoint, hence \(e_i^*\le4\).

At a switch, the actual pair \(n=Uu_i,v=u_{i+1}\) is synchronously merging, has initial excess clock \(e(u_i)+k>0\), and has strict normalized improvement. Thus (1) repays **every** switched transition on the true orbit from \(Uu_i\). If \(j\) denotes the number of switches, (2) implies \(S\le4(q-j)-j\), so
\[
                    j\le\left\lfloor(4q-S)/5\right\rfloor .
\]
The actual period has \(S>q\log_2 3\). In particular more than half of all phase transitions are native, regardless of the size of the cycle. If all are native, the \(u_i\)'s are themselves the original cycle in their prescribed phases. Conversely a native optimizer sequence in every phase rules out valuations above four on that cycle.

Writing \(b_i=1\) at native edges and \(b_i=d_i2^{-k}\) at switches, the exact winding is also
\[
     S\log2-q\log3=\sum_i \log(1+b_i/(3u_i)).
\]
The vector obtained by moving each \(u_i\) one genuine odd step keeps all native edges. Every switch acquires a negative affine increment in this moved vector. Explicitly, set \(x_i=Uu_i\), \(g_i=e(u_i)\). Then
\[
 2^{e_i^*-g_i+g_{i+1}}x_{i+1}-3x_i
           =2^{-g_i}(3b_i+2^{e_i^*}-3).
\]
For a switch its parenthesis is at most \(-2^{1-k}\). These signed discrepancies eventually disappear when all the true rows have reached their common cycle phases. Even the positive local rules (2) alone admit spurious circuits: \(7,43,65,49,37,7\) has the effective exponents \(-1,1,2,2,4\). All five ordinary values belong to the standard basin, whose sole permanent optimizer is one. No descent at a smaller starting phase and no alternative ordinary cycle follow from this circuit.
