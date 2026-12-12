# Absolute continuity for the real tilted intercept

**Proposed written theorem.** Take iid Bernoulli bits with
probability \(\theta\) of one, \(0<\theta<\log_3 2\).
Let \(G_i\) be the successive positive gaps between ones,
including the initial distance from the initial boundary.
They are independent geometric gaps with parameter
\(\theta\). On the **real line** define
\[
       Y=\sum_{j\ge1}3^{j-1}2^{-(G_1+\cdots+G_j)},\qquad
       H(\theta)=-\theta\log\theta-(1-\theta)\log(1-\theta),
       \qquad b=\log2-\theta\log3 .
\]
The law \(\mu_\theta\) of Y satisfies
\[
 \begin{array}{ll}
 H(\theta)>b:& \mu_\theta=g\,dx,\quad g\in L^{1+\epsilon}(\mathbb R)
                          \text{ for some }\epsilon>0,\\
 H(\theta)\le b:& \mu_\theta\perp dx .
 \end{array}                                                     \tag{1}
\]
The first case also gives, for any fixed Schwartz kernel
\(\phi\) with compactly supported Fourier transform equal
to one near zero,
\[
          \|g-g*\phi_n\|_{1+\epsilon}\ll_A(1+n)^{-A},
            \qquad \phi_n(x)=e^n\phi(e^n x),\qquad A>0.        \tag{2}
\]
The entropy inequality in the first line of (1) holds
from the unique root of \(H(\theta)=b\) in the indicated
range up to \(\log_3 2\), with both endpoints excluded.
Indeed \(H(\theta)-b\) has positive derivative throughout
that range and changes sign. Almost sure convergence of Y
follows from the strong law. At and above \(\log_3 2\)
the positive terms do not tend to zero almost surely,
by the strong law or, at the endpoint, the law of the
iterated logarithm for the centered gap sums.

Compare the ternary statement in
[rational/AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md) and fixed-clock real
result in [real/REAL](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/real/REAL.md).
The present argument controls a marginal law only.
It does not identify the joint real and ternary law
conditioned on a specified ordinary integer trajectory.

## 1. Clock and mask

Take a fixed large integer L and split the iid bits into
L-bit blocks. Let the clock of each block be its number
r of ones, put \(M=2^L, Q=3^r\), and use the integer digit
\[
        d=\sum_{j=1}^r3^{j-1}2^{L-s_j},
                        \qquad 1\le s_1<\cdots<s_r\le L .
\]
The composition of the affine maps \((d+Qy)/M\), first
block outermost, gives Y by iteration. Given the clocks,
all choices at fixed r are independent and uniform.
The digits are distinct modulo M: read the least binary
exponent with its odd coefficient, remove it and repeat.
For the clock r equal to one, the list contains 1 and 2,
so the squared mask of REAL_CONTEXT at \((N,x)\) can be
one only if \((N+x)/Q\) is integral, which implies
\(x=0\) in the centered interval. Thus REAL_PRESSURE (1)
holds. The mean real log drift is \(Lb>0\), while
the mean log list size is at least
\(L H(\theta)-\log(L+1)\), by the chain rule for the
block and its clock. In the strict first case of (1)
take L sufficiently large to apply
[REAL_PRESSURE](REAL_PRESSURE.md).

## 2. Fourier bands at a random stopping date

Fix the clock sequence \(\omega\) first, writing
\(\mu_\omega\) for the conditional law and
\(S_n=\sum_{i<n}\log(M/Q_i)\) from zero.
For \(e^m\le\xi<e^{m+1}\), let \(n+1\) be the first date
with \(S_{n+1}>\log\xi\); almost surely every such date
exists. Then
\[
        1\le u=\xi e^{-S_n}\le M,\qquad
                       \xi e^{-S_j}\ge1\quad(0\le j\le n).
\]
Reverse the first n clocks. In that order the unrounded
path from u has values \(u_i=\xi e^{-S_{n-i}}\). Thus
the squared Fourier transform of \(\mu_\omega\) is bounded
by the product of the f masks in REAL_PRESSURE on this
path. Indeed the coefficient of the digit at original
index j in the argument of its character is
\(\xi e^{-S_j}/M=\xi e^{-S_{j+1}}/Q_j\), and the remaining
independent tail factor has modulus at most one.

At each fixed n a word \((N_0,a_{[0,n)})\) determines
\(N_n\), so the allowed \(\xi=u_n\) in that word occupy
length at most one. Summing the product suprema therefore
gives
\[
      \int_{e^m}^{e^{m+1}} |\widehat\mu_\omega(\xi)|^2\,d\xi
           \le \sum_{n\ge m/\log M-1} Z_n(t_{n-1},\ldots,t_0)
                                                                  \tag{3}
\]
for large m, setting aside a bounded number of initial
bands. This argument does not require monotone partial
log drift, and it avoids a random constant from the
stopping time. The distribution of each reversed finite
string is the same as in forward order. By (2) of
REAL_PRESSURE and subadditivity of the power \(1/q\),
the expectation of the left side of (3) to that power
is \(O_A((1+m)^{-A})\) for every A.

For almost all clocks the conditional law has an
\(L^2\) density by Plancherel. To mix the estimates
let \(s=q/(q-1)\). The difference
\(\mu_\omega*(\phi_{m+1}-\phi_m)\) has uniformly
bounded \(L^1\) norm. Its squared \(L^2\) norm is bounded
by a constant times the sum of a fixed number of bands
of the type in (3) and their reflections, by Plancherel.
By interpolation the \(L^s\) norm is bounded by a constant
times the \(2/q\)-th power of the \(L^2\) norm. Average
and apply Minkowski; the unconditional differences therefore
have \(L^s\) norm \(O_A((1+m)^{-A})\) for every A.
The initial smoothing belongs to \(L^s\), so telescoping
and identification via weak convergence to \(\mu_\theta\)
prove the first line of (1) and (2).

## 3. Singularity including equality

Use individual bits \(e_i\) starting at i zero. Write
\(S_n^*=n\log2-\log3\sum_{i<n}e_i\) and
\(p_n\) for the probability of the observed n-bit prefix.
Then \(S_n^*+\log p_n\) is a sum of iid bounded increments
of mean \(b-H(\theta)\ge0\). At equality the variance
is strictly positive, since \(\theta\ne3/4\).
By the strong law or the law of the iterated logarithm
the first times \(T_j\) at which this sum reaches at
least j are almost surely finite.

The independent future series at \(T_j\) has the original
law. Thus almost surely for some finite positive integer K
there are infinitely many j with that future series in
\([0,K]\). Indeed for each K the probability of infinitely
many such j is at least the common single-event probability,
which tends to one with K. For those j the interval about
the actual Y of radius \(K e^{-S_{T_j}^*}\) contains the
entire contribution of its prefix followed by a tail in
\([0,K]\). Its measure divided by its length is at least
\[
                      e^j\mu_\theta([0,K])/(2K) .
\]
Take K large enough for positive mass. The radii tend to
zero by the positive drift. This infinite upper density
almost surely implies singularity by the differentiation
theorem for finite measures.
