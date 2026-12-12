# The law seen from a uniformly sampled multiplier survivor

**Proposed written lemma.** Use the shortcut
\(T(x)=(3^e x+e)/2,\ e=x\bmod2\) on \(\mathbb Z_2\). Let
\[
 \alpha=\log_3 2,\quad Q_j=\sum_{i<j}e_i,\quad
 S_j=Q_j-\alpha j,\quad
 E_n=\{S_j>0\ (1\le j\le n)\},\qquad E=\bigcap_n E_n .
\]
These are conditions on the multiplicative part of the iterate.
A positive ordinary x in E would escape by [LADDER, §1](../kepler/LADDER.md).
Here we study **uniform representatives in a complete binary period**
satisfying the finite conditions. We do not assume the existence of even
one ordinary point in E.

Parities give a bijection on binary prefixes, so the uniform law is the
fair word law. Write \(P_n\) for that law conditioned on \(E_n\),
with independent fair continuation, and P for the **unconditioned**
Bernoulli law of parameter \(\alpha\). The next two facts suffice
for [CLUSTERS](CLUSTERS.md).

1. For any event F on the first \(m\le n/2\) letters,
   \[
                       P_n(F)\le C(m+1)P(F).                     \tag{1}
   \]
2. The laws \(P_n\) converge on all fixed cylinders to a probability
   \(P_\uparrow\) supported on E. For a nonempty word w of length m
   ending at \(u=S_m(w)\) this is
   \[
       P_\uparrow([w])=1_{E_m}(w)\,P([w])\,U_-(u)
                        \qquad (u>0),                            \tag{2}
   \]
   with value zero for \(u\le0\). The renewal function \(U_-\)
   below has \(U_-(0+)=1\).

We give details to handle the moving endpoint lattice. In particular no
equidistribution assumption on the fractional parts of \(n\alpha\) is
needed.

## 1. Uniform upper bounds

For either sign of the centered walk under P, the chance of staying
nonnegative for k steps from height \(u\ge0\) is
\(O((1+u)/\sqrt{k+1})\). Indeed, if this probability is \(F_k(u)\),
the expected endpoint restricted to survival is at most \(u+1\)
by stopping at the first negative value or k and using bounded
overshoot. Split at k and then at endpoint height \(\delta\sqrt k\).
The maximal binomial probability is \(O(1/\sqrt k)\), so
\[
 F_{2k}(u)\le C(\delta+1/\sqrt k) F_k(u)+(u+1)/(\delta\sqrt k).
\]
Fix small \(\delta>0\), then k sufficiently large that the first
coefficient is below 1/2. Iteration on powers of two and monotonicity
prove the bound.

Let \(K_l(u,v)\) be the probability of going from u to v with all
positive heights after time zero under P in l steps. Then
\[
 K_l(u,v)\le C(1+u)(1+v)(1+l)^{-3/2}\quad(u,v\ge0).             \tag{3}
\]
Use the preceding two bounds on the first third and the reversed,
sign-changed last third. Conditional on those letters the required
total on the middle third costs \(O((1+l)^{-1/2})\). The same proof
applies to the negative walk.

Set \(\beta=\log(\alpha/(1-\alpha))>0\). Relative to P, the probability
of each n-letter word under fair sampling is
\[
             2^{-n(1-H_2(\alpha))}\exp(-\beta S_n).
\]
Write \(Z_n=\sum_{v>0}e^{-\beta v}K_n(0,v)\), with endpoints on the
lattice \(\mathbb Z-n\alpha\). For \(n\ge1\),
\(Z_n\asymp (1+n)^{-3/2}\). The upper bound follows from (3).
For the lower bound condition on the smallest positive allowed total.
Its mass is \(\gg 1/\sqrt{1+n}\) by Stirling. At least a fraction \(1/n\)
of such words have all partial sums positive, by rotating just after
the unique minimum among the proper prefix sums including time zero.
Uniqueness uses the irrationality of \(\alpha\).
Summing (3) over final v after a given m-letter prefix and dividing
by \(Z_n\) proves (1). It also gives
\[
     \#(E_n\bmod 2^n)\asymp 2^{n H_2(\alpha)}(1+n)^{-3/2}.       \tag{4}
\]

## 2. A moving-lattice local formula

Put
\[
 A_j^\pm(a)=P(\pm S_j=a,\ \pm S_i>0\ (1\le i\le j)),
 \quad A_0^\pm=\delta_0,\qquad
 U_\pm(u)=\sum_{j\ge0}\sum_{0\le a<u} A_j^\pm(a)\quad (u>0).
\]
The sums on compact height intervals converge by (3).
For \(c=(2\pi\alpha(1-\alpha))^{-1/2}\) and fixed D,
\[
 j^{3/2} A_j^\pm(a)=c U_\pm(a)+o(1)                              \tag{5}
\]
uniformly at compatible \(0<a\le D\). Compatibility means
\(a\in\mathbb Z\mp j\alpha\).

For completeness, use formal series in time whose coefficients are
finite measures on the real line with convolution as product. The
sum of all walk endpoint laws is
\((1-z\lambda)^{-1}\), for the one-letter law \(\lambda\).
Splitting a word at its unique lowest prefix, reversing the first
part and changing its sign, gives the factorization
\[
 (1-z\lambda)^{-1}
   =\left(\sum_{j\ge0}z^j \check A_j^-\right)
      \left(\sum_{j\ge0}z^j A_j^+\right),
\]
where the check reflects endpoints back to the negative axis.
The positive endpoint part of the formal logarithm is just the log
of the second factor since all nonconstant coefficients of the
first log lie on the strict negative side. Differentiating gives
\[
 j A_j^+(a)
    =\sum_{i=0}^{j-1}\sum_{b<a} A_i^+(b)\,P(S_{j-i}=a-b).
\]
For fixed i the last probability times \(\sqrt j\) converges
uniformly to c in this range by Stirling. For \(i\le j/2\)
dominated convergence is uniform by summability from (3).
The part \(j/2<i<j\), multiplied by \(\sqrt j\), is
\(O_D(\sqrt j\,j^{-3/2}\sum_{l\le j}l^{-1/2})=o(1)\).
Reflection proves the other sign. This proves (5).

Now take a fixed nonempty surviving prefix w with
\(u=S_m(w)>0\), and put \(N=n-m\). For \(v\in\mathbb Z-n\alpha\),
\(0<v\le D\), we claim
\[
             N^{3/2}K_N(u,v)=c U_-(u) U_+(v)+o(1).              \tag{6}
\]
Split again at the unique minimum. The exact expression sums
\(A_i^-(a) A_{N-i}^+(b)\) with \(0\le a<u,\ 0\le b<v\) and
\(u-a=v-b\). By (3) the terms with both lengths greater than J
cost \(O_{u,D}(J^{-1/2})\) after normalization. For \(i\le J\)
use (5) on the long positive part, and for \(N-i\le J\)
on the long negative part. Compatible endpoint lattices follow
from the definitions of u and v. Truncating the new renewal sums
also at J costs \(O_{u,D}(J^{-1/2})\), uniformly for large N.
The two contributions now partition the product of truncated renewal
sums according as \(u-a<v-b\) or \(u-a>v-b\), where a and b
are the respective **short** endpoints in that product. Equality
would require the two short lengths to sum to N by irrationality,
impossible for \(N>2J\). This proves (6) by taking J arbitrarily large.

Finally sum against \(e^{-\beta v}\), using (3) to truncate uniformly.
In the denominator use (5) at n. Both leading terms contain exactly
the same factor
\(\sum_{v\in\mathbb Z-n\alpha,\ v>0} e^{-\beta v} U_+(v)\),
bounded away from zero by the first term and bounded above by (3)
and summation in the definition of U. Hence the ratio converges
to \(U_-(u)\). This proves (2), including consistency on all
cylinders by passage to the limit. The limiting driver is atomless
by (1), and is supported on E because each finite constraint is closed.
