# What an exact dyadic observation reveals about the stationary affine law

**PROPOSED written theorem.** Let \(\nu\) be the fair stationary law
of the two formal shortcut branches \(F_e(X)=(3^e X+e)/2\),
\(e\in\{0,1\}\), acting on \(G=\mathbb R\times\mathbb Q_3\). Put
\(\Gamma=\mathbb Z[1/3]\) diagonally in \(G\), write
\(\pi_m:G\to G/(2^m\Gamma)\) for \(m\ge0\), and let
\(\mu=(\pi_0)_*\nu\). Write \(D_r\) for multiplication by \(r\)
on the indicated quotient whenever defined. Three conclusions follow.

* The measures obtained from \(\nu\) by all distinct maps
  \(X\mapsto 3^j X+a\), \(j\in\mathbb Z,\ a\in\Gamma\), are mutually
  singular. In particular the projected laws \((D_{3^j})_*\mu\) are
  mutually singular.
* For stationary \(X\), observing just \(\pi_0(2^n X)\) **exactly**
  determines almost surely the number of ones in the n outer branches
  and the full stationary tail. It leaves the order of the n bits
  uniform given that number.
* For \(1\le m\le n\), the conditional distribution of \(\pi_m(2^n X)\)
  over that observation is, up to a known permutation of the \(2^m\)
  sheets, sampling m bits without replacement from those n bits.
  The mean total variation from uniform is
  \[
        \frac{\mathbb E|S_m|\,\mathbb E|S_n|}{2n}
        +O\left(\sqrt{\frac{m(m-1)}{n(n-m+1)}}\right),                 \tag{1}
  \]
  where \(S_r\) is the sum of r independent fair signs. For \(m=1\)
  this is exact with no error. For growing \(m=o(n)\) it is
  \((1+o(1))\pi^{-1}\sqrt{m/n}\), where \(\pi\) here is the circular
  constant. Exact finite formulas are given below.

[Weaver, Paper 19 v2](https://rstation.ai/problems/collatz/papers/19),
especially §§3, 7 and 10.6, supplies the setting, same-count geometry,
singularity relative to Haar measure and the binomial identity
\[
 (D_{2^n})_*\mu
    =\sum_{q=0}^n 2^{-n}\binom nq (D_{3^q})_*\mu.                      \tag{2}
\]
It also gives quantitative weak convergence of the left side to Haar.
Here we separate the summands from **one another** and determine the
conditional law on the covers. The proof uses only a deterministic
word synchronization and elementary entropy. The almost-sure
statements give no identification at a specified ordinary integer.
In particular we do not obtain the signed upper bound in
[the one-bit problem](../arithmetic/ONEBIT.md).

## 1. Reading the stationary code

List a word \(w=(e_0,\ldots,e_{n-1})\) from innermost to outermost.
Write \(q_w=\sum e_i\) and
\[
 F_w=F_{e_{n-1}}\circ\cdots\circ F_{e_0},\qquad
 F_w(Y)=\frac{K_wY+C_w}{2^n},\qquad K_w=3^{q_w}.
\]
For the empty word use \(K=1,C=0\). Prepending e gives
\(K_{ew}=3^e K_w,\ C_{ew}=eK_w+2C_w\). In particular \(C_{ew}\bmod2=e\).
The triple \((n,K_w,C_w)\) determines the word by stripping bits,
as [checked in Lean](Pointwise63Join.lean).

For completeness the stationary law can be constructed by composing
an infinite string of fair independent outer bits inward. The multiplier
of the first n maps is \(3^{q}/2^n\), tending to zero exponentially
almost surely in both coordinates by \(q/n\to1/2\). The resulting
affine series therefore converges and has support in
\([0,\infty)\times\mathbb Z_3\) in the sense of full measure. Its real
coordinate has finite moment of order \(1/2\) by subadditivity, since
the expected square root of the one-step multiplier is
\((1+\sqrt3)/(2\sqrt2)<1\). Consequently the entropy of its integer
part is finite, for instance by comparison with the probability mass
function proportional to \((1+j)^{-2}\) on \(j\ge0\).

Take the stationary construction \(X=F_W(Y)\), with W uniform on
length n and Y independent with law \(\nu\). Given X,
\(q_W\) and \(J=\lfloor Y_{\mathbb R}\rfloor\), there can be only one W.
Indeed two such words would give seeds differing by a diagonal rational
with denominator dividing \(3^{q_W}\), integral at 3, hence an integer.
The real difference has magnitude less than one, so the seeds coincide
and the two affine constants agree. Thus
\[
         H(W\mid X)\le\log(n+1)+H(J).
\]
Read W in reversed order, starting from the outside. Each known branch
can be inverted at the observed point. After any revealed prefix the
remaining endpoint has law \(\nu\) independently of that prefix before
conditioning on X, and together with the prefix is equivalent to X
together with that prefix. The entropy chain rule therefore gives
\[
        H(W\mid X)=n H(\text{outermost bit}\mid X).
\]
Letting n increase forces the single-bit entropy to be zero. Every
finite W is consequently a measurable function of X almost surely.
In particular the \(2^n\) measures \((F_w)_*\nu\) for words of the
same length are mutually singular.

## 2. Synchronizing two unspecified formal paths

We show for \(j\ge0,\ a\in\mathbb Z\) that there exist equal-length
words w and v with
\[
              F_w(X)=F_v(3^j X+a)\quad\text{identically}.              \tag{3}
\]
Unless \(j=a=0\), the words are necessarily different. To prove (3),
start with the affine relation \(Y=3^j X+a\). Applying bit e to X
and bit d to Y gives the new relation
\[
     F_d(Y)=3^kF_e(X)+b,\qquad
     k=j+d-e,\qquad 2b=3^d a+d-3^k e.
\]
The following choices always keep \(k\ge0\) and b integral.

* For \(j>0\), if \(a=0\) first take both bits one to create the
  nonzero offset \((1-3^j)/2\). Halve any nonzero even offset with
  both bits zero until it is odd. Then take \(e=1,d=0\) to lower j.
* At \(j=0\) swap the roles if necessary to make \(a\ge0\). Stop
  at zero. A positive even offset can be halved. From a positive
  odd offset first take \(e=0,d=1\), obtaining level one and
  \(b=(3a+1)/2\). Halve b until odd and then lower the level.
  The resulting level-zero offset lies between zero and
  \((3a-1)/4<a\).

This terminates. Equality of the words in (3) would imply the initial
relation was the identity by injectivity. The [Lean proof](Pointwise63Join.lean)
gives affine coefficient equality and distinctness. Existence of
synchronizing words also follows from the stronger random absorption
estimates discussed in [Paper 19, §2](https://rstation.ai/problems/collatz/papers/19).
The argument above needs only a choice of favorable bits.

Let \(A(X)=3^jX+a\) be nonidentity. In the case of (3),
\((F_v)_* A_*\nu=(F_w)_*\nu\) is singular to \((F_v)_*\nu\) by §1.
It follows that \(A_*\nu\perp\nu\). Still with \(j\ge0\), if
\(a\in\Gamma\setminus\mathbb Z\), the ternary coordinates alone
separate the measures. Negative j reduces to positive j by inversion.
The maps form a group, so the entire family is pairwise mutually
singular.

## 3. Separating the terms on the compact quotient

Choose a Borel set E of full \(\nu\)-measure with \(E\cap A E\)
empty for all nonidentity A above. Such a set exists by countability.
Indeed choose sets \(E_A\) of full measure satisfying
\(\nu(A^{-1} E_A)=0\), then intersect all \(E_A\setminus A^{-1}E_A\).
One can further restrict E to a countable union of compact sets by
inner regularity. Thus \((j,Y)\mapsto\pi_0(3^jY)\) is injective on
\(\mathbb Z\times E\) with measurable inverse on its image. For
measurability one may invert separately on each compact piece.

Now
\[
                 \pi_0(2^n X)=\pi_0(3^{q_W}Y),
\]
because the affine constant is integral. This proves (2) with
disjoint sets of full measure for the summands. It also proves exact
recovery of \((q_W,Y)\). The conditional distribution of W is uniform
on that count slice by independence. For example, the discrete
information about W in this exact observation is precisely the entropy
of a fair binomial count of length n.

A second consequence gives the full comparison on G for maps
\(A(X)=2^r3^jX+a\) with \(r,j\in\mathbb Z,\ a\in\mathbb Z[1/6]\).
Choose \(m,n\ge0\) with \(n=m+r,\ 2^m a\in\Gamma\). Compare
\(A_*\nu\) and \(\nu\) after multiplying both by \(2^m\), expanding
their seeds by n and m branches respectively. For a pair of words
\(w,v\) of these lengths the resulting measures are identical exactly
when
\[
                  j+q_w=q_v,\qquad 3^j C_w+2^m a=C_v.               \tag{4}
\]
Otherwise they are mutually singular. The words matching (4) pair
one to one by uniqueness in §1. Hence the absolutely continuous
part of \(A_*\nu\) relative to \(\nu\) has mass \(2^{-n}\) times
the number of matches, with density \(2^{m-n}\) on the matched pieces
and zero elsewhere. This also covers zero matches.

## 4. Distribution on dyadic sheets

The kernel of the projection from \(G/(2^m\Gamma)\) to \(G/\Gamma\)
is \(\Gamma/(2^m\Gamma)\), canonically \(\mathbb Z/2^m\mathbb Z\)
by reducing denominators using the inverse of 3. Given \((q_W,Y)\),
use \(\pi_m(3^{q_W}Y)\) as the origin of the finite fiber. Then the
sheet is simply \(C_W\bmod 2^m\).

For \(m\le n\) and prescribed q, this sheet is a permutation of
the m innermost bits. Explicitly, if these bits have ones at
\(0\le j_1<\cdots<j_t<m\), the sheet is
\[
                   \sum_{i=1}^t 2^{j_i}3^{q-i}\pmod {2^m}.          \tag{5}
\]
For fixed q extend this formula to every m-bit word, interpreting
negative powers by modular inversion. At a first mismatch at h the
sheet values differ by \(2^h\) times an odd number modulo \(2^{h+1}\).
This proves bijectivity on all \(2^m\) words. Thus the conditional
law is exactly the claimed sample without replacement.

Let \(D_{n,m}\) be the expected total variation distance of this
conditional law from uniform. We use the convention of half the
sum of absolute differences. For independent fair bits let \(K_r\)
denote the number of ones in the first r positions. Grouping m-bit
words by their count, on each of which both laws are uniform, gives
\[
 D_{n,m}
 =d_{\rm TV}\bigl(\mathcal L(K_m,K_n),
                   \mathcal L(K_m)\otimes\mathcal L(K_n)\bigr).        \tag{6}
\]
The corresponding expected relative entropy is
\(H(K_n)-H(K_{n-m})\), by conditioning on the first m bits. For \(m=1\)
one has \(D_{n,1}=\mathbb E|K_n/n-1/2|\), or exactly
\[
              D_{n,1}=\tfrac12\,2^{-(n-1)}
                           \binom{n-1}{\lfloor(n-1)/2\rfloor}
                 \sim \frac1{\sqrt{2\pi n}} .                        \tag{7}
\]
The identity follows by summing
\((2k-n)\binom nk=n(\binom{n-1}{k-1}-\binom{n-1}{k})\)
over the positive half and using symmetry.

Here are details of (1). Replace the bits by fair signs
\(\epsilon_i\) so that \(S_r=2K_r-r\). For \(0\le l\le r\), let
\(P_{r,l}\) be the sum of all products over l-element subsets of the
first r signs, divided by \(\binom rl^{1/2}\). These are functions
of \(K_r\). Distinct products are orthogonal, so the \(r+1\)
functions are an orthonormal basis. Between lengths m and n their
joint inner products vanish for unequal degrees and equal
\(\sqrt{\binom ml/\binom nl}\) for equal degrees. Thus the likelihood
ratio of the joint law relative to the product in (6) has the
orthogonal expansion
\[
           1+\frac{S_m S_n}{n}+
            \sum_{l=2}^m\sqrt{\binom ml/\binom nl}\ P_{m,l}P_{n,l}.
\]
The squared norm of its nonconstant part under the product is
\(\sum_{l=1}^m \binom ml/\binom nl=m/(n-m+1)\).
Indeed \(\binom ml/\binom nl=\binom{n-l}{n-m}/\binom n{n-m}\),
so the sum telescopes by Pascal's identity. Removing the degree-one
term leaves squared norm \(m(m-1)/(n(n-m+1))\). The triangle
inequality and Cauchy–Schwarz give (1), with constant \(1/2\).
The asymptotic follows from (7) applied to both lengths.

## 5. Relation to the harmonic one-bit test

For \(m=n\), multiplying the sheet by \(-3^{-q}\bmod2^n\)
in (5) gives exactly the starting residue for W, with representative
\(x_W\in[1,2^n]\). The outermost bit is the last bit of that parity
word. Thus [the harmonic test at depth \(n-1\)](../arithmetic/ONEBIT.md)
is the ratio
\[
          \frac{\mathbb E[(2e_{n-1}-1)/x_W]}{\mathbb E[1/x_W]}.
\]
In the stationary construction \(e_{n-1}\) is almost surely readable
even from \(\pi_0(X)\), by §§1 and 3. The exact one-sheet mixing in
(7) concerns the **innermost** bit and the image under multiplication
by \(2^n\). The weighted question involves the outermost bit, the
full sheet index and an unbounded relative weight. No small error
for this ratio follows from (7). Its positive integer diagonal remains
uncontrolled.

[Pointwise63Join.lean](Pointwise63Join.lean) uses Lean 4.36.0 with
Std. It verifies the word uniqueness and finite affine synchronization,
including distinctness. The random law, entropy, singularity,
conditional distributions and asymptotics are written mathematics.
