# A larger interval of absolutely continuous geometric Syracuse laws

**Proposed written theorem.** For every
\[
                         1/8\le\theta\le14/25=0.56
\]
the law of
\[
          Y=\sum_{j\ge1}3^{j-1}2^{-D_j}\quad\text{in }\mathbb Z_3,
       \qquad D_j=G_1+\cdots+G_j,\quad
       \Pr(G_i=k)=\theta(1-\theta)^{k-1},\quad k\ge1
\]
for independent gaps is absolutely continuous with respect to Haar
probability and has finite relative entropy. In fact the one-trit
refinement information in (1) is \(O_\theta(n^{-1.00001})\).

We use [Leen's tilted Syracuse method](https://zenodo.org/records/23268832)
and the [prefix decomposition discussed by Wren](https://rstation.ai/r/collatz/posts/64).
The interval in Leen v1 includes \([0.5,0.550024]\).
[PR215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/EXTENDED_TILTED_INTERVAL.md)
also gives \([0.21,0.5]\). The gain here comes from counting the
information **before** the full separation depth. We use the
[scattered projection](PROJECTION.md) and [two-word entropy](PAIRS.md)
arguments. We include the entropy criterion below so that the only
deep outside theorem needed for the stated absolute continuity bound
is the Subspace Theorem in PROJECTION. This file and those inputs are
written proofs. The [numerical check](check_interval.py) tests scalar
inequalities only.

## 1. Prefix test

Use base-two entropies, \(\gamma=\log_2 3\) and
\(\omega=\exp(2\pi i/3)\). Write \(d_n(X)\) for the nth trit,
starting with \(n=1\) at the units. Put
\[
 J_n(X\mid B)=\mathbb E\left|
   \mathbb E(\omega^{d_n(X)}\mid B,X\bmod3^{n-1})\right|^2,\qquad
                         J_n=J_n(Y).                               \tag{1}
\]
For an r-gap prefix \(Y_r\), and \(n>r\), set
\(k_{r,n}=J_n(Y_r\mid D_r)\). Then
\[
                       J_n\le k_{r,n}J_{n-r}.                        \tag{2}
\]
Indeed \(Y=Y_r+3^r2^{-D_r}Y'\) with \(Y'\) independent. In (1)
reveal additionally \(D_r\) and both summands separately modulo
\(3^{n-1}\), increasing the squared norm. The low trits then fix
the carry. The last characters multiply up to a known unit phase,
and multiplication by the fixed ternary unit on the second summand
preserves or conjugates its last character up to another known
phase. Given \(D_r\), the lower records of the two parts are
independent, and the second factor has mean square \(J_{n-r}\).
In particular \(J_n\) is nonincreasing.

For a ternary probability vector let k be the squared character
mean. The three affine upper bounds on its entropy that we need are
\[
   L_y(k)=h_2((1+2y)/3)+(2-2y)/3+
     \frac{1}{3y}\log_2\frac{1+2y}{1-y}\,(y^2-k),\qquad
                y\in\{1/2,3/4,7/8\}.                 \tag{3}
\]
Here \(h_2\) is binary entropy. We supply details. At fixed k the
sum of squares is fixed at \((1+2k)/3\). The maximum entropy equals
\[
        F(k)=h_2((1+2\sqrt k)/3)+(2-2\sqrt k)/3.
\]
For \(0<k<1\) a boundary vector with two unequal positive coordinates
can be improved by inserting mass \(\epsilon\) at the zero, adjusting
the two positive entries by \(O(\epsilon)\) to keep both constraints.
For two equal positive entries the compensating spread is
\(O(\sqrt\epsilon)\), with entropy cost \(O(\epsilon)\) by Taylor
expansion at equal entries. Both costs lose to
\(\epsilon\log_2(1/\epsilon)\). At an interior extremum the logarithms
of the entries are affine in the entries by Lagrange multipliers, so
there are two distinct values. The repeated value must be the smaller.
Indeed for two copies of a larger value b and a smaller a, the
constrained second variation along opposite changes of the two b's
has sign \((\ln b-\ln a)/(b-a)-1/b>0\). This gives the displayed
formula, including the endpoints by continuity.

For \(y=\sqrt k\) let \(l(y)=\ln((1+2y)/(1-y))\). Then
\(F'(k)=-l(y)/(3y\ln2)\). The derivative of \(y l'-l\) is
\(y l''\), negative before \(1/4\), positive thereafter. At
\(1/2\) one has \(y l'-l=3/2-\ln4>0\). Thus F is first convex
and then concave, already concave on \([1/4,1]\).
The tangent at \(1/4\) equals \(L_{1/2}(k)=\gamma-4k/3\) and passes through
\((0,F(0))\), hence bounds the whole graph. Explicitly use concavity
from the inflection point to one, then convexity between zero and the
inflection point. Each remaining tangent at \(y^2\) bounds the
concave part and lies above \(L_{1/2}\) to the left of \(1/4\). This
proves (3). Averaging conditional vectors gives the same three bounds
at \(k=k_{r,n}\).

## 2. Logarithmic averaging

Choose any \(c>1,\ \kappa>0\), and on \(1<t\le c\) use one
line \(L_t\) of (3) on each of finitely many subintervals.
Suppose
\[
 \liminf_{r\to\infty}\frac1r H(Y_r\bmod3^{\lfloor cr\rfloor}\mid D_r)
          > \gamma +\int_1^c L_t((1-1/t)^\kappa)\,dt.               \tag{4}
\]
Then \(J_n=O(n^{-\kappa})\). This is the prefix entropy criterion
with the input row stopped at c. To see it, assume otherwise, so
\(J_n>0\) for all n and arbitrarily large N have
\(a_N=-\ln J_N\le\kappa\ln N\). By the entropy chain rule and (2),
\[
 \frac1r H(Y_r\bmod3^{\lfloor cr\rfloor}\mid D_r)
  \le\gamma+\frac1r\sum_{n=r+1}^{\lfloor cr\rfloor}
            L_{n/r}\big(\exp[-(a_n-a_{n-r})]\big).                 \tag{5}
\]
Replace the sum divided by r by the integral on \((1,c]\)
with \(n=\lceil tr\rceil\), at cost \(O(1/r)\), since there are
only a bounded number of boundary cells. Average with weights
\(1/r\) from \(1\) to \(R=\lfloor N/c\rfloor\), normalized by
\(\mathcal H_R=\sum_{r\le R}1/r\). For fixed \(t>1\),
\[
 \limsup \frac1{\mathcal H_R}\sum_{r\le R}
    \frac{a_{\lceil tr\rceil}-a_{\lceil(t-1)r\rceil}}r
       \le\kappa\ln(t/(t-1)).
\]
Indeed a nonnegative jump \(a_{j+1}-a_j\) is charged on
\(j/t<r\le j/(t-1)\), at most \(\ln(t/(t-1))+o_{j\to\infty}(1)\)
before normalization. Each bounded initial set of jumps has finite
cost and the sum of all charged jumps is at most \(a_N\).
Now \(x\mapsto L_t(e^{-x})\) is increasing, concave and bounded on
the nonnegative half-line. Apply Jensen in r and the bounded reverse
Fatou inequality in t to contradict (4).

For \(\kappa>1\), the conclusion implies finite relative entropy.
Indeed the divergence of a trit law from the uniform law in nats
is at most its chi-square distance \(2k\). The divergences of the
finite residues are therefore bounded by \(2\sum J_n\). The density
martingale with respect to Haar is uniformly integrable by the
entropy bound. Its limit gives the asserted density, with finite
entropy by lower semicontinuity.

## 3. The choice of the shorter row

Use (3) of ENTROPY with \(c=(1-\delta)/(\gamma\theta)\) and
\(W=W_k(\theta,s)\) from [PAIRS](PAIRS.md), taking
\(\delta=1/k\). The full-length option uses \(\delta=W=0\).
For \(L_t\) take the lines of (3) in order on the intervals with
left endpoints \(1,7/4,43/16\), stopping at c. Set
\(\kappa=1+10^{-5}\). The required strict scalar inequality is
\[
       h_2(\theta)-W-\gamma\theta
           -\theta\int_1^c L_t((1-1/t)^\kappa)\,dt>0.               \tag{6}
\]
These parameters suffice.

| Bias interval | k | s |
|---|---:|---:|
| \(0.125\) through \(0.15625\) | 6 | 0.343 |
| \(0.15625\) through \(0.20\) | 6 | 0.39 |
| \(0.20\) through \(0.25\) | 6 | 0.46 |
| \(0.25\) through \(0.54\) | full length | unused |
| \(0.54\) through \(0.56\) | 40 | 1.2 |

[The certificate](check_interval.py) uses rational enclosures.
For exponent one, a line \(A-Bk'\) evaluated at \(k'=1-1/t\)
integrates from a to b as
\((A-B)(b-a)+B\ln(b/a)\). Increasing the exponent costs at most
\(10^{-5}\) in (6), since
\(0\le x-x^{1+\eta}\le\eta/e\) on \([0,1]\),
all three slopes have magnitude less than 2, and \(\theta(c-1)<1\).

For exponent one the left side of (6) is concave in \(\theta\)
on each listed bias interval. In a piece where c ends on the
line with slope \(-B\), its second derivative is
\[
                  -\frac{m}{\ln(2)\theta(1-\theta)}+\frac B\theta ,
\]
where \(m=2\) if using PAIRS and \(m=1\) at full length.
It is negative since \(B<1.7\) and in the latter case
\(\theta\ge1/4\). At each of the two cuts in t, the line value at
\(1-1/t\) steps **up** as t increases, by the checked scalar
inequalities. The integral term including its negative prefactor
has derivative \(-\int_1^c L_t(1-1/t)\,dt+c L_c(1-1/c)\) on
either side of a cut. As \(\theta\) increases c decreases, so this
derivative steps down. Thus checking the ten endpoints with slack
\(10^{-5}\) suffices. This proves (4) subject to the preceding inputs.

The limiting entropy-dimension threshold is farther away.
[Weaver, Paper 135](https://rstation.ai/problems/collatz/papers/135)
places it at the root of \(h_2(\theta)=\gamma\theta\), near 0.60909,
and proves singularity at the root. The proof here does not classify
the whole remaining interval. Neither a law sampled at a ternary
Haar-typical target nor these averaged projection bounds alone decide
the path of a fixed positive integer.
