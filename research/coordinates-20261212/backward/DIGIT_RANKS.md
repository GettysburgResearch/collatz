# An obstruction to descent by summing digit costs

**PROPOSED written theorem, independent of the analytic inputs in
the other notes.** Use the ordinary shortcut map
\(T(2n)=n,\ T(2n+1)=3n+2\). We investigate the shape of a
potential for individual high states. This concerns a restricted
family of descent methods. It supplies no counterexample to
Collatz and no proof of convergence.

## 1. Result

Take **any finite list** of integer bases \(b\ge2\), including
multiplicatively dependent bases if desired. In each use a real,
right-continuous function \(f_b\) of bounded variation on the
circle. Put
\[
 L_b(n)=1+\lfloor\log_b n\rfloor,\qquad
 V_b(n)=\sum_{j=1}^{L_b(n)} f_b(n/b^j\bmod1),\qquad
 R(n)=\sum_b V_b(n)+E(n).
\]
A cost on a finite block of consecutive digits, with any rule
using the same block positions relative to the current digit,
is covered after an \(O(1)\) change at the ends. For instance
use a step function on the intervals of the appropriate
\(b\)-adic partition. One can also count normalized leading
parts at **each** scale with a bounded-variation test.

Suppose
\[
    R(Tn)\le R(n)\quad\text{for all sufficiently large n},
       \qquad E(n)=o(\sqrt{\log n}).
\]
Then
\[
             \boxed{\displaystyle
           \sum_b V_b(n)=O(1),\qquad R(n)=o(\sqrt{\log n}).}       \tag{1}
\]
In fact the contribution of each multiplicative dependence
class is a constant times \(\log n\) up to bounded error, and
the constants sum to zero. Thus with **bounded** error such a
rank cannot even tend to infinity. With the stated little-oh
error a decrease by at least one on every sufficiently high
step is impossible, as the halving chain from a power of two
would require order \(\log n\) of decrease.

The proof has two parts. A single signed inequality forces
a bounded-variation coboundary at each separate base. A second
multiplier, independent of the base, removes the freedom to
have a nonconstant block cost modulo coboundaries.

## 2. Separating different digit scales

Within a class of multiplicatively dependent integer bases use
a common base B that is a power of each. Such a B exists by
prime factorization, taking a common multiple of the integer
exponents of the primitive base. For \(B=b^h\), grouping h
consecutive positions replaces \(f_b(x)\) by
\(\sum_{s=0}^{h-1}f_b(b^s x)\) at each B position with a
bounded error at the top. Therefore we assume the distinct
bases pairwise multiplicatively independent, and include these
bounded errors in E.

For a large real X, \(m_b=\lfloor\log_b X\rfloor\), and
right-continuous bounded-variation mean-zero functions \(F_b\),
write
\[
           A_b(t)=\sum_{j=1}^{m_b}F_b(t/b^j),\qquad 0\le t<X
\]
using periodic arguments. Expectations below use uniform t.
We will use
\[
 \mathbb E A_b=O(1),\qquad
 \mathbb E A_b A_c=o(\log X)\quad(b\ne c).                       \tag{2}
\]
The mean follows by summing \(O(b^j/X)\) from the incomplete
periods. To prove the cross estimate put \(u=b^j,v=c^k\).
The average of \(F_b(t/u)F_c(t/v)\) is
\(O(\min(u/v,v/u))\). For \(u\le v\) use the primitive of
the first factor, bounded by \(O(u)\), and variation of the
second on the sample interval \(O(1+X/v)\). Reverse the
roles otherwise. The pairs with \(|\log(u/v)|>H\) then cost
\(O(e^{-H}\log X)\) in total, summing the geometric tails
for each j.

At fixed H there are \(O_H(\log X)\) remaining pairs. Replace
both functions by fixed trigonometric polynomials with mean zero
and small \(L^2\) error. The squared averages of the individual
errors over t are at most twice their circle squared norms, since
both \(u,v\le X\). Hence Cauchy–Schwarz costs an arbitrarily
small multiple of \(\log X\) at fixed H. For any two retained
nonzero frequencies p and q the absolute average is at most
\[
             \min\{1,\ C/(X |p/u+q/v|)\}.
\]
If \(|p+qu/v|\ge\epsilon\), sum \(O(u/(\epsilon X))\)
over the bounded number of k per j and then over j. For the
other pairs the logarithm \(j\log b-k\log c\) is in an
interval of length \(O_{p,q}(\epsilon)\) about one fixed value,
or no pair qualifies. The irrational rotation by
\(\log b/\log c\) gives \(O_{b,c,p,q}(\epsilon\log X)+o(\log X)\)
such pairs. This elementary rotation estimate follows by summing
each nonconstant integer Fourier mode as a geometric progression
and approximating interval indicators above by continuous tests.
First let X grow and \(\epsilon\) decrease for the fixed
polynomials, then improve the approximations and increase H.
This proves (2).

## 3. Fluctuations in one base

Fix b and let \(D_b x=bx\bmod1\). For a mean-zero right-continuous
bounded-variation function F, write
\[
   Lh(x)=\frac1b\sum_{r=0}^{b-1}h((x+r)/b),\qquad
   h=\sum_{k\ge1} L^k F,\qquad g=F+h-h\circ D_b.
\]
The variation of \(Lh\) is at most \(1/b\) times the variation
of h, by summing the disjoint subintervals in one period.
For mean-zero functions the supremum norm is bounded by the
variation. Thus the series converges uniformly to a
right-continuous bounded-variation function and \(Lg=0\).
In particular the partial sums of F along \(D_b\) differ from
those of g by at most \(2\|h\|_\infty\).

For a uniform circle point x the variables \(g(D_b^i x)\) have
conditional mean zero given \(D_b^{i+1}x\), by the formula for
L. They are pairwise orthogonal and the squared norm of their
sum through \(0\le i<m\) is \(m\|g\|_2^2\). Its fourth moment
is \(O(m^2)\). To see this add successive terms in reverse
order. If U is the sum of the last k terms and Z the term
being added, the term \(4U^3 Z\) has zero mean. The other
increments of the fourth moment cost \(O(1+\mathbb E U^2)\)
since Z is bounded. Sum over k.

Over the real interval of §2 the function \(A_b(t)\) is the
same sum for \(F=F_b\), \(x=t/b^{m_b}\bmod1\).
Its sampling density on the circle is between \(1/2\) and 2,
since \(1\le X/b^{m_b}<b\). Consequently
\[
 \mathbb E|A_b|^4\ll(1+\log X)^2,\qquad
 \mathbb E |A_b|^2\gg\log X\quad\text{if }g\ne0\text{ in }L^2.     \tag{3}
\]
If \(g=0\), \(F=h\circ D_b-h\) everywhere by right
continuity. We use the pointwise conclusion even at terminating
digit expansions.

## 4. The two inequalities

We apply the estimates to \(F_b=f_b\circ D_a-f_b\) first with
\(a=2\), then with \(a=3\). For the first choice use the even
edge \(R(2n)-R(n)\ge0\). For the second use odd n and the
edge \(R((3n+1)/2)-R(n)\le0\). We detail how the half on the
second edge is removed.

The comparison with real t used here is the following. If
\(n=n(t)\) is an integer with \(|n-t|\le2\), then replacing
\(V_b(an+d)\) by \(\sum_{j\le m_b} f_b(a t/b^j)\) costs
\(O(1)\) in expected absolute error for fixed positive integer
a and bounded integer d, on the range \(an+d>0\).
Indeed the expected absolute length difference is bounded,
by summing geometric tails for samples below \(X/b^k\);
above X only a bounded change is possible. At each padded
position the change in argument is \(O_{a,d}(b^{-j})\).
Integrate the variation measure over that neighborhood. The
sampling density of \(at/b^j\bmod1\) is at most two, so the
expected change is \(O_{a,d,f_b}(b^{-j})\). Sum over j.
The same estimate holds when choosing odd n within distance
two, and with positive bounded samples included at the lower
end of the interval.

Take \(n=\lfloor t\rfloor+1\) for the even-edge test.
With \(A=\sum_b A_b\) for \(a=2\), the inequality and this
comparison give
\[
                      \mathbb E A^-=o(\sqrt{\log X})
\]
where \(A^-=\max(0,-A)\); the errors from E are bounded by
the supremum through \(O(X)\), which is \(o(\sqrt{\log X})\).
The bounded initial exceptional range costs \(O(1)\) in this
estimate. Since \(\mathbb E A=O(1)\), also
\(\mathbb E |A|=o(\sqrt{\log X})\). The fourth moment bound
(3) and interpolation give \(\mathbb E A^2=o(\log X)\).
Thus by (2) all individual second moments are \(o(\log X)\).
By (3), for every b we have a pointwise coboundary
\[
       f_b\circ D_2-f_b=h_b\circ D_b-h_b.                         \tag{4}
\]

In particular \(V_b(2m)-V_b(m)=O(1)\) **uniformly** in the
positive integer m. The length change is bounded and the
remaining sum of (4) telescopes. In the odd edge put
\(m=(3n+1)/2\) and replace \(V_b(m)\) by \(V_b(3n+1)\)
at this bounded cost. Take an odd n within distance two of t.
The identical argument for \(a=3\) now bounds
\(\mathbb E A^+\), the positive part, by \(o(\sqrt{\log X})\).
It gives (4) with 3 in place of 2, with possibly a different
transfer function.

## 5. A second multiplier forces a constant cost modulo differences

Fix b and abbreviate \(f=f_b\). Choose \(a\in\{2,3\}\)
multiplicatively independent of b. For every nonzero integer n
let
\[
     S(n)=\sum_{\substack{j\in\mathbb Z\\ b^j n\in\mathbb Z}}
                                     \widehat f(b^j n).
\]
This sum is absolutely convergent by
\(\widehat f(k)=O(1/|k|)\) for \(k\ne0\), from integration
by parts. The corresponding sum for \(f\circ D_a\) at an
index of the form \(a n\) is exactly \(S(n)\): coefficients
vanish at frequencies indivisible by a and otherwise undo
multiplication by a. The sum of coefficients of a coboundary
\(h\circ D_b-h\) over any such class is zero by telescoping.
Therefore (4) and its version for 3 give
\[
                              S(a n)=S(n).
\]
In the class of \(a^j n\) remove all whole factors b to obtain
an integer representative \(r_j\) not divisible by b. Then
\(|r_j|\to\infty\), because repetition would make powers
of a and b equal. Hence \(S(n)=S(r_j)=O(1/|r_j|)\)
and all the sums vanish.

Use §3 again for \(F=f-\int f\). Its corresponding g has
\(Lg=0\), so \(\widehat g(bk)=0\) for every k. Its sums S
are unchanged by the coboundary, hence zero. The only
possible term on a nonzero class is the representative not
divisible by b, so it too vanishes. This proves \(g=0\) by
Fourier completeness. The pointwise conclusion of §3 gives
\[
                        V_b(n)=(\textstyle\int f_b)L_b(n)+O(1).
\]
Thus \(R(n)=c\log n+o(\sqrt{\log n})\) with
\(c=\sum_b(\int f_b)/\log b\).

The halving chains from \(2^k\) to a fixed high power of two
imply \(c\ge0\). Conversely all k steps from \(2^k-1\) to
\(3^k-1\) are odd departures, with intermediate values
\(3^i2^{k-i}-1\). These arbitrarily high chains and the sign
of the rank change imply \(c\le0\). This proves (1).
