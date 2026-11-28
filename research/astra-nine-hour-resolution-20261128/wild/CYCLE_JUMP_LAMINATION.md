# Jump intervals and cycle winding on the dyadic circle

Write \(U(n)=(3n+1)/2^{e(n)}\) on positive odd integers. Work on the
circle \(\mathbb R_{>0}/2^{\mathbb Z}\), with coordinate
\(\phi(x)=\log_2x\bmod1\), and write \(\theta=\log_2 3\).
An odd point \(n\) rotates by \(\theta\), then jumps clockwise over
the projected interval
\[
 J_n=[3n,3n+1)
\]
to the projective point of \(U(n)\). Half-open endpoints refer to
the increasing positive lift. The familiar logarithmic phase formula
gives the length \(\ell_n=\log_2(1+1/(3n))\).
[Wren's phase formula as cited in Paper 205, §3.1](https://rstation.ai/problems/collatz/papers/205)

The intervals here use the ordinary integer \(+1\). Dyadic copies of
every \([3n,3n+1)\) are ordinary dyadic cells in the positive line,
so intersecting copies are nested. Projectively two of the intervals
are disjoint or nested. To see that at most one relative lift can
intersect, their logarithmic lengths are at most \(\log_2(4/3)<1/2\).
In a union of disjoint ordinary cycles the starts are distinct and
the ends are distinct. A start has odd representative divisible by
three, and an end is prime to three. If \(J_m\) is properly inside
\(J_n\) in such a union, then for an integer \(k\ge3\)
\[
 m=2^k n+r,\qquad r>0,\qquad 3r+1<2^k.
\]
Indeed \([3m,3m+1)\) sits strictly inside
\(2^k[3n,3n+1)\). For \(k\le2\) the strict endpoint constraints
have no integral solution. In particular the inner source exceeds
eight times the outer source.

## Exact signed intersection of two finite cycles

For a cycle \(C\) let \(q_C=|C|\), \(s_C=\sum_{n\in C}e(n)\),
and define, on the real line,
\[
 P_C(t)=\sum_{n\in C}\lfloor t-\log_2 n\rfloor,\qquad
 j_C(t)=\#\{n\in C:\ t\bmod1\in\phi(J_n)\}.
\]
There is an exact, pointwise identity
\[
 P_C(t)-P_C(t-\theta)=s_C-j_C(t). \tag{1}
\]
Indeed the indicator of the \(n\)-jump equals the difference of the
floors with offsets \(\log_2(3n)\) and \(\log_2(3n+1)\). The latter
offset is \(e(n)+\log_2 U(n)\), and \(U\) permutes \(C\).
In particular \(P_C(t+1)=P_C(t)+q_C\) and
\(\int_0^1j_C(t)\,dt=s_C-q_C\theta\).

For disjoint cycles \(C,D\), let \(N(C\mid D)\) count the ordered
pairs \(c\in C,d\in D\) with \(J_c\) strictly inside \(J_d\).
Then
\[
 \boxed{N(C\mid D)-N(D\mid C)=q_Cs_D-q_Ds_C.} \tag{2}
\]
For \(z\in D\), equation (1) at \(t=\log_2(3z)\) contributes
\(s_C-j_C(t)\) to the increment of \(P_C\). Here \(j_C(t)\)
counts the \(C\)-jumps which contain \(J_z\). From \(\log_2(3z)\)
to \(\log_2(3z+1)\), \(P_C\) counts the \(C\)-endpoints inside the
\(z\)-jump. These are exactly the \(C\)-jumps contained in \(J_z\),
by laminarity and the distinct endpoints. Subtract \(q_Ce(z)\) for
the halving, sum over \(z\), and telescope.

With \(D=\{1\}\), the entire large cycle contains **exactly**
\(2q_C-s_C\) odd values in
\(\bigcup_{k\ge0}(2^k,4\cdot2^k/3)\).
The standard cell contains the jumps of these values, and no other
cell can contain the standard one. More generally the lookup
\(P_C(\log_2(3z))-P_C(\log_2 z)=s_C\) holds for every positive
integer \(z\) with odd part strictly less than \(\min C\).
Indeed to place \(3z\) strictly inside \([3n,3n+1)\) after dyadic
rescaling requires the odd part of \(z\) to exceed \(n\). The left
endpoint would require equality of odd parts.

## Splitting a primitive cycle at nested jumps

Suppose two jumps of one primitive cycle of \(q\) odd steps and
\(s\) halvings are properly nested. Interchanging their destination
points splits its cyclic permutation into two nonempty cycles on
the same marked points. At the two rewired jumps the new endpoint
is still strictly ahead of the start, choosing the lifts in their
common outer interval. All other jump lengths stay positive.
The two local new jump lengths sum to the two old lengths.
Consequently there are positive integers \(q_1,q_2\) and integers
\(s_1,s_2\) with
\[
 q_1+q_2=q,\quad s_1+s_2=s,\qquad
 0<s_i-q_i\theta<s-q\theta\quad(i=1,2).                \tag{3}
\]
Here each subcycle winds by an integer \(s_i\): every directed step
is a \(\theta\)-rotation followed by its positive jump. The new
subcycles are geometric comparison walks. Their exchanged edges
need not be ordinary Collatz edges.

In particular, if \(s-q\theta\) is the smallest positive value of
\(p-j\theta\) among integers \(p\) and \(1\le j\le q\), the
\(q\) jump intervals have disjoint interiors. Equivalently none of
the binary cells with odd left endpoints \(3n,\ n\in C\), is a
proper projective prefix of another. On this rung the cycle
preserves circular order: rotation preserves it, and matching the
starts of disjoint positive jumps to their respective ends does
as well. This last order conclusion is also visible directly in
the usual cumulative phase formula. The actual dyadic no-nesting
condition and the signed cross-cycle count retain the ordinary
physical coordinates.

These results neither exclude cycles with pairwise disjoint jumps
nor uniformly force splitting on later rungs. A decisive use would
need arithmetic control on the actual dyadic cells, beyond the
positive error of an abstract rounded rotation. In particular,
one must not treat an exchanged edge of (3) as a smaller ordinary
periodic orbit.
