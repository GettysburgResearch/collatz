# A uniform cutoff for repeated square classes of prefix offsets

**Proposed written theorem.** Use the same notation and rational abc input as [Classes](../offsets/CLASSES.md), with abc constant \(K\ge1\) at exponent \(1+10^{-4}\). Assume also the rational special case of [EffectiveSubspace](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean). Write all logs in base two. For each positive odd launch \(X\), the offset classes \(D_k(C_j)\) are pairwise distinct in j, simultaneously for all \(k\ge2\), throughout
\[
      j\ge 2^{2^{120080}}(1+\log X)                              \tag{1}
\]
when \(K=2^{2^{2^{120078}}}\) as in Classes. The much smaller requirement (2) below works for other choices of K. The cutoff is impractical.

The cited [further theorems](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html) include rational abc. Sutherland's [verification summary](https://math.mit.edu/~drew/alpoge-anon-claude/index.html) includes the published effective statements. The deduction here is separate from those Lean checks. It excludes a repeated class even for very fast growth. It gives no reason why two offsets of a nonconvergent launch must share a class.

## 1. A hypothetical pair

It suffices to treat squares, by Classes. Recall
\[
 2^{A_i}x_i=3^i X+C_i,\qquad
 C_i=\sum_{0\le h<i}2^{A_h}3^{i-h-1},\qquad A_{i+1}-A_i\ge1.
\]
The \(x_i\) are the successive positive odd states and \(X=x_0\). All \(C_i\), \(i>0\), are coprime to 6. Suppose two square classes agree at \(j<l\), where
\[
              j\ge 2^{2^{1200}}+10^{10}(1+\log K+\log X).         \tag{2}
\]
Write
\[
 s=A_j,\quad t=A_l,\quad p=j/l,\quad a=s/l,\quad b=t/l,
 \qquad \gamma=\log 3,\quad c=1-\gamma/2 .
\]
We use \(1.5849<\gamma<1.585\) and the generous margin
\[
            1+\log K+\log X+10\log l+2^{40}<10^{-8}l .
\]
By Classes, \(\log x_l>.44l\) and \(\log\operatorname{rad}(C_l)\ge .9995t\).

We need a uniform polynomial bound on the normalized offsets, including when some state repeats. Write
\[
          Z_i=\frac{2^{A_i}x_i}{3^i X}
             =\prod_{h<i}\left(1+\frac1{3x_h}\right).
\]
Then \(1<Z_i\le l^4\) for \(1\le i\le l\). Indeed if no state repeats, the reciprocal sum up to l is at most \(1+\ln l\). If a cycle is entered, a period of length at least \(l/2\) permits at most two occurrences of each state among the first l departures, taking the primitive period. For a shorter period each state y in the cycle reaches \(x_l\) in fewer than \(l/2\) steps. Hence \(y+1\ge(x_l+1)(2/3)^{l/2}\) and the reciprocal sum over the cyclic part is at most one. The preperiod is simple. In all cases the product bound follows from \(1+z\le\exp z\). In particular
\[
  \gamma i-2\le\log C_i\le\gamma i+\log X+4\log l,\qquad
 1\le b<1.15 .                                                    \tag{3}
\]
The upper bound on b uses \(t+\log x_l=\gamma l+\log X+\log Z_l\).

## 2. The two simultaneous restrictions

Use the entire greatest common divisor
\[
 D=\gcd(C_j,C_l),\qquad C_j=D u^2,\qquad C_l=D v^2,
 \qquad d=(\log D)/l .
\]
Thus u and v are coprime positive integers. With \(\Delta=l-j\), composition gives
\[
 D(v^2-3^\Delta u^2)=2^s C_{j,l},
 \qquad C_{j,l}=\sum_{j\le i<l}2^{A_i-s}3^{l-i-1}
              <2^{t-s-\Delta}3^\Delta .                          \tag{4}
\]
The bound follows by \(A_i\le t-(l-i)\) and a geometric sum. The inner offset is odd. Reduction modulo four shows \(\Delta=2q\) is even. Set \(w=3^q u\), so that \(v>w\) and \(\gcd(v,w)=1\).

We have
\[
 2b-\gamma-.0013\le d\le\gamma p+10^{-8},
 \qquad d+a+c(1-p)\le b+.0005 .                                  \tag{5}
\]
Indeed \(\operatorname{rad}(C_l)\le Dv\) gives \(\log D\ge1.999t-\log C_l\). Use (3) for both outer bounds on d. For the other inequality apply abc to
\[
                      (v+w)/2=(v-w)/2+w .
\]
The summands are coprime, and the product of the two half-sums in this display is \(2^{s-2} C_{j,l}/D\). Since D is odd it divides \(C_{j,l}\). The radical of the triple is at most \(6u C_{j,l}/D\). As \(v>3^q u\) this gives
\[
 \log D+\gamma q
 \le \log C_{j,l}+\log(12K)+10^{-4}\log(6u C_{j,l})
 \le \log C_{j,l}+.0005l.
\]
Here \(\log u\le .8l\) by (3) and \(\log C_{j,l}\le t+(\gamma-1)\Delta<1.74l\) by (4). Use (4) again to obtain (5).

In particular
\[
                 .26<p\le a<.48,\qquad 2.08<b/a<3.85 .           \tag{6}
\]
In fact \(a/b\ge p/b\ge (2-\gamma-.0014)/\gamma>.26\), and \((1-c)a\le\gamma-1-c+.0018\) by (5) and \(p\le a\).

## 3. Five coordinates and one basis change at each of two places

Exactly one of \(w-v,w+v\) has order \(s-1\) at 2 by (4), since one has order one. Choose the corresponding \(\sigma\in\{1,-1\}\) and put
\[
 B=\frac{w-\sigma v}{2w},\qquad \rho=\frac{1-\sigma}{2},\qquad
 Z=Z_j.
\]
The exact denominator of B is w. The basic data are
\[
 \begin{array}{lll}
 v_2(B)=s-2,&v_2(Z)=s,& Z_l=1+(Z-1)(1-2B)^2,\\
 v_3(B)=-q,&v_3(Z)=-j-v_3(X).&
 \end{array}                                                     \tag{7}
\]
The real difference obeys
\[
        \log|B-\rho|\le t-l-(\gamma-1)j .                         \tag{8}
\]
Indeed \(|B-\rho|=(v/w-1)/2\le(v^2/w^2-1)/4\). Apply (4) and \(C_j\ge3^{j-1}\). The upper bound in (8) is negative by (3) and (6), so \(|B|<2\).

Consider the vector of five rational coordinates
\[
                    Y=u^2X(1,B,Z,B^2,BZ).
\]
All coordinates are integral outside two and three. We display linear forms by their values after suppressing the same common factor \(u^2 X\). At 3 retain the coordinate forms. At infinity replace B by \(B-\rho\) throughout the five coordinates. At 2 use the forms
\[
      1,\quad B,\quad B^2,\quad B(Z+4B),\quad
                         3Z+12B+4B^2-8BZ .                       \tag{9}
\]
These lists are bases. The gain at 2 follows from the exact identities
\[
 \begin{aligned}
 (1-2B)^2(Z+4B)&= Z_l-12B^2+16B^3,\\
 (1-2B)^2(3Z+12B+4B^2-8BZ)&=(3-8B)Z_l+16B^4 .
 \end{aligned}
\]
Since \(2s<t<4s-4\) by (6), the orders of the five forms in (9) are
\[
                0,\quad s-2,\quad 2s-4,\quad 3s-4,\quad t .
\]
Their sum exceeds that of the coordinate orders by \(t-2\).

Put \(S=\{\infty,2,3\}\), with \(|p|_p=p^{-1}\). Before this saving at 2, the binary log of the unnormalized product of the 15 local values is at most
\[
  10\log u+5\log X+4\big(\gamma q-s+2+t-l-(\gamma-1)j\big)
            +2\big(\gamma j+\log X-s+4\log l\big) .
\]
The two degree sums are 4 for B and 2 for Z. The common factor contributes at most its real log at each coordinate, and the rest follows from (7) and (8). Since \(2\log u\le (\gamma p-d+10^{-8})l\), division of this upper bound by l gives at most
\[
 \begin{aligned}
   (\gamma+4)p-5d+2\gamma-6a+4b-4+10^{-6}
      &\le 7\gamma-10-(2-\gamma)a+.0066\\
      &< .995 .
 \end{aligned}
\]
Here (5), \(p\le a\), \(b\ge1\), and (6) were used. After (9) the resulting log product is below \(-.004 l\).

## 4. The effective input

For a rational vector write h for the binary logarithm of its projective height, the maximum coordinate norm after scaling to primitive integers. For a scalar use \(h(z)=h(1,z)\). We have
\[
       .4l<\gamma j\le h(Z)\le h(Y)\le 2h(B)+h(Z)<4l .
\]
Indeed the denominator of Z is divisible by \(3^j\) and divides \(3^jX\), giving \(h(Z)\le\gamma j+\log X+4\log l\). Also \(h(B)\le1+\log w\le1+\log v\le1+.8l\). The upper bound on \(h(Y)\) follows by homogenizing to degrees two and one in the two scalars.

Here is the exact specialization of EffectiveSubspace being used. Take the rational field, dimension 5, a list of 15 forms (duplicates permitted), finite places 2 and 3 and the integer parameter \(4096-1\). The affine log height of every form, including a coordinate 1, is at most 4. With binary logs the required height threshold is at most
\[
   10\cdot 2^{(16\cdot21)^{85}\,2^7\,4096^6\,14^7}<2^{2^{1100}}.
\]
This uses the field discriminant 1, and converts the additive constant \(1+\ln6\) from natural to binary logs by bounding the converted constant by 6. The threshold is exceeded by (2). Since Y is integral outside S, \(\prod_{v\in S}\|Y\|_v\ge 2^{h(Y)}\). The normalized local product is therefore below \(2^{-(5+1/4096)h(Y)}\). The theorem gives a nonzero rational relation of projective log height at most \(4^5\cdot6^2(2+4)\). Pass to primitive integers to obtain
\[
          \alpha+\beta B+\delta Z+\lambda B^2+\mu BZ=0,          \tag{10}
\]
with each coefficient of absolute value at most \(2^H\), where \(H=2^{20}\).

## 5. The elementary obstruction to the relation

A bounded linear relation among \(1,B,Z\) alone is impossible. By (7) the constant term must be zero. Then \(v_2(Z+4B)=2s-2\) forces the coefficient of B to be four times the coefficient of Z, as a nonzero difference would have order at most \(H+3<s\). Finally \(Z+4B\ne0\). The same reasoning for (10) first gives \(\alpha=0\). If \(\delta=0\), divide by B to get a forbidden linear relation. If \(\lambda=0\) and \(\mu\ne0\), the term \(\mu BZ\) has uniquely least 3-adic order by (6)–(7), since \(\min(j,q)>H\). Thus \(\lambda\delta\ne0\).

In the remaining case write \(B=R/w\) in lowest terms. The factor \(\delta+\mu B\) is nonzero since \(w>2^H\). If \(\beta\mu-\delta\lambda=0\), the relation gives \(\delta Z+\beta B=0\), already excluded. Otherwise
\[
             Z=\frac{-R(\beta w+\lambda R)}{w(\delta w+\mu R)}.
\]
The gcd of the two displayed integers is at most \(|\lambda\delta(\beta\mu-\delta\lambda)|\). To verify this use \(\gcd(R,w)=1\) and the four pairwise gcds between numerator and denominator factors. In particular the gcd of the two parenthesized linear forms divides their determinant.

The larger absolute value of the two integers is at least \(w^2/2^{2H+2}\). If \(|R|\le w/2^{H+1}\), the denominator alone has size at least \(w^2/2\). Otherwise at least one parenthesized expression has absolute value at least \(w/2^{H+1}\), by multiplying them by \(\mu\) and \(\lambda\) respectively and subtracting. We conclude
\[
        h(Z)\ge2\log w-6H-3\ge\gamma(l-j)-6H-3.
\]
This contradicts \(h(Z)\le\gamma j+\log X+4\log l\) because \(j<.48 l\). Hence no square collision exists under (2).

For a fixed X, using the classical Subspace Theorem in §4 instead would still prove eventual separation with an unspecified cutoff. A sequence of collisions would then give a single fixed relation infinitely often, and §5 would apply with its fixed coefficient bound.
