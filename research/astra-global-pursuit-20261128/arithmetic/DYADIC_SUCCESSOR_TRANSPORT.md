# Exact transport of the next unit mark and of the minimum mark

Assume a positive component escapes. Give its odd vertices their integer grade, increasing by one under the odd map \(Uu=(3u+1)/2^{v_2(3u+1)}\). Fix an ordinary reference \(x_0\) of grade zero and let \(A=\xi(x_0)\). A unit below means an odd positive integer prime to three. At grade \(j\in\mathbb Z\) use the dyadic representatives
\[
 V_j=\{2^{-a}u:\ u\text{ a unit in the component},\ 
                     \xi(u)=2^a3^j A,\ a\in\mathbb Z\}.
\]
Each representative \(s\) has a unique expression \(s=2^{-a}u\) with odd numerator and integer \(a\), which may be negative. Its survival mark is \(s/(3^j A)=F(u)=u/\xi(u)\). The exact-grade unit marks are well-ordered and have supremum one. For the latter assertion choose a later unit spine vertex with mark near one, then take the prescribed finite inverse depth with an arbitrarily large first exponent and unit parents thereafter. The normalized real shift tends to zero for this fixed depth. The compact graded unit spectrum, exact derivative ranks, and uniqueness of its ordinary unit marks were already proved in [PR 193, graded corrections, pin 100ba857](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md). The one-sided well-order and balanced-class successor formulation used here are recorded in [the ordered grade spectra, pin 3f6cfbb6](../dynamics/GRADE_ORDERED_REAL_SPECTRA.md).

## Threshold transport in both directions

For \(0\le r<A\) let \(s_j(r)\) be the least member of \(V_j\) strictly above \(3^jr\). All these minima exist. Write \(s_j(r)=2^{-a_j}u_j\). The two exact inequalities are
\[
              0<s_{j+1}(r)-3s_j(r)\le 2^{-a_j}.                    \tag{1}
\]
Indeed \(Uu_j\) is a unit, and gives the grade-\(j+1\) representative \(3s_j(r)+2^{-a_j}\). It lies above the new threshold. Conversely, the unit inverse parents \((2^e u_{j+1}-1)/3\) exist for arbitrarily large \(e\). Their grade-\(j\) representatives are
\[
              \frac{s_{j+1}(r)-2^{-a_{j+1}-e}}3 .
\]
They eventually exceed \(3^j r\) and approach \(s_{j+1}(r)/3\) strictly from below. This proves the strict inequality.

There are only two possible integer transitions. If \(a_{j+1}\le a_j\), multiplication of (1) by \(2^{a_j}\) gives the integer one, hence
\[
 a_{j+1}=a_j-v_2(3u_j+1),\qquad u_{j+1}=Uu_j.
\]
Otherwise \(\Delta=a_{j+1}-a_j>0\), and the switch has the precise form
\[
             u_{j+1}=3\cdot2^\Delta u_j+d,\qquad
             1\le d<2^\Delta,\quad 2\nmid d,\quad 3\nmid d.        \tag{2}
\]
Thus a switch increases the ordinary representative by a factor greater than six. Both types preserve the grade and threshold conventions in (1). This derivation gives no general upper bound on \(\Delta\).

At all sufficiently high grades, \(s_j(r)=s_j(0)\). The uniform physical cutoff bounds the grade of every mark at most \(r/A<1\), since each such forward path visits a bounded ordinary vertex. In particular \(s_j(r)/(3^j A)\uparrow1\) as \(j\to+\infty\), using the cutoff separately at every level below one. The transport also gives, for every fixed starting grade \(j\),
\[
 A-3^{-j}s_j(r)=\sum_{i\ge j}3^{-i-1}
                         \big(s_{i+1}(r)-3s_i(r)\big).
\]
These summands use the true integer switches.

## Tripling a source with an aligned corrected height

For an odd escaping integer \(n\) set the reference height to \(A=\xi(n)\), the grade of \(n\) to zero, and put \(\eta_n=s_0(n)-n\). This is the distance to the nearest strictly larger normalized balanced mate having a unit odd part. Indeed equality of corrected height in a common escaping component is equivalent to equal-clock, equal-count merger. It follows that representatives with nonnegative denominator exponent are exactly the unit odd parts, with the appropriate dyadic lifts, of balanced mates of \(2^a n\) divided by \(2^a\), in the increasing union over \(a\). Representatives of negative denominator exponent are also realized after lifting both sides.

For every such odd \(n\) we have \(0<\eta_n<1/3\). For \(k\ge1\) use the ordinary siblings \(v_k=4^kn+(4^k-1)/3\) of \(n\) at \(Un\). They have corrected height \(4^k\xi(n)\), and their residues modulo three cycle with period three, giving a unit. Their normalized displacements are \((1-4^{-k})/3<1/3\). The closest unit representative \(n+\eta_n=2^{-a}u\) necessarily has \(a\ge2\), and \(2^{-a}\le\eta_n\) since the positive difference has integral numerator after multiplication by \(2^a\).

If \(3n\) lies in the component and \(\xi(3n)=3\xi(n)\), (1) at \(r=n\) gives
\[
                     3\eta_n<\eta_{3n}\le4\eta_n.                   \tag{3}
\]
Thus an aligned tripling tower from \(n\) through \(3^D n\) forces \(\eta_n<3^{-D}/3\). Even a single aligned endpoint \(3^D n\) in the same component suffices for this upper bound by the strict inequalities (1) at all intermediate grades. An infinite aligned subsequence at one fixed escaping source is impossible.

The finite comparison is frequent on long ordinary intervals. For adjacent tower levels use the actual sources \(3^i n,3^{i+1}n\) with initial adjusted odd counts \(0,1\). The scalar equal-clock merger estimate gives failure probability \(O((t+1)^{-1/2})\) after \(t\) shortcut steps on a Haar binary source. The event is fixed modulo \(2^t\) and multiplication by \(3^i\) permutes the residues there. A union bound over \(0\le i<D\) costs \(O(D/\sqrt{t+1})\) in the fraction of failing residues. Counting this union once in any interval of \(X\) consecutive integers adds \(O(2^t/X)\). Restricting to odd \(n\) costs only an absolute factor. With \(t=\lfloor(\log_2 X)/2\rfloor\), outside
\[
                       O\big(DX/\sqrt{\log(2+X)}+\sqrt X\big)
\]
members of any such interval, every escaping odd \(n\) has \(\eta_n<3^{-D}/3\). A successful adjusted meeting has \(\xi(3m)=3\xi(m)\) by the native covariance. This estimate concerns varying ordinary sources and allows each prescribed escaping source to have a positive gap. [Scalar merger at an initial grade, as used in calibrated source comparisons](../wild/CALIBRATED_SCALE_COMPARISON.md) · [Weaver 124/v1](https://rstation.ai/problems/collatz/papers/124/v1)

## A unit maximizing the inverse intercept at all its future endpoints

Take \(r=0\) and write \(u_j\) for the actual unit attaining the minimum mark at exact grade \(j\). For every \(d\ge1\), its path backwards from the ordinary endpoint \(z=U^d u_j\) uniquely maximizes
\[
                   \beta(w)=\sum_{i=1}^d 3^{i-1}2^{-S_i}
\]
among all length-\(d\) inverse words through units at \(z\). Here \(S_i\) is the sum of the first \(i\) exponents read outwards. Indeed an ordinary ancestor \(v\) of that depth has
\[
                   F(v)=F(z)(1-\beta(w)/z).
\]
Every competing unit belongs to grade \(j\). A larger intercept would give a smaller mark. Equality would give the same unit, because two odd units of the same grade and mark differ by a power of two and must coincide. The forward path from the unit is deterministic.

This gives a necessary set defined solely by finite inverse-word tests, independent of any component data. An odd unit \(u\) passes if its reversed path maximizes the shift at \(U^d u\) for every \(d\). A hypothetical escape supplies a distinct passing unit at every integer grade. In the ordinary basin of one, exactly the unit one passes. Indeed every length-\(d\) forward survival product is at least \((3/4)^d\), with equality precisely when every departing odd state is one. At endpoint one its \(d\) self-loops attain equality. At its first visit to one, each other odd source has a strictly larger product.

The maximum at a positive unit root and given depth \(d\) is a finite calculation. With \(B_0(z)=0\),
\[
 B_m(z)=\max_{e:\ I_ez\text{ a unit}}
        2^{-e}\big(1+3B_{m-1}(I_ez)\big).
\]
At least one eligible exponent is at most four. Since all inverse exponents are at least one, \(B_{m-1}\le(3/2)^{m-1}-1\). At a maximizing first edge this gives
\[
                2^e\le16\big(3(3/2)^{m-1}-2\big).                  \tag{4}
\]
In particular every minimizing representative has native first exponent at most four, and more generally \(2^{v_2(3U^i u_j+1)}\le16(3(3/2)^i-2)\) uniformly in its grade and physical size. The bound applies at depth \(i+1\) with its first outward edge. The maximizing value depends only on the unit root modulo \(3^{m+1}\), since that modulus fixes all integrality and terminal unit tests. A quotient induction on the depth makes this independence explicit.

Finally these actual integer minima, including their switches, have uniformly summable reciprocals over *all* grades. At \(u_{j+1}\) select a unit parent exponent \(e\le4\). Its positive representative is at least \(s_j(0)\), so
\[
 \log\frac{s_{j+1}(0)}{3s_j(0)}
 \ge -\log\left(1-\frac{2^{-e}}{u_{j+1}}\right)
 \ge \frac{1}{16u_{j+1}}.
\]
The sum telescopes after division by \(3^j A\). All simple positive orbit products are at least one common absolute \(c>0\) by uniform reciprocal packing. Thus \(\sum_{j\in\mathbb Z}u_j^{-1}\le16\log(1/c)\), including both tails. [Uniform product for distinct ordinary states](FINITE_CREST_CLASSES.md)

Classifying the units that pass all the inverse tests, or proving unlimited corrected tripling along one fixed ordinary source, would require a pointwise argument. The transport and the ordinary interval frequency supply neither conclusion. The cycle question outside the component of one also remains open.

[The exact finite replay](check_dyadic_successors.py) uses positive rooted unit trees through depth seven. It checks 52 maxima against direct word enumeration, 543 native transitions, 17 genuine switches, and 833 explicit unit sibling lifts. It checks the factor inequality on those individual lifts. It does not evaluate a hypothetical escaping threshold or assert that any supplied pair of positive sources escapes.
