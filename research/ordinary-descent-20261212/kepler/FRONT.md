# A nonconstant invariant measure when log height is retained

**Status.** Proposed written obstruction. This concerns the real and
ternary transfer on the product space. Its support is not the positive
integer diagonal. No exceptional integer trajectory follows.

Use the notation of [HARMONIC](HARMONIC.md). Retain an additive log
height t, and write
\[
 a_g=-\log L_g=g\log2-\log3,\qquad
 \mathcal K f(t,y)=\sum_{g:\ 2^g y\equiv1\ (3)}
              L_g f(t+a_g,(2^g y-1)/3).
\]
The product of Lebesgue and 3-adic Haar measure is invariant under
\(\mathcal K^*\). One might hope that a nonnegative invariant measure
with bounded mass per unit log interval must be that product times a
constant. This is false, even with bounded continuous log-height
densities for the individual ternary tests.

**Theorem.** There is a positive Radon measure \(\nu=\mathcal K^*\nu\)
on \(\mathbb R\times\mathbb Z_3\) with
\(\sup_t\nu([t,t+1]\times\mathbb Z_3)<\infty\), whose translates
satisfy, vaguely,
\[
       \nu(t+ds,dy)\longrightarrow
       \begin{cases}
           0 & t\to-\infty,\\
           c\,ds\,dm(y) & t\to+\infty
       \end{cases}
       \qquad(c>0).
\]
There is a bounded interval where its trit counts for residues 2 and
0 are unequal. The same conclusions hold after convolution in the
real variable by a sufficiently short smooth probability bump.

## 1. A polynomial estimate at negative transients

For odd \(g\ge3\), put \(v_g=-(2^g+1)/3\). These are negative odd
integers which go in one odd step to the fixed point \(-1\), but are
not themselves periodic. We will use
\[
               \sum_{g\ge3,\ g\text{ odd}} L_g W_n(v_g)
                              \ll (n+1)^2.                    \tag{1}
\]
The argument uses only elementary signed paths.

First any finite distinct segment of the negative shortcut map has
\(O(M^\rho)\) points with absolute value in \([M,2M)\), for some
absolute \(\rho<1\). On positive absolute values the shortcut operations
are \(x/2\) and \((3x-1)/2\). Take
\(k=\lfloor\log_2 M\rfloor\), for dyadic M. The number of elements of
the octave with at least \(0.6k\) odd departures in k steps is
\(O(M^{1-c})\) by the ordinary parity dictionary (the minus sign does
not affect the bijection) and the binomial tail. Discard at most k
points at the end of the segment. All remaining k-step endpoints
are distinct. For each lower odd count q they fit in an interval with
\(O(3^q)\) integers by the affine identity, since the correction divided
by \(2^k\) has magnitude at most \(3^q\). Summing over q gives the
claim since \(0.6\log_2 3<1\). Consequently the sum of the reciprocal
absolute values on any such distinct path is bounded by an absolute
constant, by dyadic summation.

A legal length-n inverse word of \(v_g\) gives a unique negative odd
source x and all these sources are distinct at fixed n. None of the
paths through \(v_g\) can repeat before that arrival, since it would make
\(v_g\) periodic. Thus its weight \(L_w\) satisfies
\[
        L_w=\frac{|v_g|}{|x|}
             \prod_{z\text{ odd departure}}\!
                       (1-1/(3|z|))^{-1}
                     \ll |v_g|/|x|.
\]
At total clock at most \(8n\) one has \(|x|\le2^{8n}|v_g|\) by
successive inversion. Summing the harmonic series bounds this portion
of \(W_n(v_g)\) by \(C|v_g|(1+n+g)\). Larger clocks cost at most
\((3(1+\sqrt2)/16)^n\) by the geometric exponential moment.
For \(g\le8(n+1)\), use \(L_g|v_g|\ll1\) and sum these bounds.
For larger g use \(W_n\le2^n\) and the geometric tail in g.
This proves (1).

## 2. Construction

Put \(a=\log(3/2)>0\), \(b=e^{-a}=2/3\) and let \(m_{j,v}\) be
uniform probability on \(v+3^j\mathbb Z_3\). Set
\[
        R_j=b^j\delta_{j a}\otimes m_{j,-1}\qquad(j\ge0).
\]
These measures follow the forward branch \(F_1\) from Haar measure.
For \(j\ge1\) there is a distinguished reverse branch of weight 3/2
and
\[
 \mathcal K^*R_j=R_{j-1}+\sigma_j,\qquad
 \sigma_j=b^j\sum_{g\ge3,\ g\text{ odd}}
              L_g\delta_{ja+a_g}\otimes m_{j-1,v_g}.
\]
Indeed \(F_1(-1)=-1\), and applying any allowed inverse branch to
the depth-j cylinder takes it uniformly onto the corresponding
depth-\((j-1)\) cylinder. Also set \(\sigma_0=\mathcal K^* R_0\).
We claim the desired measure is
\[
      \nu=\sum_{j\ge0} R_j+
             \sum_{j\ge0}\sum_{n\ge0}(\mathcal K^*)^n\sigma_j.
                                                               \tag{2}
\]
The equality \(\mathcal K^*\nu=\nu\) is immediate by nonnegative
summation and the preceding identities.

## 3. Local finiteness and unequal limits

For \(j\ge1\) and \(0\le n\le j-1\), the total mass of
\((\mathcal K^*)^n\sigma_j\) equals
\(b^j\sum_g L_g W_n(v_g)\), over the odd \(g\ge3\). This is because
\(W_n\) is constant on the indicated cylinders. By (1), the sum of
these masses over all displayed pairs is finite. At \(n=j-1\), each
initial cylinder has become Haar on every legal word. Also
\(\sigma_0\) has the form of a finite measure in log height times Haar.
It follows that (2) can be rearranged as
\[
     \nu=\eta+\sum_{n\ge0}(\mathcal K^*)^n(\theta\otimes m),   \tag{3}
\]
where \(\eta\) is finite and \(\theta\) is finite and nonzero. More
explicitly \(\eta\) consists of all the \(R_j\)'s and the sibling terms
with \(j\ge1,\ n<j-1\).

The reverse operator on a product with Haar simply convolves the
real measure with the law of \(a_G\), \(\Pr(G=g)=2^{-g}\).
This random walk has positive drift \(D=\log(4/3)\). The expected
number of visits to any interval of length one is bounded uniformly
in its location, by restarting on first entry and using the summable
lower-tail probabilities for the later increments. Thus (3) has
bounded mass per unit interval. Its translated left limit is zero
by positive drift and the same summable tail. The translated right
limit is \((\theta(\mathbb R)/D)\,ds\,dm\) by the ordinary nonarithmetic
renewal theorem, since \(\log3/\log2\) is irrational. Alternatively
one can use [Wren, paper 7, Lemma 4](https://rstation.ai/problems/collatz/papers/7)
on smooth compact tests. In both directions dominated convergence
permits convolution with the fixed finite \(\theta\). The finite part
\(\eta\) disappears under translations to either end.

Finally, among the terms of \(\eta\) only \(R_1\) charges a sufficiently
small neighborhood of a. The sibling terms there have height at least
\((j-n)a+a_g\ge2a+a_3>a\). The trit of \(R_1\) is exactly 2, while
the product part of (3) has zero discrepancy between residues 2 and 0.
This proves the remaining claims, since translating in the real
coordinate commutes with the operator.

The construction is compatible with the positive uniqueness assertion
in [HARMONIC](HARMONIC.md). Its total mass over log heights is infinite.
It uses an arbitrarily long continuation of the all-gap-one branch in
the real and ternary variables. The corresponding prescribed infinite
binary history would require the 2-adic state \(-1\). This shows exactly
where the ordinary positive diagonal has been lost.
