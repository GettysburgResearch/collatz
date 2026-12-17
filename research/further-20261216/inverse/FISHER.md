# Sparse scales in a progression of residues

**Proposed written estimate.** The loss in the entropy argument
of [Restrict](RESTRICT.md) is small relative to the diameter
exponent of the ambient space. Here the error will instead be
small relative to the log **index** of the progression, up to
a term depending on its rank. A bound on the log lengths of the
gaps is useful for segmenting an inverse tree. No Collatz facts
are needed in this note. Logarithms are binary except for
derivatives of a log density, where we use the natural logarithm.

## 1. Statement

Use a circle of length an integer \(Q\ge2\). Put
\[
    P=\left\{\sum_{a=1}^l z_a c_a\bmod Q:
                 0\le z_a<R_a\right\},\qquad
    N=\lfloor\log Q\rfloor,\quad D=\log(Q/|P|).
\]
All the lengths \(R_a\ge2\), coefficients \(c_a\) and choices
\(z_a\) are integral. Properness of this progression is not
assumed. The case \(l=0\) gives \(P=\{0\}\). For an ordinary
finite integer random variable V write
\[
 R_j(V)=h(V+2^j U)-j,\qquad
 e_j(V)=R_j(V)-R_{j+1}(V)
\]
for the real entropies of Restrict §3. Here U is independent
uniform on \([0,1]\), h denotes differential entropy in bits and
\(0\le e_j(V)\le1\). These quantities use V itself on the line.
We impose just the support condition
\[
                    V\bmod Q\in b+P-P
\]
for some integer b.

For each \(0<\epsilon<1\) there is a union J of integer
intervals in \([0,N)\), depending only on the progression,
with \(O(1+l)\) components and
\[
 \begin{aligned}
 (1-\epsilon)D-C_\epsilon(1+l)\le |J|
                 &\le 2D+O(1+l),\\
 \sum_{j\in J}e_j(V)&\le\epsilon D+C_\epsilon(1+l),               \tag{1}\\
 \sum_{\text{gaps}}\log(1+g)
      &\le\epsilon D+C_\epsilon(1+l)
                  +C\sum_{a=1}^l\log(1+\log R_a).
 \end{aligned}
\]
The gaps are the maximal complementary intervals inside
\([0,N)\) and g denotes their lengths. The last constant C is
absolute. In particular the scales in J have little joint
conditional entropy for **any** V on the indicated residue set.
The final estimate charges long gaps to long generators.

## 2. The entropy profile on the circle

For a finitely supported law X on the circle and an independent
standard normal Z, set \(Y_s=X+s Z\bmod Q\), with density
\(f_s\) on the circle of circumference Q. Use Fisher information
\[
 I(s;X)=\int f_s (\partial\ln f_s)^2,\qquad
 d_t(X)=s^2 I(s;X),\quad s=2^t,\qquad
 u_j(X)=\int_j^{j+1}d_t(X)\,dt .
\]
Here \(\partial\) differentiates in the spatial variable and
integrals without bounds are over the circle. We list the facts
used below with their justifications.

* The score \(s\partial\ln f_s\) at \(Y_s\) is
  \(-\mathbb E(Z\mid Y_s)\), by differentiating the Gaussian
  sum. Thus \(0\le d_t\le1\) and
  \(1-d_t=\mathbb E\operatorname{Var}(Z\mid Y_s)\).
  Adding independent noise to X only decreases \(d_t\).
* The entropy and Fisher identities are
  \[
    \frac{d}{dt}h(Y_{2^t})=d_t(X),\qquad
    -\frac{d}{d(s^2)}I(s;X)=\int f_s (\partial^2\ln f_s)^2 .  \tag{2}
  \]
  The wrapped Gaussian densities obey
  \(\partial_{s^2} f_s=\partial^2 f_s/2\). Differentiating
  the entropy and integrating by parts gives the first
  assertion. For the second, writing f for \(f_s\) and
  \(S=\partial\ln f\), differentiation gives
  \(\int S\partial^3 f-\tfrac12\int S^2\partial^2 f\).
  Integration by parts gives
  \(-\int f S'(S'+S^2)+\int f S'S^2\), as claimed.
  All derivatives are legitimate on compact s intervals in
  \((0,\infty)\) by absolute convergence of the differentiated
  series and strict positivity.
* For X supported on integer residues,
  \[
      \int_0^N d_t(X)\,dt=\log Q-H(X)+O(1).                    \tag{3}
  \]
  At \(s\in[Q/2,Q]\) the density is bounded by \(C/Q\).
  At \(s=1\), the entropy of the wrapped noise is bounded
  above by that of the real normal and below by a constant
  by the uniform density bound. Also
  \(H(X\mid Y_1)\le H(\operatorname{round} Z)=O(1)\) by rounding
  on the circle. These give (3) by (2).
* For X' an independent copy,
  \[
                    d_t(X+X')\le d_{t-1/2}(X).
  \]
  Indeed split \(s Z\) as the sum of two independent noises
  of scale \(s/\sqrt2\). Conditional expectation of the
  normalized sum of their Gaussian scores given the two
  observations has squared norm \(d_{t-1/2}(X)\) by independence
  and centering. Conditioning just on the sum reduces it.

Take now X from independent uniform choices of the \(z_a\)
in P. Its entropy is within l bits of \(\log|P|\), by the
multiplicity argument of Restrict (3). For W independent,
supported in a translate of \(P-P\), the law of X+W has
support size at most \(3^l|P|\) by translates of the box.
Thus by (3)
\[
 A=\sum_{j=0}^{N-1}u_j(X)=D+O(1+l),\qquad
 \int_0^N [d_t(X)-d_t(X+W)]\,dt\ll1+l.                          \tag{4}
\]
We can also take \(W=X'\). By the last profile inequality,
the positive variation in shifts by one half satisfies
\[
   \int_{1/2}^N (d_t(X)-d_{t-1/2}(X))_+\,dt\ll1+l .
\]
The signed integral is bounded absolutely by one from the
endpoints. Taking two such shifts gives
\[
            \sum_{j=1}^{N-1}|u_j(X)-u_{j-1}(X)|\ll1+l.           \tag{5}
\]
Estimates (4) and (5) hold also for any sublist of generators,
using its own rank and progression.

## 3. Quantitative loss under a random displacement

We prove the following smoothing observation for the profile.
Suppose at a set of scales \(j\in S\subset[0,N)\) the law of
W has a mixture representation putting weight at least
\(c>0\) on fair pairs whose real displacements modulo Q have
representatives with absolute value between \(c2^j\) and
\(C_0 2^j\). The representation may vary with j. Then for
any \(\eta>0\) we have
\[
                 \sum_{j\in S}u_j(X)
                       \le \eta D+O_{\eta,c,C_0}(1+l).           \tag{6}
\]
The support assumption on W in (4) remains in force.

### A score difference controls the decay of Fisher information

Rescale space by s so that the noise has variance one, and
write f for the density of this observation on the rescaled
circle, \(S_f=f'/f\). At variance \(1/4\) write g for the
corresponding density. Uniformly in the circle and input,
\[
        \int f |S_f'|^4 +\int f |S_f''|^2
                                       \le C\int g |S_g|^2.   \tag{7}
\]
For detail, the normalized score of any variance-one normal
mixture with density F satisfies \((\ln F)''\ge-1\), by
the variance formula on differentiating the Gaussian sum.
Thus if \(S_F(x)>z>0\), translation by \(z/2\) gives
\[
      S_F(x+z/2)>z/2,\qquad F(x+z/2)\ge F(x)e^{3z^2/8}.
\]
Use the negative translation for the other tail. By translation
invariance and the second moment bound on the translated set,
\[
   \Pr_F(|S_F|>z)\le 4z^{-2}e^{-3z^2/8}\int F|S_F|^2.
\]
Consequently each fixed moment of order greater than two
is bounded by a constant times the second moment, using
the second moment itself for \(|S_F|\le1\). This works for
g after rescaling. To apply it to derivatives of f, write
the convolution of g with a further normal of variance
\(3/4\). For each \(r=1,2,3\), differentiate g once and the
noise \(r-1\) times. The ratio \(f^{(r)}/f\) is the conditional
expectation of \(S_g\) times a fixed polynomial in that
independent Gaussian, given their observation sum. Its
moments of each fixed order at least two are bounded by
\(C\int g |S_g|^2\) by Jensen and independence. Expand
\(S_f'\) and \(S_f''\) in these ratios and use Hölder to
obtain (7).

For \(0<h\le1\) let \(f_h(x)=f(x+h)\) here and
\(m_h(x)=\min(f(x),f_h(x))\). Define
\[
 G_h=\int f S_f^2
         -\int \frac{f+f_h}{2}
                 \left(\partial\ln\frac{f+f_h}{2}\right)^2
     = \int\frac{f f_h}{2(f+f_h)}
                            |S_f(x+h)-S_f(x)|^2 .
\]
This is the loss from an independent fair pair displacement
of h. We claim
\[
          \int f|S_f'|^2
                 \le C h^{-2} G_h + C h\int g |S_g|^2.           \tag{8}
\]
Take \(m(x)=\inf_{0\le u\le h} f(x+u)\le m_h(x)\).
By the fundamental theorem of calculus for \(\sqrt f\),
\[
    \int (f-m)^2/f\le4\int(\sqrt f-\sqrt m)^2
                   \le 4h^2\int |\partial\sqrt f|^2 .
\]
Thus replacing f by m on the left of (8) costs at most
\(Ch\int g|S_g|^2\) by Cauchy–Schwarz, (7) and monotonicity
of the unscaled Fisher information. Replacing \(S_f'\)
by its difference quotient at h costs squared error at
most \(h^2\int f |S_f''|^2\) in measure m. Indeed the
pointwise squared error is at most
\(h\int_0^h|S_f''(x+u)|^2\,du\) and
\(m(x)\le f(x+u)\). Finally the square of the difference
quotient integrates against m to at most \(4G_h/h^2\).
Using the squared triangle bound and (7) proves (8).

### From the derivative estimate to the sum

Fix integers \(a,b\ge1\). For \(j\in S\) and
\(j+a\le t\le j+a+b+1\), all the specified gaps after
rescaling lie in
\([c2^{-a-b-1},C_0 2^{-a}]\). Take a sufficiently large
that the latter endpoint is at most one. By convexity
of Fisher information, averaging (8) over the good pair
part, with translations harmless, gives
\[
 s^4\int f_s(\partial^2\ln f_s)^2
     \le C_{a,b,c,C_0}\,[d_t(X)-d_t(X+W)]
                     + C C_0 2^{-a} d_{t-1}(X).                 \tag{9}
\]
The rescaled Fisher information of g is \(4d_{t-1}(X)\).
The first coefficient in (9) can be large. The second
uses the normalized conditional average over the good pairs.
Convexity follows either pointwise by Cauchy–Schwarz or by
conditioning the score.

For \(z\in[j+a,j+a+1]\), integrate (2) between
\(s=2^z\) and \(2^{z+b}\). After multiplying by
\(2^{2z}\), the second term on the resulting right side is
the integral in t of the left side of (9) times
\(2\ln(2)\,2^{-2(t-z)}\) for \(z\le t\le z+b\). Hence
\[
 d_z(X)\le 4^{-b}d_{z+b}(X)
     + C_{a,b,c,C_0}\int_z^{z+b}[d_t(X)-d_t(X+W)]\,dt
     + C C_0 2^{-a}\int_z^{z+b} d_{t-1}(X)\,dt .
\]
Integrate in z on the indicated unit interval and sum over
\(j\in S\), dropping the final \(a+b+1\) indices at a bounded
cost. The middle contribution is \(O_{a,b,c,C_0}(1+l)\)
by (4) and bounded overlap. Replace \(u_{j+a}\) by \(u_j\)
in the resulting sum, at cost \(O(a(1+l))\) by (5).
The coefficient on A is at most
\(4^{-b}+C C_0 b 2^{-a}\). Take b large, then a large,
and apply (4). This proves (6).

## 4. Selecting the intervals

Write \(u_j=u_j(X)\). We first apply (6) to \(W=X'\) with
\(S=\{j:u_j<9/10\}\). For each such j there is a
\(t\in[j,j+1]\) with \(1-d_t(X)>1/10\). Given
\(Y_{2^t}\), take two independent samples of the input
and noise pair from the conditional law. The expected
square difference of their noises is larger than \(1/5\).
The fourth moment of the difference is absolutely bounded
by the Gaussian marginal. Consequently the absolute
difference lies in some fixed interval \([c_1,C_1]\)
with probability bounded below by an absolute constant.
The input difference modulo Q is \(2^t\) times the negative
of that noise difference. Exchangeability gives the fair
pairs in (6). We conclude that
\[
             \sum_{j:\,u_j<9/10}u_j
                     \le \eta D+O_\eta(1+l).                    \tag{10}
\]

Take all indices with \(u_j\ge9/10\), called anchors.
Include the indices between consecutive anchors whenever
each intermediate value is at least \(7/10\). This gives J,
depending only on P with its displayed presentation.
By (5) it has \(O(1+l)\) components. By (4) and (10),
\[
        (1-\eta)D-O_\eta(1+l)
              \le |J|\le(10/7)A .
\]

Apply (6) again with W distributed as V reduced modulo Q
and \(S=\{j:e_j(V)>\eta\}\). The required fair pairs for
V are obtained by splitting a uniformly shifted real
grid of width \(2^{j+1}\) into halves, precisely as in
[Restrict §3](RESTRICT.md). Here is the argument. The
mean split entropy, with a cell sampled according to its
mass, is \(e_j(V)\). Thus on a positive fraction of choices
depending on \(\eta\), each side gets conditional mass
at least \(c_\eta>0\). The expected mass within
\(c'_\eta 2^j\) of the middle point is at most \(c'_\eta\).
Take this constant sufficiently small and retain a positive
fraction with mass at least \(c_\eta/2\) on both separated
sides. Fix one grid with the resulting mass of good cells
and pair equal portions from the opposite sides. The
representation projects to the circle and (6) applies.
Since \(u_j\ge7/10\) on J, this gives
\[
       \sum_{j\in J}e_j(V)\le \eta|J|+(10/7)\eta D+O_\eta(1+l).
                                                                    \tag{11}
\]

## 5. Bounding the total log length of gaps

Among complementary intervals leave aside those having
more than half their positions with \(u_j>7/10\).
Their total length is \(O(\eta D)+O_\eta(1+l)\) by (10),
since a gap contains no anchor. Their log lengths with one
added are bounded by their lengths.

For \(k\ge1\) form \(X_k\) retaining only generators with
\(h_a=\log R_a>k\). The removed variables are independent,
so \(u_j(X_k)\ge u_j(X)\). Moreover (3) gives
\[
 \sum_{j<N}\big(u_j(X_k)-u_j(X)\big)
           \le \sum_{a:\,h_a\le k} h_a+O(1) .                  \tag{12}
\]
This uses the entropy bound by the number of possible
removed tuples. In each remaining gap of length at least
k, either \(u_j(X_k)\le8/10\) somewhere or (12) spends
at least \(k/20\) on that gap. In the former case the
intervening anchors have \(u_j(X_k)\ge9/10\).
By (5) for the shorter generator list the number of such
gaps is \(O(1+\#\{a:h_a>k\})\).

For the sum over k we remove the harmless constant in the
last bound when no generators remain. In this case
\(d_t(X_k)\) is the profile of pure wrapped Gaussian
noise. By (3),
\(\sum_{j<N}(1-u_j(X_k))=O(1)\).
Thus for all sufficiently large k, a remaining gap of
length at least k has cost at least \(k/20\) in (12)
even in the former case, using \(u_j(X)\le7/10\) on
at least half the positions and loss \(O(1)\) from the
pure Gaussian profile. Hence for every \(k\ge1\) the
number of remaining gaps of length at least k is
\[
     \ll\#\{a:h_a>k\}
                     + k^{-1}\Big(1+\sum_{a:\,h_a\le k} h_a\Big).
\]
Use this with \(k=1,2,4,\ldots\) and sum. Each generator
costs \(O(\log(1+h_a))\) in total, and the initial inverse
k terms are summable. This proves the last bound in (1)
after taking \(\eta\) sufficiently small compared with
\(\epsilon\) throughout the proof.
