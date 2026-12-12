# Sparse recovery given the integer-part coordinate

**Proposed written theorem.** Let \(M>Q>1\) be coprime
integers, with **no primality requirement**. Consider
\[
       Qx_{i+1}=Mx_i+a_i,\qquad |x_i|\le1/2,\qquad
                  a_i\in\mathbb Z.                             \tag{1}
\]
Let m be an invariant, ergodic infinite measure on two-sided
paths, normalized by \(m(E)=1\), \(E=\{a_0\ne0\}\).
Suppose almost every path visits E infinitely often in both
directions. Define
\[
 N_i=\sum_{k\ge0}Q^k M^{-k-1}a_{i+k}\in
     \mathbb Z_Q=\varprojlim_j\mathbb Z/Q^j\mathbb Z ,
              \qquad QN_{i+1}=MN_i-a_i .
\]
Then
\[
                  H_m(a_0\mid a_{i<0},N_0)=0.                  \tag{2}
\]
All entropies are integrated in nats. The nonzero-letter
return time need have no log moment. The sign here is
chosen so that for a real frequency decomposed into an
integer part and a centered representative, the integer
parts satisfy the displayed recurrence.

We use [DITHER §§1–2](DITHER.md) for two elementary estimates,
the depth charging argument and the entropy cut. The rest
of the proof is independent of the real observation
arguments there. In this direction the Q-adic coordinate
allows exact finite group comparisons. We use the
Gini impurity \(G(p)=1-\sum p_i^2\) of digit laws to locate
near-uniformity, since the integrated entropy of a raw
letter can be infinite.

## 1. Depth even at a nonzero label

Write \(\rho=M/Q\) and
\(S_n=\sum_{i=0}^{n-1}Q^i M^{n-1-i}a_i\). Then
\[
         Q^n x_n=M^n x_0+S_n,\qquad
                  Q^n N_n=M^n N_0-S_n.                         \tag{3}
\]
The measures considered are conservative by the tower
description in DITHER §1. Half-integer representatives
are null at all dates. Indeed if M is even, a visit to
a half-integer implies a denominator dividing a power
of odd Q thereafter. If Q is even, the denominator
immediately has 2-order at least two and that order
strictly increases. If both are odd then on leaving a
half-integer for a non-half-integer the new reduced
denominator has a prime factor dividing Q, whose order
strictly increases thereafter. Thus a departure occurs
at most once and is null. Paths staying at half-integers
forever in both directions form an invariant subset of E,
null by infinite ergodicity. A first entry into this
permanent behavior also occurs at most once.

Whenever a finite real segment contains a jump,
its corresponding S is nonzero almost surely. Otherwise
its two endpoint states would also be joined by the path
of zero labels, which is admissible since the absolute
values along that path grow by \(\rho\) up to the given
last value. Two paths with identical endpoints have every
intermediate difference of denominator dividing both a power
of Q and a power of M by (1). Therefore the differences
are integers and must vanish away from ties. This proves
the assertion. In particular \(N_0=0\) is null: two visits
to zero cannot enclose a nonzero letter. There would
be only finitely many visits by the two-sided recurrence
to E, contradicting conservativity on any positive-measure
part of the zero event.

Set \(D_i=v_Q(N_i)\), the largest j with \(N_i\in Q^j\mathbb Z_Q\).
The definition works for composite Q as well. Each zero
step decreases depth by one, so each depth level has
mass at most one by counting the dates after a jump
through the next jump. In addition
\[
                         \int_E\log(2+D_0)<\infty.              \tag{4}
\]
Indeed at a jump with large \(D_0\) and
\(1\le u\le c_0 D_0\), equation (3) gives
\(D_u\le C u\). Here \(S_u\) is a nonzero integer of
size at most \(C' M^u\), so its Q-divisibility is
at most \(Cu\), strictly below \(D_0\) for small \(c_0\).
In particular \(v_Q(M^u N_0-S_u)=v_Q(S_u)\).
Take \(c_0 C<1/4\). This is exactly the pair of estimates
used in DITHER §1 to prove its (2), now with depth drift
one. Each such jump sends weight \(1/u\) to the indicated
dates. At any receiving date the contributing distances
are geometrically separated, and in a run of h zero steps
followed by a jump the contributing distances are at least
a constant times \(1+h\). Thus each run receives bounded
weight. Invariance gives (4).

## 2. Finite time cuts

Let \(A_i=\sigma(a_j:j<i)\), \(d_i=\min\{k>0:a_{i-k}\ne0\}\)
and put \(c=H_m(a_0\mid A_0,N_0)\). This number is finite.
At known depth D give a nonzero symbol total probability
\((2+D)^{-2}\), uniform over the nonzero alphabet, and give
the rest to zero. The cost is integrable by (4) and the
depth-level bound.

Use \(P=a_{[0,n)}\), \(B=\{P\ne0\}\), \(m_n=1_Bm\)
as in DITHER §2, so \(m(B)=o(n)\).
The conditioning datum \(A=g(d_0)\) is a fixed bin of
initial age, using a partition g into finite successive
intervals with \(\int_E g(R)<\infty\), R the return time.
Fix an integer \(C\) with \(Q^C>M\), let
\(F=a_{[n,n+Cn)}\), and choose a sequence of dyadic
n as in DITHER (5). Under \(m_n\) we then have
\[
                  I(P;F\mid A)=o(n).                            \tag{5}
\]
This selection used only the alphabet, the jump assumption
and tower counts. In particular it applies to (1) with
the present M,Q.

For \(W\in\mathbb Z_Q\) write \([W]_j\) for the least
residue modulo \(Q^j\), and \(W(j)\) for the j-th digit,
starting at zero. Set \(Z=[N_0]_n\). Then
\[
          nc-o(n)\le H(P\mid A,N_0)\le H(P\mid A,Z)
                                               \le nc+o(n).     \tag{6}
\]
For the first inequality, under m the chain rule gives
\(H_m(P\mid A_0,N_0)=nc\). With the intervening labels
given, \(N_0\) and \(N_i\) determine one another. Revealing
\(1_B\) here costs \(o(n)\), by the first-hit test in
DITHER (3) using the integrated entropy defining c.
The word is known off B. This proves the lower bound.

For the upper bound, we can omit A. Let t be the first
nonzero date in P. From Z one knows
\(\min(D_0,n)=\min(t+D_t,n)\). Therefore giving t and
its label costs at most \(O(1+\log(2+D_t))\) nats per
sample by encoding the difference. The integral is \(o(n)\)
by (4) and dominated convergence, since the total is
bounded by \(O(\int_E \min(n,d_0)(1+\log(2+D_0)))\)
by first-hit counting.
After this, step i, when reached beyond the first hit,
has the previous i labels and \([N_i]_{n-i}\) given,
by (3). On \(d_i\le i\), B is already known. Thus these
conditional laws are ordinary laws under m on such past
cells. On each bounded age range the entropies tend in
integral to the corresponding contributions to c as both
i and \(n-i\) tend to infinity, by finite-measure martingale
convergence, or by squeezing between any fixed finite
past and precision and the exact data.
For the remaining ages use the preceding depth code with
\(\min(D_i,n-i)\) in place of \(D_i\). The jump cost is
bounded by the tail of the integrable jump cost. The
zero cost is bounded in integral by a constant times
the corresponding tail of \((2+D_i)^{-2}\) plus
\(O(m(B)/(2+n-i)^2)\). The latter terms sum to \(o(n)\).
Taking the age cutoff large proves (6).

## 3. Translation information

All entropies in this section are under \(m_n\).
Write \(m'=Cn\), \(\mathcal C=(A,Z)\), and
\[
 X=N_n,\quad Y=M^n(N_0-Z)/Q^n=X+V,\quad
                       V=(S_n-M^n Z)/Q^n\in\mathbb Z .
\]
Both Z and V are functions of P. We obtain
\[
 \begin{split}
  I(P;[X]_{m'}\mid\mathcal C)+
  I(P;[Y]_{m'}\mid\mathcal C)&=o(n),\\
              H([V]_{m'}\mid\mathcal C)&\ge nc-o(n).           \tag{7}
 \end{split}
\]
The first assertion follows from (5) for X since F determines
\([X]_{m'}\) and Z is a function of P, and from (6) for Y.
For the second, \(|V|=O(M^n)\), so that the residue determines
V for large n. Knowing Z,V gives \(S_n\). We verify that
\(H(P\mid S_n)=o(n)\).

For each \(S_n\), choose a reference real path. By (3) the
possible \(x_0\)'s have diameter at most \(\rho^{-n}\).
At every i the difference from the reference \(x_i\) is
\(\rho^i\) times the initial difference plus an integer.
Indeed, after subtracting this affine term the differences
satisfy (1) with difference labels and both endpoints zero,
so use coprimality. Giving those integers determines all
the labels by taking differences in (1). Each has at most
five possible values. If the integer at i is ambiguous,
the actual phase there has distance at most \(\rho^{i-n}\)
to a half-integer, by comparison with a possible path
using a different integer. Hence the integrated cost
is at most a fixed constant times
\[
       \sum_{i=0}^n\min\big(m(B),\,
              m\{1/2-|x_0|\le\rho^{i-n}\}\big)=o(n).
\]
For the last bounded number of terms use \(m(B)=o(n)\).
Away from zero the phase measure is finite, since on
each zero run only boundedly many dates are away from
zero. Thus the other bound tends to zero as \(n-i\)
increases, by absence of ties. This proves (7).

## 4. An integrated digit bound with arbitrary log return tail

This section uses m again. Define the fields
\[
    \mathcal A_b=\sigma(g(d_{-b}),a_{[-b,0)})\quad(b<\infty),
       \qquad \mathcal A_\infty=A_0 .
\]
These are sigma-finite, each finite b field includes its
specified length-b past, and all lie in the full past.
For digit j let \(p_{b,j}\) denote its realized conditional
law in \(N_0\) given \(\mathcal A_b,[N_0]_j\), and put
\[
    U_{b,j}=G(p_{b,j}),\qquad
    e_{b,j}=\int\|p_{b,j}-p^+_{b,j}\|_2^2\,dm ,
\]
where the plus means one also gives \(a_0\).
For fixed j the functions \(U_{b,j}\) have uniformly
bounded integrals, since
\(G(p)\le2(1-p(0))\), and a nonzero digit requires
a jump in the first \(j+1\) dates. For \(j\ge1\), giving
\(a_0\) identifies the new digit prediction up to a known
permutation with \(p_{b+1,j-1}\circ T\), since M is a unit
modulo Q. The conditioning data are equivalent by (3),
keeping the same original age bin. Use \(\infty+1=\infty\).
In particular
\[
              \int U_{b,j}=e_{b,j}+\int U_{b+1,j-1}.             \tag{8}
\]

We claim
\[
 \sup_b\sum_{j\ge1} e_{b,j}<\infty,\qquad
        \lim_{J\to\infty}\limsup_{b\to\infty}
                                      \sum_{j>J}e_{b,j}=0 .     \tag{9}
\]
First consider the part with depth \(D_0=k<j\). This
condition is known from the lower j digits and the
prior may be restricted to depth k. At that level put
\(m_k=m(D_0=k)\le1\), \(r_k=m(E,D_0=k)\).
By Pinsker and the chain rule, summing these gains in
\(j>k\) costs at most a constant times the entropy of
\(a_0\) on that level, at most
\(C r_k(1+\log(m_k/r_k))\). These bounds are summable
by (4), comparing with probabilities proportional to
\((2+k)^{-2}\). For fixed k the tail in j tends to zero
uniformly as J and b tend to infinity, since its bound
is the difference of conditional entropies at precision
\(J+1\) and at full precision, given \(\mathcal A_b\)
on this finite level. Both tend to the entropy given
full past and full coordinate, by the same squeeze as
in (6).

It remains to handle the lower-digit cell \(D_0\ge j\).
On any \(\mathcal A_b\)-conditional probability let
\(t_j=\Pr(D_0\ge j)\) and
\(s_k=\Pr(E,D_0=k)\). The contribution to \(e_{b,j}\)
on this cell is at most
\[
                  C\left(s_j+\sum_{k\ge j}s_k
                                   \frac{t_j-t_{j+1}}{t_j}\right).
\]
Indeed use the pair formula for the variance of the
conditional probability vector as the first label varies.
A pair of different labels requires one nonzero label.
The squared difference of the two digit vectors is bounded
by a constant times the sum of their probabilities of a
nonzero digit. In the first term the nonzero digit is on
the sample with nonzero label, and in the second on its
partner. A nonzero digit on this cell means exactly
\(D_0=j\).

For each k the sum of the ratios through \(j=k\) is at
most \(1+\log(t_0/t_k)\), with indices of zero mass ignored.
Use \(t_k\ge s_k\), and
\(\log(t_0/t_k)\le\log(1+(t_0-t_k)/s_k)\).
After multiplying by \(s_k\) and integrating the conditioning
fields, concavity of the perspective of \(\log(1+t)\)
bounds the cost by
\[
                    C r_k\big(1+\log(1+k/r_k)\big)
\]
because \(m(D_0<k)\le k\). This is summable by (4).
Only \(k>J\) can contribute to this part for \(j>J\).
We have proved (9).

## 5. The resulting scale averages

We deduce two consequences for the finite contexts of
interest, with \(m'=Cn\):
\[
\begin{split}
    \sum_{j<m'}\int U_{n,j}\,dm&=O(n),\\
    \lim_{l\to\infty}\limsup_n\frac1n
      \sum_{j<m'}m\left\{\frac1l\sum_{i<l} U_{n,j+i}
                                                >\eta\right\}
                                       &=0\qquad(\eta>0).        \tag{10}
\end{split}
\]
For the first assertion iterate (8), using the bounded
integral at zero. In this sum each pair
\((b,k)=(n+j-k,k)\), \(1\le k\le j<m'\), is used at
most once and \(n\le b\le n+m'\). Use (9).

For completeness, along the full-past diagonal the variables
\(U_{\infty,j}\circ T^{-j}\) converge in \(L^2(m)\)
to a function \(U_*\). Indeed for \(j>k\) the squared
distance is at most
\[
                       4\sum_{i=k+1}^j e_{\infty,i}.
\]
This follows by comparing predictions for the same digit
at the two origins, in the coarsest coordinates. The
refinement reveals the intervening labels and changes
the predicted digit by a known permutation. Hence the
expected squared Euclidean difference of the vectors is
the drop in expected Gini impurity by conditional
orthogonality, as in (8), and G is 2-Lipschitz in
Euclidean norm. The identity can be applied on finite
pieces of the initial conditioning field. Now use (9).

Similarly we have
\[
           \frac1n\sum_{j<m'}
                  \|U_{n,j}-U_*\circ T^j\|_2^2\longrightarrow0.
                                                                  \tag{11}
\]
For fixed J and \(j\ge J\), refine by the first
\(j-J\) labels. The new impurity is
\(U_{n+j-J,J}\circ T^{j-J}\); the cost in the average
squared distance is bounded by
\[
             \frac4n\sum_{b=n}^{n+m'}\sum_{k>J}e_{b,k}.
\]
For fixed J, \(U_{b,J}\to U_{\infty,J}\) in \(L^2\)
as b grows. One may project the indicators of the
nonzero possible digit values, all square integrable.
The length-b pasts with the known lower digits approximate
the full past prediction space; finite-age cutoffs give
density on the sigma-finite fields. The zero-digit
probability is obtained by subtraction. Thus for fixed
J the refined predictor can be replaced by the full-past
one, and the first J terms of (11) are negligible.
Let J tend to infinity and use (9) and the full-past
diagonal limit. This proves (11), also with any fixed
enlargement of C.

Apply (11) to the second line of (10) for fixed l and
use Jensen. The resulting averages of \(U_*\) tend to
zero in \(L^2(m)\) as l grows by the mean ergodic theorem:
the infinite ergodic space admits no nonzero invariant
\(L^2\) function. This proves (10).

## 6. Ambiguity with two concentrated digits

Return to \(m_n\). At each \(0\le j<m'\) let
\[
             \mathcal B_j=(\mathcal C,[X]_j,[V]_j).
\]
The lower j digits of Y and the carry from the addition
are then known. Define
\[
 p=\mathcal L(X(j)\mid\mathcal C,[X]_j),\qquad
 q=\mathcal L(Y(j)\mid\mathcal C,[Y]_j).
\]
Write \(p^P,q^P\) for the vectors after giving P also.
These latter fields both equal \((\mathcal B_j,P)\).
Thus \(q^P\) is the translate of \(p^P\) by \(V(j)\)
plus a fixed carry. Moreover
\(G(p^P)=U_{n,j}\circ T^n\), since B is known from P
and the initial age bin is preserved.
By (7),
\[
 \sum_{j<m'}\int\Delta_P=o(n),\qquad
                \Delta_P=D(p^P\Vert p)+D(q^P\Vert q).
\]
With \(r=1-\max p+1-\max q\) we have
\[
                    \sum_{j<m'}\int r=O(n),                   \tag{12}
\]
since \(1-\max p\le G(p)\), and the integrated excess of
\(G(p)\) over \(G(p^P)\) is the mean squared vector change,
bounded by Pinsker. Use (10) and the same argument for q.

Let \(b_j\) now denote the realized entropy of
\(V(j)\) given \(\mathcal B_j\). By (7),
\[
                       \sum_{j<m'}\int b_j\ge nc-o(n) .         \tag{13}
\]
Indeed condition further on all of \([X]_{m'}\) and use
the chain rule on V, losing at most
\(I(P;[X]_{m'}\mid\mathcal C)\) from its entropy.
When r is small, there is a special shift taking the
most probable digit of p to that of q. If the shift from
\(V(j)\) and the carry is different, one of the two
conditional vectors \(p^P,q^P\) gives probability at
least \(1/2\) to the complement of its respective
most probable baseline digit. In particular for such a
realization \(\Delta_P\ge\tfrac12\log(1/r)-\log2\),
by the binary entropy inequality. Write t for the
conditional probability of such shifts given
\(\mathcal B_j\). For \(r\le\delta\) sufficiently small,
\[
 b_j\le t\log(eQ/t)\le
            C_Q\mathbb E(\Delta_P\mid\mathcal B_j)
                        +C_Q\sqrt\delta\,r .
\]
For \(t\ge r^2\) use the divergence bound, and for
\(t<r^2\) use \(r^2\log(eQ/r^2)\ll_Q \sqrt\delta\,r\).
When r is zero the shift is certain.

If \(c>0\), choose \(\delta\) small by (12). Then the
indices with \(r>\delta\) still have total integrated
entropy in (13) at least \(nc/2\). Their total mass
is \(O_\delta(n)\) and \(b_j\le\log Q\). It follows that
for some fixed \(\xi,\gamma>0\),
\[
                \sum_{j<m'}m_n\{b_j>\xi\}\ge\gamma n            \tag{14}
\]
for all large n on the chosen sequence, with the same
conclusion after reducing \(\gamma\) to omit any fixed
number of final positions since \(m(B)=o(n)\).

## 7. A translate forces impurity throughout a block

Fix l. At each start \(j\le m'-l\) use the same definitions
as in §6, with an l-digit block in place of each next digit
in the vectors p,q and their refinements. Keep the single-digit
entropy \(b_j\) from §6. Thus \(q^P\)
is a translate of \(p^P\) by the l-digit V block plus
the known carry. The sum of integrated divergences is
still \(o(n)\) at fixed l, by the chain rule, counting
each digit at most l times in (7).

For an l-digit law u on \(\mathbb Z/Q^l\mathbb Z\) let
\(J_l(u)\) be the expected average Gini impurity of its
successive digits given the preceding digits. This is
continuous on the finite simplex, since contributions
from prefixes of zero probability vanish. On
\(b_j>\xi\), whenever the conditional average of the
two block divergences given \(\mathcal B_j\) is sufficiently
small in terms of \(l,\xi\), we have
\[
               \mathbb E(J_l(p^P)\mid\mathcal B_j)\ge1/3.        \tag{15}
\]
To verify this take a putative sequence with divergences
tending to zero. Pass to limits of the two baseline vectors
and the distribution of the shift. By Pinsker the refined
vectors approach the corresponding baseline vectors in
conditional mean, so every shift of positive limiting
probability takes the limiting first vector to the same
second vector. Since the shift modulo Q has entropy at
least \(\xi\), two such shifts differ by t nonzero
modulo Q. The limiting first law is therefore invariant
under translation by t, hence by \(Q^i t\) at each
position \(0\le i<l\). That translation fixes all lower
digits and shifts the current digit by a nonzero amount.
Each conditional digit vector thus has maximum at most
\(1/2\) and impurity at least \(1/2\). This works even
for composite Q. Continuity proves (15).

The left side of (15) is precisely the conditional
expectation given \(\mathcal B_j\) of
\[
                       \frac1l\sum_{i<l} U_{n,j+i}\circ T^n .
\]
In fact after giving P, each successive prediction in
the block conditions on the earlier X digits at that
same context. By (14)–(15) and the negligible total
divergence, the sum over j of the \(m_n\)-masses where
this average exceeds \(1/6\) is bounded below by a
positive constant times n, independent of l for each
fixed l and sufficiently large n. We used only that the
average is at most one. Since \(m_n\le m\) and m is
invariant, this contradicts (10) for large l. Thus
\(c=0\), completing (2).
