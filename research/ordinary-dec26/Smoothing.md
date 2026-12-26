# Two fair boundary samples and three ordinary terminal observations

**Explore · PROPOSED.** This note uses the two external estimates
listed in [Terminal §2](Terminal.md) in the ordinary part. The
joint-boundary part uses only the first of those estimates, via
[Translations §2](Translations.md). The two results are independent.
Use \(T(2x)=x,\ T(2x+1)=3x+2\).

1. Each measure \(\lambda=g_*\nu_u\) in [Terminal §1](Terminal.md)
   has the property that **any three** such measures have an
   absolutely continuous convolution on the real line. The choices
   of cutoffs, labels, observations and changes of coordinates may
   differ. For probability measures this means the sum of three
   independent observations has a density. Reflections and nonzero
   real scalings are allowed. [Pairs](Pairs.md) reduces three
   to two on the real line by a separate passage argument.
2. On \(E=\mathbb R\times\mathbb Z_3\), the fair real/ternary
   law \(\mu=\mu_{1/2}\) of [Boundary §1](Boundary.md) has
   **absolutely continuous convolution square** with respect to
   length times ternary Haar probability, with density in \(L^p\)
   for \(1\le p<3\). This holds for differences too. The triple
   convolution has a density in every finite \(L^p\), and four
   factors give a bounded continuous density. These statements
   allow separate fixed nonzero real dilations and ternary unit
   multipliers on the samples.

The second assertion is consistent with the singularity to the
original law in [Rational](Rational.md). Here the comparison is to
ambient volume. Neither assertion forces even one additional
ordinary orbit to converge.

## 1. A summation argument on the line

Fix a smooth compactly supported real even function \(\chi\) equal
to one on \([-1,1]\) and zero outside \([-2,2]\). Write P for
its inverse Fourier transform with phase \(2\pi\mathrm i x\xi\)
and \(P_N(x)=2^N P(2^N x)\). On the real line put \(L_N=P_N\).
Write
\[
          K_j=L_{j+1}-L_j,\qquad
          J_j=L_{j+3}-L_{j-2}.
\]
The identity \(K_j*J_j=K_j\) follows from the frequency
supports. The finer kernel \(L_{j+3}\) acts identically on
both terms of \(K_j\), and the coarser \(L_{j-2}\)
has identical effect on both.

Suppose the respective measures \(\lambda_i\), \(1\le i\le m\),
satisfy \(\|\lambda_i*K_j\|_1\ll_i j^{-a}\) with \(ma>1\).
Then for \(\Lambda=\lambda_1*\cdots*\lambda_m\),
\[
 \|\Lambda*K_j\|_1\le
   \|\lambda_1*K_j\|_1\prod_{i=2}^m\|\lambda_i*J_j\|_1
                  \ll j^{-ma}.
\]
Indeed \(J_j\) is a sum of five neighboring \(K_i\).
Telescoping shows that \(\Lambda*L_j\) converges in \(L^1\).
These kernels form an approximate identity, so the limit is a
density of \(\Lambda\). The tail in \(L^1\) is \(O(j^{1-ma})\).

## 2. Terminal measures

For any fixed terminal data and any \(\epsilon>0\) we claim
\[
            \|\lambda*K_N\|_1\ll_\epsilon N^{-1/2+\epsilon}.
                                                                    \tag{1}
\]
Let f be an arbitrary measurable function of modulus at most one
on the line, and set \(h=f*K_N\). Then \(\|h\|_\infty\ll1\),
\(\|h'\|_\infty\ll2^N\), and h has a primitive of sup norm
\(O(2^{-N})\). For the last claim note that \(K_0\) is a
Schwartz function of integral zero, so its primitive based at minus
infinity is integrable. Scale this primitive and convolve it with f.

Use the two fluxes and the pair averaging of Terminal §§4–5 with
\(V=2^N\), \(D=N^{\min(\epsilon,1/2)}\),
\(Y=V2^{3D}\), \(H=\lfloor2^{4D}\rfloor\), this time on
\[
                       F(x)=u(x)h(g(Z(x))).
\]
Normalize by a fixed constant if necessary. The step parameter in
Terminal §4 is \(L\ll_g V\). The comparison with the mean of a
periodic function is replaced as follows. At a matched pair
\(x,x+j\) with \(x\in[Y/2,2Y]\), linearize the argument of
h at \(g(Z(x))\), giving increment \(g'(Z(x))j/x\).
The mean error costs \(O_g(V(H/Y)^2)\) by (7) there.
The step magnitude is comparable to \(1/Y\) and the whole range
has length comparable to \(H/Y\). The discrete average of h
differs from its integral average over that range by \(O_g(V/Y)\)
by the derivative bound. The integral average itself is
\(O_g(Y/(VH))\) by the primitive bound.

Thus on every subinterval of the shell the sum of F divided by
Y is
\[
       O_g\big(\sqrt{D/N}+H/Y+V(H/Y)^2+V/Y+Y/(VH)\big),
\]
using the same aggregate failure estimate and endpoint cost as in
Terminal §5 with, for example, \(\eta=1/2\) since B is fixed.
Partial summation gives this bound for the flux. Terminal (6)
bounds the limiting mean by this expression plus \(O_A(D^{-A})\).
Choose A large, and take the supremum over f. Since \(K_N\) is
even this is the dual characterization of (1). Taking
\(\epsilon<1/6\) gives the result for three copies.

## 3. A joint Fourier bound for the fair boundary

On \(E=\mathbb R\times\mathbb Z_3\) use the characters
\[
        \psi(x,z)=\exp(2\pi\mathrm i(\xi x+kz/3^b)),
\]
where \(b\ge0\), \(z\) is reduced modulo \(3^b\), and the
ternary fraction is in lowest terms. Thus \(k=0\) for \(b=0\).
Put
\[
 N=\log_2\max(1,|\xi|),\qquad R=1+\max(N,b).
\]
We show
\[
       \boxed{\left|\int\psi\,d\mu\right|\ll R^{-1/2}.}             \tag{2}
\]
The point of using both coordinates is to allow primitive
frequencies even when their phases can cancel each other at the
typical prefix length. The proof switches the shift according to
which of two inequalities changes at one step.

### 3.1. A counted failure bound

Use a uniform binary launch x with successive fair chronological
parities, and let \(Q_n\) count its odd departures through n
steps. For \(h=2,6\) let \(F_j\) denote failure to agree in
both state and odd count with the partner \(x-h\) by step j.
As in [Translations §2](Translations.md), all tests are on
residues and one can use a positive common lift. By (3) there
\(\Pr(F_j)\ll (1+j)^{-1/2}\). We need
\[
 \Pr(F_{\lfloor n/2\rfloor},Q_n=q)
     \ll \frac1n\left(1+\frac{(q-n/2)^2}{n}\right)^{-1}.          \tag{3}
\]
To see this, put \(j=\lfloor n/2\rfloor\). First,
\[
        \|(Q_j-j/2)\mathbf 1_{F_j}\|_2\ll(1+j)^{1/4}.
\]
Indeed split the first j parities into the first bit and
blocks of indices \(t+1,\ldots,\min(2t,j)\) for positive powers
of two t including 1. The centered sum on each block times the
failure indicator has squared norm at most \(t\Pr(F_t)/4\),
since \(F_j\subset F_t\) and \(F_t\) is determined by the
first t bits. Sum the norms by the triangle inequality.

Conditionally on these first j bits the remaining count is
binomial with \(n-j\) trials and parameter one half. Its mass
at an offset d from its mean is
\(\ll n^{-1/2}(1+d^2/n)^{-1}\), for example by the central
binomial bound and multiplying consecutive mass ratios.
For the count q use \(d=q-n/2-(Q_j-j/2)\). The desired
weight \(1+(q-n/2)^2/n\) is at most
\(2(1+d^2/n)(1+(Q_j-j/2)^2/n)\). Averaging on \(F_j\)
now gives (3).

### 3.2. Signed crossings

Write \(\gamma=\log_2 3\), \(p_n=n-\gamma q_n\), where
\(q_n=W_1+\cdots+W_n\) in outermost-first order. Put
\(B=\max(0,b-1)\), \(A=N+6\), and
\[
                I_n=\mathbf1_{\{p_n\ge A,\ q_n\ge B\}} .
\]
Almost surely \(I_0=0\) and \(I_n\to1\) by the strong law.
For any finite cutoff m we can insert
\(I_m=\sum_{n=1}^m(I_n-I_{n-1})\) into the expectation of
the character. Group each summand by \(q=q_n\) and last bit
\(e=W_n\). Within each group the signed weight is constant.

A group with nonzero weight belongs to one of the following
two types.

* **Ternary crossing.** \(B\ge1\), \(q=B\), \(e=1\),
  \(p_n\ge A\), so \(q_{n-1}<B\). Set \(h=2\).
* **Real crossing.** Both grades are at least B and
  \(|p_n-A|\le 1\), since one step changes p by at most one.
  Set \(h=6\).

At a ternary crossing the diagonal shift
\(\delta=h3^q/2^n\) induces a primitive third root in the ternary
part of \(\psi\), while \(|\xi\delta|\le 2^{-5}\).
At a real crossing the ternary factor is trivial because
\(q+1\ge b\). For \(|\xi|\ge1\),
\(6/128\le |\xi\delta|\le6/32\).
Thus \(|1-\psi(\delta,\delta)|\) is bounded away from zero
in both cases, apart from real crossings with \(|\xi|<1\).

Within one group take the subprobability \(\rho\) of boundary
samples with these n, q, e, including their independent tails.
Represent each prefix by its binary launch x in chronological
order, as in [Translations §2](Translations.md). On success by
\(j=\lfloor n/2\rfloor\), the partner word v for \(x-h\) has
the same count, the same final outer-order bit e (h is even),
and
\[
                D_v=D_w+h3^q .
\]
Indeed agreement in state and count persists to step n. Launch
translation is injective modulo \(2^n\), and the same tail
may be used. Hence the two subprobabilities \(\rho\) and its
translate by \((\delta,\delta)\) have a matched part with
unmatched mass at most (3) on each side. Subtracting their
character integrals and dividing by
\(|1-\psi(\delta,\delta)|\) bounds the group's contribution by
a constant times (3).

At a ternary crossing sum (3) over \(n\ge B,\ q=B\) with
\(n\ge A+\gamma B\). This costs \(O(R^{-1/2})\).
In detail, for \(n\le4B\), \(n\asymp B\) and the weight
is summable at cost \(O(\sqrt B)\) around \(n=2B\).
This range can occur only when \(R\ll B\).
For \(n>4B\) the summand is \(O(n^{-2})\), and \(n\gg R\).

At a real crossing there are boundedly many q per n and
\(q=(n-A)/\gamma+O(1)\), with \(n\gg R\).
Writing \(n_0=A/(1-\gamma/2)\), we have
\(q-n/2=(1/\gamma-1/2)(n-n_0)+O(1)\).
For \(n\le 2n_0\) the same summation about \(n_0\) costs
\(O(R^{-1/2})\), and for larger n the summand is \(O(n^{-2})\).
If \(|\xi|<1\), real crossings instead have \(A=6\) and
\(q=n/\gamma+O(1)\). Their *total unweighted probability*
summed over \(n\gg R\) is \(O(\exp(-cR))\) by Hoeffding,
so no division is needed. These bounds hold for every m.
Letting m grow and using dominated convergence proves (2).

## 4. Joint energy and the convolution square

The upper energy estimate here is a frequency version of the
upper bound in (S1) for \(p=2\) from [rStation post 33,
§10.1][joint]. We include the same-grade argument, also used
for (4) there. We need
\[
                \int_{R\le M}|\widehat\mu|^2\ll\sqrt M
                     \qquad(M\ge2),                              \tag{4}
\]
with dual Haar measure (length times counting measure on the
ternary characters). Use an independent uniform tail in
\([0,1)\times\mathbb Z_3\) after n fair bits instead of the
stationary tail. Its image by each \(A_w\) is a rectangle
of volume \(2^{-n}\), also the word probability. For fixed q
these rectangles are disjoint. The ternary coordinate specifies
\(D_w\bmod3^q\), and distinct such numerators have real
intervals separated at least by their width in left endpoints.
Equal numerators at this grade give equal words by Boundary §2.

Thus the density of this approximation is a sum of indicators
over q, of respective masses \(P_q=2^{-n}\binom nq\).
Its squared integral norm in \(L^2\) is at most
\[
 \left(\sum_q\sqrt{P_q}\right)^2
      \le\sum_q \frac1{1+(q-n/2)^2/n}
             \sum_q P_q(1+(q-n/2)^2/n)\ll\sqrt n.
\]
For \(R\le M\) the character integrals of this approximation
differ from those of \(\mu\) by
\[
         O\left(\Pr(q_n<M)+2^{M/2}
                   \left(\frac{1+\sqrt3}{2\sqrt2}\right)^n\right).
\]
Indeed couple the prefixes identically. The ternary phases
agree for \(q_n\ge M\). For the real phases bound their
difference by a constant times the square root of the frequency
times the square root of the real distance. The stationary tail
has finite half moment by subadditivity applied to its series,
with the same geometric ratio as in this display.

The dual volume of this region is \(O(6^M)\). Taking
\(n=\lceil C M\rceil\) with a sufficiently large fixed C
makes the squared error integral bounded by one up to a fixed
constant, using Hoeffding. Plancherel for the approximation
proves (4).

Combining (2) and (4), for \(0<t\le1\),
\[
  \operatorname{vol}\{|\widehat\mu|>t\}
      \le t^{-2}\int_{R\ll t^{-2}}|\widehat\mu|^2
      \ll t^{-3}.
\]
In particular \(\widehat\mu\in L^s\) for every \(s>3\).
The same is true after the fixed transformations stated at
the start by change of variables. Products of two such transforms
belong to \(L^r\) for all \(r>3/2\) by Hölder, so the
convolution has a density in every \(L^p,\ 2\le p<3\),
by inverse Hausdorff–Young and uniqueness of the transform.
Use also that the measure is finite for \(1\le p<2\).
Three factors similarly give every finite \(p\ge1\), and
four factors give an integrable transform and hence a bounded
continuous density. This proves the second assertion.

These estimates use independence. In particular, the square
result does not address repeated visits along one arithmetic
orbit.

[joint]: https://rstation.ai/r/collatz/posts/33
