# A separated real and ternary potential on the ordinary diagonal

Work with the integer shortcut map and its two affine maps
\(f_0(z)=z/2,\ f_1(z)=(3z+1)/2\).
The following calculation identifies exactly where an attempted positive
transfer certificate encounters ordinary orbits. It also gives a uniform
finite-source approximation over all nonperiodic integer targets.

## An alias at every grade

Write \(F_w(x)=(3^q x+C_w)/2^t\) for a chronological word of raw
length \(t\) and odd count \(q\). The parity map extends to the
triadic rationals \(\mathbb Z[1/3]\) using the parity of their numerator.
Every such rational enters the integers. At exact denominator \(3^l\),
an even step preserves the denominator. An odd step reduces its exponent
by one. Before the next odd step only finitely many halvings are possible
at a nonintegral site. Thus first integer entrance occurs directly after
the \(l\)-th odd step.

In particular, for every \(q\ge1\) and every integer \(p\) coprime to
three with \(1+p/3^q>0\), start from this rational and stop at its first
integer \(n\). Its word satisfies exactly
\[
             2^t n-3^q-C_w=p.
\]
For the unseparated real and ternary anchor 1 the weighted term
\[
  (2^{-s})^{t-q}\big((3/2)^s3^{-\alpha}\big)^q
   |n-F_w(1)|^{-s}|n-F_w(1)|_3^{-\alpha}
  =3^{(s-\alpha)q}3^{\alpha v_3(p)}|p|^{-s}
\]
can therefore grow at every grade for fixed \(p=1\). Its target can
depend on the grade and can belong to the standard cycle. This observation
alone gives no divergent series at a specified target outside that cycle.

## Exact entrance and ordinary occupation

For \(1<\alpha<s\), take distinct local anchors \(i\) in the complex
plane and \(-1\) in the ternary integers. Define
\[
 K(x)=(1+x^2)^{-s/2}|x+1|_3^{-\alpha},
 \quad x\in\mathbb Z[1/3],\quad x\ne-1 .
\]
The isolated pole \(-1\) stays at the signed fixed point and supplies no
positive target. Let \(J(x)\) be the first integer entered, counting an
integer start at time zero. Write
\[
 I(r)=\sum_{J(x)=r,\ x\ne-1} K(x).
\]
This is a finite measure on ordinary integers, and \(I(r)\ge K(r)>0\)
at every positive integer. Indeed the contribution at reduced denominator
\(3^l\), \(l\ge1\), is at most
\[
 3^{-\alpha l}\sum_{p\in\mathbb Z}(1+p^2/3^{2l})^{-s/2}
       \ll_s 3^{(1-\alpha)l}.
\]
For integer starts, group \(x+1=3^j u\) by \(3\nmid u\). Summability
follows from \(s>1\) and \(s>\alpha\).

More precisely \(\sum_r I(r)(1+|r|)^b<\infty\) provided
\[
 b\ge0,\quad s-b>\max(1,\alpha),\quad (3/2)^b 3^{1-\alpha}<1.
\]
Each odd step multiplies \(1+|x|\) by at most \(3/2\), and an even
step does not increase it. Apply the preceding estimates with \(s-b\).
One can arrange any prescribed finite \(b\) by choosing \(\alpha,s\).

For \(n>0\) define the nonnegative centre series
\[
 W(n)=\sum_w(2^{-s})^{|w|-q(w)}
   \big((3/2)^s3^{-\alpha}\big)^{q(w)}
   |n-F_w(i)|^{-s}|n-F_w(-1)|_3^{-\alpha}.
\]
There is an exact identity of extended nonnegative numbers
\[
             W(n)=\sum_{r\ge1} I(r)
                      \sum_{j\ge0}1_{T^j(r)=n}.                 \tag{1}
\]
For a word in the centre sum the decoded value \(x=F_w^{-1}(n)\) is
triadic. Repeated inverse steps \(g_0(y)=2y\) and
\(g_1(y)=(2y-1)/3\) give, respectively, an even and an odd triadic
numerator after reduction. Hence its full forward word is legal. The
affine coordinate differences cancel the prefactor exactly, leaving
\(K(x)\). Conversely every triadic visit to \(n\) yields this word,
including repetitions at different dates. It must first pass through a
positive integer since integer zero and negative integers stay nonpositive.
Grouping visits by first integer proves (1). The smeared real anchor has
removed the small-numerator aliases as a source of infinite entrance mass.

At each nonperiodic target \(n\), (1) reduces to the entrance mass of its
ordinary predecessor set, giving \(0<W(n)\le\sum I\). If the parameters
admit moment \(b>0\), removing integer entrances \(r>M\) costs
\(O(M^{-b})\) uniformly over **all nonperiodic targets**. Every positive
cycle vertex has infinite potential. On a hypothetical escaping component
\(B\), along any forward spine \(n_j\to\infty\) the predecessor sets
increase to the entire component, so \(W(n_j)\to\sum_{r\in B}I(r)>0\).
This explains why pointwise finiteness at every nonperiodic integer still
allows escape.

If the total branch coefficient
\(2^{-s}+(3/2)^s3^{-\alpha}\) is below one, the word coefficients alone
have a convergent total. This occurs, for example, for \(s=2,\alpha=3/2\).
The remaining centre factors cannot be dropped when summing over integer
targets. Indeed (1) gives the proposed global trace exactly as the
entrance-weighted ordinary occupation above 2. No bound proving that trace
finite or that the nonperiodic potential tends to zero has been obtained.
