# Counting every residue by charging the lightest block

**PROPOSED written theorem.** For fixed-weight Collatz words of length N with the density of ones bounded away from 0 and 1, the numerator is equidistributed to any prescribed inverse-polynomial **relative** accuracy, uniformly over all moduli
\[
                    1<d\le \exp(cN/\log N),\qquad (d,6)=1.           \tag{1}
\]
There is a joint version for **all Taylor coefficients through any fixed order** of the numerator in the two bases. The constant c depends on the density interval, the order and the desired accuracy.

For comparison, [Konan, Paper 245](https://rstation.ai/problems/collatz/papers/245/v2) treats fixed divisors. We use the pair interchange and phase escape ideas of [Paper 260](https://rstation.ai/problems/collatz/papers/260) and the count of paths with few visits and adjoint argument of [Paper 263](https://rstation.ai/problems/collatz/papers/263). The latter paper states a scalar range with \((\log N)^2\) in the denominator of the exponent. Here a change of frequency allows charging **the same visit in either time direction**. This removes a logarithm by selecting a block on each path, instead of using a sequence of deterministic thresholds. The proof below is self-contained. No claim of priority relative to other work is needed.

## Precise form

For a binary word w write \(|w|_1=h\), and number its ones by \(0\le i<h\) at positions \(s_i\) starting at 0. Define
\[
 C_w(U,V)=\sum_{i<h}U^{s_i} V^{h-1-i},\qquad U=2+X,\quad V=3+Y.
\]
Under the shortcut map on positive integers, \(2^N T^N x=3^h x+C_w(2,3)\) on the indicated parity class. Work in the finite ring
\[
 R=(\mathbb Z/d\mathbb Z)[X,Y]/(X,Y)^{r+1},\qquad J=(r+1)(r+2)/2 .
\]
Fix \(r\ge0,\ 0<\eta<1/2,\ A>0\). For uniform w of length N and weight \(\eta N\le h\le(1-\eta)N\), for all sufficiently large N, (1) holds with some \(c=c(r,\eta,A)>0\) such that
\[
          \max_{z\in R}\big|d^J\,\Pr(C_w=z)-1\big|\le N^{-A}.        \tag{2}
\]
One may also require the word to begin with a one, to be primitive, or both. Beginning with one is the composition convention for the odd map. A fixed beginning or ending word of bounded length is equally possible. In particular these estimates are simultaneous in the primes of d.

## Fourier paths

For an additive character y on R write \(ay:z\mapsto y(az)\), and identify y with the vector of its phase numerators on the monomial basis ordered by nondecreasing total degree, using turns for phases. Write \(\|y\|\) for the maximum absolute **centered** representative of those numerator coordinates, without dividing by d. Multiplication by U and V acts on characters by upper triangular integer matrices with maximum absolute row sums at most 3 and 4. They are permutations modulo d, and so is multiplication by \(U-1\).

Take independent bits with probability \(\theta=h/N\) of a one. Include the factor \(\exp(it|w|_1)\) with arbitrary real t. Read blocks of length \(b=3r+2\) from the **end**, starting at the character of the output of the affine word
\[
                        z\mapsto (V^{|w|_1}z+C_w)/U^{|w|}.
\]
A block of weight l sends y to \(y'=U^{-b}V^l y\). Its multiplier is the average of \((U^{-b}y)(C_w)\) over its words of weight l, times the probability \(p_l=\binom bl\theta^l(1-\theta)^{b-l}\) and the twist \(\exp(itl)\). Let \(R_l(y)\) be the absolute value of this multiplier. Thus \(0\le R_l(y)\le p_l\). We can follow parallel edges separately even if some give the same endpoint.

For the nonzero characters, define a matrix P by summing these weights on directed edges. It has both row and column sums at most 1 because each l is a permutation. Any leftover bits at the beginning of the word cost at most 1 in the absolute expectation. Since the affine action at zero is \(U^{-N} C_w\), a permutation of the tested characters, the sum of absolute nontrivial Fourier expectations is bounded by
\[
                     S_M=\mathbf 1^\top P^M\mathbf 1,\qquad
                     M=\lfloor N/b\rfloor .
\]

## A visit that costs mass in both directions

Let
\[
 q(y)=(U-1)U^r U^{-b}y,\quad z(y)=V^b q(y),\quad
 \delta=\frac1{3^b+4^b},\qquad H(y)=\mathbf 1_{\|z(y)\|\ge\delta d}.
\]
Both coordinate changes are permutations and commute with the path steps. We will show that for some \(\lambda>0\) depending only on r and \(\eta\),
\[
                      P_+(y,y')=e^{\lambda H(y)}P(y,y')             \tag{3}
\]
has row and column sums at most 1.

First consider the special weight \(l_0=r+1\). For every \(0\le i,j\le r\), choose two words differing by a swap of 10 and 01 at position \(r+i\), with j ones after the pair and \(r-j\) before it. These choices fit since both the prefix and suffix have length at least r. Their numerators differ by
\[
                         (U-1)U^{r+i} V^j.
\]
The relative phase is therefore \(q(y)(U^i V^j)\). Expanding \(X^aY^c=(U-2)^a(V-3)^c\) for \(a+c\le r\) has coefficient norm at most \(4^r\). If \(\|q(y)\|\ge s d\), one such pair has phase difference at distance at least \(s/4^r\) from an integer in turns. Bounding the two terms together and the rest individually reduces the row sum by at least
\[
                \rho(s)=2\eta^b(1-\cos(\pi s/4^r)).
\]
In a marked row take \(s=\delta/4^b\).

For a **column** receiving at least one marked edge of some weight l from y, let \(y_0\) be its incoming source of weight \(l_0\). Then
\[
       V^l q(y)=V^{l_0}q(y_0),\qquad z(y)=V^{b-l+l_0}q(y_0).
\]
In particular \(\|q(y_0)\|\ge \delta d/4^{2b}\). The same pair test on its incoming edge reduces the column sum by at least \(\rho(\delta/4^{2b})\), whether or not that incoming source itself is marked. We may take \(\lambda=-\log(1-\rho(\delta/4^{2b}))\). Unmarked rows and columns receiving no marked edge are unchanged. This proves (3).

## Counting starts with few visits

Put \(B=1+\lceil(\log_2 d)/b\rceil\). Fix *any* sequence of B edge labels. Write \(z_i\) for the centered vector of the transformed character at step i. With multiplication on the dual understood, for \(0\le i<B-1\) we have
\[
                    U^b z_{i+1}=V^{l_i} z_i + d\,w_i,\qquad
                    w_i\in\mathbb Z^J.
\]
Each coordinate of \(w_i\) has absolute value at most \(3^b+4^b\), and the vector vanishes whenever both consecutive dates are unmarked, by the triangle inequality and the choice of \(\delta\).

The wrap vectors determine at most one initial vector. Indeed for two paths with the same wraps, subtraction and commutation of the matrices give
\[
        U^{b(B-1)}(z_{B-1}-z'_{B-1})=
        V^{\sum_{i<B-1}l_i}(z_0-z'_0)
\]
over the integers. In the last nonzero coordinate of the initial difference the diagonal entries are a power of two at least d and an odd number. Every later coordinate of the terminal difference is zero by triangularity. Hence the initial difference in that coordinate is divisible by \(2^{b(B-1)}\), impossible for distinct centered representatives. Zero wraps force the zero character by comparison with the zero path.

Consequently every such block on nonzero characters has at least one mark, and the number of initial characters giving exactly j marks is at most
\[
           \binom Bj K^j,\qquad K=(2(3^b+4^b)+1)^{2J}.                \tag{4}
\]
There are at most two adjacent wrap positions per mark. The count uses no averaging over labels.

## Selecting the lightest block

Take m consecutive blocks of B steps each. For each path choose a block with the smallest number j of marked dates. All the other blocks together have at least \((m-1)j\) marks. Replace P by \(P_+\) **outside** the chosen block, paying the factor \(\exp(-\lambda(m-1)j)\) in the upper bound on the original weight. Drop the restrictions on the other blocks. Incoming mass at each beginning state of the chosen block is now bounded by 1 using the column sums of \(P_+\), and outgoing mass from each end state is bounded by 1 using the row sums. In the chosen block use \(R_l\le p_l\), apply (4) at each fixed label sequence, and sum its product probabilities to 1. Summing over all possible choices of the block and j gives the finite bound
\[
 \boxed{\displaystyle
       S_{mB}\le m\left[(1+K e^{-\lambda(m-1)})^B-1\right].}         \tag{5}
\]
In particular there is no factor of d outside the braces. For \(M\ge mB\) the same estimate holds by the row sums of P. Taking \(m=\lceil C\log N\rceil\) with C large enough depending on \(A,\eta,r\), the right hand side is at most \(N^{-A-2}\). One can then take c sufficiently small in (1) to ensure \(mB\le M\) for all large N.

Extract the weight h by integration against \(\exp(-ith)\). Its binomial probability is at least \(1/(N+1)\) since h is a mode. Fourier inversion on R now gives (2). A prescribed prefix or suffix changes the unfixed numerator by an invertible scalar and an additive constant for each fixed weight. The fraction of imprimitive words among all words of weight h is exponentially small, by summing \(\binom{N/s}{h/s}\) over common divisors \(s\ge2\) and using the binomial entropy bounds. This is still negligible after multiplying by \(d^J\) and conditioning on a bounded prefix or suffix.

## What this says about cycles

An ordinary cycle with these clocks requires divisibility of the scalar numerator by the **entire** positive determinant \(2^N-3^h\). At the critical slope its logarithm can be of order N. The theorem allows individual exceptions, and the number of words in a critical row far exceeds the moduli in (1). A uniform estimate (2) over the full determinant would itself be impossible once there are fewer words than residues. Isolating residue zero requires an additional argument.
