# Near full level for divisors with no small prime factors

**PROPOSED written theorem.** On $N=2^L$ consecutive positive
integers $x=A+u$ consider the probability
$$
     \nu(x)=\frac{|f(u)|^2}{N\rho},
       \qquad \rho=\mathbb E_u|f(u)|^2\ge L^{-D}.
$$
Here $f(u)=g(Q_n(x),T^n x)$ is any of the tests of
[SPARSE](SPARSE.md), with $|g|\le1$. In particular we may
condition on an arbitrary set of terminal pairs of probability
at least $L^{-D}$ at any date
$n\ge\lfloor (L-40\sqrt L\log_2 L)/(1-(\log_2 3)/2)\rfloor$.
The theorem uses that note with its dependencies.

Fix $0<\alpha<\beta<1$ and a constant C. For a set of integers
$$
       \mathcal D\subseteq
       \{2\le d\le N^\beta : p\mid d\ \Longrightarrow\ p\ge N^\alpha
                                  \text{ for primes }p\},
$$
take sets $R_d$ of at most C residues modulo d. Suppose each
integer x in the interval satisfies $x\bmod d\in R_d$ for at
most H such moduli, apart from at most C exceptional x.
Then for every $\epsilon>0$,
$$
  \boxed{\displaystyle
       \sum_{d\in\mathcal D}
           \left|\nu\{x\bmod d\in R_d\}-\frac{|R_d|}d\right|
       \ll_{C,D,\alpha,\beta,\epsilon} (1+H)L^{-1/4+\epsilon}.}    \tag{1}
$$
All choices may depend on the test. The absolute values are
inside the sum. For fixed $\alpha$ one may also let
$\beta=1-L^{-\epsilon}$, $0<\epsilon<1/4$, at the displayed
cost with the constant independent of $\beta$.

For example take any primitive integer polynomial $F$ of
bounded degree with $|F(x)|\le N^C$ throughout the interval.
Use squarefree d and the residues $F(x)=0\bmod d$. The moduli
have at most $1/\alpha$ prime factors so the Chinese remainder
theorem bounds $|R_d|$ by a constant depending only on the degree
and $\alpha$. Every nonzero $F(x)$ has at most $C/\alpha$ prime
factors in range, with multiplicity. Thus $H\le 2^{C/\alpha}$
away from the bounded number of roots. For $F(x)=x$ the main
terms are just $1/d$. One may prescribe any subset of the roots
of F at each modulus. With the same constants one may sum
the errors for **each root separately** by grouping into
boundedly many families with at most one residue per d.

This does not give the usual sieve estimates for moduli
including unrestricted small factors. We do get individual
large prime labels in total variation. See [FACTORS](FACTORS.md)
and [CELLS](CELLS.md).

## 1. A Fourier approximation for the conditioned law

Use normalized Fourier coefficients on u modulo N, with
normalized counting measure for functions. For any
$0<\eta<1/4$, SPARSE gives a projection P of f to M
frequencies with
$$
         \|f-P\|_2^2\le\delta\rho,\qquad
         \delta=L^{-1/2+2\eta},\qquad
         \log_2 M\ll_{D,\eta}L^{1-3\eta/2}.
$$
Use the exponent $\eta/2$ in that result. By Cauchy,
$$
 \mathbb E_u\left|\frac{|f|^2-|P|^2}{\rho}\right|
       \le 2\sqrt\delta,\qquad
 \sum_h\left|\widehat{(|P|^2/\rho)}(h)\right|
       \le\frac1\rho\left(\sum_h|\widehat P(h)|\right)^2
       \le M.                                                     \tag{2}
$$
In particular, for any bounded G on the interval, if
$\sup_h|\widehat{(G-a)}(h)|\le w$ for a constant a, then
$$
            |\mathbb E_\nu G-a|
                 \le 2\sqrt\delta\|G-a\|_\infty+Mw.               \tag{3}
$$
There is no factor $1/\sqrt\rho$ on the first term.

## 2. The arithmetic input

For any complex weights $|z_d|\le1$ let
$$
  G(x)=\sum_{d\in\mathcal D} z_d\,\mathbf1_{x\bmod d\in R_d},
                 \qquad a=\sum_{d\in\mathcal D} z_d |R_d|/d .
$$
Expand each summand into characters of period d. The terms
with frequency zero contribute a. Group the others by their
reduced fraction $b/r\bmod1$. For every such fraction
$N^\alpha\le r\le N^\beta$ and its total coefficient has
magnitude at most
$$
        \sum_{r\mid d,\ d\le N^\beta} C/d\ll C L/r .
$$
For $Q\le r<2Q$ all the distinct fractions are
$1/(4Q^2)$ separated on the circle. Thus for any real t
$$
 \sum_{b/r}\min\left(1,\frac1{2N\|t-b/r\|}\right)
                     \ll 1+Q^2 L/N ,
$$
summing over these distinct fractions with the indicated
denominators. This follows by summing inverse distances after
removing a nearest fraction. Here $\|\cdot\|$ denotes distance
to the nearest integer. For $t=h/N$ the summands bound the
magnitudes of the normalized Fourier coefficients of the
individual characters restricted to our interval by a geometric
sum. Summing over dyadic Q gives
$$
           \|\widehat{(G-a)}\|_\infty
                    \ll_C L^2 (N^{-\alpha}+N^{\beta-1}).         \tag{4}
$$
It includes the coefficient at zero and is uniform in A.

Set G equal to zero at the exceptional points. This changes
the left side of (4) by at most $CN^{\beta-1}$ and its
$\nu$-average by at most $C L^D N^{\beta-1}$. After deletion
$|a|\le H+o(1)$ by the coefficient at zero. Use (3) with
$\eta=\epsilon$ (decrease $\epsilon$ first if necessary
for fixed $\beta$). The error from $Mw$ is negligible even
at $\beta=1-L^{-\epsilon}$. Restore the exceptional points
and choose signs separately to obtain (1).

Thus for these moduli the arithmetic estimate is an elementary
spacing calculation. The dynamical step is the low cost in
(2) **relative to the conditioning mass**. In particular (1)
still tends to zero in samples of mass $\asymp L^{-1/2}$.
